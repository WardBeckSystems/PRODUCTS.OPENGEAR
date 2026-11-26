	.module candrv.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.area vector(rom, abs)
	.org 72
	jmp _canISR
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
_rxrp:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s rxrp _rxrp c
_rxwp:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s rxwp _rxwp c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbfunc e rxAvail _rxAvail fc
;            len -> R16
	.even
_rxAvail::
	.dbline -1
	.dbline 204
; // Filename: candrv.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
; //                                                                          
; // Description:
; //      Driver for CAN communications on the Atmel AT90CAN128.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #ifndef BOOT_AVR
;    #include <stdio.h>
; #endif
; 
; #include "common/candrv.h"
; #include "common/clock.h"
; #include "common/crc16.h"
; #include "common/gearos.h"
; #include "common/ogp.h"
; 
; // this is the interrupt
; #pragma interrupt_handler canISR:iv_CAN
; 
; /*** CONSTANT DEFINITIONS     ***/
; 
; // OGP-specific constants
; // mask limiting CAN address to 6 bits
; #define CANADDRMASK      OGP_ADDRESS_MASK
; // Invalid CAN address for modules
; #define CANADDR_NONE     OGP_ADDR_NONE
; // maximum length of CAN message - same as OGP
; #define CANMAXMSG        OGP_MTU
; 
; // CAN-specific constants
; // maximum length of CAN frame
; #define CANMAXLEN        8
; 
; // length of header for multiframe messages
; #define CANMSGHDR        4
; 
; // flags for multiframe messages
; #define CANMSG_FIRST   0x10
; #define CANMSG_LAST    0x08
; 
; // number of MOBs
; #define CANMOBS    15
; 
; #define CANPORT     PORTD   // CAN transceiver loopback ctrl
; #define CANDIR      DDRD
; #define CANLPBKPIN  BIT(PIND7)
; 
; // macros for controlling the CAN unit in general
; #define CAN_CONTROLLER_ENABLE    { CANGCON |= BIT(ENA);  }
; #define CAN_CONTROLLER_DISABLE   { CANGCON &= ~BIT(ENA); }
; #define CAN_CONTROLLER_RESET     { CANGCON |= BIT(SWRES); }
; 
; // macros for enabling and disabling CAN interrupts
; #define CAN_IT_ENABLE            { CANGIE |= (BIT(ENIT)); }
; #define CAN_IT_DISABLE           { CANGIE &= (~(BIT(ENIT))); }
; 
; // Can Interrupt macros
; #define CANTIM_IT_ENABLE         { CANGIE |= (BIT(ENOVRT)); }
; #define CANTIM_IT_DISABLE        { CANGIE &= (~(BIT(ENOVRT))); }
; #define CAN_RX_IT_ENABLE         { CANGIE |= (BIT(ENRX));  }
; #define CAN_RX_IT_DISABLE        { CANGIE &= (~(BIT(ENRX))); }
; #define CAN_TX_IT_ENABLE         { CANGIE |= (BIT(ENTX));  }
; #define CAN_TX_IT_DISABLE        { CANGIE &= (~(BIT(ENTX))); }
; #define CAN_ERCH_IT_ENABLE       { CANGIE |= (BIT(ENERMOB));  }
; #define CAN_ERCH_IT_DISABLE      { CANGIE &= (~(BIT(ENERMOB))); }
; #define CAN_ERG_IT_ENABLE        { CANGIE |= (BIT(ENERG));  }
; #define CAN_ERG_IT_DISABLE       { CANGIE &= (~(BIT(ENERG))); }
; #define CAN_BUF_IT_ENABLE        { CANGIE |= (BIT(ENBX)); }
; #define CAN_BUF_IT_DISABLE       { CANGIE &= (~(BIT(ENBX))); }
; 
; // Can MOB interrupt macros
; #define CAN_CHANNEL_IT_ENABLE(mob)  {(mob < 8)?(CANIE2 |=   (BIT(mob))) :(CANIE1 |=   (BIT((mob-8)))); }
; #define CAN_CHANNEL_IT_DISABLE(mob) {(mob < 8)?(CANIE2 &= (~(BIT(mob)))):(CANIE1 &= (~(BIT((mob-8)))));}
; 
; // Mob selection macros
; #define CAN_SET_CHANNEL(mob)     (CANPAGE = (mob << MOBNB))
; #define CAN_GET_CHANNEL          (CANPAGE >> MOBNB)
; 
; // Macros to control the CAN timer
; #define CAN_SET_TIME1(prescalar)     {CANBT1 = prescalar << BRP;}
; #define CAN_SET_TIME2(propag,sjw)    {CANBT2 = (sjw<<SJW)|(propag << PRS);}
; #define CAN_SET_TIME3(phs1,phs2,smp) {CANBT3 = (smp<<SMP)|(phs2 << PHS2)|(phs1 << PHS1);}
; 
; // macros for setting Mobs into Transmit or recieve mode
; #define CH_DISA    0
; #define CH_TxENA   1
; #define CH_RxENA   2
; #define CH_RxBENA  3
; #define DISABLE_CHANNEL        ( CANCDMOB &= ~CONMOB_MSK)
; #define ENABLE_CHANNEL_TX      { DISABLE_CHANNEL; CANCDMOB |= (CH_TxENA  << CONMOB); }
; #define ENABLE_CHANNEL_RX      { DISABLE_CHANNEL; CANCDMOB |= (CH_RxENA  << CONMOB); }
; #define ENABLE_CHANNEL_BUFFER  { DISABLE_CHANNEL; CANCDMOB |= (CH_RxBENA << CONMOB); }
; 
; // macros for reading mob status
; #define MOB_STATUS(mob)        ((mob < 8)?CANEN2 & BIT(mob):CANEN1 & BIT(mob-8))
; #define MOB_ERROR (BIT(AERR) | BIT(FERR) | BIT(CERR) | BIT(SERR) | BIT(BERR))
; 
; // constants for transmitter state
; #define CANTX_BUSY       1      // transmitter is busy
; #define CANTX_IDLE       0      // transmitter is idle
; 
; #define ACKERR_LIMIT    10      // max number of ack error before giving up
; 
; /*** TYPE DEFINITIONS     ***/
; 
; // structure holding the info for a CAN frame
; typedef struct
; {
;    unsigned char id1;
;    unsigned char id2;
;    unsigned char id3;
;    unsigned char id4;
;    unsigned char len;
;    unsigned char data[CANMAXLEN];
; } CanFrame;
; 
; typedef struct
; {
;    unsigned char source;  // source address
;    unsigned char dest;    // destination address
;    unsigned char msg;     // message type
;    unsigned char rxstart; // time that first frame was received
;    unsigned int  datalen; // length of message body
;    unsigned int  crc;     // crc for the message (from header)
;    unsigned int  rxcount; // number of bytes received so far
;    unsigned char data[CANMAXMSG]; // the reconstructed message
; } CanRxMessage;
; 
; // structure holding the error counts
; typedef struct
; {
;    unsigned int ackErr;    // acknowledgement errors
;    unsigned int formErr;   // format errors
;    unsigned int crcErr;    // crc errors
;    unsigned int stuffErr;  // stuffing errors
;    unsigned int bitErr;    // stuffing errors
;    unsigned int genErr;    // general errors
;    unsigned int ovrErr;    // overrun errors
;    unsigned int rxDiscards;  // discarded incoming frames
;    unsigned int txDiscards;  // discarded transmit frames
; } CanErrors;
; 
; // the size of the receive buffer in frames
; // this should large enough to receive the MTU (260 bytes = 33 frames)
; // We could use simpler code if RBXLEN was a power of two (see TXBLEN),
; // but there is insufficient RAM to increase this to 64
; #define RXBLEN   36
; #define RXWRAP   (2 * RXBLEN)
; #define RXLAST   (RXWRAP - 1)
; 
; // receive buffer with read and write pointer
; static CanFrame rxbuff[RXBLEN];
; static unsigned char rxrp = 0;
; static unsigned char rxwp = 0;
; 
; // macro to increment an rx counter, wrapping at RXWRAP
; #define incRx(rxp) (rxp = (rxp < RXLAST ? rxp + 1 : 0))
; 
; // macro to get the rx buffer index from an rx counter
; #define rxIndex(rxp) (rxp < RXBLEN ? rxp : rxp - RXBLEN)
; 
; // function to compute the number of frames in the rx buffer
; uint8 rxAvail(void)
; {
	.dbline 205
;    int8 len = rxwp - rxrp;
	lds R2,_rxrp
	lds R16,_rxwp
	sub R16,R2
	.dbline 206
;    if (len < 0)
	cpi R16,0
	brge L8
X0:
	.dbline 207
;       len += RXWRAP;
	subi R16,184    ; addi 72
L8:
	.dbline 208
;    return len;
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbsym r len 16 C
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
_txrp:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s txrp _txrp c
_txwp:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s txwp _txwp c
_rxAddr:
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s rxAddr _rxAddr A[4:4]c
_txmob:
	.blkb 1
	.area idata
	.byte 10
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s txmob _txmob c
_txState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s txState _txState c
_rxHandler:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s rxHandler _rxHandler pfV
_canTaskID:
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbsym s canTaskID _canTaskID c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbfunc e canInit _canInit fV
;             ix -> R20
;           addr -> R10
	.even
_canInit::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 292
; }
; 
; // the size of the transmit buffer in frames (power of two)
; #define TXBLEN   64
; #define TXBMSK   (TXBLEN - 1)
; 
; // transmit buffer with read and write pointer
; static CanFrame txbuff[TXBLEN];
; static unsigned char txrp = 0;
; static unsigned char txwp = 0;
; 
; // place to store errors
; static CanErrors canErrors;
; 
; // the addresses that we are listening on
; #define RX_TABLE_SIZE 4
; static unsigned char rxAddr[RX_TABLE_SIZE] =
; {
;    CANADDR_NONE,
;    CANADDR_NONE,
;    CANADDR_NONE,
;    CANADDR_NONE
; };
; 
; // mob assignments
; #define FIRST_RX_MOB   0
; #define FIRST_TX_MOB  10
; #define MOB_COUNT     15
; 
; // which mob is used for transmit
; static unsigned char txmob = FIRST_TX_MOB;
; static unsigned char txState = CANTX_IDLE;
; 
; // used to indicate a receive buffer is unused
; #define RXUNUSED  0xffff
; 
; // receive timeout (what units?)
; #define RXTIMEOUT   128
; 
; // message buffers for reconstruction of fragmented messages
; #ifdef FINC_AVR
; #define RXMLEN    4
; #else
; #define RXMLEN    3
; #endif
; static CanRxMessage rxMessage[RXMLEN];
; 
; // callback function to handle received messages
; static OgpHandler rxHandler = NULL;
; 
; // task id used to signal task in GearOS
; static uint8 canTaskID = NO_TASKID;
; 
; /*** FUNCTION PROTOTYPES     ***/
; void canResetMob(unsigned char mob);
; static void startTx(unsigned char mob);
; static OgpHandler getRxHandler(void);
; unsigned char receiveFrame(CanFrame* frame);
; 
; /*****************************************************************************
;  * NAME:
;  *    canInit
;  *
;  * SYNOPSYS:
;  *    void canInit(unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Initializes CAN bus for communications
;  *
;  * PARAMETERS:
;  *    addr - the local address for outgoing messages
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (21 Feb 2005)
;  *       Created.
;  *    Glenn Greig (08 Sept 2007)
;  *        Changed CAN Bus initialization to use SMP 0.
;  *        This was required to fix bus timing errors on newer Atmel micros.
;  ****************************************************************************/
; void canInit(unsigned char addr)
; {
	.dbline 296
;    unsigned char ix;          // loop variable
; 
;    // make sure the receive and transmit buffers are empty
;    canClearErrors();
	xcall _canClearErrors
	.dbline 299
; 
;    // clear the receive message buffers
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L14
L11:
	.dbline 300
;       rxMessage[ix].datalen = RXUNUSED;
	mov R18,R20
	clr R19
	ldi R16,270
	ldi R17,1
	xcall empy16s
	movw R30,R16
	ldi R24,<_rxMessage+4
	ldi R25,>_rxMessage+4
	add R30,R24
	adc R31,R25
	ldi R24,65535
	ldi R25,255
	std z+1,R25
	std z+0,R24
L12:
	.dbline 299
	inc R20
L14:
	.dbline 299
	cpi R20,3
	brlo L11
X1:
	.dbline 303
; 
;    // initialize the CAN controller
;    CANGIE = 0;
	clr R2
	sts 219,R2
	.dbline 304
;    CAN_CONTROLLER_RESET;
	.dbline 304
	lds R24,216
	ori R24,1
	sts 216,R24
	.dbline 304
	.dbline 304
	.dbline 307
; 
;    // Set up the CAN bus timing for 1 Mbps
;    CAN_SET_TIME1(0);          // prescaler
	.dbline 307
	sts 226,R2
	.dbline 307
	.dbline 307
	.dbline 308
;    CAN_SET_TIME2(2, 0);       // propagation, re-synch jump width
	.dbline 308
	ldi R24,4
	sts 227,R24
	.dbline 308
	.dbline 308
	.dbline 309
;    CAN_SET_TIME3(1, 1, 0);    // phase 1, phase 2, sampling point
	.dbline 309
	ldi R24,18
	sts 228,R24
	.dbline 309
	.dbline 309
	.dbline 312
; 
;    // Make sure we are not in loopback mode
;    CANDIR  |= CANLPBKPIN;     // micro to talk to CAN txcvr
	sbi 0xa,7
	.dbline 313
;    CANPORT &= CANLPBKPIN;     // CAN txcvr not in loopback
	in R24,0xb
	andi R24,128
	out 0xb,R24
	.dbline 316
; 
;    // clear all mob registers and allow them to interrupt
;    for (ix = 0; ix < MOB_COUNT; ix++)
	clr R20
	xjmp L19
L16:
	.dbline 317
;    {
	.dbline 318
;       canResetMob(ix);
	mov R16,R20
	xcall _canResetMob
	.dbline 319
;       CAN_CHANNEL_IT_ENABLE(ix);
	.dbline 319
	cpi R20,8
	brsh L20
X2:
	ldi R16,1
	mov R17,R20
	xcall lsl8
	lds R2,222
	or R2,R16
	sts 222,R2
	xjmp L21
L20:
	mov R17,R20
	subi R17,8
	ldi R16,1
	xcall lsl8
	lds R2,223
	or R2,R16
	sts 223,R2
L21:
	.dbline 319
	.dbline 319
	.dbline 320
;    }
L17:
	.dbline 316
	inc R20
L19:
	.dbline 316
	cpi R20,15
	brlo L16
X3:
	.dbline 323
; 
;    // listen for messages on the local address
;    canAddRxAddress(addr);
	mov R16,R10
	xcall _canAddRxAddress
	.dbline 326
; 
;    // finally set up all the interrupts
;    CAN_TX_IT_ENABLE;          // enable tx interrupts
	.dbline 326
	lds R24,219
	ori R24,16
	sts 219,R24
	.dbline 326
	.dbline 326
	.dbline 327
;    CAN_RX_IT_ENABLE;          // enable rx interrupts
	.dbline 327
	lds R24,219
	ori R24,32
	sts 219,R24
	.dbline 327
	.dbline 327
	.dbline 328
;    CAN_ERG_IT_ENABLE          // enable general error interrupt
	.dbline 328
	lds R24,219
	ori R24,2
	sts 219,R24
	.dbline 328
	.dbline 329
;    CAN_ERCH_IT_ENABLE;        // enable mob-specific error interrupt
	.dbline 329
	lds R24,219
	ori R24,8
	sts 219,R24
	.dbline 329
	.dbline 329
	.dbline 330
;    CAN_CONTROLLER_ENABLE;     // enable the CAN controller
	.dbline 330
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline 330
	.dbline 330
	.dbline 331
;    CAN_IT_ENABLE;             // enable CAN interrupts
	.dbline 331
	lds R24,219
	ori R24,128
	sts 219,R24
	.dbline 331
	.dbline 331
	.dbline -2
L10:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r ix 20 c
	.dbsym r addr 10 c
	.dbend
	.dbfunc e setCanTaskID _setCanTaskID fV
;         taskid -> R16
	.even
_setCanTaskID::
	.dbline -1
	.dbline 355
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    setCanTaskID
;  *
;  * SYNOPSYS:
;  *    void setCanTaskID(uint8 taskid)
;  *
;  * DESCRIPTION:
;  *    Sets the task id to be notified on receive
;  *
;  * PARAMETERS:
;  *    taskid - the task to be notified when a CAN frame is received
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (03 July 2005)
;  *       Created.
;  ****************************************************************************/
; void setCanTaskID(uint8 taskid)
; {
	.dbline 356
;    canTaskID = taskid;
	sts _canTaskID,R16
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r taskid 16 c
	.dbend
	.dbfunc s enableRxMob _enableRxMob fV
;           addr -> R18
;            mob -> R16
	.even
_enableRxMob:
	.dbline -1
	.dbline 380
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    enableRxMob
;  *
;  * SYNOPSYS:
;  *    void enableRxMob(unsigned char mob, unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Configures the address / mask registers for the specified MOB.
;  *
;  * PARAMETERS:
;  *    mob - the mob index
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; static void enableRxMob(unsigned char mob, unsigned char addr)
; {
	.dbline 381
;    CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 382
;    DISABLE_CHANNEL;
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 385
; 
;    // accept only messages with the specified destination address
;    CANIDT1   = 0;
	clr R2
	sts 243,R2
	.dbline 386
;    CANIDT2   = addr & CANADDRMASK;
	mov R24,R18
	andi R24,63
	sts 242,R24
	.dbline 387
;    CANIDT3   = 0;
	sts 241,R2
	.dbline 388
;    CANIDT4   = 0;
	sts 240,R2
	.dbline 390
; 
;    CANIDM1   = 0;
	sts 247,R2
	.dbline 391
;    CANIDM2   = CANADDRMASK;
	ldi R24,63
	sts 246,R24
	.dbline 392
;    CANIDM3   = 0;
	sts 245,R2
	.dbline 393
;    CANIDM4   = 0;
	sts 244,R2
	.dbline 396
; 
;    // use extended identifier
;    CANCDMOB = BIT(IDE);
	ldi R24,16
	sts 239,R24
	.dbline 399
; 
;    // clear status reg
;    CANSTMOB = 0;
	sts 238,R2
	.dbline 401
;    // enable rx on this mob
;    ENABLE_CHANNEL_RX;
	.dbline 401
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 401
	lds R24,239
	ori R24,128
	sts 239,R24
	.dbline 401
	.dbline 401
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbsym r addr 18 c
	.dbsym r mob 16 c
	.dbend
	.dbfunc s disableRxMob _disableRxMob fV
;           sreg -> R10
;            mob -> R16
	.even
_disableRxMob:
	st -y,R10
	.dbline -1
	.dbline 425
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    disableRxMob
;  *
;  * SYNOPSYS:
;  *    void disableRxMob(unsigned char mob)
;  *
;  * DESCRIPTION:
;  *    Disables the specified MOB from receiving.
;  *
;  * PARAMETERS:
;  *    mob - the mob index
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; static void disableRxMob(unsigned char mob)
; {
	.dbline 426
;    char sreg = SREG;
	in R10,0x3f
	.dbline 427
;    CLI();
	cli
	.dbline 431
; 
;    // disable the channel and clear the status register
;    // must do this with interrupts disabled
;    CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 432
;    DISABLE_CHANNEL;
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 433
;    CANSTMOB = 0;
	clr R2
	sts 238,R2
	.dbline 435
; 
;    SEI();
	sei
	.dbline -2
L24:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r sreg 10 c
	.dbsym r mob 16 c
	.dbend
	.dbfunc e findRxAddress _findRxAddress fc
;             ix -> R20
;           addr -> R16
	.even
_findRxAddress::
	st -y,R20
	.dbline -1
	.dbline 460
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    findRxAddress
;  *
;  * SYNOPSYS:
;  *    char findRxAddress(unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Finds the index of the specified address in the rx address table.
;  *    Utility function for address add/remove functions.
;  *
;  * PARAMETERS:
;  *    addr - the address to find
;  *
;  * OUTPUTS:
;  *    Returns the index of the address, or RX_TABLE_SIZE if not found
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; char findRxAddress(unsigned char addr)
; {
	.dbline 462
;    char ix;
;    for (ix = 0; ix < RX_TABLE_SIZE; ix++)
	clr R20
	xjmp L29
L26:
	.dbline 463
;    {
	.dbline 464
;       if (rxAddr[ix] == addr)
	ldi R24,<_rxAddr
	ldi R25,>_rxAddr
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	cp R2,R16
	brne L30
X4:
	.dbline 465
;          return ix;
	mov R16,R20
	xjmp L25
L30:
	.dbline 466
;    }
L27:
	.dbline 462
	inc R20
L29:
	.dbline 462
	cpi R20,4
	brlo L26
X5:
	.dbline 467
;    return RX_TABLE_SIZE;
	ldi R16,4
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbsym r addr 16 c
	.dbend
	.dbfunc e canAddRxAddress _canAddRxAddress fc
;             ix -> R20
;           addr -> R22
	.even
_canAddRxAddress::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 491
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canAddRxAddress
;  *
;  * SYNOPSYS:
;  *    boolean canAddRxAddress(unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Starts listening for messages on the specified address.
;  *
;  * PARAMETERS:
;  *    addr - the address on which to receive
;  *
;  * OUTPUTS:
;  *    Returns TRUE on success, FALSE if address cannot be added
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; boolean canAddRxAddress(unsigned char addr)
; {
	.dbline 495
;    char ix;  // loop variable
; 
;    // make sure the address is valid
;    addr &= CANADDRMASK;
	andi R22,63
	.dbline 498
; 
;    // if this is an invalid address, return failure
;    if (addr == CANADDR_NONE)
	brne L33
X6:
	.dbline 499
;    {
	.dbline 500
;       return FALSE;
	clr R16
	xjmp L32
L33:
	.dbline 504
;    }
; 
;    // if we are already subscribed, return success
;    ix = findRxAddress(addr);
	mov R16,R22
	xcall _findRxAddress
	mov R20,R16
	.dbline 505
;    if (ix < RX_TABLE_SIZE)
	cpi R16,4
	brsh L35
X7:
	.dbline 506
;    {
	.dbline 507
;       return TRUE;
	ldi R16,1
	xjmp L32
L35:
	.dbline 511
;    }
; 
;    // find an unused receiver - if none, return failure
;    ix = findRxAddress(CANADDR_NONE);
	clr R16
	xcall _findRxAddress
	mov R20,R16
	.dbline 512
;    if (ix == RX_TABLE_SIZE)
	cpi R16,4
	brne L37
X8:
	.dbline 513
;    {
	.dbline 514
;       return FALSE;
	clr R16
	xjmp L32
L37:
	.dbline 518
;    }
; 
;    // add the address to the table and configure the rx mobs
;    rxAddr[ix] = addr;
	ldi R24,<_rxAddr
	ldi R25,>_rxAddr
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R22
	.dbline 519
;    enableRxMob(FIRST_RX_MOB + 2 * ix,     addr);
	mov R18,R22
	mov R16,R20
	lsl R16
	xcall _enableRxMob
	.dbline 520
;    enableRxMob(FIRST_RX_MOB + 2 * ix + 1, addr);
	mov R18,R22
	mov R16,R20
	lsl R16
	subi R16,255    ; addi 1
	xcall _enableRxMob
	.dbline 522
; 
;    return TRUE;
	ldi R16,1
	.dbline -2
L32:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbsym r addr 22 c
	.dbend
	.dbfunc e canRemoveRxAddress _canRemoveRxAddress fV
;             ix -> R20
;           addr -> R20
	.even
_canRemoveRxAddress::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 546
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canRemoveRxAddress
;  *
;  * SYNOPSYS:
;  *    void canRemoveRxAddress(unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Stops listening for messages on the specified address.
;  *
;  * PARAMETERS:
;  *    addr - the address to close
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; void canRemoveRxAddress(unsigned char addr)
; {
	.dbline 550
;    char ix;  // loop variable
; 
;    // make sure the address is valid
;    addr &= CANADDRMASK;
	andi R20,63
	.dbline 553
; 
;    // find the entry, and remove it
;    ix = findRxAddress(addr);
	mov R16,R20
	xcall _findRxAddress
	mov R20,R16
	.dbline 554
;    if (ix < RX_TABLE_SIZE)
	cpi R16,4
	brsh L40
X9:
	.dbline 555
;    {
	.dbline 556
;       rxAddr[ix] = CANADDR_NONE;
	ldi R24,<_rxAddr
	ldi R25,>_rxAddr
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 557
;       disableRxMob(FIRST_RX_MOB + 2 * ix);
	lsl R16
	xcall _disableRxMob
	.dbline 558
;       disableRxMob(FIRST_RX_MOB + 2 * ix + 1);
	mov R16,R20
	lsl R16
	subi R16,255    ; addi 1
	xcall _disableRxMob
	.dbline 559
;    }
L40:
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbsym r addr 20 c
	.dbend
	.dbfunc e canClearErrors _canClearErrors fV
	.even
_canClearErrors::
	.dbline -1
	.dbline 583
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canClearErrors
;  *
;  * SYNOPSYS:
;  *    void canClearErrors(void)
;  *
;  * DESCRIPTION:
;  *    Resets all of the error counts to zero
;  *
;  * PARAMETERS:
;  *    None
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (21 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void canClearErrors(void)
; {
	.dbline 584
;    canErrors.ackErr   = 0;
	clr R2
	clr R3
	sts _canErrors+1,R3
	sts _canErrors,R2
	.dbline 585
;    canErrors.formErr  = 0;
	sts _canErrors+2+1,R3
	sts _canErrors+2,R2
	.dbline 586
;    canErrors.crcErr   = 0;
	sts _canErrors+4+1,R3
	sts _canErrors+4,R2
	.dbline 587
;    canErrors.stuffErr = 0;
	sts _canErrors+6+1,R3
	sts _canErrors+6,R2
	.dbline 588
;    canErrors.bitErr   = 0;
	sts _canErrors+8+1,R3
	sts _canErrors+8,R2
	.dbline 589
;    canErrors.genErr   = 0;
	sts _canErrors+10+1,R3
	sts _canErrors+10,R2
	.dbline 590
;    canErrors.ovrErr   = 0;
	sts _canErrors+12+1,R3
	sts _canErrors+12,R2
	.dbline 591
;    canErrors.rxDiscards = 0;
	sts _canErrors+14+1,R3
	sts _canErrors+14,R2
	.dbline 592
;    canErrors.txDiscards = 0;
	sts _canErrors+16+1,R3
	sts _canErrors+16,R2
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e canErrorReport _canErrorReport fV
;        message -> R10,R11
	.even
_canErrorReport::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,18
	.dbline -1
	.dbline 617
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    void canErrorReport
;  *
;  * SYNOPSYS:
;  *    void canErrorReport(unsigned char *message)
;  *
;  * DESCRIPTION:
;  *    Builds an error report for the CAN bus
;  *
;  * PARAMETERS:
;  *    message - where to write the message
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (11 Mar 2005)
;  *       Created.
;  ****************************************************************************/
; #ifndef BOOT_AVR
; void canErrorReport(unsigned char *message)
; {
	.dbline 618
;    csprintf(message, "a:%u f:%u c:%u s:%u b:%u g:%u r:%u rxd:%u txd:%u\n",
	lds R2,_canErrors+16
	lds R3,_canErrors+16+1
	std y+17,R3
	std y+16,R2
	lds R2,_canErrors+14
	lds R3,_canErrors+14+1
	std y+15,R3
	std y+14,R2
	lds R2,_canErrors+12
	lds R3,_canErrors+12+1
	std y+13,R3
	std y+12,R2
	lds R2,_canErrors+10
	lds R3,_canErrors+10+1
	std y+11,R3
	std y+10,R2
	lds R2,_canErrors+8
	lds R3,_canErrors+8+1
	std y+9,R3
	std y+8,R2
	lds R2,_canErrors+6
	lds R3,_canErrors+6+1
	std y+7,R3
	std y+6,R2
	lds R2,_canErrors+4
	lds R3,_canErrors+4+1
	std y+5,R3
	std y+4,R2
	lds R2,_canErrors+2
	lds R3,_canErrors+2+1
	std y+3,R3
	std y+2,R2
	lds R2,_canErrors
	lds R3,_canErrors+1
	std y+1,R3
	std y+0,R2
	ldi R18,<L52
	ldi R19,>L52
	movw R16,R10
	xcall _csprintf
	.dbline -2
L51:
	.dbline 0 ; func end
	adiw R28,18
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r message 10 pc
	.dbend
	.dbfunc e canClearBuffers _canClearBuffers fV
;           sreg -> R16
	.even
_canClearBuffers::
	.dbline -1
	.dbline 653
;                      canErrors.ackErr,
;                      canErrors.formErr,
;                      canErrors.crcErr,
;                      canErrors.stuffErr,
;                      canErrors.bitErr,
;                      canErrors.genErr,
;                      canErrors.ovrErr,
;                      canErrors.rxDiscards,
;                      canErrors.txDiscards);
; }
; #endif
; 
; /*****************************************************************************
;  * NAME:
;  *    canClearBuffers
;  *
;  * SYNOPSYS:
;  *    void canClearBuffers(void)
;  *
;  * DESCRIPTION:
;  *    Clears the rx and tx buffers
;  *
;  * PARAMETERS:
;  *    None
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (21 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; #ifndef BOOT_AVR
; void canClearBuffers(void)
; {
	.dbline 655
;    // reset read and write pointers (synchronized)
;    unsigned char sreg = SREG;
	in R16,0x3f
	.dbline 656
;    CLI();
	cli
	.dbline 657
;    rxrp = 0;
	clr R2
	sts _rxrp,R2
	.dbline 658
;    rxwp = 0;
	sts _rxwp,R2
	.dbline 659
;    txrp = 0;
	sts _txrp,R2
	.dbline 660
;    txwp = 0;
	sts _txwp,R2
	.dbline 661
;    SREG = sreg;
	out 0x3f,R16
	.dbline -2
L61:
	.dbline 0 ; func end
	ret
	.dbsym r sreg 16 c
	.dbend
	.dbfunc e canResetMob _canResetMob fV
;            mob -> R16
	.even
_canResetMob::
	.dbline -1
	.dbline 689
; }
; #endif
; 
; /*****************************************************************************
;  * NAME:
;  *    canResetMob
;  *
;  * SYNOPSYS:
;  *    void canResetMob(unsigned char mob)
;  *
;  * DESCRIPTION:
;  *    Clears the selected MOB
;  *
;  * PARAMETERS:
;  *    mob - the mob index
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * EXTERNAL VARIABLES MODIFIED:
;  *    Changes the value of CANPAGE.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (21 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void canResetMob(unsigned char mob)
; {
	.dbline 690
;    CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 692
; 
;    CANCDMOB  = 0;  // clear control and DLC reg
	clr R2
	sts 239,R2
	.dbline 693
;    CANSTMOB  = 0;  // clear status reg
	sts 238,R2
	.dbline 694
;    CANIDT1   = 0;  // clear ID tag regs
	sts 243,R2
	.dbline 695
;    CANIDT2   = 0;
	sts 242,R2
	.dbline 696
;    CANIDT3   = 0;
	sts 241,R2
	.dbline 697
;    CANIDT4   = 0;
	sts 240,R2
	.dbline 698
;    CANIDM1   = 0;  // clear ID mask for tag regs
	sts 247,R2
	.dbline 699
;    CANIDM2   = 0;
	sts 246,R2
	.dbline 700
;    CANIDM3   = 0;
	sts 245,R2
	.dbline 701
;    CANIDM4   = 0;
	sts 244,R2
	.dbline -2
L62:
	.dbline 0 ; func end
	ret
	.dbsym r mob 16 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
L64:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
	.dbfunc e canISR _canISR fV
	.dbstruct 0 13 .4
	.dbfield 0 id1 c
	.dbfield 1 id2 c
	.dbfield 2 id3 c
	.dbfield 3 id4 c
	.dbfield 4 len c
	.dbfield 5 data A[8:8]c
	.dbend
	.dbsym s ackErrSinceTx L64 c
;            len -> R22
;          frame -> R12,R13
;             ix -> R14
;        canpage -> R10
;         cangit -> R20
;          hpmob -> y+0
;       canstmob -> R20
	.even
_canISR::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R10
	st -y,R12
	st -y,R13
	st -y,R14
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R20
	st -y,R22
	st -y,R23
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	xcall push_xgsetF0FC
	sbiw R28,1
	.dbline -1
	.dbline 725
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canISR
;  *
;  * SYNOPSYS:
;  *    void canISR(void)
;  *
;  * DESCRIPTION:
;  *    CAN Interrupt handler.
;  *
;  * PARAMETERS:
;  *    None.
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (21 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void canISR(void)
; {
	.dbline 734
;    // keep count of ack errors since last successful tx
;    static unsigned char ackErrSinceTx = 0;
;    unsigned char cangit;   // local copy of CAN general interrupt register
;    unsigned char hpmob;    // which mob interrupted
;    unsigned char canpage;  // place to save canpage
;    unsigned char canstmob; // the mob status register (reason for interrupt)
; 
;    // handle general errors
;    cangit = CANGIT & ~BIT(CANIT);
	lds R20,218
	andi R20,127
	.dbline 735
;    if (cangit)
	breq L65
X10:
	.dbline 736
;    {
	.dbline 738
;       // increment the error count and clear the interrupt
;       canErrors.genErr++;
	lds R24,_canErrors+10
	lds R25,_canErrors+10+1
	adiw R24,1
	sts _canErrors+10+1,R25
	sts _canErrors+10,R24
	.dbline 740
; 
;       CANGIT |= cangit;
	lds R2,218
	or R2,R20
	sts 218,R2
	.dbline 741
;       return;
	xjmp L63
L65:
	.dbline 745
;    }
; 
;    // see what channel to process (highest priority mob)
;    hpmob = CANHPMOB >> HPMOB;
	lds R24,236
	swap R24
	andi R24,#0x0F
	std y+0,R24
	.dbline 748
; 
;    // if no mob has interrupted, return
;    if (hpmob >= CANMOBS)
	cpi R24,15
	brlo L68
X11:
	.dbline 749
;       return;
	xjmp L63
L68:
	.dbline 752
; 
;    // allow other interrupts (but not CAN)
;    CAN_IT_DISABLE;
	.dbline 752
	lds R24,219
	andi R24,127
	sts 219,R24
	.dbline 752
	.dbline 752
	.dbline 753
;    SEI();
	sei
	.dbline 756
; 
;    // save current can page in case it is in use by mainline
;    canpage = CANPAGE;
	lds R10,237
	.dbline 759
; 
;    // set the page to the mob that interrupted
;    CAN_SET_CHANNEL(hpmob);
	ldd R24,y+0
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 762
; 
;    // reason for the interrupt is in CANSTMOB
;    canstmob = CANSTMOB;
	lds R20,238
	.dbline 763
;    CANSTMOB = 0;
	clr R2
	sts 238,R2
	.dbline 766
; 
;    // receive interrupt
;    if (canstmob & BIT(RXOK))
	sbrs R20,5
	rjmp L70
X12:
	.dbline 767
;    {
	.dbline 769
;       // if there is room in the rx buffer, store the frame
;       if (rxAvail() < RXBLEN)
	xcall _rxAvail
	cpi R16,36
	brlo X26
	xjmp L72
X26:
X13:
	.dbline 770
;       {
	.dbline 771
;          CanFrame *frame = &rxbuff[rxIndex(rxwp)];
	lds R24,_rxwp
	cpi R24,36
	brsh L74
X14:
	mov R22,R24
	clr R23
	xjmp L75
L74:
	lds R22,_rxwp
	clr R23
	subi R22,36
	sbci R23,0
L75:
	ldi R16,13
	ldi R17,0
	movw R18,R22
	xcall empy16s
	movw R12,R16
	ldi R24,<_rxbuff
	ldi R25,>_rxbuff
	add R12,R24
	adc R13,R25
	.dbline 773
;          unsigned char ix, len;
;          frame->id1 = CANIDT1;
	lds R2,243
	movw R30,R12
	std z+0,R2
	.dbline 774
;          frame->id2 = CANIDT2;
	lds R2,242
	std z+1,R2
	.dbline 775
;          frame->id3 = CANIDT3;
	lds R2,241
	std z+2,R2
	.dbline 776
;          frame->id4 = CANIDT4;
	lds R2,240
	std z+3,R2
	.dbline 777
;          frame->len = CANCDMOB & DLC_MSK;
	lds R24,239
	andi R24,15
	std z+4,R24
	.dbline 778
;          len = frame->len;
	ldd R22,z+4
	.dbline 779
;          for (ix = 0; ix < len; ix++)
	clr R14
	xjmp L79
L76:
	.dbline 780
;             frame->data[ix] = CANMSG;
	movw R24,R12
	adiw R24,5
	mov R30,R14
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L77:
	.dbline 779
	inc R14
L79:
	.dbline 779
	cp R14,R22
	brlo L76
X15:
	.dbline 783
; 
;          // increment the write pointer
;          incRx(rxwp);
	lds R24,_rxwp
	cpi R24,71
	brsh L80
X16:
	clr R25
	adiw R24,1
	movw R12,R24
	xjmp L81
L80:
	clr R12
	clr R13
L81:
	sts _rxwp,R12
	.dbline 784
;       }
	xjmp L73
L72:
	.dbline 788
; 
;       // otherwise discard it and call it an overrun error
;       else
;       {
	.dbline 789
;          canErrors.ovrErr++;
	lds R24,_canErrors+12
	lds R25,_canErrors+12+1
	adiw R24,1
	sts _canErrors+12+1,R25
	sts _canErrors+12,R24
	.dbline 790
;       }
L73:
	.dbline 792
;       // reenable this receiver
;       ENABLE_CHANNEL_RX;
	.dbline 792
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 792
	lds R24,239
	ori R24,128
	sts 239,R24
	.dbline 792
	.dbline 792
	.dbline 795
; 
;       // signal the OS that there is something in the buffer
;       osSignal(canTaskID);
	lds R16,_canTaskID
	xcall _osSignal
	.dbline 796
;    }
L70:
	.dbline 799
; 
;    // transmit interrupt
;    if (canstmob & BIT(TXOK))
	sbrs R20,6
	rjmp L83
X17:
	.dbline 800
;    {
	.dbline 801
;       ackErrSinceTx = 0;
	clr R2
	sts L64,R2
	.dbline 803
; 
;       if (txwp != txrp)
	lds R2,_txrp
	lds R3,_txwp
	cp R3,R2
	breq L85
X18:
	.dbline 804
;          startTx(hpmob);
	ldd R16,y+0
	xcall _startTx
	xjmp L86
L85:
	.dbline 806
;       else
;          txState = CANTX_IDLE;
	clr R2
	sts _txState,R2
L86:
	.dbline 807
;    }
L83:
	.dbline 810
; 
;    // if it is an error, just increment the error count
;    if (canstmob & MOB_ERROR)
	mov R24,R20
	andi R24,31
	brne X27
	xjmp L87
X27:
X19:
	.dbline 811
;    {
	.dbline 812
;       if (canstmob & BIT(AERR))
	sbrs R20,0
	rjmp L89
X20:
	.dbline 813
;       {
	.dbline 814
;          canErrors.ackErr++;
	lds R24,_canErrors
	lds R25,_canErrors+1
	adiw R24,1
	sts _canErrors+1,R25
	sts _canErrors,R24
	.dbline 817
;          // if nobody is listening, flush the tx queue and turn off
;          // the transmit mob to eliminate the error interrupts
;          if (++ackErrSinceTx > ACKERR_LIMIT)
	lds R24,L64
	subi R24,255    ; addi 1
	mov R2,R24
	sts L64,R2
	ldi R24,10
	cp R24,R2
	brsh L91
X21:
	.dbline 818
;          {
	.dbline 819
;             DISABLE_CHANNEL;
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 820
;             ackErrSinceTx = 0;
	clr R2
	sts L64,R2
	.dbline 821
;             txrp = txwp;
	lds R2,_txwp
	sts _txrp,R2
	.dbline 822
;             txState = CANTX_IDLE;
	clr R2
	sts _txState,R2
	.dbline 823
;          }
L91:
	.dbline 824
;       }
L89:
	.dbline 826
; 
;       if (canstmob & BIT(FERR))
	sbrs R20,1
	rjmp L93
X22:
	.dbline 827
;          canErrors.formErr++;
	lds R24,_canErrors+2
	lds R25,_canErrors+2+1
	adiw R24,1
	sts _canErrors+2+1,R25
	sts _canErrors+2,R24
L93:
	.dbline 829
; 
;       if (canstmob & BIT(CERR))
	sbrs R20,2
	rjmp L96
X23:
	.dbline 830
;          canErrors.crcErr++;
	lds R24,_canErrors+4
	lds R25,_canErrors+4+1
	adiw R24,1
	sts _canErrors+4+1,R25
	sts _canErrors+4,R24
L96:
	.dbline 832
; 
;       if (canstmob & BIT(SERR))
	sbrs R20,3
	rjmp L99
X24:
	.dbline 833
;          canErrors.stuffErr++;
	lds R24,_canErrors+6
	lds R25,_canErrors+6+1
	adiw R24,1
	sts _canErrors+6+1,R25
	sts _canErrors+6,R24
L99:
	.dbline 835
; 
;       if (canstmob & BIT(BERR))
	sbrs R20,4
	rjmp L102
X25:
	.dbline 836
;          canErrors.bitErr++;
	lds R24,_canErrors+8
	lds R25,_canErrors+8+1
	adiw R24,1
	sts _canErrors+8+1,R25
	sts _canErrors+8,R24
L102:
	.dbline 837
;    }
L87:
	.dbline 840
; 
;    // restore CANPAGE
;    CANPAGE = canpage;
	sts 237,R10
	.dbline 843
; 
;    // re-enable CAN interrupts but CLI first to ensure no nesting
;    CLI();
	cli
	.dbline 844
;    CAN_IT_ENABLE;
	.dbline 844
	lds R24,219
	ori R24,128
	sts 219,R24
	.dbline 844
	.dbline 844
	.dbline -2
L63:
	.dbline 0 ; func end
	adiw R28,1
	xcall pop_xgsetF0FC
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R23,y+
	ld R22,y+
	ld R20,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R14,y+
	ld R13,y+
	ld R12,y+
	ld R10,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbsym r len 22 c
	.dbsym r frame 12 pS[.4]
	.dbsym r ix 14 c
	.dbsym r canpage 10 c
	.dbsym r cangit 20 c
	.dbsym l hpmob 0 c
	.dbsym r canstmob 20 c
	.dbend
	.dbfunc e canTxSpace _canTxSpace fi
;          avail -> R16
;           size -> R16,R17
	.even
_canTxSpace::
	.dbline -1
	.dbline 868
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canTxSpace
;  *
;  * SYNOPSYS:
;  *    unsigned int canTxSpace(void)
;  *
;  * DESCRIPTION:
;  *    Returns the amount of space currently available on the CAN tx buffer.
;  *
;  * PARAMETERS:
;  *    None.
;  *
;  * OUTPUTS:
;  *    Returns the number of bytes available.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; unsigned int canTxSpace(void)
; {
	.dbline 869
;    unsigned char avail = TXBLEN - (txwp - txrp);
	lds R2,_txrp
	lds R3,_txwp
	sub R3,R2
	ldi R16,64
	sub R16,R3
	.dbline 870
;    int size = avail * CANMAXLEN;
	mov R2,R16
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	movw R16,R2
	.dbline 872
;    // correct for overhead on multiframe messages
;    if (size > CANMAXLEN)
	ldi R24,8
	ldi R25,0
	cp R24,R2
	cpc R25,R3
	brge L106
X28:
	.dbline 873
;       size -= 4;
	subi R16,4
	sbci R17,0
L106:
	.dbline 874
;    return size;
	.dbline -2
L105:
	.dbline 0 ; func end
	ret
	.dbsym r avail 16 c
	.dbsym r size 16 I
	.dbend
	.dbfunc e canSetRxHandler _canSetRxHandler fV
;        handler -> R16,R17
	.even
_canSetRxHandler::
	.dbline -1
	.dbline 899
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canSetRxHandler
;  *
;  * SYNOPSYS:
;  *    void canSetRxHandler(OgpHandler handler)
;  *
;  * DESCRIPTION:
;  *    Installs the specified function as a callback handler for
;  *    incoming CAN messages.
;  *
;  * PARAMETERS:
;  *    handler - function to be called when a message is received
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; void canSetRxHandler(OgpHandler handler)
; {
	.dbline 900
;    rxHandler = handler;
	sts _rxHandler+1,R17
	sts _rxHandler,R16
	.dbline -2
L108:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbfunc s getRxHandler _getRxHandler fpfV
	.even
_getRxHandler:
	.dbline -1
	.dbline 924
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getRxHandler
;  *
;  * SYNOPSYS:
;  *    OgpHandler getRxHandler(void)
;  *
;  * DESCRIPTION:
;  *    Gets the receive handler for incoming messages.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * OUTPUTS:
;  *    function pointer for the receive handler
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (07 May 2005)
;  *       Created.
;  ****************************************************************************/
; static OgpHandler getRxHandler(void)
; {
	.dbline 925
;    return rxHandler;
	lds R16,_rxHandler
	lds R17,_rxHandler+1
	.dbline -2
L109:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s startTx _startTx fV
;       saveSREG -> R10
;            len -> R12
;          frame -> R20,R21
;             ix -> R10
;            mob -> R16
	.even
_startTx:
	xcall push_xgset303C
	.dbline -1
	.dbline 950
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    startTx
;  *
;  * SYNOPSYS:
;  *    void startTx(unsigned char mob)
;  *
;  * DESCRIPTION:
;  *    Primes the CAN transmitter, by loading the first message into the
;  *    transmit mob and setting it to transmit.
;  *
;  * PARAMETERS:
;  *    mob - the mob to load
;  *
;  * OUTPUTS:
;  *    None.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; static void startTx(unsigned char mob)
; {
	.dbline 952
;    // if there is something to send, put it in the tx mob
;    if (txwp != txrp)
	lds R2,_txrp
	lds R3,_txwp
	cp R3,R2
	brne X31
	xjmp L111
X31:
X29:
	.dbline 953
;    {
	.dbline 954
;       CanFrame *frame = &txbuff[txrp & TXBMSK];
	mov R24,R2
	andi R24,63
	ldi R25,13
	mul R25,R24
	movw R20,R0
	ldi R24,<_txbuff
	ldi R25,>_txbuff
	add R20,R24
	adc R21,R25
	.dbline 958
;       unsigned char ix, len;
;       unsigned char saveSREG;
; 
;       CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 961
; 
;       // copy the identifier
;       CANIDT1 = frame->id1;
	movw R30,R20
	ldd R2,z+0
	sts 243,R2
	.dbline 962
;       CANIDT2 = frame->id2;
	ldd R2,z+1
	sts 242,R2
	.dbline 963
;       CANIDT3 = frame->id3;
	ldd R2,z+2
	sts 241,R2
	.dbline 964
;       CANIDT4 = frame->id4;
	ldd R2,z+3
	sts 240,R2
	.dbline 967
; 
;       // copy the data
;       len = frame->len;
	ldd R12,z+4
	.dbline 968
;       for (ix = 0; ix < len; ix++)
	clr R10
	xjmp L116
L113:
	.dbline 969
;          CANMSG = frame->data[ix];
	movw R24,R20
	adiw R24,5
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 250,R2
L114:
	.dbline 968
	inc R10
L116:
	.dbline 968
	cp R10,R12
	brlo L113
X30:
	.dbline 972
; 
;       // set length plus use extended identifier
;       CANCDMOB = BIT(IDE) | (frame->len & DLC_MSK);
	movw R30,R20
	ldd R24,z+4
	andi R24,15
	ori R24,16
	sts 239,R24
	.dbline 975
; 
;       // ** start critical section **
;       saveSREG = SREG;
	in R10,0x3f
	.dbline 976
;       CLI();
	cli
	.dbline 979
; 
;       // set it to transmit
;       ENABLE_CHANNEL_TX;
	.dbline 979
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 979
	lds R24,239
	ori R24,64
	sts 239,R24
	.dbline 979
	.dbline 979
	.dbline 982
; 
;       // increment the read pointer
;       txrp++;
	lds R24,_txrp
	subi R24,255    ; addi 1
	sts _txrp,R24
	.dbline 985
; 
;       // indicate that we are busy
;       txState = CANTX_BUSY;
	ldi R24,1
	sts _txState,R24
	.dbline 988
; 
;       // ** end of critical section **
;       SREG = saveSREG;
	out 0x3f,R10
	.dbline 989
;    }
L111:
	.dbline -2
L110:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r saveSREG 10 c
	.dbsym r len 12 c
	.dbsym r frame 20 pS[.4]
	.dbsym r ix 10 c
	.dbsym r mob 16 c
	.dbend
	.dbfunc e queueTx _queueTx fV
;          frame -> R20,R21
;             ix -> R10
;           data -> y+14
;            len -> R12
;            id4 -> y+10
;            id3 -> y+8
;            id2 -> R10
;            id1 -> R14
	.even
_queueTx::
	xcall push_xgset30FC
	mov R10,R18
	mov R14,R16
	ldd R12,y+12
	.dbline -1
	.dbline 1021
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    queueTx
;  *
;  * SYNOPSYS:
;  *    void queueTx(unsigned char id1, unsigned char id2,
;  *                 unsigned char id3, unsigned char id4,
;  *                 unsigned char len, unsigned char *data)
;  *
;  * DESCRIPTION:
;  *    Queues a CAN frame for transmission.
;  *    This is just a helper function for canSend.
;  *    It should not be called directly.
;  *
;  * PARAMETERS:
;  *    id1..id4 - identifier bytes
;  *    len  - message length in bytes
;  *    data - the message body
;  *
;  * OUTPUTS:
;  *    None.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void queueTx(unsigned char id1, unsigned char id2,
;              unsigned char id3, unsigned char id4,
;              unsigned char len, unsigned char *data)
; {
	.dbline 1023
;    // do nothing if queue is full (should not be, caller did space check)
;    if (txwp - txrp < TXBLEN)
	lds R2,_txrp
	lds R24,_txwp
	sub R24,R2
	cpi R24,64
	brlo X35
	xjmp L118
X35:
X32:
	.dbline 1024
;    {
	.dbline 1028
;       CanFrame* frame;    // frame we are writing to
;       unsigned char ix;   // loop index
; 
;       frame = &txbuff[txwp & TXBMSK];
	lds R24,_txwp
	andi R24,63
	ldi R25,13
	mul R25,R24
	movw R20,R0
	ldi R24,<_txbuff
	ldi R25,>_txbuff
	add R20,R24
	adc R21,R25
	.dbline 1029
;       frame->id1 = id1;
	movw R30,R20
	std z+0,R14
	.dbline 1030
;       frame->id2 = id2;
	std z+1,R10
	.dbline 1031
;       frame->id3 = id3;
	ldd R0,y+8
	std z+2,R0
	.dbline 1032
;       frame->id4 = id4;
	ldd R0,y+10
	std z+3,R0
	.dbline 1033
;       frame->len = len;
	std z+4,R12
	.dbline 1035
; 
;       for (ix = 0; ix < len; ix++)
	clr R10
	xjmp L123
L120:
	.dbline 1036
;          frame->data[ix] = data[ix];
	mov R30,R10
	clr R31
	ldd R0,y+14
	ldd R1,y+15
	add R30,R0
	adc R31,R1
	ldd R2,z+0
	movw R24,R20
	adiw R24,5
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
L121:
	.dbline 1035
	inc R10
L123:
	.dbline 1035
	cp R10,R12
	brlo L120
X33:
	.dbline 1039
; 
;       // increment the write pointer
;       txwp++;
	lds R24,_txwp
	subi R24,255    ; addi 1
	sts _txwp,R24
	.dbline 1040
;    }
L118:
	.dbline 1043
; 
;    // prime the transmitter
;    if (txState == CANTX_IDLE)
	lds R2,_txState
	tst R2
	brne L124
X34:
	.dbline 1044
;       startTx(txmob);
	lds R16,_txmob
	xcall _startTx
L124:
	.dbline -2
L117:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r frame 20 pS[.4]
	.dbsym r ix 10 c
	.dbsym l data 14 pc
	.dbsym r len 12 c
	.dbsym l id4 10 c
	.dbsym l id3 8 c
	.dbsym r id2 10 c
	.dbsym r id1 14 c
	.dbend
	.dbfunc e canSend _canSend fV
;           dlen -> R14,R15
;            crc -> R10,R11
;            id3 -> R12
;            id2 -> R20
;            id1 -> y+16
;           buff -> y+8
;            id4 -> R22
;             ix -> R10
;      bytesLeft -> R10,R11
;           data -> y+31
;            len -> y+29
;            msg -> y+27
;           dest -> R22
;         source -> R20
	.even
_canSend::
	xcall push_xgsetF0FC
	mov R22,R18
	mov R20,R16
	sbiw R28,17
	.dbline -1
	.dbline 1080
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canSend
;  *
;  * SYNOPSYS:
;  *    void canSend(unsigned char source, unsigned char dest,
;  *                 unsigned char msg, unsigned int len,
;  *                 unsigned char *data)
;  *
;  * DESCRIPTION:
;  *    Sends the specified message to the destination address.
;  *    Really it just queues it up to be sent.
;  *    If the message cannot be sent, it is discarded.
;  *
;  * PARAMETERS:
;  *    source - destination address for the message
;  *    dest   - destination address for the message
;  *    msg    - message type
;  *    len    - message length in bytes
;  *    data   - the message body
;  *
;  * OUTPUTS:
;  *    void
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  *    Glenn Greig (25 Jan 2008)
;  *       Added source address to permit packet forwarding.
;  ****************************************************************************/
; void canSend(unsigned char source, unsigned char dest,
;              unsigned char msg, unsigned int len,
;              unsigned char *data)
; {
	.dbline 1091
;    unsigned char id1;             // id bytes for this message
;    unsigned char id2;
;    unsigned char id3;
;    unsigned char id4;
;    unsigned char ix;              // loop index
;    int crc;                       // message crc
;    unsigned char buff[CANMAXLEN]; // buffer for first message
;    int bytesLeft;                 // how many bytes left to send
; 
;    // discard if message too long or buffer is too full
;    if (len > CANMAXMSG || len > canTxSpace())
	ldi R24,260
	ldi R25,1
	ldd R0,y+29
	ldd R1,y+30
	cp R24,R0
	cpc R25,R1
	brlo L129
X36:
	xcall _canTxSpace
	ldd R0,y+29
	ldd R1,y+30
	cp R16,R0
	cpc R17,R1
	brsh L127
X37:
L129:
	.dbline 1092
;    {
	.dbline 1093
;       canErrors.txDiscards++;
	lds R24,_canErrors+16
	lds R25,_canErrors+16+1
	adiw R24,1
	sts _canErrors+16+1,R25
	sts _canErrors+16,R24
	.dbline 1094
;       return;
	xjmp L126
L127:
	.dbline 1098
;    }
; 
;    // initialize the id bytes
;    id1 = (source & CANADDRMASK) >> 2;
	mov R24,R20
	andi R24,63
	lsr R24
	lsr R24
	std y+16,R24
	.dbline 1099
;    id2 = (source << 6) | (dest & CANADDRMASK);
	mov R24,R22
	andi R24,63
	mov R2,R20
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	or R2,R24
	mov R20,R2
	.dbline 1100
;    id3 = msg;
	ldd R12,y+27
	.dbline 1101
;    id4 = 0;
	clr R22
	.dbline 1104
; 
;    // if it is a short message, just send it
;    if (len <= CANMAXLEN)
	ldi R24,8
	ldi R25,0
	ldd R0,y+29
	ldd R1,y+30
	cp R24,R0
	cpc R25,R1
	brlo L131
X38:
	.dbline 1105
;    {
	.dbline 1107
;       // short message is both first and last frame
;       id4 = CANMSG_FIRST | CANMSG_LAST;
	ldi R22,24
	.dbline 1108
;       queueTx(id1, id2, id3, id4, len, data);
	ldd R0,y+31
	ldd R1,y+32
	std y+7,R1
	std y+6,R0
	ldd R2,y+29
	ldd R3,y+30
	std y+4,R2
	std y+2,R22
	std y+0,R12
	mov R18,R20
	ldd R16,y+16
	xcall _queueTx
	.dbline 1109
;    }
	xjmp L132
L131:
	.dbline 1112
; 
;    else
;    {
	.dbline 1114
;       // calculate length and crc for multiframe message
;       crc = getMessageCrc(data, len, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldd R18,y+29
	ldd R19,y+30
	ldd R16,y+31
	ldd R17,y+32
	xcall _getMessageCrc
	movw R10,R16
	.dbline 1115
;       id4 = CANMSG_FIRST;
	ldi R22,16
	.dbline 1118
; 
;       // fill the buffer and send the first message
;       buff[0] = len >> 8;
	ldd R2,y+29
	ldd R3,y+30
	mov R2,R3
	clr R3
	std y+8,R2
	.dbline 1119
;       buff[1] = len & 0xff;
	ldd R24,y+29
	ldd R25,y+30
	andi R25,0
	std y+9,R24
	.dbline 1120
;       buff[2] = crc >> 8;
	movw R2,R10
	mov R2,R3
	clr R3
	sbrc R2,7
	com R3
	std y+10,R2
	.dbline 1121
;       buff[3] = crc & 0xff;
	movw R24,R10
	andi R25,0
	std y+11,R24
	.dbline 1122
;       for (ix = CANMSGHDR; ix < CANMAXLEN; ix++)
	ldi R24,4
	mov R10,R24
	xjmp L139
L136:
	.dbline 1123
;          buff[ix] = data[ix - CANMSGHDR];
	mov R30,R10
	clr R31
	sbiw R30,4
	ldd R0,y+31
	ldd R1,y+32
	add R30,R0
	adc R31,R1
	ldd R2,z+0
	movw R24,R28
	adiw R24,8
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
L137:
	.dbline 1122
	inc R10
L139:
	.dbline 1122
	mov R24,R10
	cpi R24,8
	brlo L136
X39:
	.dbline 1125
; 
;       queueTx(id1, id2, id3, id4, CANMAXLEN, buff);
	movw R24,R28
	adiw R24,8
	std y+7,R25
	std y+6,R24
	ldi R24,8
	std y+4,R24
	std y+2,R22
	std y+0,R12
	mov R18,R20
	ldd R16,y+16
	xcall _queueTx
	.dbline 1127
; 
;       bytesLeft = len - (CANMAXLEN - CANMSGHDR);
	ldd R24,y+29
	ldd R25,y+30
	sbiw R24,4
	movw R10,R24
	.dbline 1128
;       id4 = 0;
	clr R22
	xjmp L141
L140:
	.dbline 1132
; 
;       // now just send the rest of the bytes
;       while (bytesLeft > 0)
;       {
	.dbline 1133
;          unsigned int dlen = CANMAXLEN;
	ldi R24,8
	ldi R25,0
	movw R14,R24
	.dbline 1134
;          if (bytesLeft <= dlen)
	cp R24,R10
	cpc R25,R11
	brlo L143
X40:
	.dbline 1135
;          {
	.dbline 1136
;             dlen = bytesLeft;
	movw R14,R10
	.dbline 1137
;             id4 = CANMSG_LAST;
	ldi R22,8
	.dbline 1138
;          }
L143:
	.dbline 1140
; 
;          queueTx(id1, id2, id3, id4, dlen, &data[len - bytesLeft]);
	ldd R2,y+29
	ldd R3,y+30
	sub R2,R10
	sbc R3,R11
	ldd R0,y+31
	ldd R1,y+32
	add R2,R0
	adc R3,R1
	std y+7,R3
	std y+6,R2
	std y+4,R14
	std y+2,R22
	std y+0,R12
	mov R18,R20
	ldd R16,y+16
	xcall _queueTx
	.dbline 1141
;          bytesLeft -= dlen;
	sub R10,R14
	sbc R11,R15
	.dbline 1142
;       }
L141:
	.dbline 1131
	clr R2
	clr R3
	cp R2,R10
	cpc R3,R11
	brlt L140
X41:
	.dbline 1143
;    }
L132:
	.dbline -2
L126:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgsetF0FC
	.dbsym r dlen 14 i
	.dbsym r crc 10 I
	.dbsym r id3 12 c
	.dbsym r id2 20 c
	.dbsym l id1 16 c
	.dbsym l buff 8 A[8:8]c
	.dbsym r id4 22 c
	.dbsym r ix 10 c
	.dbsym r bytesLeft 10 I
	.dbsym l data 31 pc
	.dbsym l len 29 i
	.dbsym l msg 27 c
	.dbsym r dest 22 c
	.dbsym r source 20 c
	.dbend
	.dbfunc e clearRxMessage _clearRxMessage fV
	.dbstruct 0 270 .5
	.dbfield 0 source c
	.dbfield 1 dest c
	.dbfield 2 msg c
	.dbfield 3 rxstart c
	.dbfield 4 datalen i
	.dbfield 6 crc i
	.dbfield 8 rxcount i
	.dbfield 10 data A[260:260]c
	.dbend
;          rxmsg -> R16,R17
	.even
_clearRxMessage::
	.dbline -1
	.dbline 1167
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    clearRxMessage
;  *
;  * SYNOPSYS:
;  *    void clearRxMessage(CanRxMessage *rxmsg)
;  *
;  * DESCRIPTION:
;  *    Marks the given message as unused, so it can be used for a new stream.
;  *
;  * PARAMETERS:
;  *    rxmsg - the message buffer to be marked as unused
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void clearRxMessage(CanRxMessage *rxmsg)
; {
	.dbline 1168
;    if (rxmsg)
	cpi R16,0
	cpc R16,R17
	breq L146
X42:
	.dbline 1169
;       rxmsg->datalen = RXUNUSED;
	ldi R24,65535
	ldi R25,255
	movw R30,R16
	std z+5,R25
	std z+4,R24
L146:
	.dbline -2
L145:
	.dbline 0 ; func end
	ret
	.dbsym r rxmsg 16 pS[.5]
	.dbend
	.dbfunc e getEmptyRxMessage _getEmptyRxMessage fpS[.5]
;          rxmsg -> R22,R23
;             ix -> R20
	.even
_getEmptyRxMessage::
	xcall push_xgsetF000
	.dbline -1
	.dbline 1193
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getEmptyRxMessage
;  *
;  * SYNOPSYS:
;  *    CanRxMessage *getEmptyRxMessage(void)
;  *
;  * DESCRIPTION:
;  *    Finds the first unused message buffer for use by a new stream.
;  *
;  * PARAMETERS:
;  *    None
;  *
;  * OUTPUTS:
;  *    Returns a pointer to the buffer found, or NULL if none found.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; CanRxMessage *getEmptyRxMessage(void)
; {
	.dbline 1195
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L152
L149:
	.dbline 1196
;    {
	.dbline 1197
;       CanRxMessage *rxmsg = &rxMessage[ix];
	mov R18,R20
	clr R19
	ldi R16,270
	ldi R17,1
	xcall empy16s
	movw R22,R16
	ldi R24,<_rxMessage
	ldi R25,>_rxMessage
	add R22,R24
	adc R23,R25
	.dbline 1198
;       if (rxmsg->datalen == RXUNUSED)
	movw R30,R22
	ldd R24,z+4
	ldd R25,z+5
	cpi R24,255
	ldi R26,255
	cpc R25,R26
	brne L153
X43:
	.dbline 1199
;          return rxmsg;
	movw R16,R30
	xjmp L148
L153:
	.dbline 1200
;    }
L150:
	.dbline 1195
	inc R20
L152:
	.dbline 1195
	cpi R20,3
	brlo L149
X44:
	.dbline 1201
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L148:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r rxmsg 22 pS[.5]
	.dbsym r ix 20 c
	.dbend
	.dbfunc e getRxMessageOf _getRxMessageOf fpS[.5]
;          rxmsg -> R22,R23
;             ix -> R20
;            msg -> y+8
;           dest -> R10
;         source -> R12
	.even
_getRxMessageOf::
	xcall push_xgsetF03C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 1229
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getRxMessageOf
;  *
;  * SYNOPSYS:
;  *    CanRxMessage *getRxMessageOf(unsigned char source, unsigned char dest,
;  *                                 unsigned char msg)
;  *
;  * DESCRIPTION:
;  *    Finds the message buffer for the specified stream.
;  *
;  * PARAMETERS:
;  *    source - source address for this stream
;  *    dest - destination address for this stream
;  *    msg - message type for this stream
;  *
;  * OUTPUTS:
;  *    Returns a pointer to the buffer found, or NULL if none found.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; CanRxMessage *getRxMessageOf(unsigned char source, unsigned char dest,
;                              unsigned char msg)
; {
	.dbline 1231
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L159
L156:
	.dbline 1232
;    {
	.dbline 1233
;       CanRxMessage *rxmsg = &rxMessage[ix];
	mov R18,R20
	clr R19
	ldi R16,270
	ldi R17,1
	xcall empy16s
	movw R22,R16
	ldi R24,<_rxMessage
	ldi R25,>_rxMessage
	add R22,R24
	adc R23,R25
	.dbline 1234
;       if (source == rxmsg->source && dest == rxmsg->dest && msg == rxmsg->msg)
	movw R30,R22
	ldd R2,z+0
	cp R12,R2
	brne L160
X45:
	ldd R2,z+1
	cp R10,R2
	brne L160
X46:
	ldd R2,z+2
	ldd R0,y+8
	cp R0,R2
	brne L160
X47:
	.dbline 1235
;       {
	.dbline 1236
;          return rxmsg;
	movw R16,R30
	xjmp L155
L160:
	.dbline 1238
;       }
;    }
L157:
	.dbline 1231
	inc R20
L159:
	.dbline 1231
	cpi R20,3
	brlo L156
X48:
	.dbline 1239
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L155:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r rxmsg 22 pS[.5]
	.dbsym r ix 20 c
	.dbsym l msg 8 c
	.dbsym r dest 10 c
	.dbsym r source 12 c
	.dbend
	.dbfunc e getRxMessageForAddr _getRxMessageForAddr fpS[.5]
;          rxmsg -> R22,R23
;             ix -> R20
;           addr -> R10
	.even
_getRxMessageForAddr::
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 1265
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getRxMessageForAddr
;  *
;  * SYNOPSYS:
;  *    CanRxMessage *getRxMessageForAddr(unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Finds the first message buffer having the specified destination address.
;  *    This is typically used to find a buffer receiving a broadcast buffer,
;  *    so it can be pre-empted by a stream directed to the local address.
;  *
;  * PARAMETERS:
;  *    addr - destination address to be matched
;  *
;  * OUTPUTS:
;  *    Returns a pointer to the buffer found, or NULL if none found.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; CanRxMessage *getRxMessageForAddr(unsigned char addr)
; {
	.dbline 1267
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L166
L163:
	.dbline 1268
;    {
	.dbline 1269
;       CanRxMessage *rxmsg = &rxMessage[ix];
	mov R18,R20
	clr R19
	ldi R16,270
	ldi R17,1
	xcall empy16s
	movw R22,R16
	ldi R24,<_rxMessage
	ldi R25,>_rxMessage
	add R22,R24
	adc R23,R25
	.dbline 1270
;       if (rxmsg->dest == addr)
	movw R30,R22
	ldd R2,z+1
	cp R2,R10
	brne L167
X49:
	.dbline 1271
;          return rxmsg;
	movw R16,R30
	xjmp L162
L167:
	.dbline 1272
;    }
L164:
	.dbline 1267
	inc R20
L166:
	.dbline 1267
	cpi R20,3
	brlo L163
X50:
	.dbline 1273
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L162:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r rxmsg 22 pS[.5]
	.dbsym r ix 20 c
	.dbsym r addr 10 c
	.dbend
	.dbfunc e clearOldRxMessages _clearOldRxMessages fV
;          rxmsg -> R22,R23
;             ix -> R20
;            now -> R10
	.even
_clearOldRxMessages::
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 1297
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    clearOldRxMessages
;  *
;  * SYNOPSYS:
;  *    void clearOldRxMessages(unsigned char now)
;  *
;  * DESCRIPTION:
;  *    Finds all message buffers that have timed out and marks them as unused.
;  *
;  * PARAMETERS:
;  *    now - the current value of the timer tick (in seconds?)
;  *
;  * OUTPUTS:
;  *    None.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void clearOldRxMessages(unsigned char now)
; {
	.dbline 1299
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L173
L170:
	.dbline 1300
;    {
	.dbline 1301
;       CanRxMessage *rxmsg = &rxMessage[ix];
	mov R18,R20
	clr R19
	ldi R16,270
	ldi R17,1
	xcall empy16s
	movw R22,R16
	ldi R24,<_rxMessage
	ldi R25,>_rxMessage
	add R22,R24
	adc R23,R25
	.dbline 1302
;       if (now - rxmsg->rxstart > RXTIMEOUT)
	movw R30,R22
	ldd R2,z+3
	mov R3,R10
	sub R3,R2
	ldi R24,128
	cp R24,R3
	brsh L174
X51:
	.dbline 1303
;          clearRxMessage(rxmsg);
	movw R16,R30
	xcall _clearRxMessage
L174:
	.dbline 1304
;    }
L171:
	.dbline 1299
	inc R20
L173:
	.dbline 1299
	cpi R20,3
	brlo L170
X52:
	.dbline -2
L169:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r rxmsg 22 pS[.5]
	.dbsym r ix 20 c
	.dbsym r now 10 c
	.dbend
	.dbfunc e receiveFrame _receiveFrame fc
;        handler -> R10,R11
;            crc -> R10,R11
;          bcast -> R14
;        handler -> R14,R15
;            now -> R22
;            msg -> y+9
;         source -> y+8
;           last -> R10
;           dest -> y+7
;          first -> y+6
;            len -> R12
;          rxmsg -> R20,R21
;             ix -> R22
;          frame -> y+20
	.even
_receiveFrame::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,10
	.dbline -1
	.dbline 1345
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    receiveFrame
;  *
;  * SYNOPSYS:
;  *    unsigned char receiveFrame(CanFrame* frame)
;  *
;  * DESCRIPTION:
;  *    Processes one CAN frame from the receive buffer.
;  *    This reassembles the frames into messages, then passes each message
;  *    up to the appropriate handler based on the destination address.
;  *
;  *    The basic rule is that we can only receive one message at a time on
;  *    any given stream.  A stream is identified by:
;  *        1. the source address
;  *        2. the destination address
;  *        3. the message type
;  *    The first and last frame on a stream are marked by flags in id4.
;  *
;  *    To ensure that we can listen to several messages at once, we use
;  *    an array of message buffers.  For each frame, we find the appropriate
;  *    message buffer and append the frame to the buffer.  When we receive
;  *    the first frame of a message, we initialize a new message buffer for
;  *    that stream.  When we receive the last frame of a message, we verify
;  *    the message reassembly using the embedded CRC.  If the message can be
;  *    verified, we pass it up to the message handler.  Otherwise, we toss it.
;  *
;  * PARAMETERS:
;  *    frame - the frame to be processed
;  *
;  * OUTPUTS:
;  *    Returns 1 if a message is processed, 0 otherwise.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; unsigned char receiveFrame(CanFrame* frame)
; {
	.dbline 1349
;    CanRxMessage* rxmsg;  // the message buffer to fill
;    unsigned char ix;     // loop counter
; 
;    unsigned char source = ((frame->id1 << 2) | (frame->id2 >> 6))
	ldd R30,y+20
	ldd R31,y+21
	ldd R2,z+1
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	ldd R24,z+0
	lsl R24
	lsl R24
	or R24,R2
	andi R24,63
	std y+8,R24
	.dbline 1351
;                         & CANADDRMASK;
;    unsigned char dest   = frame->id2 & CANADDRMASK;
	ldd R30,y+20
	ldd R31,y+21
	ldd R24,z+1
	andi R24,63
	std y+7,R24
	.dbline 1352
;    unsigned char msg    = frame->id3;
	ldd R30,y+20
	ldd R31,y+21
	ldd R2,z+2
	std y+9,R2
	.dbline 1353
;    unsigned char first  = frame->id4 & CANMSG_FIRST;
	ldd R30,y+20
	ldd R31,y+21
	ldd R24,z+3
	andi R24,16
	std y+6,R24
	.dbline 1354
;    unsigned char last   = frame->id4 & CANMSG_LAST;
	ldd R30,y+20
	ldd R31,y+21
	ldd R24,z+3
	andi R24,8
	mov R10,R24
	.dbline 1355
;    unsigned char len    = frame->len;
	ldd R12,z+4
	.dbline 1356
;    unsigned char now    = getTickCount();
	xcall _getTickCount
	mov R22,R16
	.dbline 1359
; 
;    // if this is a single-frame message, pass it on to handler
;    if (first && last)
	ldd R0,y+6
	tst R0
	breq L177
X53:
	tst R10
	breq L177
X54:
	.dbline 1360
;    {
	.dbline 1361
;       OgpHandler handler = getRxHandler();
	xcall _getRxHandler
	movw R14,R16
	.dbline 1362
;       if (handler != NULL)
	cpi R16,0
	cpc R16,R17
	breq L179
X55:
	.dbline 1363
;          handler(source, dest, msg, frame->len, frame->data);
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,5
	std y+5,R25
	std y+4,R24
	ldd R30,y+20
	ldd R31,y+21
	ldd R2,z+4
	clr R3
	std y+3,R3
	std y+2,R2
	ldd R0,y+9
	std y+0,R0
	ldd R18,y+7
	ldd R16,y+8
	movw R30,R14
	xcall xicallx
L179:
	.dbline 1364
;       return 1;
	ldi R16,1
	xjmp L176
L177:
	.dbline 1368
;    }
; 
;    // find the receive buffer for this stream
;    rxmsg = getRxMessageOf(source, dest, msg);
	ldd R0,y+9
	std y+0,R0
	ldd R18,y+7
	ldd R16,y+8
	xcall _getRxMessageOf
	movw R14,R16
	movw R20,R14
	.dbline 1371
; 
;    // for a new message, get an empty buffer
;    if (first && rxmsg == NULL)
	ldd R0,y+6
	tst R0
	breq L181
X56:
	cpi R16,0
	cpc R16,R17
	brne L181
X57:
	.dbline 1372
;    {
	.dbline 1373
;       clearOldRxMessages(now);
	mov R16,R22
	xcall _clearOldRxMessages
	.dbline 1374
;       rxmsg = getEmptyRxMessage();
	xcall _getEmptyRxMessage
	movw R14,R16
	movw R20,R14
	.dbline 1377
; 
;       // give targetted message priority over broadcast
;       if (rxmsg == NULL && dest == getOgpLocalAddr())
	cpi R16,0
	cpc R16,R17
	brne L183
X58:
	xcall _getOgpLocalAddr
	mov R14,R16
	ldd R0,y+7
	cp R0,R16
	brne L183
X59:
	.dbline 1378
;       {
	.dbline 1379
;          unsigned char bcast = OGP_ADDR_BCAST;
	ldi R24,63
	.dbline 1380
;          rxmsg = getRxMessageForAddr(bcast);
	mov R16,R24
	xcall _getRxMessageForAddr
	movw R14,R16
	movw R20,R14
	.dbline 1381
;       }
L183:
	.dbline 1382
;    }
L181:
	.dbline 1385
; 
;    // if we cannot find a receive buffer, we have to discard
;    if (rxmsg == NULL)
	cpi R20,0
	cpc R20,R21
	brne L185
X60:
	.dbline 1386
;    {
	.dbline 1387
;       canErrors.rxDiscards++;
	lds R24,_canErrors+14
	lds R25,_canErrors+14+1
	adiw R24,1
	sts _canErrors+14+1,R25
	sts _canErrors+14,R24
	.dbline 1388
;       return 0;
	clr R16
	xjmp L176
L185:
	.dbline 1392
;    }
; 
;    // for the first frame, fill in the message info
;    if (first)
	ldd R0,y+6
	tst R0
	brne X71
	xjmp L188
X71:
X61:
	.dbline 1393
;    {
	.dbline 1394
;       rxmsg->source  = source;
	movw R30,R20
	ldd R0,y+8
	std z+0,R0
	.dbline 1395
;       rxmsg->dest    = dest;
	ldd R0,y+7
	std z+1,R0
	.dbline 1396
;       rxmsg->msg     = msg;
	ldd R0,y+9
	std z+2,R0
	.dbline 1397
;       rxmsg->rxstart = now;
	std z+3,R22
	.dbline 1398
;       rxmsg->datalen = frame->data[0] << 8 | frame->data[1];
	ldd R30,y+20
	ldd R31,y+21
	ldd R2,z+6
	ldd R3,z+5
	movw R30,R20
	std z+5,R3
	std z+4,R2
	.dbline 1399
;       rxmsg->crc     = frame->data[2] << 8 | frame->data[3];
	ldd R30,y+20
	ldd R31,y+21
	ldd R2,z+8
	ldd R3,z+7
	movw R30,R20
	std z+7,R3
	std z+6,R2
	.dbline 1402
; 
;       // if first frame is not full length or message is too long, discard
;       if (len != CANMAXLEN || rxmsg->datalen > CANMAXMSG)
	mov R24,R12
	cpi R24,8
	brne L192
X62:
	ldi R24,260
	ldi R25,1
	ldd R2,z+4
	ldd R3,z+5
	cp R24,R2
	cpc R25,R3
	brsh L190
X63:
L192:
	.dbline 1403
;       {
	.dbline 1404
;          clearRxMessage(rxmsg);
	movw R16,R20
	xcall _clearRxMessage
	.dbline 1405
;          canErrors.rxDiscards++;
	lds R24,_canErrors+14
	lds R25,_canErrors+14+1
	adiw R24,1
	sts _canErrors+14+1,R25
	sts _canErrors+14,R24
	.dbline 1406
;          return 0;
	clr R16
	xjmp L176
L190:
	.dbline 1410
;       }
; 
;       // copy the data
;       for (ix = CANMSGHDR; ix < CANMAXLEN; ix++)
	ldi R22,4
	xjmp L197
L194:
	.dbline 1411
;          rxmsg->data[ix - CANMSGHDR] = frame->data[ix];
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,5
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R20
	adiw R24,10
	mov R30,R22
	clr R31
	sbiw R30,4
	add R30,R24
	adc R31,R25
	std z+0,R2
L195:
	.dbline 1410
	inc R22
L197:
	.dbline 1410
	cpi R22,8
	brlo L194
X64:
	.dbline 1413
; 
;       rxmsg->rxcount = CANMAXLEN - CANMSGHDR;
	ldi R24,4
	ldi R25,0
	movw R30,R20
	std z+9,R25
	std z+8,R24
	.dbline 1414
;    }
	xjmp L189
L188:
	.dbline 1418
; 
;    // otherwise just copy the data and increment rxcount
;    else
;    {
	.dbline 1419
;       if (rxmsg->rxcount + len <= CANMAXMSG)
	mov R2,R12
	clr R3
	movw R30,R20
	ldd R4,z+8
	ldd R5,z+9
	add R4,R2
	adc R5,R3
	ldi R24,260
	ldi R25,1
	cp R24,R4
	cpc R25,R5
	brlo L198
X65:
	.dbline 1420
;       {
	.dbline 1421
;          for (ix = 0; ix < len; ix++)
	clr R22
	xjmp L203
L200:
	.dbline 1422
;             rxmsg->data[rxmsg->rxcount + ix] = frame->data[ix];
	mov R2,R22
	clr R3
	movw R30,R20
	ldd R4,z+8
	ldd R5,z+9
	add R4,R2
	adc R5,R3
	movw R24,R30
	adiw R24,10
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,5
	mov R26,R2
	clr R27
	add R26,R24
	adc R27,R25
	ld R2,x
	std z+0,R2
L201:
	.dbline 1421
	inc R22
L203:
	.dbline 1421
	cp R22,R12
	brlo L200
X66:
	.dbline 1423
;       }
L198:
	.dbline 1424
;       rxmsg->rxcount += len;
	movw R22,R20
	subi R22,248  ; offset = 8
	sbci R23,255
	mov R2,R12
	clr R3
	movw R30,R22
	ldd R4,z+0
	ldd R5,z+1
	add R4,R2
	adc R5,R3
	std z+1,R5
	std z+0,R4
	.dbline 1425
;    }
L189:
	.dbline 1428
; 
;    // on the last frame, check the crc and process the message
;    if (last)
	tst R10
	brne X72
	xjmp L204
X72:
X67:
	.dbline 1429
;    {
	.dbline 1430
;       unsigned int crc = getMessageCrc(rxmsg->data, rxmsg->datalen, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R30,R20
	ldd R18,z+4
	ldd R19,z+5
	movw R16,R30
	subi R16,246  ; offset = 10
	sbci R17,255
	xcall _getMessageCrc
	movw R10,R16
	.dbline 1431
;       if (rxmsg->rxcount == rxmsg->datalen && rxmsg->crc == crc)
	movw R30,R20
	ldd R2,z+4
	ldd R3,z+5
	ldd R4,z+8
	ldd R5,z+9
	cp R4,R2
	cpc R5,R3
	brne L206
X68:
	ldd R2,z+6
	ldd R3,z+7
	cp R2,R16
	cpc R3,R17
	brne L206
X69:
	.dbline 1432
;       {
	.dbline 1433
;          OgpHandler handler = getRxHandler();
	xcall _getRxHandler
	movw R10,R16
	.dbline 1434
;          if (handler != NULL)
	cpi R16,0
	cpc R16,R17
	breq L208
X70:
	.dbline 1435
;             handler(source, dest, msg, rxmsg->datalen, rxmsg->data);
	movw R24,R20
	adiw R24,10
	std y+5,R25
	std y+4,R24
	movw R30,R20
	ldd R2,z+4
	ldd R3,z+5
	std y+3,R3
	std y+2,R2
	ldd R0,y+9
	std y+0,R0
	ldd R18,y+7
	ldd R16,y+8
	movw R30,R10
	xcall xicallx
L208:
	.dbline 1436
;          clearRxMessage(rxmsg);
	movw R16,R20
	xcall _clearRxMessage
	.dbline 1437
;          return 1;
	ldi R16,1
	xjmp L176
L206:
	.dbline 1439
;       }
;    }
L204:
	.dbline 1441
; 
;    return 0;
	clr R16
	.dbline -2
L176:
	.dbline 0 ; func end
	adiw R28,10
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r handler 10 pfV
	.dbsym r crc 10 i
	.dbsym r bcast 14 c
	.dbsym r handler 14 pfV
	.dbsym r now 22 c
	.dbsym l msg 9 c
	.dbsym l source 8 c
	.dbsym r last 10 c
	.dbsym l dest 7 c
	.dbsym l first 6 c
	.dbsym r len 12 c
	.dbsym r rxmsg 20 pS[.5]
	.dbsym r ix 22 c
	.dbsym l frame 20 pS[.4]
	.dbend
	.dbfunc e canReceive _canReceive fV
;           done -> R10
;             ix -> R20
	.even
_canReceive::
	xcall push_xgsetF00C
	.dbline -1
	.dbline 1470
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canReceive
;  *
;  * SYNOPSYS:
;  *    void canReceive(void)
;  *
;  * DESCRIPTION:
;  *    Processes CAN frames queued in the receive buffer.
;  *    This just processes until we run out of data, or until a full
;  *    message is received and processed.
;  *
;  *    See receiveFrame() for an explanation of how frames are reassembled
;  *    into messages.
;  *
;  * PARAMETERS:
;  *    None
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void canReceive(void)
; {
	.dbline 1472
;    unsigned char ix;        // loop counter
;    unsigned char done = 0;  // counts how many full messages processed
	clr R10
	.dbline 1474
; 
;    for (ix = 0; ix < RXBLEN && (rxwp != rxrp) && !done; ix++)
	clr R20
	xjmp L214
L211:
	.dbline 1475
;    {
	.dbline 1476
;       done = receiveFrame(&rxbuff[rxIndex(rxrp)]);
	lds R24,_rxrp
	cpi R24,36
	brsh L215
X73:
	mov R22,R24
	clr R23
	xjmp L216
L215:
	lds R22,_rxrp
	clr R23
	subi R22,36
	sbci R23,0
L216:
	ldi R16,13
	ldi R17,0
	movw R18,R22
	xcall empy16s
	movw R2,R16
	ldi R24,<_rxbuff
	ldi R25,>_rxbuff
	add R2,R24
	adc R3,R25
	movw R16,R2
	xcall _receiveFrame
	mov R10,R16
	.dbline 1477
;       incRx(rxrp);
	lds R24,_rxrp
	cpi R24,71
	brsh L217
X74:
	mov R22,R24
	clr R23
	subi R22,255  ; offset = 1
	sbci R23,255
	xjmp L218
L217:
	clr R22
	clr R23
L218:
	sts _rxrp,R22
	.dbline 1478
;    }
L212:
	.dbline 1474
	inc R20
L214:
	.dbline 1474
	cpi R20,36
	brsh L220
X75:
	lds R2,_rxrp
	lds R3,_rxwp
	cp R3,R2
	breq L220
X76:
	tst R10
	breq L211
X77:
L220:
	.dbline 1481
; 
;    // signal the OS if not empty
;    if (rxwp != rxrp)
	lds R2,_rxrp
	lds R3,_rxwp
	cp R3,R2
	breq L221
X78:
	.dbline 1482
;       osSignal(canTaskID);
	lds R16,_canTaskID
	xcall _osSignal
L221:
	.dbline -2
L210:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r done 10 c
	.dbsym r ix 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\candrv.c
_rxMessage:
	.blkb 810
	.dbsym s rxMessage _rxMessage A[810:3]S[.5]
_canErrors:
	.blkb 18
	.dbstruct 0 18 .6
	.dbfield 0 ackErr i
	.dbfield 2 formErr i
	.dbfield 4 crcErr i
	.dbfield 6 stuffErr i
	.dbfield 8 bitErr i
	.dbfield 10 genErr i
	.dbfield 12 ovrErr i
	.dbfield 14 rxDiscards i
	.dbfield 16 txDiscards i
	.dbend
	.dbsym s canErrors _canErrors S[.6]
_txbuff:
	.blkb 832
	.dbsym s txbuff _txbuff A[832:64]S[.4]
_rxbuff:
	.blkb 468
	.dbsym s rxbuff _rxbuff A[468:36]S[.4]
	.area lit(rom, con, rel)
L52:
	.byte 'a,58,37,'u,32,'f,58,37,'u,32,'c,58,37,'u,32,'s
	.byte 58,37,'u,32,'b,58,37,'u,32,'g,58,37,'u,32,'r,58
	.byte 37,'u,32,'r,'x,'d,58,37,'u,32,'t,'x,'d,58,37,'u
	.byte 10,0
; }
; 
