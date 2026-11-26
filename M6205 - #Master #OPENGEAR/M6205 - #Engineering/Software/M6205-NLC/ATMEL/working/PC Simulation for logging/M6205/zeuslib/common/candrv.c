// Filename: candrv.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Driver for CAN communications on the Atmel AT90CAN128.


#include <ioCAN128v.h>
#include <macros.h>
#ifndef BOOT_AVR
   #include <stdio.h>
#endif

#include "common/candrv.h"
#include "common/clock.h"
#include "common/crc16.h"
#include "common/gearos.h"
#include "common/ogp.h"

// this is the interrupt
#pragma interrupt_handler canISR:iv_CAN

/*** CONSTANT DEFINITIONS     ***/

// OGP-specific constants
// mask limiting CAN address to 6 bits
#define CANADDRMASK      OGP_ADDRESS_MASK
// Invalid CAN address for modules
#define CANADDR_NONE     OGP_ADDR_NONE
// maximum length of CAN message - same as OGP
#define CANMAXMSG        OGP_MTU

// CAN-specific constants
// maximum length of CAN frame
#define CANMAXLEN        8

// length of header for multiframe messages
#define CANMSGHDR        4

// flags for multiframe messages
#define CANMSG_FIRST   0x10
#define CANMSG_LAST    0x08

// number of MOBs
#define CANMOBS    15

#define CANPORT     PORTD   // CAN transceiver loopback ctrl
#define CANDIR      DDRD
#define CANLPBKPIN  BIT(PIND7)

// macros for controlling the CAN unit in general
#define CAN_CONTROLLER_ENABLE    { CANGCON |= BIT(ENA);  }
#define CAN_CONTROLLER_DISABLE   { CANGCON &= ~BIT(ENA); }
#define CAN_CONTROLLER_RESET     { CANGCON |= BIT(SWRES); }

// macros for enabling and disabling CAN interrupts
#define CAN_IT_ENABLE            { CANGIE |= (BIT(ENIT)); }
#define CAN_IT_DISABLE           { CANGIE &= (~(BIT(ENIT))); }

// Can Interrupt macros
#define CANTIM_IT_ENABLE         { CANGIE |= (BIT(ENOVRT)); }
#define CANTIM_IT_DISABLE        { CANGIE &= (~(BIT(ENOVRT))); }
#define CAN_RX_IT_ENABLE         { CANGIE |= (BIT(ENRX));  }
#define CAN_RX_IT_DISABLE        { CANGIE &= (~(BIT(ENRX))); }
#define CAN_TX_IT_ENABLE         { CANGIE |= (BIT(ENTX));  }
#define CAN_TX_IT_DISABLE        { CANGIE &= (~(BIT(ENTX))); }
#define CAN_ERCH_IT_ENABLE       { CANGIE |= (BIT(ENERMOB));  }
#define CAN_ERCH_IT_DISABLE      { CANGIE &= (~(BIT(ENERMOB))); }
#define CAN_ERG_IT_ENABLE        { CANGIE |= (BIT(ENERG));  }
#define CAN_ERG_IT_DISABLE       { CANGIE &= (~(BIT(ENERG))); }
#define CAN_BUF_IT_ENABLE        { CANGIE |= (BIT(ENBX)); }
#define CAN_BUF_IT_DISABLE       { CANGIE &= (~(BIT(ENBX))); }

// Can MOB interrupt macros
#define CAN_CHANNEL_IT_ENABLE(mob)  {(mob < 8)?(CANIE2 |=   (BIT(mob))) :(CANIE1 |=   (BIT((mob-8)))); }
#define CAN_CHANNEL_IT_DISABLE(mob) {(mob < 8)?(CANIE2 &= (~(BIT(mob)))):(CANIE1 &= (~(BIT((mob-8)))));}

// Mob selection macros
#define CAN_SET_CHANNEL(mob)     (CANPAGE = (mob << MOBNB))
#define CAN_GET_CHANNEL          (CANPAGE >> MOBNB)

// Macros to control the CAN timer
#define CAN_SET_TIME1(prescalar)     {CANBT1 = prescalar << BRP;}
#define CAN_SET_TIME2(propag,sjw)    {CANBT2 = (sjw<<SJW)|(propag << PRS);}
#define CAN_SET_TIME3(phs1,phs2,smp) {CANBT3 = (smp<<SMP)|(phs2 << PHS2)|(phs1 << PHS1);}

// macros for setting Mobs into Transmit or recieve mode
#define CH_DISA    0
#define CH_TxENA   1
#define CH_RxENA   2
#define CH_RxBENA  3
#define DISABLE_CHANNEL        ( CANCDMOB &= ~CONMOB_MSK)
#define ENABLE_CHANNEL_TX      { DISABLE_CHANNEL; CANCDMOB |= (CH_TxENA  << CONMOB); }
#define ENABLE_CHANNEL_RX      { DISABLE_CHANNEL; CANCDMOB |= (CH_RxENA  << CONMOB); }
#define ENABLE_CHANNEL_BUFFER  { DISABLE_CHANNEL; CANCDMOB |= (CH_RxBENA << CONMOB); }

