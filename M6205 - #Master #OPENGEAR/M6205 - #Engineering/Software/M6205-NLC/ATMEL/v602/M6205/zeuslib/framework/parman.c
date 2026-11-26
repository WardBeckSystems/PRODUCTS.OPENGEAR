// Filename: parman.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
//                                                                          
// Description:
//      Parameter database manager - controls access to all parameters.


// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "common/crc16.h"
#include "common/eeprom.h"
#include "common/errlog.h"

#include "params/oids.h"
#include "params/paramdef.h"
#include "framework/parman.h"

// the array of params to be managed
static Param * const *params = NULL;
// the number of params to be managed
static int numParams  = 0;
// keep track of the edit permission for this card
static uint8 editPermission = EDIT_UNLOCKED;

// listeners to be notified when something changes
#define MAX_LISTENERS 4
static ParamListener listeners[MAX_LISTENERS];
static uint8 numListeners = 0;

static ParamListener broadcastHandler;

// eeprom partitioning (leave 16 bytes at end for process control)
#define EE_BASE_ADDRESS      0   // base address for eeprom storage
#define EE_BANK_COUNT        4   // divide it into 4 banks
#define EE_BANK_SIZE      1020   // of 1020 bytes each
#define EE_INVALID_BANK   0xFF   // invalid bank number

// format of eeprom bank header
#define EE_SEQ_OFFSET        0   // where to write the bank sequence number
#define EE_LEN_OFFSET        2   // where to write the bank length
#define EE_CRC_OFFSET        4   // where to write the bank CRC
#define EE_HEADER_SIZE       6   // with a 6 byte header

// data starts immediately after the header
#define EE_DATA_OFFSET       6   // where to start writing data
#define EE_DATA_LENGTH  (EE_BANK_SIZE - EE_DATA_OFFSET)  // max data length

// format of parameter record holding tag, length and value
#define EE_TAG_OFFSET        0   // unique storage tag
#define EE_SIZE_OFFSET       2   // length of value field
#define EE_VALUE_OFFSET      3   // binary parameter value

#define XBUFF_SIZE          32   // size of transfer buffer
#define MAX_SAVE_SIZE      256   // size of save buffer

#define MAX_TICKS_FOR_SAVE 100   // 10 seconds after last change

static boolean tagChanged = FALSE;    // has anything been changed
static uint8   ticksSinceChange = 0;  // how many ticks since last change
static boolean savingNow  = FALSE;    // are we currently saving?
static uint8   currBank   = 0;        // what is the current bank
static uint8   saveBank   = 0;        // what bank are we saving to?
static uint16  bankSeq    = 0;        // sequence number of eeprom bank
static uint16  saveIndex  = 0;        // what param to save next
static uint16  saveOffset = 0;        // where to write the next param
static uint16  saveCrc    = 0;        // crc for data written to eeprom

// buffer to be used for asynchronous write
static char saveBuffer[MAX_SAVE_SIZE];

// notify persistent storage that the specified tag may have changed
static void recordTagChange(uint16 tag);

/** load parameters from eeprom */
static void loadParams(void);

/** default permission checker */
static boolean checkPermission(ObjectID oid, uint8 source);

/** user-defined function to check edit permission */
static PermissionChecker isEditPermitted = checkPermission;

/**
 *  initialize the parameter manager by providing an array of Params
 */
void initParamManager(Param * const *parray, int count)
{
   params = parray;
   numParams = count;

//Ali-Rem   defaultParams();
//Ali-Rem   loadParams();
   // clear the change flag since there is nothing to save  
   tagChanged = FALSE;
}

/**
 *  debug function to set the Param table on the fly without initializing
 */
void swapParams(Param * const *parray, int count)
{
   params = parray;
   numParams = count;
}

/**
 *  set the edit permission for the card
 */
void setEditPermission(int val)
{
   if (val >= 0 && val < EDIT_MAX)
      editPermission = val;
}

/**
 *  return the edit permission for the card
 */
int getEditPermission(void)
{
   return editPermission;
}

/** 
 *  default function to check edit permission
 *  By default, parameters are editable if the card is not locked,
 *  and the card-lock parameter is always editable.
 */
static boolean checkPermission(ObjectID oid, uint8 source)
{
   uint8 permission = getEditPermission();
   
   switch (permission)
   {
      case EDIT_LOCAL_ONLY:
         return (source == PARAMSRC_LOCAL);
      case EDIT_LOCKED:
         return (oid == OID_EDIT_PERMISSION);
      case EDIT_REMOTE_LOCK:
         return (source == PARAMSRC_LOCAL) || (oid == OID_EDIT_PERMISSION);
      case EDIT_UNLOCKED:
      default:
         return TRUE;
   }
}

