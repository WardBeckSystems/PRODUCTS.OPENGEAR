// Filename: parman.h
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


#ifndef __PARMAN_H
#define __PARMAN_H

#include "params/param.h"

// who is reporting a parameter change
#define PARAMSRC_REPORT   1  // report (e.g. for status)
#define PARAMSRC_LOCAL    2  // changed by local UI
#define PARAMSRC_REMOTE   3  // changed remotely via OGP

// choices for edit permission
#define EDIT_UNLOCKED     0  // remote & local parameter editing enabled
#define EDIT_LOCKED       1  // remote & local editing locked by software control
#define EDIT_REMOTE_LOCK  2  // remote editing locked by software control
#define EDIT_LOCAL_ONLY   3  // remote editing disabled by jumper
#define EDIT_MAX          4  // number of choices

#define EE_TICK_INTERVAL 100 // how often to run the EE task

// command handlers must follow this prototype
typedef void (*ParamListener)(Param* param, uint8 source);

// prototype for application-specific function to check edit permission
typedef boolean (*PermissionChecker)(ObjectID oid, uint8 source);

/** initialize the parameter manager by providing an array of Params */
void initParamManager(Param * const *parray, int count);

/** debug function to set the Param table on the fly without initializing */
void swapParams(Param * const *parray, int count);

/** return TRUE if there is still data to be saved */
boolean isSavePending(void);

/** install an application-specific function to check edit permission */
void setPermissionChecker(PermissionChecker pc);

/** return TRUE if the given param is currently editable */
boolean isParamEditable(Param* param);

/** return the EE bank sequence number (for debug param) */
int getEEbank(void);

/** set the edit permission for the card configuration */
void setEditPermission(int val);

/** return the edit permission for the card */
int getEditPermission(void);

/** set all params to their default value */
void defaultParams(void);

/** set the specified param to its default value and report the change */
void defaultParamValue(ObjectID oid);

/** return the number of params in the database */
int getNumParams(void);

/**
 *  return a pointer to the set of managed parameters
 *  This function severely breaks encapsulation.  Remove if possible.
 */
Param * const *getParams(void);

/** return a pointer to the param with the specified index */
Param* getParamByIndex(uint16 ix);

/** return a pointer to the param with the specified oid */
Param* getParamByOid(ObjectID oid);

/** return a pointer to the param with the specified storage tag */
Param* getParamByTag(uint16 tag);

/** add a listener function to be notified when a parameter changes */
void addParamListener(ParamListener listen);

/** set a handler function to send a parameter to via OGP Broadcast address */
void setParamBroadcastHandler (ParamListener handler);

/** set the value of the specified parameter */
uint8 setParamValueAbs(ObjectID oid, char* buffer, uint8 len, uint8 source);

/** change the value by the specified delta from its current value */
uint8 setParamValueRel(ObjectID oid, int delta, uint8 source);

/** convenience function to set the value of an int param */
uint8 setParamValueInt(ObjectID oid, int value);

/** set the value of the specified array parameter element */
uint8 setParamElement(ObjectID oid, uint8 index, char* data,
                      uint8 dlen, uint8 source);

/** notify listeners that a param value may have changed */
void reportParamChange(Param* param, uint8 source);

/** report the parameter value to listeners */
void reportParamValue(ObjectID oid);

/** report the parameter value in Broadcast address */
void reportParamValueToBroadcast(ObjectID oid);

/** display the specified parameter (debug only) */
void displayParam(Param *param);

/** display all of the params for debug */
void displayParams(void);

/** task to save the configuration periodically when changed */
void eeSaveTask(void);

#endif