// macros for reading mob status
#define MOB_STATUS(mob)        ((mob < 8)?CANEN2 & BIT(mob):CANEN1 & BIT(mob-8))
#define MOB_ERROR (BIT(AERR) | BIT(FERR) | BIT(CERR) | BIT(SERR) | BIT(BERR))

// constants for transmitter state
#define CANTX_BUSY       1      // transmitter is busy
#define CANTX_IDLE       0      // transmitter is idle

#define ACKERR_LIMIT    10      // max number of ack error before giving up

/*** TYPE DEFINITIONS     ***/

// structure holding the info for a CAN frame
typedef struct
{
   unsigned char id1;
   unsigned char id2;
   unsigned char id3;
   unsigned char id4;
   unsigned char len;
   unsigned char data[CANMAXLEN];
} CanFrame;

typedef struct
{
   unsigned char source;  // source address
   unsigned char dest;    // destination address
   unsigned char msg;     // message type
   unsigned char rxstart; // time that first frame was received
   unsigned int  datalen; // length of message body
   unsigned int  crc;     // crc for the message (from header)
   unsigned int  rxcount; // number of bytes received so far
   unsigned char data[CANMAXMSG]; // the reconstructed message
} CanRxMessage;

// structure holding the error counts
typedef struct
{
   unsigned int ackErr;    // acknowledgement errors
   unsigned int formErr;   // format errors
   unsigned int crcErr;    // crc errors
   unsigned int stuffErr;  // stuffing errors
   unsigned int bitErr;    // stuffing errors
   unsigned int genErr;    // general errors
   unsigned int ovrErr;    // overrun errors
   unsigned int rxDiscards;  // discarded incoming frames
   unsigned int txDiscards;  // discarded transmit frames
} CanErrors;

// the size of the receive buffer in frames
// this should large enough to receive the MTU (260 bytes = 33 frames)
// We could use simpler code if RBXLEN was a power of two (see TXBLEN),
// but there is insufficient RAM to increase this to 64
#define RXBLEN   36
#define RXWRAP   (2 * RXBLEN)
#define RXLAST   (RXWRAP - 1)

// receive buffer with read and write pointer
static CanFrame rxbuff[RXBLEN];
static unsigned char rxrp = 0;
static unsigned char rxwp = 0;

// macro to increment an rx counter, wrapping at RXWRAP
#define incRx(rxp) (rxp = (rxp < RXLAST ? rxp + 1 : 0))

// macro to get the rx buffer index from an rx counter
#define rxIndex(rxp) (rxp < RXBLEN ? rxp : rxp - RXBLEN)

// function to compute the number of frames in the rx buffer
uint8 rxAvail(void)
{
   int8 len = rxwp - rxrp;
   if (len < 0)
      len += RXWRAP;
   return len;
}

// the size of the transmit buffer in frames (power of two)
#define TXBLEN   64
#define TXBMSK   (TXBLEN - 1)

// transmit buffer with read and write pointer
static CanFrame txbuff[TXBLEN];
static unsigned char txrp = 0;
static unsigned char txwp = 0;

// place to store errors
static CanErrors canErrors;

// the addresses that we are listening on
#define RX_TABLE_SIZE 4
static unsigned char rxAddr[RX_TABLE_SIZE] =
{
   CANADDR_NONE,
   CANADDR_NONE,
   CANADDR_NONE,
   CANADDR_NONE
};

// mob assignments
#define FIRST_RX_MOB   0
#define FIRST_TX_MOB  10
#define MOB_COUNT     15

// which mob is used for transmit
static unsigned char txmob = FIRST_TX_MOB;
static unsigned char txState = CANTX_IDLE;

// used to indicate a receive buffer is unused
#define RXUNUSED  0xffff

// receive timeout (what units?)
#define RXTIMEOUT   128

// message buffers for reconstruction of fragmented messages
#ifdef FINC_AVR
#define RXMLEN    4
#else
#define RXMLEN    3
#endif
static CanRxMessage rxMessage[RXMLEN];

// callback function to handle received messages
static OgpHandler rxHandler = NULL;

// task id used to signal task in GearOS
static uint8 canTaskID = NO_TASKID;

/*** FUNCTION PROTOTYPES     ***/
void canResetMob(unsigned char mob);
static void startTx(unsigned char mob);
static OgpHandler getRxHandler(void);
unsigned char receiveFrame(CanFrame* frame);

/*****************************************************************************
 * NAME:
 *    canInit
 *
 * SYNOPSYS:
 *    void canInit(unsigned char addr)
 *
 * DESCRIPTION:
 *    Initializes CAN bus for communications
 *
 * PARAMETERS:
 *    addr - the local address for outgoing messages
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (21 Feb 2005)
 *       Created.
 *    Glenn Greig (08 Sept 2007)
 *        Changed CAN Bus initialization to use SMP 0.
 *        This was required to fix bus timing errors on newer Atmel micros.
 ****************************************************************************/