/**
 *  install an application-specific function to check edit permission
 */
void setPermissionChecker(PermissionChecker pc)
{
   if (pc != NULL)
      isEditPermitted = pc;
   else
      isEditPermitted = checkPermission;
}

/**
 *  return TRUE if the given param is currently editable by PARAMSRC_LOCAL
 */
boolean isParamEditable(Param* param)
{
   if (param != NULL && param->access != NULL && 
       param->access() == ACCESS_CTRL_READWRITE)
   {
      return isEditPermitted(param->oid, PARAMSRC_LOCAL);
   }
   return FALSE; 
}

/**
 *  return TRUE if there is still data to be saved
 */
boolean isSavePending(void)
{
   return (tagChanged || savingNow);
}

/**
 *  return the EE bank sequence number (for debug param)
 */
int getEEbank(void)
{
   return bankSeq;
}

/**
 *  set all params to their default value
 */
void defaultParams(void)
{
   int ix;
   for (ix = 0; ix < numParams; ix++)
      setParamToDefault(params[ix]);
}

/**
 *  set the specified param to its default value and report the change
 */
void defaultParamValue(ObjectID oid)
{
   Param *param = getParamByOid(oid);
   if (param != NULL)
   {
      setParamToDefault(param);
      reportParamChange(param, PARAMSRC_REPORT);
   }
}

/**
 *  return the number of params in the database
 */
int getNumParams(void)
{
   return numParams;
}

/**
 *  return a pointer to the set of managed parameters
 *  This function severely breaks encapsulation.  Remove if possible.
 */
Param * const *getParams(void)
{
   return params;
}

/**
 *  return a pointer to the param with the specified oid
 */
Param* getParamByIndex(uint16 ix)
{
   if (ix < numParams)
      return params[ix];
   else
      return NULL;
}

/**
 *  return a pointer to the param with the specified oid
 */
Param* getParamByOid(uint16 oid)
{
   int ix;
   for (ix = 0; ix < numParams; ix++)
   {
      if (params[ix]->oid == oid)
         return params[ix];
   }
   return NULL;
}

/**
 *  return a pointer to the param with the specified storage tag
 */
Param* getParamByTag(uint16 tag)
{
   int ix;
   for (ix = 0; ix < numParams; ix++)
   {
      if (params[ix]->tag == tag)
         return params[ix];
   }
   return NULL;
}

/**
 *  add a listener function to be notified when a parameter changes
 */
void addParamListener(ParamListener listen)
{
   if (listen != NULL && numListeners < MAX_LISTENERS)
   {
      listeners[numListeners] = listen;
      numListeners++;
   }
}

void setParamBroadcastHandler (ParamListener handler)
{
   broadcastHandler = handler;
}

/**
 *  notify listeners that a param value may have changed
 */
static void notifyParamListeners(Param* param, uint8 source)
{
   if (param != NULL)
   {
      uint8 ix;
      for (ix = 0; ix < numListeners; ix++)
      {
         listeners[ix](param, source);
      }
   }
}

/**
 *  report the parameter value to listeners
 */
void reportParamValue(uint16 oid)
{
   Param *param = getParamByOid(oid);
   if (param != NULL)
   {
      notifyParamListeners(param, PARAMSRC_REPORT);
      recordTagChange(param->tag);
   }
}

/**
 *  notify listeners that a param value may have changed
 */
void reportParamChange(Param* param, uint8 source)
{
   if (param != NULL)
   {
      notifyParamListeners(param, source);
      recordTagChange(param->tag);
   }
}

/** report the parameter value to Broadcast address */
void reportParamValueToBroadcast(uint16 oid)
{
   Param *param = getParamByOid(oid);
   if (param != NULL && broadcastHandler != NULL)
   {
      broadcastHandler (param, PARAMSRC_REPORT);
   }
}


/**
 *  @brief set the value of the specified parameter
 *  @param oid - object ID for the parameter to change
 *  @param data - byte array containing the binary encoded parameter value
 *  @param dlen - length of the data array
 *  @param source - who is changing the parameter
 *  @return - returns OGP_OK on success, or an error code
 */
uint8 setParamValueAbs(ObjectID oid, char* data, uint8 dlen, uint8 source)
{
   Param *param = getParamByOid(oid);

   // return error if not found
   if (param == NULL)
   {
      return OGP_PARAM_NOTFOUND;
   }

   // return error if parameter is read only
   else if (param->access == NULL || param->access() == ACCESS_CTRL_READONLY)
   {
      return OGP_PARAM_READONLY;
   }

   // verify that the specified source is permitted to edit this param
   else if (!isEditPermitted(oid, source))
   {
      return OGP_PARAM_LOCKED;
   }

   // otherwise fill in the struct and return OK
   else
   {
      boolean accepted = readParamValue(param, data, dlen);
      if (accepted)
      {
         reportParamChange(param, source);
         return OGP_OK;
      }
      else
      {
         return OGP_PARAM_BADVAL;
      }
   }
}

/** set the value of the specified array parameter element */
uint8 setParamElement(ObjectID oid, uint8 index, char* data,
                      uint8 dlen, uint8 source)
{
   Param *param = getParamByOid(oid);

   // return error if not found
   if (param == NULL)
   {
      return OGP_PARAM_NOTFOUND;
   }

   // return error if parameter is read only
   else if (param->access == NULL || param->access() == ACCESS_CTRL_READONLY)
   {
      return OGP_PARAM_READONLY;
   }

   // verify that the specified source is permitted to edit this param
   else if (!isEditPermitted(oid, source))
   {
      return OGP_PARAM_LOCKED;
   }

   // otherwise fill in the struct and return OK
   else
   {
      boolean accepted = readParamElement(param, index, data, dlen);
      if (accepted)
      {
         reportParamChange(param, source);
         return OGP_OK;
      }
      else
      {
         return OGP_PARAM_BADVAL;
      }
   }
}

/**
 *  @brief change the value by the specified delta from its current value
 *  @param oid - object ID for the parameter to change
 *  @param delta - how much to change the parameter
 *  @param source - who is changing the parameter
 *  @return - returns OGP_OK on success, or an error code
 */
uint8 setParamValueRel(ObjectID oid, int delta, uint8 source)
{
   Param *param = getParamByOid(oid);

   // return error if not found
   if (param == NULL)
   {
      return OGP_PARAM_NOTFOUND;
   }

   // return error if parameter is read only
   else if (param->access == NULL || param->access() == ACCESS_CTRL_READONLY)
   {
      return OGP_PARAM_READONLY;
   }

   // verify that the specified source is permitted to edit this param
   else if (!isEditPermitted(oid, source))
   {
      return OGP_PARAM_LOCKED;
   }

   // do not allow change if card is locked
   else
   {
      setParamRelative(param, delta);
      reportParamChange(param, source);
      return OGP_OK;
   }
}

/**
 *  @brief convenience function to set the value of an int param
 *  @param oid - object ID for the parameter to change
 *  @param value - new value for this parameter
 *  @return - returns OGP_OK on success, or an error code
 */
uint8 setParamValueInt(ObjectID oid, int value)
{
   Param *param = getParamByOid(oid);

   // return error if not found
   if (param == NULL)
   {
      return OGP_PARAM_NOTFOUND;
   }
   
   // return error if not an int param
   if (getParamType(param) != INT_PARAM_TYPE)
   {
      return OGP_PARAM_BADVAL;
   }

   // set it
   else
   {
      char data[2];
      writeUint(value, data);
      return setParamValueAbs(oid, data, INT_PARAM_SIZE, PARAMSRC_REPORT);
   } 
}

/**
 *  display the specified parameter (debug only)
 */
void displayParam(Param *param)
{
   char buff[64];
   uint16 oid = param->oid;
   cprintf("%2d.%-2d %s is ", oid >> 8, oid & 0xff, getParamName(param, buff));
   cprintf("%s\n",   getParamString(param, buff));
}

/**
 *  display all of the params for debug
 */
void displayParams(void)
{
   int ix;
   for (ix = 0; ix < numParams; ix++)
   {
      displayParam(params[ix]);
   }
}

/**
 *  get the base address for the specified eeprom bank
 */
static uint16 getBankAddress(uint8 bank)
{
   bank = bank % EE_BANK_COUNT;
   return EE_BASE_ADDRESS + bank * EE_BANK_SIZE;
}

/**
 *  get the base address for the specified eeprom bank
 */
static uint16 getDataAddress(uint8 bank)
{
   return getBankAddress(bank) + EE_DATA_OFFSET;
}