void canInit(unsigned char addr)
{
   unsigned char ix;          // loop variable

   // make sure the receive and transmit buffers are empty
   canClearErrors();

   // clear the receive message buffers
   for (ix = 0; ix < RXMLEN; ix++)
      rxMessage[ix].datalen = RXUNUSED;

   // initialize the CAN controller
   CANGIE = 0;
   CAN_CONTROLLER_RESET;

   // Set up the CAN bus timing for 1 Mbps
   CAN_SET_TIME1(0);          // prescaler
   CAN_SET_TIME2(2, 0);       // propagation, re-synch jump width
   CAN_SET_TIME3(1, 1, 0);    // phase 1, phase 2, sampling point

   // Make sure we are not in loopback mode
   CANDIR  |= CANLPBKPIN;     // micro to talk to CAN txcvr
   CANPORT &= CANLPBKPIN;     // CAN txcvr not in loopback

   // clear all mob registers and allow them to interrupt
   for (ix = 0; ix < MOB_COUNT; ix++)
   {
      canResetMob(ix);
      CAN_CHANNEL_IT_ENABLE(ix);
   }

   // listen for messages on the local address
   canAddRxAddress(addr);

   // finally set up all the interrupts
   CAN_TX_IT_ENABLE;          // enable tx interrupts
   CAN_RX_IT_ENABLE;          // enable rx interrupts
   CAN_ERG_IT_ENABLE          // enable general error interrupt
   CAN_ERCH_IT_ENABLE;        // enable mob-specific error interrupt
   CAN_CONTROLLER_ENABLE;     // enable the CAN controller
   CAN_IT_ENABLE;             // enable CAN interrupts
}

/*****************************************************************************
 * NAME:
 *    setCanTaskID
 *
 * SYNOPSYS:
 *    void setCanTaskID(uint8 taskid)
 *
 * DESCRIPTION:
 *    Sets the task id to be notified on receive
 *
 * PARAMETERS:
 *    taskid - the task to be notified when a CAN frame is received
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 July 2005)
 *       Created.
 ****************************************************************************/
void setCanTaskID(uint8 taskid)
{
   canTaskID = taskid;
}

/*****************************************************************************
 * NAME:
 *    enableRxMob
 *
 * SYNOPSYS:
 *    void enableRxMob(unsigned char mob, unsigned char addr)
 *
 * DESCRIPTION:
 *    Configures the address / mask registers for the specified MOB.
 *
 * PARAMETERS:
 *    mob - the mob index
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
static void enableRxMob(unsigned char mob, unsigned char addr)
{
   CAN_SET_CHANNEL(mob);
   DISABLE_CHANNEL;

   // accept only messages with the specified destination address
   CANIDT1   = 0;
   CANIDT2   = addr & CANADDRMASK;
   CANIDT3   = 0;
   CANIDT4   = 0;

   CANIDM1   = 0;
   CANIDM2   = CANADDRMASK;
   CANIDM3   = 0;
   CANIDM4   = 0;

   // use extended identifier
   CANCDMOB = BIT(IDE);

   // clear status reg
   CANSTMOB = 0;
   // enable rx on this mob
   ENABLE_CHANNEL_RX;
}

/*****************************************************************************
 * NAME:
 *    disableRxMob
 *
 * SYNOPSYS:
 *    void disableRxMob(unsigned char mob)
 *
 * DESCRIPTION:
 *    Disables the specified MOB from receiving.
 *
 * PARAMETERS:
 *    mob - the mob index
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
static void disableRxMob(unsigned char mob)
{
   char sreg = SREG;
   CLI();

   // disable the channel and clear the status register
   // must do this with interrupts disabled
   CAN_SET_CHANNEL(mob);
   DISABLE_CHANNEL;
   CANSTMOB = 0;

   SEI();
}

/*****************************************************************************
 * NAME:
 *    findRxAddress
 *
 * SYNOPSYS:
 *    char findRxAddress(unsigned char addr)
 *
 * DESCRIPTION:
 *    Finds the index of the specified address in the rx address table.
 *    Utility function for address add/remove functions.
 *
 * PARAMETERS:
 *    addr - the address to find
 *
 * OUTPUTS:
 *    Returns the index of the address, or RX_TABLE_SIZE if not found
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
char findRxAddress(unsigned char addr)
{
   char ix;
   for (ix = 0; ix < RX_TABLE_SIZE; ix++)
   {
      if (rxAddr[ix] == addr)
         return ix;
   }
   return RX_TABLE_SIZE;
}

/*****************************************************************************
 * NAME:
 *    canAddRxAddress
 *
 * SYNOPSYS:
 *    boolean canAddRxAddress(unsigned char addr)
 *
 * DESCRIPTION:
 *    Starts listening for messages on the specified address.
 *
 * PARAMETERS:
 *    addr - the address on which to receive
 *
 * OUTPUTS:
 *    Returns TRUE on success, FALSE if address cannot be added
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
boolean canAddRxAddress(unsigned char addr)
{
   char ix;  // loop variable

   // make sure the address is valid
   addr &= CANADDRMASK;

   // if this is an invalid address, return failure
   if (addr == CANADDR_NONE)
   {
      return FALSE;
   }

   // if we are already subscribed, return success
   ix = findRxAddress(addr);
   if (ix < RX_TABLE_SIZE)
   {
      return TRUE;
   }

   // find an unused receiver - if none, return failure
   ix = findRxAddress(CANADDR_NONE);
   if (ix == RX_TABLE_SIZE)
   {
      return FALSE;
   }

   // add the address to the table and configure the rx mobs
   rxAddr[ix] = addr;
   enableRxMob(FIRST_RX_MOB + 2 * ix,     addr);
   enableRxMob(FIRST_RX_MOB + 2 * ix + 1, addr);

   return TRUE;
}

/*****************************************************************************
 * NAME:
 *    canRemoveRxAddress
 *
 * SYNOPSYS:
 *    void canRemoveRxAddress(unsigned char addr)
 *
 * DESCRIPTION:
 *    Stops listening for messages on the specified address.
 *
 * PARAMETERS:
 *    addr - the address to close
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
void canRemoveRxAddress(unsigned char addr)
{
   char ix;  // loop variable

   // make sure the address is valid
   addr &= CANADDRMASK;

   // find the entry, and remove it
   ix = findRxAddress(addr);
   if (ix < RX_TABLE_SIZE)
   {
      rxAddr[ix] = CANADDR_NONE;
      disableRxMob(FIRST_RX_MOB + 2 * ix);
      disableRxMob(FIRST_RX_MOB + 2 * ix + 1);
   }
}

/*****************************************************************************
 * NAME:
 *    canClearErrors
 *
 * SYNOPSYS:
 *    void canClearErrors(void)
 *
 * DESCRIPTION:
 *    Resets all of the error counts to zero
 *
 * PARAMETERS:
 *    None
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (21 Feb 2005)
 *       Created.
 ****************************************************************************/