/**
 *  read an integer from the eeprom, MSB first
 */
static uint16 eeReadUint(uint16 offset)
{
   return (eepromReadByte(offset) << 8) | eepromReadByte(offset + 1);
}

/**
 *  read the storage sequence for the specified bank
 */
static uint16 readBankSequence(uint8 bank)
{
   return eeReadUint(getBankAddress(bank) + EE_SEQ_OFFSET);
}

/**
 *  read the CRC for the specified bank
 */
static uint16 readBankCrc(uint8 bank)
{
   return eeReadUint(getBankAddress(bank) + EE_CRC_OFFSET);
}

/**
 *  read the number of bytes stored for the specified bank
 */
static uint16 readBankLength(uint8 bank)
{
   return eeReadUint(getBankAddress(bank) + EE_LEN_OFFSET);
}

/**
 *  compute the CRC for the specified bank
 *  return 0 if the bank length is invalid
 */
static uint16 computeBankCrc(uint8 bank)
{
   uint16 banklen = readBankLength(bank);
   uint16 crc = 0;

   if (banklen < EE_DATA_LENGTH)
   {
      uint16 dataAddress = getDataAddress(bank);
      uint16 bytesLeft = banklen;

      while (bytesLeft > 0)
      {
         uchar buffer[XBUFF_SIZE];      // buffer to read into
         uint16 byteCount = bytesLeft;  // how many bytes to read

         if (byteCount > XBUFF_SIZE)
            byteCount = XBUFF_SIZE;

         // read the data from eeprom and update crc
         eepromRead(dataAddress, buffer, byteCount);
         crc = getMessageCrc(buffer, byteCount, crc);

         // adjust counters
         bytesLeft -= byteCount;
         dataAddress += byteCount;
      }
   }
   return crc;
}

/**
 *  verify that the specified eeprom bank is valid
 *  which means its length is legal
 *  and its stored CRC matches its computed CRC
 */
static boolean verifyBank(uint8 bank)
{
   return (readBankLength(bank) < EE_DATA_LENGTH) &&
          (readBankCrc(bank) == computeBankCrc(bank));
}

/**
 *  find the latest valid eeprom bank
 *  returns the bank number or EE_INVALID_BANK if no valid bank is found
 */
static uint8 findLastValidBank(void)
{
   uint8  bank;                    // loop index
   uint8  last = EE_INVALID_BANK;  // last bank so far
   uint16 lastSeq = 0;             // sequence number of last bank

   for (bank = 0; bank < EE_BANK_COUNT; bank++)
   {
      if (verifyBank(bank))
      {
         uint16 bankSeq = readBankSequence(bank);
         if (last == EE_INVALID_BANK || ((int)(bankSeq - lastSeq) > 0))
         {
            last = bank;
            lastSeq = bankSeq;
         }
      }
   }
   return last;
}

/**
 *  note that a parameter has changed and should be saved
 */
static void recordTagChange(uint16 tag)
{
   if (tag != 0)
   {
      tagChanged = TRUE;
      ticksSinceChange = 0;
   }
}

/**
 *  write the info for the specified parameter to a buffer
 *  The record contains tag, length and value.
 *  Returns the number of bytes written.
 */
static uint8 createSaveRecord(Param *param, char* buffer)
{
   uint8 size = getParamSize(param);
   uint8 len;

   // record contains the tag, size and value
   writeUint(param->tag, &buffer[EE_TAG_OFFSET]);
   buffer[EE_SIZE_OFFSET] = size;
   len = writeParamValue(param, &buffer[EE_VALUE_OFFSET]);

   // pad with nulls if necessary
   for ( ; len < size; len++)
      buffer[EE_VALUE_OFFSET + len] = 0;

   // return the length including the header
   return (EE_VALUE_OFFSET + size);
}

/**
 *  compute the CRC based on current data values (not stored)
 */
static uint16 computeDataCrc(void)
{
   uint16 ix;        // loop index
   uint16 crc = 0;

   // for each storable field, update the crc
   for (ix = 0; ix < numParams; ix++)
   {
      Param *param = getParamByIndex(ix);
      if (param->tag != 0)
      {
         char buffer[MAX_SAVE_SIZE];
         uint8 len = createSaveRecord(param, buffer);
         if (len > 0)
            crc = getMessageCrc(buffer, len, crc);
      }
   }
   return crc;
}

/**
 *  return TRUE if data is different from what is stored in the bank
 */