void canClearErrors(void)
{
   canErrors.ackErr   = 0;
   canErrors.formErr  = 0;
   canErrors.crcErr   = 0;
   canErrors.stuffErr = 0;
   canErrors.bitErr   = 0;
   canErrors.genErr   = 0;
   canErrors.ovrErr   = 0;
   canErrors.rxDiscards = 0;
   canErrors.txDiscards = 0;
}

/*****************************************************************************
 * NAME:
 *    void canErrorReport
 *
 * SYNOPSYS:
 *    void canErrorReport(unsigned char *message)
 *
 * DESCRIPTION:
 *    Builds an error report for the CAN bus
 *
 * PARAMETERS:
 *    message - where to write the message
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (11 Mar 2005)
 *       Created.
 ****************************************************************************/
#ifndef BOOT_AVR
void canErrorReport(unsigned char *message)
{
   csprintf(message, "a:%u f:%u c:%u s:%u b:%u g:%u r:%u rxd:%u txd:%u\n",
                     canErrors.ackErr,
                     canErrors.formErr,
                     canErrors.crcErr,
                     canErrors.stuffErr,
                     canErrors.bitErr,
                     canErrors.genErr,
                     canErrors.ovrErr,
                     canErrors.rxDiscards,
                     canErrors.txDiscards);
}
#endif

/*****************************************************************************
 * NAME:
 *    canClearBuffers
 *
 * SYNOPSYS:
 *    void canClearBuffers(void)
 *
 * DESCRIPTION:
 *    Clears the rx and tx buffers
 *
 * PARAMETERS:
 *    None
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (21 Feb 2005)
 *       Created.
 ****************************************************************************/
#ifndef BOOT_AVR
void canClearBuffers(void)
{
   // reset read and write pointers (synchronized)
   unsigned char sreg = SREG;
   CLI();
   rxrp = 0;
   rxwp = 0;
   txrp = 0;
   txwp = 0;
   SREG = sreg;
}
#endif

/*****************************************************************************
 * NAME:
 *    canResetMob
 *
 * SYNOPSYS:
 *    void canResetMob(unsigned char mob)
 *
 * DESCRIPTION:
 *    Clears the selected MOB
 *
 * PARAMETERS:
 *    mob - the mob index
 *
 * OUTPUTS:
 *    None
 *
 * EXTERNAL VARIABLES MODIFIED:
 *    Changes the value of CANPAGE.
 *
 * REVISION HISTORY:
 *    Glenn Greig (21 Feb 2005)
 *       Created.
 ****************************************************************************/
void canResetMob(unsigned char mob)
{
   CAN_SET_CHANNEL(mob);

   CANCDMOB  = 0;  // clear control and DLC reg
   CANSTMOB  = 0;  // clear status reg
   CANIDT1   = 0;  // clear ID tag regs
   CANIDT2   = 0;
   CANIDT3   = 0;
   CANIDT4   = 0;
   CANIDM1   = 0;  // clear ID mask for tag regs
   CANIDM2   = 0;
   CANIDM3   = 0;
   CANIDM4   = 0;
}

/*****************************************************************************
 * NAME:
 *    canISR
 *
 * SYNOPSYS:
 *    void canISR(void)
 *
 * DESCRIPTION:
 *    CAN Interrupt handler.
 *
 * PARAMETERS:
 *    None.
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (21 Feb 2005)
 *       Created.
 ****************************************************************************/
void canISR(void)
{
   // keep count of ack errors since last successful tx
   static unsigned char ackErrSinceTx = 0;
   unsigned char cangit;   // local copy of CAN general interrupt register
   unsigned char hpmob;    // which mob interrupted
   unsigned char canpage;  // place to save canpage
   unsigned char canstmob; // the mob status register (reason for interrupt)

   // handle general errors
   cangit = CANGIT & ~BIT(CANIT);
   if (cangit)
   {
      // increment the error count and clear the interrupt
      canErrors.genErr++;

      CANGIT |= cangit;
      return;
   }

   // see what channel to process (highest priority mob)
   hpmob = CANHPMOB >> HPMOB;

   // if no mob has interrupted, return
   if (hpmob >= CANMOBS)
      return;

   // allow other interrupts (but not CAN)
   CAN_IT_DISABLE;
   SEI();

   // save current can page in case it is in use by mainline
   canpage = CANPAGE;

   // set the page to the mob that interrupted
   CAN_SET_CHANNEL(hpmob);

   // reason for the interrupt is in CANSTMOB
   canstmob = CANSTMOB;
   CANSTMOB = 0;

   // receive interrupt
   if (canstmob & BIT(RXOK))
   {
      // if there is room in the rx buffer, store the frame
      if (rxAvail() < RXBLEN)
      {
         CanFrame *frame = &rxbuff[rxIndex(rxwp)];
         unsigned char ix, len;
         frame->id1 = CANIDT1;
         frame->id2 = CANIDT2;
         frame->id3 = CANIDT3;
         frame->id4 = CANIDT4;
         frame->len = CANCDMOB & DLC_MSK;
         len = frame->len;
         for (ix = 0; ix < len; ix++)
            frame->data[ix] = CANMSG;

         // increment the write pointer
         incRx(rxwp);
      }

      // otherwise discard it and call it an overrun error
      else
      {
         canErrors.ovrErr++;
      }
      // reenable this receiver
      ENABLE_CHANNEL_RX;

      // signal the OS that there is something in the buffer
      osSignal(canTaskID);
   }

   // transmit interrupt
   if (canstmob & BIT(TXOK))
   {
      ackErrSinceTx = 0;

      if (txwp != txrp)
         startTx(hpmob);
      else
         txState = CANTX_IDLE;
   }

   // if it is an error, just increment the error count
   if (canstmob & MOB_ERROR)
   {
      if (canstmob & BIT(AERR))
      {
         canErrors.ackErr++;
         // if nobody is listening, flush the tx queue and turn off
         // the transmit mob to eliminate the error interrupts
         if (++ackErrSinceTx > ACKERR_LIMIT)
         {
            DISABLE_CHANNEL;
            ackErrSinceTx = 0;
            txrp = txwp;
            txState = CANTX_IDLE;
         }
      }

      if (canstmob & BIT(FERR))
         canErrors.formErr++;

      if (canstmob & BIT(CERR))
         canErrors.crcErr++;

      if (canstmob & BIT(SERR))
         canErrors.stuffErr++;

      if (canstmob & BIT(BERR))
         canErrors.bitErr++;
   }

   // restore CANPAGE
   CANPAGE = canpage;

   // re-enable CAN interrupts but CLI first to ensure no nesting
   CLI();
   CAN_IT_ENABLE;
}

/*****************************************************************************
 * NAME:
 *    canTxSpace
 *
 * SYNOPSYS:
 *    unsigned int canTxSpace(void)
 *
 * DESCRIPTION:
 *    Returns the amount of space currently available on the CAN tx buffer.
 *
 * PARAMETERS:
 *    None.
 *
 * OUTPUTS:
 *    Returns the number of bytes available.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
unsigned int canTxSpace(void)
{
   unsigned char avail = TXBLEN - (txwp - txrp);
   int size = avail * CANMAXLEN;
   // correct for overhead on multiframe messages
   if (size > CANMAXLEN)
      size -= 4;
   return size;
}

/*****************************************************************************
 * NAME:
 *    canSetRxHandler
 *
 * SYNOPSYS:
 *    void canSetRxHandler(OgpHandler handler)
 *
 * DESCRIPTION:
 *    Installs the specified function as a callback handler for
 *    incoming CAN messages.
 *
 * PARAMETERS:
 *    handler - function to be called when a message is received
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
void canSetRxHandler(OgpHandler handler)
{
   rxHandler = handler;
}

/*****************************************************************************
 * NAME:
 *    getRxHandler
 *
 * SYNOPSYS:
 *    OgpHandler getRxHandler(void)
 *
 * DESCRIPTION:
 *    Gets the receive handler for incoming messages.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    function pointer for the receive handler
 *
 * REVISION HISTORY:
 *    Glenn Greig (07 May 2005)
 *       Created.
 ****************************************************************************/