static boolean hasDataChanged(uint16 bank)
{
   uint16 ix;
   uint16 dataAddress = getDataAddress(bank);

   // scan each field until we find a mismatch
   for (ix = 0; ix < numParams; ix++)
   {
      Param *param = getParamByIndex(ix);
      if (param->tag != 0)
      {
         char buffer[MAX_SAVE_SIZE];
         uint8 len = createSaveRecord(param, buffer);

         if (eepromCompare(dataAddress, buffer, len) != 0)
         {
            return TRUE;
         }
         else
         {
            dataAddress += len;
         }
      }
   }
   return FALSE;
}

/**
 *  save the specified param to eeprom
 */
static void saveParam(Param *param)
{
   if (param->tag != 0)
   {
      char* buffer = saveBuffer;
      uint8 len = createSaveRecord(param, buffer);
      uint16 addr = getDataAddress(saveBank) + saveOffset;

      saveCrc = getMessageCrc(buffer, len, saveCrc);
      if (eepromCompare(addr, buffer, len) != 0)
         startEepromWrite(addr, buffer, len);

      saveOffset += len;
   }
}

/**
 *  start saving params to eeprom
 */
static void startSaving(void)
{
   // if we really need to save, set up the indexes
   if (currBank == EE_INVALID_BANK || hasDataChanged(currBank))
   {
      savingNow  = TRUE;
      saveIndex  = 0;
      saveCrc    = 0;
      saveBank   = (currBank + 1) % EE_BANK_COUNT;
      saveOffset = 0;
   }

   // in any case, reset so we will register any other changes
   tagChanged = FALSE;
   ticksSinceChange = 0;
}

/**
 *  finish saving params to eeprom
 */
static void finishSaving(void)
{
   uint16 addr = getBankAddress(saveBank);
   char* buffer = saveBuffer;

   // save the sequence, length and crc to the bank header
   bankSeq ++;
   writeUint(bankSeq, &buffer[EE_SEQ_OFFSET]);
   writeUint(saveOffset, &buffer[EE_LEN_OFFSET]);
   writeUint(saveCrc, &buffer[EE_CRC_OFFSET]);
   startEepromWrite(addr, buffer, EE_HEADER_SIZE);

   savingNow = FALSE;
   currBank = saveBank;
   errlog(LOG_INFO, "saved %d bytes to eeprom bank %d (%u)\n", saveOffset, saveBank, bankSeq);
   reportParamValue(OID_EEBANK);
}

/**
 *  load parameters from eeprom
 */
static void loadFromBank(uint8 bank)
{
   char buffer[MAX_SAVE_SIZE];
   uint16 ix;
   uint16 base    = getDataAddress(bank);
   uint16 datalen = readBankLength(bank);
   uint16 offset  = 0;

   cprintf("loading from bank %d (%u): ", bank, bankSeq);

   while (offset < datalen)
   {
      uint16 tag = eeReadUint(base + offset + EE_TAG_OFFSET);
      Param *param = getParamByTag(tag);
      uint8  len = eepromReadByte(base + offset + EE_SIZE_OFFSET);
      eepromRead(base + offset + EE_VALUE_OFFSET, buffer, len);
      offset += EE_VALUE_OFFSET + len;

      if (param)
      {
         readParamValue(param, buffer, len);
         cprintf("%d.%d ", param->tag >> 8, param->tag & 0xff);
      }
   }
   cprintf("\n");
}

/**
 *  load parameters from eeprom
 */
static void loadParams(void)
{
   currBank = findLastValidBank();
   if (currBank != EE_INVALID_BANK)
   {
      bankSeq = readBankSequence(currBank);
      loadFromBank(currBank);
   }
   else
      bankSeq = -1;
}

/**
 *  task to save the configuration periodically when changed
 */
void eeSaveTask(void)
{
   static uint8 tick = 0;
   tick++;
   // if we are not currently saving, see if we should start saving
   if (!savingNow)
   {
//Ali-Rem      if (tagChanged)
//Ali-Rem      {
//Ali-Rem         if (ticksSinceChange == MAX_TICKS_FOR_SAVE)
            startSaving();
//Ali-Rem         else
//Ali-Rem            ticksSinceChange++;
//Ali-Rem      }
   }

   // if we are saving and eeprom is ready, store some parameters
   while (savingNow && isEepromReady())
   {
      if (saveIndex < numParams)
      {
         Param *param = getParamByIndex(saveIndex);
         saveParam(param);
         saveIndex++;
      }
      else
         finishSaving();
   }
}