static OgpHandler getRxHandler(void)
{
   return rxHandler;
}

/*****************************************************************************
 * NAME:
 *    startTx
 *
 * SYNOPSYS:
 *    void startTx(unsigned char mob)
 *
 * DESCRIPTION:
 *    Primes the CAN transmitter, by loading the first message into the
 *    transmit mob and setting it to transmit.
 *
 * PARAMETERS:
 *    mob - the mob to load
 *
 * OUTPUTS:
 *    None.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
static void startTx(unsigned char mob)
{
   // if there is something to send, put it in the tx mob
   if (txwp != txrp)
   {
      CanFrame *frame = &txbuff[txrp & TXBMSK];
      unsigned char ix, len;
      unsigned char saveSREG;

      CAN_SET_CHANNEL(mob);

      // copy the identifier
      CANIDT1 = frame->id1;
      CANIDT2 = frame->id2;
      CANIDT3 = frame->id3;
      CANIDT4 = frame->id4;

      // copy the data
      len = frame->len;
      for (ix = 0; ix < len; ix++)
         CANMSG = frame->data[ix];

      // set length plus use extended identifier
      CANCDMOB = BIT(IDE) | (frame->len & DLC_MSK);

      // ** start critical section **
      saveSREG = SREG;
      CLI();

      // set it to transmit
      ENABLE_CHANNEL_TX;

      // increment the read pointer
      txrp++;

      // indicate that we are busy
      txState = CANTX_BUSY;

      // ** end of critical section **
      SREG = saveSREG;
   }
}

/*****************************************************************************
 * NAME:
 *    queueTx
 *
 * SYNOPSYS:
 *    void queueTx(unsigned char id1, unsigned char id2,
 *                 unsigned char id3, unsigned char id4,
 *                 unsigned char len, unsigned char *data)
 *
 * DESCRIPTION:
 *    Queues a CAN frame for transmission.
 *    This is just a helper function for canSend.
 *    It should not be called directly.
 *
 * PARAMETERS:
 *    id1..id4 - identifier bytes
 *    len  - message length in bytes
 *    data - the message body
 *
 * OUTPUTS:
 *    None.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
void queueTx(unsigned char id1, unsigned char id2,
             unsigned char id3, unsigned char id4,
             unsigned char len, unsigned char *data)
{
   // do nothing if queue is full (should not be, caller did space check)
   if (txwp - txrp < TXBLEN)
   {
      CanFrame* frame;    // frame we are writing to
      unsigned char ix;   // loop index

      frame = &txbuff[txwp & TXBMSK];
      frame->id1 = id1;
      frame->id2 = id2;
      frame->id3 = id3;
      frame->id4 = id4;
      frame->len = len;

      for (ix = 0; ix < len; ix++)
         frame->data[ix] = data[ix];

      // increment the write pointer
      txwp++;
   }

   // prime the transmitter
   if (txState == CANTX_IDLE)
      startTx(txmob);
}

/*****************************************************************************
 * NAME:
 *    canSend
 *
 * SYNOPSYS:
 *    void canSend(unsigned char source, unsigned char dest,
 *                 unsigned char msg, unsigned int len,
 *                 unsigned char *data)
 *
 * DESCRIPTION:
 *    Sends the specified message to the destination address.
 *    Really it just queues it up to be sent.
 *    If the message cannot be sent, it is discarded.
 *
 * PARAMETERS:
 *    source - destination address for the message
 *    dest   - destination address for the message
 *    msg    - message type
 *    len    - message length in bytes
 *    data   - the message body
 *
 * OUTPUTS:
 *    void
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 *    Glenn Greig (25 Jan 2008)
 *       Added source address to permit packet forwarding.
 ****************************************************************************/
void canSend(unsigned char source, unsigned char dest,
             unsigned char msg, unsigned int len,
             unsigned char *data)
{
   unsigned char id1;             // id bytes for this message
   unsigned char id2;
   unsigned char id3;
   unsigned char id4;
   unsigned char ix;              // loop index
   int crc;                       // message crc
   unsigned char buff[CANMAXLEN]; // buffer for first message
   int bytesLeft;                 // how many bytes left to send

   // discard if message too long or buffer is too full
   if (len > CANMAXMSG || len > canTxSpace())
   {
      canErrors.txDiscards++;
      return;
   }

   // initialize the id bytes
   id1 = (source & CANADDRMASK) >> 2;
   id2 = (source << 6) | (dest & CANADDRMASK);
   id3 = msg;
   id4 = 0;

   // if it is a short message, just send it
   if (len <= CANMAXLEN)
   {
      // short message is both first and last frame
      id4 = CANMSG_FIRST | CANMSG_LAST;
      queueTx(id1, id2, id3, id4, len, data);
   }

   else
   {
      // calculate length and crc for multiframe message
      crc = getMessageCrc(data, len, 0);
      id4 = CANMSG_FIRST;

      // fill the buffer and send the first message
      buff[0] = len >> 8;
      buff[1] = len & 0xff;
      buff[2] = crc >> 8;
      buff[3] = crc & 0xff;
      for (ix = CANMSGHDR; ix < CANMAXLEN; ix++)
         buff[ix] = data[ix - CANMSGHDR];

      queueTx(id1, id2, id3, id4, CANMAXLEN, buff);

      bytesLeft = len - (CANMAXLEN - CANMSGHDR);
      id4 = 0;

      // now just send the rest of the bytes
      while (bytesLeft > 0)
      {
         unsigned int dlen = CANMAXLEN;
         if (bytesLeft <= dlen)
         {
            dlen = bytesLeft;
            id4 = CANMSG_LAST;
         }

         queueTx(id1, id2, id3, id4, dlen, &data[len - bytesLeft]);
         bytesLeft -= dlen;
      }
   }
}

/*****************************************************************************
 * NAME:
 *    clearRxMessage
 *
 * SYNOPSYS:
 *    void clearRxMessage(CanRxMessage *rxmsg)
 *
 * DESCRIPTION:
 *    Marks the given message as unused, so it can be used for a new stream.
 *
 * PARAMETERS:
 *    rxmsg - the message buffer to be marked as unused
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
void clearRxMessage(CanRxMessage *rxmsg)
{
   if (rxmsg)
      rxmsg->datalen = RXUNUSED;
}

/*****************************************************************************
 * NAME:
 *    getEmptyRxMessage
 *
 * SYNOPSYS:
 *    CanRxMessage *getEmptyRxMessage(void)
 *
 * DESCRIPTION:
 *    Finds the first unused message buffer for use by a new stream.
 *
 * PARAMETERS:
 *    None
 *
 * OUTPUTS:
 *    Returns a pointer to the buffer found, or NULL if none found.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
CanRxMessage *getEmptyRxMessage(void)
{
   unsigned char ix;
   for (ix = 0; ix < RXMLEN; ix++)
   {
      CanRxMessage *rxmsg = &rxMessage[ix];
      if (rxmsg->datalen == RXUNUSED)
         return rxmsg;
   }
   return NULL;
}

/*****************************************************************************
 * NAME:
 *    getRxMessageOf
 *
 * SYNOPSYS:
 *    CanRxMessage *getRxMessageOf(unsigned char source, unsigned char dest,
 *                                 unsigned char msg)
 *
 * DESCRIPTION:
 *    Finds the message buffer for the specified stream.
 *
 * PARAMETERS:
 *    source - source address for this stream
 *    dest - destination address for this stream
 *    msg - message type for this stream
 *
 * OUTPUTS:
 *    Returns a pointer to the buffer found, or NULL if none found.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
CanRxMessage *getRxMessageOf(unsigned char source, unsigned char dest,
                             unsigned char msg)
{
   unsigned char ix;
   for (ix = 0; ix < RXMLEN; ix++)
   {
      CanRxMessage *rxmsg = &rxMessage[ix];
      if (source == rxmsg->source && dest == rxmsg->dest && msg == rxmsg->msg)
      {
         return rxmsg;
      }
   }
   return NULL;
}

/*****************************************************************************
 * NAME:
 *    getRxMessageForAddr
 *
 * SYNOPSYS:
 *    CanRxMessage *getRxMessageForAddr(unsigned char addr)
 *
 * DESCRIPTION:
 *    Finds the first message buffer having the specified destination address.
 *    This is typically used to find a buffer receiving a broadcast buffer,
 *    so it can be pre-empted by a stream directed to the local address.
 *
 * PARAMETERS:
 *    addr - destination address to be matched
 *
 * OUTPUTS:
 *    Returns a pointer to the buffer found, or NULL if none found.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
CanRxMessage *getRxMessageForAddr(unsigned char addr)
{
   unsigned char ix;
   for (ix = 0; ix < RXMLEN; ix++)
   {
      CanRxMessage *rxmsg = &rxMessage[ix];
      if (rxmsg->dest == addr)
         return rxmsg;
   }
   return NULL;
}

/*****************************************************************************
 * NAME:
 *    clearOldRxMessages
 *
 * SYNOPSYS:
 *    void clearOldRxMessages(unsigned char now)
 *
 * DESCRIPTION:
 *    Finds all message buffers that have timed out and marks them as unused.
 *
 * PARAMETERS:
 *    now - the current value of the timer tick (in seconds?)
 *
 * OUTPUTS:
 *    None.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
void clearOldRxMessages(unsigned char now)
{
   unsigned char ix;
   for (ix = 0; ix < RXMLEN; ix++)
   {
      CanRxMessage *rxmsg = &rxMessage[ix];
      if (now - rxmsg->rxstart > RXTIMEOUT)
         clearRxMessage(rxmsg);
   }
}

/*****************************************************************************
 * NAME:
 *    receiveFrame
 *
 * SYNOPSYS:
 *    unsigned char receiveFrame(CanFrame* frame)
 *
 * DESCRIPTION:
 *    Processes one CAN frame from the receive buffer.
 *    This reassembles the frames into messages, then passes each message
 *    up to the appropriate handler based on the destination address.
 *
 *    The basic rule is that we can only receive one message at a time on
 *    any given stream.  A stream is identified by:
 *        1. the source address
 *        2. the destination address
 *        3. the message type
 *    The first and last frame on a stream are marked by flags in id4.
 *
 *    To ensure that we can listen to several messages at once, we use
 *    an array of message buffers.  For each frame, we find the appropriate
 *    message buffer and append the frame to the buffer.  When we receive
 *    the first frame of a message, we initialize a new message buffer for
 *    that stream.  When we receive the last frame of a message, we verify
 *    the message reassembly using the embedded CRC.  If the message can be
 *    verified, we pass it up to the message handler.  Otherwise, we toss it.
 *
 * PARAMETERS:
 *    frame - the frame to be processed
 *
 * OUTPUTS:
 *    Returns 1 if a message is processed, 0 otherwise.
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
unsigned char receiveFrame(CanFrame* frame)
{
   CanRxMessage* rxmsg;  // the message buffer to fill
   unsigned char ix;     // loop counter

   unsigned char source = ((frame->id1 << 2) | (frame->id2 >> 6))
                        & CANADDRMASK;
   unsigned char dest   = frame->id2 & CANADDRMASK;
   unsigned char msg    = frame->id3;
   unsigned char first  = frame->id4 & CANMSG_FIRST;
   unsigned char last   = frame->id4 & CANMSG_LAST;
   unsigned char len    = frame->len;
   unsigned char now    = getTickCount();

   // if this is a single-frame message, pass it on to handler
   if (first && last)
   {
      OgpHandler handler = getRxHandler();
      if (handler != NULL)
         handler(source, dest, msg, frame->len, frame->data);
      return 1;
   }

   // find the receive buffer for this stream
   rxmsg = getRxMessageOf(source, dest, msg);

   // for a new message, get an empty buffer
   if (first && rxmsg == NULL)
   {
      clearOldRxMessages(now);
      rxmsg = getEmptyRxMessage();

      // give targetted message priority over broadcast
      if (rxmsg == NULL && dest == getOgpLocalAddr())
      {
         unsigned char bcast = OGP_ADDR_BCAST;
         rxmsg = getRxMessageForAddr(bcast);
      }
   }

   // if we cannot find a receive buffer, we have to discard
   if (rxmsg == NULL)
   {
      canErrors.rxDiscards++;
      return 0;
   }

   // for the first frame, fill in the message info
   if (first)
   {
      rxmsg->source  = source;
      rxmsg->dest    = dest;
      rxmsg->msg     = msg;
      rxmsg->rxstart = now;
      rxmsg->datalen = frame->data[0] << 8 | frame->data[1];
      rxmsg->crc     = frame->data[2] << 8 | frame->data[3];

      // if first frame is not full length or message is too long, discard
      if (len != CANMAXLEN || rxmsg->datalen > CANMAXMSG)
      {
         clearRxMessage(rxmsg);
         canErrors.rxDiscards++;
         return 0;
      }

      // copy the data
      for (ix = CANMSGHDR; ix < CANMAXLEN; ix++)
         rxmsg->data[ix - CANMSGHDR] = frame->data[ix];

      rxmsg->rxcount = CANMAXLEN - CANMSGHDR;
   }

   // otherwise just copy the data and increment rxcount
   else
   {
      if (rxmsg->rxcount + len <= CANMAXMSG)
      {
         for (ix = 0; ix < len; ix++)
            rxmsg->data[rxmsg->rxcount + ix] = frame->data[ix];
      }
      rxmsg->rxcount += len;
   }

   // on the last frame, check the crc and process the message
   if (last)
   {
      unsigned int crc = getMessageCrc(rxmsg->data, rxmsg->datalen, 0);
      if (rxmsg->rxcount == rxmsg->datalen && rxmsg->crc == crc)
      {
         OgpHandler handler = getRxHandler();
         if (handler != NULL)
            handler(source, dest, msg, rxmsg->datalen, rxmsg->data);
         clearRxMessage(rxmsg);
         return 1;
      }
   }

   return 0;
}

/*****************************************************************************
 * NAME:
 *    canReceive
 *
 * SYNOPSYS:
 *    void canReceive(void)
 *
 * DESCRIPTION:
 *    Processes CAN frames queued in the receive buffer.
 *    This just processes until we run out of data, or until a full
 *    message is received and processed.
 *
 *    See receiveFrame() for an explanation of how frames are reassembled
 *    into messages.
 *
 * PARAMETERS:
 *    None
 *
 * OUTPUTS:
 *    None
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2005)
 *       Created.
 ****************************************************************************/
void canReceive(void)
{
   unsigned char ix;        // loop counter
   unsigned char done = 0;  // counts how many full messages processed

   for (ix = 0; ix < RXBLEN && (rxwp != rxrp) && !done; ix++)
   {
      done = receiveFrame(&rxbuff[rxIndex(rxrp)]);
      incRx(rxrp);
   }

   // signal the OS if not empty
   if (rxwp != rxrp)
      osSignal(canTaskID);
}

