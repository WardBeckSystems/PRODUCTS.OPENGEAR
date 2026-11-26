	.module candrv.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.area vector(rom, abs)
	.org 72
	jmp _canISR
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
_rxrp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e rxrp _rxrp c
_rxwp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e rxwp _rxwp c
_txrp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e txrp _txrp c
_txwp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e txwp _txwp c
_rxCount::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e rxCount _rxCount i
_txCount::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e txCount _txCount i
_localAddr::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e localAddr _localAddr c
_rxAddr::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e rxAddr _rxAddr A[4:4]c
_txmob::
	.blkb 1
	.area idata
	.byte 10
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e txmob _txmob c
_txState::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym e txState _txState c
_rxHandler:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbsym s rxHandler _rxHandler pfV
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbfunc e canInit _canInit fV
;             ix -> R20
;           addr -> R10
	.even
_canInit::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 265
; // Filename: candrv.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
; //                                                                          
; // Description:
; //      Driver for CAN communications on the Atmel AT90CAN128.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <string.h>
; #ifndef BOOT_AVR
;    #include <stdio.h>
; #endif
; 
; #include "common/binio.h"
; #include "common/candrv.h"
; #include "common/clock.h"
; #include "common/crc16.h"
; 
; // this is the interrupt
; #pragma interrupt_handler canISR:iv_CAN
; 
; /*** CONSTANT DEFINITIONS     ***/
; // maximum length of CAN frame
; #define CANMAXLEN        8
; 
; // length of header for multiframe messages
; #define CANMSGHDR        4
; 
; // maximum length of CAN message
; #define CANMAXMSG      260
; 
; // mask limiting CAN address to 6 bits
; #define CANADDRMASK    0x3f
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
; // macros relating to the address / message type mapping
; #define ADDRESS_MASK  0x3f   // addresses are 6 bits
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
;    unsigned int discards;  // discarded frames
; } CanErrors;
; 
; // the size of the receive buffer in frames (power of two)
; #define RXBLEN   32
; #define RXBMSK   (RXBLEN - 1)
; 
; // receive buffer with read and write pointer
; CanFrame rxbuff[RXBLEN];
; unsigned char rxrp = 0;
; unsigned char rxwp = 0;
; 
; // the size of the transmit buffer in frames (power of two)
; #define TXBLEN   64
; #define TXBMSK   (TXBLEN - 1)
; 
; // transmit buffer with read and write pointer
; CanFrame txbuff[TXBLEN];
; unsigned char txrp = 0;
; unsigned char txwp = 0;
; 
; unsigned int rxCount = 0;
; unsigned int txCount = 0;
; 
; // the local address (source address for transmitted frames)
; unsigned char localAddr = 0;
; 
; // the addresses that we are listening on
; #define RX_TABLE_SIZE 4
; unsigned char rxAddr[RX_TABLE_SIZE] =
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
; unsigned char txmob = FIRST_TX_MOB;
; unsigned char txState = CANTX_IDLE;
; 
; // used to indicate a receive buffer is unused
; #define RXUNUSED  0xffff
; 
; // receive timeout (what units?)
; #define RXTIMEOUT   128
; 
; // message buffers for reconstruction of fragmented messages
; #define RXMLEN    4
; static CanRxMessage rxMessage[RXMLEN];
; 
; // callback function to handle received messages
; static CanRxHandler rxHandler = NULL;
; 
; /*** FUNCTION PROTOTYPES     ***/
; void canResetMob(unsigned char mob);
; static void startTx(unsigned char mob);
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
;  *    Glenn Greig (07 Sept 2007)
;  *       Changed SMP to 0 to fix bus sampling errors in recent AVR chips.
;  ****************************************************************************/
; void canInit(unsigned char addr)
; {
	.dbline 272
;    unsigned char ix;          // loop variable
; 
;    // make sure the receive and transmit buffers are empty
; //**/   canClearErrors();
; 
;    // clear the receive message buffers
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L9
L6:
	.dbline 273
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
L7:
	.dbline 272
	inc R20
L9:
	.dbline 272
	cpi R20,4
	brlo L6
X0:
	.dbline 276
; 
;    // initialize the CAN controller
;    CANGIE = 0;
	clr R2
	sts 219,R2
	.dbline 277
;    CAN_CONTROLLER_RESET;
	.dbline 277
	lds R24,216
	ori R24,1
	sts 216,R24
	.dbline 277
	.dbline 277
	.dbline 280
; 
;    // Set up the CAN bus timing for 1 Mbps
;    CAN_SET_TIME1(0);          // prescaler
	.dbline 280
	sts 226,R2
	.dbline 280
	.dbline 280
	.dbline 281
;    CAN_SET_TIME2(2, 0);       // propagation, re-synch jump width
	.dbline 281
	ldi R24,4
	sts 227,R24
	.dbline 281
	.dbline 281
	.dbline 282
;    CAN_SET_TIME3(1, 1, 0);    // phase 1, phase 2, sampling point
	.dbline 282
	ldi R24,18
	sts 228,R24
	.dbline 282
	.dbline 282
	.dbline 285
; 
;    // Make sure we are not in loopback mode
;    CANDIR  |= CANLPBKPIN;     // micro to talk to CAN txcvr
	sbi 0xa,7
	.dbline 286
;    CANPORT &= CANLPBKPIN;     // CAN txcvr not in loopback
	in R24,0xb
	andi R24,128
	out 0xb,R24
	.dbline 289
; 
;    // clear all mob registers and allow them to interrupt
;    for (ix = 0; ix < MOB_COUNT; ix++)
	clr R20
	xjmp L14
L11:
	.dbline 290
;    {
	.dbline 291
;       canResetMob(ix);
	mov R16,R20
	xcall _canResetMob
	.dbline 292
;       CAN_CHANNEL_IT_ENABLE(ix);
	.dbline 292
	cpi R20,8
	brsh L15
X1:
	ldi R16,1
	mov R17,R20
	xcall lsl8
	lds R2,222
	or R2,R16
	sts 222,R2
	xjmp L16
L15:
	mov R17,R20
	subi R17,8
	ldi R16,1
	xcall lsl8
	lds R2,223
	or R2,R16
	sts 223,R2
L16:
	.dbline 292
	.dbline 292
	.dbline 293
;    }
L12:
	.dbline 289
	inc R20
L14:
	.dbline 289
	cpi R20,15
	brlo L11
X2:
	.dbline 296
; 
;    // set the address to be used for outgoing messages
;    canSetLocalAddr(addr);
	mov R16,R10
	xcall _canSetLocalAddr
	.dbline 299
; 
;    // listen for messages on the local address
;    canAddRxAddress(addr);
	mov R16,R10
	xcall _canAddRxAddress
	.dbline 302
; 
;    // finally set up all the interrupts
;    CAN_TX_IT_ENABLE;          // enable tx interrupts
	.dbline 302
	lds R24,219
	ori R24,16
	sts 219,R24
	.dbline 302
	.dbline 302
	.dbline 303
;    CAN_RX_IT_ENABLE;          // enable rx interrupts
	.dbline 303
	lds R24,219
	ori R24,32
	sts 219,R24
	.dbline 303
	.dbline 303
	.dbline 304
;    CAN_ERG_IT_ENABLE          // enable general error interrupt
	.dbline 304
	lds R24,219
	ori R24,2
	sts 219,R24
	.dbline 304
	.dbline 305
;    CAN_ERCH_IT_ENABLE;        // enable mob-specific error interrupt
	.dbline 305
	lds R24,219
	ori R24,8
	sts 219,R24
	.dbline 305
	.dbline 305
	.dbline 306
;    CAN_CONTROLLER_ENABLE;     // enable the CAN controller
	.dbline 306
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline 306
	.dbline 306
	.dbline 307
;    CAN_IT_ENABLE;             // enable CAN interrupts
	.dbline 307
	lds R24,219
	ori R24,128
	sts 219,R24
	.dbline 307
	.dbline 307
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r ix 20 c
	.dbsym r addr 10 c
	.dbend
	.dbfunc s enableRxMob _enableRxMob fV
;           addr -> R18
;            mob -> R16
	.even
_enableRxMob:
	.dbline -1
	.dbline 331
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
	.dbline 332
;    CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 333
;    DISABLE_CHANNEL;
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 336
; 
;    // accept only messages with the specified destination address
;    CANIDT1   = 0;
	clr R2
	sts 243,R2
	.dbline 337
;    CANIDT2   = addr & CANADDRMASK;
	mov R24,R18
	andi R24,63
	sts 242,R24
	.dbline 338
;    CANIDT3   = 0;
	sts 241,R2
	.dbline 339
;    CANIDT4   = 0;
	sts 240,R2
	.dbline 341
; 
;    CANIDM1   = 0;
	sts 247,R2
	.dbline 342
;    CANIDM2   = CANADDRMASK;
	ldi R24,63
	sts 246,R24
	.dbline 343
;    CANIDM3   = 0;
	sts 245,R2
	.dbline 344
;    CANIDM4   = 0;
	sts 244,R2
	.dbline 347
; 
;    // use extended identifier
;    CANCDMOB = BIT(IDE);
	ldi R24,16
	sts 239,R24
	.dbline 350
; 
;    // clear status reg
;    CANSTMOB = 0;
	sts 238,R2
	.dbline 352
;    // enable rx on this mob
;    ENABLE_CHANNEL_RX;
	.dbline 352
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 352
	lds R24,239
	ori R24,128
	sts 239,R24
	.dbline 352
	.dbline 352
	.dbline -2
L17:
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
	.dbline 376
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
	.dbline 377
;    char sreg = SREG;
	in R10,0x3f
	.dbline 378
;    CLI();
	cli
	.dbline 382
; 
;    // disable the channel and clear the status register
;    // must do this with interrupts disabled
;    CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 383
;    DISABLE_CHANNEL;
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 384
;    CANSTMOB = 0;
	clr R2
	sts 238,R2
	.dbline 386
; 
;    SEI();
	sei
	.dbline -2
L18:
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
	.dbline 411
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
	.dbline 413
;    char ix;
;    for (ix = 0; ix < RX_TABLE_SIZE; ix++)
	clr R20
	xjmp L23
L20:
	.dbline 414
;    {
	.dbline 415
;       if (rxAddr[ix] == addr)
	ldi R24,<_rxAddr
	ldi R25,>_rxAddr
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	cp R2,R16
	brne L24
X3:
	.dbline 416
;          return ix;
	mov R16,R20
	xjmp L19
L24:
	.dbline 417
;    }
L21:
	.dbline 413
	inc R20
L23:
	.dbline 413
	cpi R20,4
	brlo L20
X4:
	.dbline 418
;    return RX_TABLE_SIZE;
	ldi R16,4
	.dbline -2
L19:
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
	.dbline 442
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
	.dbline 446
;    char ix;     // loop variable
; 
;    // make sure the address is valid
;    addr &= CANADDRMASK;
	andi R22,63
	.dbline 449
; 
;    // if this is an invalid address, return failure
;    if (addr == CANADDR_NONE)
	brne L27
X5:
	.dbline 450
;    {
	.dbline 451
;       return FALSE;
	clr R16
	xjmp L26
L27:
	.dbline 455
;    }
; 
;    // if we are already subscribed, return success
;    ix = findRxAddress(addr);
	mov R16,R22
	xcall _findRxAddress
	mov R20,R16
	.dbline 456
;    if (ix < RX_TABLE_SIZE)
	cpi R16,4
	brsh L29
X6:
	.dbline 457
;    {
	.dbline 458
;       return TRUE;
	ldi R16,1
	xjmp L26
L29:
	.dbline 462
;    }
; 
;    // find an unused receiver - if none, return failure
;    ix = findRxAddress(CANADDR_NONE);
	clr R16
	xcall _findRxAddress
	mov R20,R16
	.dbline 463
;    if (ix == RX_TABLE_SIZE)
	cpi R16,4
	brne L31
X7:
	.dbline 464
;    {
	.dbline 465
;       return FALSE;
	clr R16
	xjmp L26
L31:
	.dbline 469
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
	.dbline 470
;    enableRxMob(FIRST_RX_MOB + 2 * ix,     addr);
	mov R18,R22
	mov R16,R20
	lsl R16
	xcall _enableRxMob
	.dbline 471
;    enableRxMob(FIRST_RX_MOB + 2 * ix + 1, addr);
	mov R18,R22
	mov R16,R20
	lsl R16
	subi R16,255    ; addi 1
	xcall _enableRxMob
	.dbline 473
; 
;    return TRUE;
	ldi R16,1
	.dbline -2
L26:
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
	.dbline 497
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
	.dbline 501
;    char ix;  // loop variable
; 
;    // make sure the address is valid
;    addr &= CANADDRMASK;
	andi R20,63
	.dbline 504
; 
;    // find the entry, and remove it
;    ix = findRxAddress(addr);
	mov R16,R20
	xcall _findRxAddress
	mov R20,R16
	.dbline 505
;    if (ix < RX_TABLE_SIZE)
	cpi R16,4
	brsh L34
X8:
	.dbline 506
;    {
	.dbline 507
;       rxAddr[ix] = CANADDR_NONE;
	ldi R24,<_rxAddr
	ldi R25,>_rxAddr
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 508
;       disableRxMob(FIRST_RX_MOB + 2 * ix);
	lsl R16
	xcall _disableRxMob
	.dbline 509
;       disableRxMob(FIRST_RX_MOB + 2 * ix + 1);
	mov R16,R20
	lsl R16
	subi R16,255    ; addi 1
	xcall _disableRxMob
	.dbline 510
;    }
L34:
	.dbline -2
L33:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbsym r addr 20 c
	.dbend
	.dbfunc e canResetMob _canResetMob fV
;            mob -> R16
	.even
_canResetMob::
	.dbline -1
	.dbline 571
; }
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
;    // reset read and write pointers (synchronized)
;    unsigned char sreg = SREG;
;    CLI();
;    rxrp = 0;
;    rxwp = 0;
;    txrp = 0;
;    txwp = 0;
;    SREG = sreg;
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
	.dbline 572
;    CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 574
; 
;    CANCDMOB  = 0;  // clear control and DLC reg
	clr R2
	sts 239,R2
	.dbline 575
;    CANSTMOB  = 0;  // clear status reg
	sts 238,R2
	.dbline 576
;    CANIDT1   = 0;  // clear ID tag regs
	sts 243,R2
	.dbline 577
;    CANIDT2   = 0;
	sts 242,R2
	.dbline 578
;    CANIDT3   = 0;
	sts 241,R2
	.dbline 579
;    CANIDT4   = 0;
	sts 240,R2
	.dbline 580
;    CANIDM1   = 0;  // clear ID mask for tag regs
	sts 247,R2
	.dbline 581
;    CANIDM2   = 0;
	sts 246,R2
	.dbline 582
;    CANIDM3   = 0;
	sts 245,R2
	.dbline 583
;    CANIDM4   = 0;
	sts 244,R2
	.dbline -2
L36:
	.dbline 0 ; func end
	ret
	.dbsym r mob 16 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
L38:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
	.dbfunc e canISR _canISR fV
	.dbstruct 0 13 .2
	.dbfield 0 id1 c
	.dbfield 1 id2 c
	.dbfield 2 id3 c
	.dbfield 3 id4 c
	.dbfield 4 len c
	.dbfield 5 data A[8:8]c
	.dbend
	.dbsym s ackErrSinceTx L38 c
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
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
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
	.dbline 607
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
	.dbline 616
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
	.dbline 617
;    if (cangit)
	breq L39
X9:
	.dbline 618
;    {
	.dbline 621
;       // increment the error count and clear the interrupt
; 
;       CANGIT |= cangit;
	lds R2,218
	or R2,R20
	sts 218,R2
	.dbline 622
;       return;
	xjmp L37
L39:
	.dbline 626
;    }
; 
;    // see what channel to process (highest priority mob)
;    hpmob = CANHPMOB >> HPMOB;
	lds R24,236
	swap R24
	andi R24,#0x0F
	std y+0,R24
	.dbline 629
; 
;    // if no mob has interrupted, return
;    if (hpmob >= CANMOBS)
	cpi R24,15
	brlo L41
X10:
	.dbline 630
;       return;
	xjmp L37
L41:
	.dbline 633
; 
;    // save current can page in case it is in use by mainline
;    canpage = CANPAGE;
	lds R10,237
	.dbline 636
; 
;    // set the page to the mob that interrupted
;    CAN_SET_CHANNEL(hpmob);
	ldd R24,y+0
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 639
; 
;    // reason for the interrupt is in CANSTMOB
;    canstmob = CANSTMOB;
	lds R20,238
	.dbline 640
;    CANSTMOB = 0;
	clr R2
	sts 238,R2
	.dbline 643
; 
;    // receive interrupt
;    if (canstmob & BIT(RXOK))
	sbrs R20,5
	rjmp L43
X11:
	.dbline 644
;    {
	.dbline 645
;       rxCount++;
	lds R24,_rxCount
	lds R25,_rxCount+1
	adiw R24,1
	sts _rxCount+1,R25
	sts _rxCount,R24
	.dbline 648
; 
;       // if there is room in the rx buffer, store the frame
;       if (rxwp - rxrp < RXBLEN)
	lds R2,_rxrp
	lds R24,_rxwp
	sub R24,R2
	cpi R24,32
	brlo X19
	xjmp L45
X19:
X12:
	.dbline 649
;       {
	.dbline 650
;          CanFrame *frame = &rxbuff[rxwp & RXBMSK];
	lds R24,_rxwp
	andi R24,31
	ldi R25,13
	mul R25,R24
	movw R12,R0
	ldi R24,<_rxbuff
	ldi R25,>_rxbuff
	add R12,R24
	adc R13,R25
	.dbline 652
;          unsigned char ix, len;
;          frame->id1 = CANIDT1;
	lds R2,243
	movw R30,R12
	std z+0,R2
	.dbline 653
;          frame->id2 = CANIDT2;
	lds R2,242
	std z+1,R2
	.dbline 654
;          frame->id3 = CANIDT3;
	lds R2,241
	std z+2,R2
	.dbline 655
;          frame->id4 = CANIDT4;
	lds R2,240
	std z+3,R2
	.dbline 656
;          frame->len = CANCDMOB & DLC_MSK;
	lds R24,239
	andi R24,15
	std z+4,R24
	.dbline 657
;          len = frame->len;
	ldd R22,z+4
	.dbline 658
;          for (ix = 0; ix < len; ix++)
	clr R14
	xjmp L50
L47:
	.dbline 659
;             frame->data[ix] = CANMSG;
	movw R24,R12
	adiw R24,5
	mov R30,R14
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L48:
	.dbline 658
	inc R14
L50:
	.dbline 658
	cp R14,R22
	brlo L47
X13:
	.dbline 662
; 
;          // increment the write pointer
;          rxwp++;
	lds R24,_rxwp
	subi R24,255    ; addi 1
	sts _rxwp,R24
	.dbline 663
;       }
L45:
	.dbline 666
; 
;       // reenable this receiver
;       ENABLE_CHANNEL_RX;
	.dbline 666
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 666
	lds R24,239
	ori R24,128
	sts 239,R24
	.dbline 666
	.dbline 666
	.dbline 667
;    }
L43:
	.dbline 670
; 
;    // transmit interrupt
;    if (canstmob & BIT(TXOK))
	sbrs R20,6
	rjmp L51
X14:
	.dbline 671
;    {
	.dbline 672
;       txCount++;
	lds R24,_txCount
	lds R25,_txCount+1
	adiw R24,1
	sts _txCount+1,R25
	sts _txCount,R24
	.dbline 673
;       ackErrSinceTx = 0;
	clr R2
	sts L38,R2
	.dbline 675
; 
;       if (txwp != txrp)
	lds R2,_txrp
	lds R3,_txwp
	cp R3,R2
	breq L53
X15:
	.dbline 676
;          startTx(hpmob);
	ldd R16,y+0
	xcall _startTx
	xjmp L54
L53:
	.dbline 678
;       else
;          txState = CANTX_IDLE;
	clr R2
	sts _txState,R2
L54:
	.dbline 679
;    }
L51:
	.dbline 682
; 
;    // if it is an error, just increment the error count
;    if (canstmob & MOB_ERROR)
	mov R24,R20
	andi R24,31
	breq L55
X16:
	.dbline 683
;    {
	.dbline 684
;       if (canstmob & BIT(AERR))
	sbrs R20,0
	rjmp L57
X17:
	.dbline 685
;       {
	.dbline 688
;          // if nobody is listening, flush the tx queue and turn off
;          // the transmit mob to eliminate the error interrupts
;          if (++ackErrSinceTx > ACKERR_LIMIT)
	lds R24,L38
	subi R24,255    ; addi 1
	mov R2,R24
	sts L38,R2
	ldi R24,10
	cp R24,R2
	brsh L59
X18:
	.dbline 689
;          {
	.dbline 690
;             DISABLE_CHANNEL;
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 691
;             ackErrSinceTx = 0;
	clr R2
	sts L38,R2
	.dbline 692
;             txrp = txwp;
	lds R2,_txwp
	sts _txrp,R2
	.dbline 693
;             txState = CANTX_IDLE;
	clr R2
	sts _txState,R2
	.dbline 694
;          }
L59:
	.dbline 695
;       }
L57:
	.dbline 696
;    }
L55:
	.dbline 699
; 
;    // restore CANPAGE
;    CANPAGE = canpage;
	sts 237,R10
	.dbline -2
L37:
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
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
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
	.dbsym r frame 12 pS[.2]
	.dbsym r ix 14 c
	.dbsym r canpage 10 c
	.dbsym r cangit 20 c
	.dbsym l hpmob 0 c
	.dbsym r canstmob 20 c
	.dbend
	.dbfunc e canSetLocalAddr _canSetLocalAddr fV
;           addr -> R16
	.even
_canSetLocalAddr::
	.dbline -1
	.dbline 723
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canSetLocalAddr
;  *
;  * SYNOPSYS:
;  *    void canSetLocalAddr(unsigned char addr)
;  *
;  * DESCRIPTION:
;  *    Sets the local address - source address for outgoing messages.
;  *
;  * PARAMETERS:
;  *    addr - the new value of the local address.
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; void canSetLocalAddr(unsigned char addr)
; {
	.dbline 724
;    localAddr = addr & ADDRESS_MASK;
	mov R24,R16
	andi R24,63
	sts _localAddr,R24
	.dbline -2
L61:
	.dbline 0 ; func end
	ret
	.dbsym r addr 16 c
	.dbend
	.dbfunc e canTxSpace _canTxSpace fi
;          avail -> R16
;           size -> R16,R17
	.even
_canTxSpace::
	.dbline -1
	.dbline 748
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
	.dbline 749
;    unsigned char avail = TXBLEN - (txwp - txrp);
	lds R2,_txrp
	lds R3,_txwp
	sub R3,R2
	ldi R16,64
	sub R16,R3
	.dbline 750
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
	.dbline 752
;    // correct for overhead on multiframe messages
;    if (size > CANMAXLEN)
	ldi R24,8
	ldi R25,0
	cp R24,R2
	cpc R25,R3
	brge L63
X20:
	.dbline 753
;       size -= 4;
	subi R16,4
	sbci R17,0
L63:
	.dbline 754
;    return size;
	.dbline -2
L62:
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
	.dbline 779
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canSetRxHandler
;  *
;  * SYNOPSYS:
;  *    void canSetRxHandler(CanRxHandler handler)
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
; void canSetRxHandler(CanRxHandler handler)
; {
	.dbline 780
;    rxHandler = handler;
	sts _rxHandler+1,R17
	sts _rxHandler,R16
	.dbline -2
L65:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbfunc s startTx _startTx fV
;            len -> R20
;          frame -> R22,R23
;             ix -> R10
;            mob -> R16
	.even
_startTx:
	xcall push_xgsetF00C
	.dbline -1
	.dbline 805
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
	.dbline 807
;    // if there is something to send, put it in the tx mob
;    if (txwp != txrp)
	lds R2,_txrp
	lds R3,_txwp
	cp R3,R2
	brne X23
	xjmp L67
X23:
X21:
	.dbline 808
;    {
	.dbline 809
;       CanFrame *frame = &txbuff[txrp & TXBMSK];
	mov R24,R2
	andi R24,63
	ldi R25,13
	mul R25,R24
	movw R22,R0
	ldi R24,<_txbuff
	ldi R25,>_txbuff
	add R22,R24
	adc R23,R25
	.dbline 812
;       unsigned char ix, len;
; 
;       CAN_SET_CHANNEL(mob);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 815
; 
;       // copy the identifier
;       CANIDT1 = frame->id1;
	movw R30,R22
	ldd R2,z+0
	sts 243,R2
	.dbline 816
;       CANIDT2 = frame->id2;
	ldd R2,z+1
	sts 242,R2
	.dbline 817
;       CANIDT3 = frame->id3;
	ldd R2,z+2
	sts 241,R2
	.dbline 818
;       CANIDT4 = frame->id4;
	ldd R2,z+3
	sts 240,R2
	.dbline 821
; 
;       // copy the data
;       len = frame->len & DLC_MSK;
	ldd R20,z+4
	andi R20,15
	.dbline 822
;       for (ix = 0; ix < len; ix++)
	clr R10
	xjmp L72
L69:
	.dbline 823
;          CANMSG = frame->data[ix];
	movw R24,R22
	adiw R24,5
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 250,R2
L70:
	.dbline 822
	inc R10
L72:
	.dbline 822
	cp R10,R20
	brlo L69
X22:
	.dbline 826
; 
;       // set length plus use extended identifier
;       CANCDMOB = BIT(IDE) | len;
	mov R24,R20
	ori R24,16
	sts 239,R24
	.dbline 829
; 
;       // set it to transmit
;       ENABLE_CHANNEL_TX;
	.dbline 829
	lds R24,239
	andi R24,63
	sts 239,R24
	.dbline 829
	lds R24,239
	ori R24,64
	sts 239,R24
	.dbline 829
	.dbline 829
	.dbline 832
; 
;       // increment the read pointer
;       txrp++;
	lds R24,_txrp
	subi R24,255    ; addi 1
	sts _txrp,R24
	.dbline 835
; 
;       // indicate that we are busy
;       txState = CANTX_BUSY;
	ldi R24,1
	sts _txState,R24
	.dbline 836
;    }
L67:
	.dbline -2
L66:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r len 20 c
	.dbsym r frame 22 pS[.2]
	.dbsym r ix 10 c
	.dbsym r mob 16 c
	.dbend
	.dbfunc e queueTx _queueTx fV
;             ix -> <dead>
;          frame -> R20,R21
;           data -> y+16
;            len -> R10
;            id4 -> y+12
;            id3 -> y+10
;            id2 -> R12
;            id1 -> R14
	.even
_queueTx::
	xcall push_xgset30FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	ldd R10,y+14
	.dbline -1
	.dbline 868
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
	.dbline 870
;    // do nothing if queue is full (should not be, caller did space check)
;    if (txwp - txrp < TXBLEN)
	lds R2,_txrp
	lds R24,_txwp
	sub R24,R2
	cpi R24,64
	brsh L74
X24:
	.dbline 871
;    {
	.dbline 875
;       CanFrame* frame;      // frame we are writing to
;       unsigned char ix;     // loop index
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
	.dbline 876
;       frame->id1 = id1;
	movw R30,R20
	std z+0,R14
	.dbline 877
;       frame->id2 = id2;
	std z+1,R12
	.dbline 878
;       frame->id3 = id3;
	ldd R0,y+10
	std z+2,R0
	.dbline 879
;       frame->id4 = id4;
	ldd R0,y+12
	std z+3,R0
	.dbline 880
;       frame->len = len;
	std z+4,R10
	.dbline 882
; 
;       memcpy(frame->data, data, len);
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	ldd R18,y+16
	ldd R19,y+17
	movw R16,R30
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _memcpy
	.dbline 885
; 
;       // increment the write pointer
;       txwp++;
	lds R24,_txwp
	subi R24,255    ; addi 1
	sts _txwp,R24
	.dbline 886
;    }
L74:
	.dbline 889
; 
;    // prime the transmitter
;    if (txState == CANTX_IDLE)
	lds R2,_txState
	tst R2
	brne L76
X25:
	.dbline 890
;       startTx(txmob);
	lds R16,_txmob
	xcall _startTx
L76:
	.dbline -2
L73:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym l ix 3 c
	.dbsym r frame 20 pS[.2]
	.dbsym l data 16 pc
	.dbsym r len 10 c
	.dbsym l id4 12 c
	.dbsym l id3 10 c
	.dbsym r id2 12 c
	.dbsym r id1 14 c
	.dbend
	.dbfunc e canSend _canSend fc
;           dlen -> R14,R15
;             ix -> <dead>
;            crc -> R10,R11
;           buff -> y+8
;            id3 -> R12
;            id2 -> R20
;            id1 -> y+16
;            id4 -> R22
;      bytesLeft -> R10,R11
;           data -> y+29
;            len -> y+27
;            msg -> R10
;           dest -> R20
	.even
_canSend::
	xcall push_xgsetF0FC
	mov R10,R18
	mov R20,R16
	sbiw R28,17
	.dbline -1
	.dbline 923
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    canSend
;  *
;  * SYNOPSYS:
;  *    unsigned char canSend(unsigned char dest, unsigned char msg,
;  *                          unsigned int len,   unsigned char *data)
;  *
;  * DESCRIPTION:
;  *    Sends the specified message to the destination address.
;  *    Really it just queues it up to be sent.
;  *    If the message cannot be sent, then nothing is queued.
;  *
;  * PARAMETERS:
;  *    dest - destination address for the message
;  *    msg  - message type
;  *    len  - message length in bytes
;  *    data - the message body
;  *
;  * OUTPUTS:
;  *    Returns CANERR_OK on success
;  *    Returns CANERR_NOSPACE if there is not enough space in the queue
;  *    Returns CANERR_TOOLONG if message is too long
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 Feb 2005)
;  *       Created.
;  ****************************************************************************/
; unsigned char canSend(unsigned char dest, unsigned char msg,
;                       unsigned int len,   unsigned char *data)
; {
	.dbline 933
;    unsigned char id1;             // id bytes for this message
;    unsigned char id2;
;    unsigned char id3;
;    unsigned char id4;
;    unsigned char ix;              // loop index
;    int crc;                       // message crc
;    unsigned char buff[CANMAXLEN]; // buffer for first message
;    int bytesLeft;                 // how many bytes left to send
; 
;    if (len > CANMAXMSG)
	ldi R24,260
	ldi R25,1
	ldd R0,y+27
	ldd R1,y+28
	cp R24,R0
	cpc R25,R1
	brsh L79
X26:
	.dbline 934
;       return CANERR_TOOLONG;
	ldi R16,3
	xjmp L78
L79:
	.dbline 936
; 
;    if (len > canTxSpace())
	xcall _canTxSpace
	ldd R0,y+27
	ldd R1,y+28
	cp R16,R0
	cpc R17,R1
	brsh L81
X27:
	.dbline 937
;       return CANERR_NOSPACE;
	ldi R16,2
	xjmp L78
L81:
	.dbline 940
; 
;    // initialize the id bytes
;    id1 = (localAddr & CANADDRMASK) >> 2;
	lds R24,_localAddr
	andi R24,63
	lsr R24
	lsr R24
	std y+16,R24
	.dbline 941
;    id2 = (localAddr << 6) | (dest & CANADDRMASK);
	mov R24,R20
	andi R24,63
	lds R20,_localAddr
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	or R20,R24
	.dbline 942
;    id3 = msg;
	mov R12,R10
	.dbline 943
;    id4 = 0;
	clr R22
	.dbline 946
; 
;    // if it is a short message, just send it
;    if (len <= CANMAXLEN)
	ldi R24,8
	ldi R25,0
	ldd R0,y+27
	ldd R1,y+28
	cp R24,R0
	cpc R25,R1
	brlo L83
X28:
	.dbline 947
;    {
	.dbline 949
;       // short message is both first and last frame
;       id4 = CANMSG_FIRST | CANMSG_LAST;
	ldi R22,24
	.dbline 950
;       queueTx(id1, id2, id3, id4, len, data);
	ldd R0,y+29
	ldd R1,y+30
	std y+7,R1
	std y+6,R0
	ldd R2,y+27
	ldd R3,y+28
	std y+4,R2
	std y+2,R22
	std y+0,R12
	mov R18,R20
	ldd R16,y+16
	xcall _queueTx
	.dbline 951
;       return CANERR_OK;
	clr R16
	xjmp L78
L83:
	.dbline 955
;    }
; 
;    // calculate length and crc for multiframe message
;    crc = getMessageCrc(data, len, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldd R18,y+27
	ldd R19,y+28
	ldd R16,y+29
	ldd R17,y+30
	xcall _getMessageCrc
	movw R10,R16
	.dbline 956
;    id4 = CANMSG_FIRST;
	ldi R22,16
	.dbline 959
; 
;    // fill the buffer and send the first message
;    writeUint(len, &buff[0]);
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldd R16,y+27
	ldd R17,y+28
	xcall _writeUint
	.dbline 960
;    writeUint(crc, &buff[2]);
	movw R18,R28
	subi R18,246  ; offset = 10
	sbci R19,255
	movw R16,R10
	xcall _writeUint
	.dbline 961
;    memcpy(&buff[CANMSGHDR], data, CANMAXLEN - CANMSGHDR);
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+29
	ldd R19,y+30
	movw R16,R28
	subi R16,244  ; offset = 12
	sbci R17,255
	xcall _memcpy
	.dbline 963
; 
;    queueTx(id1, id2, id3, id4, CANMAXLEN, buff);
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
	.dbline 965
; 
;    bytesLeft = len - (CANMAXLEN - CANMSGHDR);
	ldd R24,y+27
	ldd R25,y+28
	sbiw R24,4
	movw R10,R24
	.dbline 966
;    id4 = 0;
	clr R22
	xjmp L88
L87:
	.dbline 970
; 
;    // now just send the rest of the bytes
;    while (bytesLeft > 0)
;    {
	.dbline 971
;       unsigned int dlen = CANMAXLEN;
	ldi R24,8
	ldi R25,0
	movw R14,R24
	.dbline 972
;       if (bytesLeft <= dlen)
	cp R24,R10
	cpc R25,R11
	brlo L90
X29:
	.dbline 973
;       {
	.dbline 974
;          dlen = bytesLeft;
	movw R14,R10
	.dbline 975
;          id4 = CANMSG_LAST;
	ldi R22,8
	.dbline 976
;       }
L90:
	.dbline 978
; 
;       queueTx(id1, id2, id3, id4, dlen, &data[len - bytesLeft]);
	ldd R2,y+27
	ldd R3,y+28
	sub R2,R10
	sbc R3,R11
	ldd R0,y+29
	ldd R1,y+30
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
	.dbline 979
;       bytesLeft -= dlen;
	sub R10,R14
	sbc R11,R15
	.dbline 980
;    }
L88:
	.dbline 969
	clr R2
	clr R3
	cp R2,R10
	cpc R3,R11
	brlt L87
X30:
	.dbline 981
;    return CANERR_OK;
	clr R16
	.dbline -2
L78:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgsetF0FC
	.dbsym r dlen 14 i
	.dbsym l ix 9 c
	.dbsym r crc 10 I
	.dbsym l buff 8 A[8:8]c
	.dbsym r id3 12 c
	.dbsym r id2 20 c
	.dbsym l id1 16 c
	.dbsym r id4 22 c
	.dbsym r bytesLeft 10 I
	.dbsym l data 29 pc
	.dbsym l len 27 i
	.dbsym r msg 10 c
	.dbsym r dest 20 c
	.dbend
	.dbfunc e sendCanErrorMessage _sendCanErrorMessage fV
;             rc -> y+6
;            msg -> R12
;           dest -> R10
	.even
_sendCanErrorMessage::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 1011
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    sendCanErrorMessage
;  *
;  * SYNOPSYS:
;  *    void sendCanErrorMessage(unsigned char dest,
;  *                             unsigned char msg,
;  *                             unsigned char rc);
;  *
;  * DESCRIPTION:
;  *    convenience function to send a one-byte error message.
;  *
;  * PARAMETERS:
;  *    dest - destination address for the message
;  *    msg  - message type
;  *    rc   - the error return code
;  *
;  * OUTPUTS:
;  *    None
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (22 May 2005)
;  *       Created.
;  ****************************************************************************/
; void sendCanErrorMessage(unsigned char dest,
;                          unsigned char msg,
;                          unsigned char rc)
; {
	.dbline 1012
;    canSend(dest, msg, 1, &rc);
	movw R24,R28
	adiw R24,6
	std y+3,R25
	std y+2,R24
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _canSend
	.dbline -2
L92:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l rc 6 c
	.dbsym r msg 12 c
	.dbsym r dest 10 c
	.dbend
	.dbfunc e clearRxMessage _clearRxMessage fV
	.dbstruct 0 270 .3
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
	.dbline 1036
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
	.dbline 1037
;    if (rxmsg)
	cpi R16,0
	cpc R16,R17
	breq L94
X31:
	.dbline 1038
;       rxmsg->datalen = RXUNUSED;
	ldi R24,65535
	ldi R25,255
	movw R30,R16
	std z+5,R25
	std z+4,R24
L94:
	.dbline -2
L93:
	.dbline 0 ; func end
	ret
	.dbsym r rxmsg 16 pS[.3]
	.dbend
	.dbfunc e getEmptyRxMessage _getEmptyRxMessage fpS[.3]
;          rxmsg -> R22,R23
;             ix -> R20
	.even
_getEmptyRxMessage::
	xcall push_xgsetF000
	.dbline -1
	.dbline 1062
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
	.dbline 1064
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L100
L97:
	.dbline 1065
;    {
	.dbline 1066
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
	.dbline 1067
;       if (rxmsg->datalen == RXUNUSED)
	movw R30,R22
	ldd R24,z+4
	ldd R25,z+5
	cpi R24,255
	ldi R26,255
	cpc R25,R26
	brne L101
X32:
	.dbline 1068
;          return rxmsg;
	movw R16,R30
	xjmp L96
L101:
	.dbline 1069
;    }
L98:
	.dbline 1064
	inc R20
L100:
	.dbline 1064
	cpi R20,4
	brlo L97
X33:
	.dbline 1070
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L96:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r rxmsg 22 pS[.3]
	.dbsym r ix 20 c
	.dbend
	.dbfunc e getRxMessageOf _getRxMessageOf fpS[.3]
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
	.dbline 1098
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
	.dbline 1100
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L107
L104:
	.dbline 1101
;    {
	.dbline 1102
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
	.dbline 1103
;       if (source == rxmsg->source && dest == rxmsg->dest && msg == rxmsg->msg)
	movw R30,R22
	ldd R2,z+0
	cp R12,R2
	brne L108
X34:
	ldd R2,z+1
	cp R10,R2
	brne L108
X35:
	ldd R2,z+2
	ldd R0,y+8
	cp R0,R2
	brne L108
X36:
	.dbline 1104
;       {
	.dbline 1105
;          return rxmsg;
	movw R16,R30
	xjmp L103
L108:
	.dbline 1107
;       }
;    }
L105:
	.dbline 1100
	inc R20
L107:
	.dbline 1100
	cpi R20,4
	brlo L104
X37:
	.dbline 1108
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L103:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r rxmsg 22 pS[.3]
	.dbsym r ix 20 c
	.dbsym l msg 8 c
	.dbsym r dest 10 c
	.dbsym r source 12 c
	.dbend
	.dbfunc e getRxMessageForAddr _getRxMessageForAddr fpS[.3]
;          rxmsg -> R22,R23
;             ix -> R20
;           addr -> R10
	.even
_getRxMessageForAddr::
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 1134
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
	.dbline 1136
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L114
L111:
	.dbline 1137
;    {
	.dbline 1138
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
	.dbline 1139
;       if (rxmsg->dest == addr)
	movw R30,R22
	ldd R2,z+1
	cp R2,R10
	brne L115
X38:
	.dbline 1140
;          return rxmsg;
	movw R16,R30
	xjmp L110
L115:
	.dbline 1141
;    }
L112:
	.dbline 1136
	inc R20
L114:
	.dbline 1136
	cpi R20,4
	brlo L111
X39:
	.dbline 1142
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L110:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r rxmsg 22 pS[.3]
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
	.dbline 1166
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
	.dbline 1168
;    unsigned char ix;
;    for (ix = 0; ix < RXMLEN; ix++)
	clr R20
	xjmp L121
L118:
	.dbline 1169
;    {
	.dbline 1170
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
	.dbline 1171
;       if (now - rxmsg->rxstart > RXTIMEOUT)
	movw R30,R22
	ldd R2,z+3
	mov R3,R10
	sub R3,R2
	ldi R24,128
	cp R24,R3
	brsh L122
X40:
	.dbline 1172
;          clearRxMessage(rxmsg);
	movw R16,R30
	xcall _clearRxMessage
L122:
	.dbline 1173
;    }
L119:
	.dbline 1168
	inc R20
L121:
	.dbline 1168
	cpi R20,4
	brlo L118
X41:
	.dbline -2
L117:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r rxmsg 22 pS[.3]
	.dbsym r ix 20 c
	.dbsym r now 10 c
	.dbend
	.dbfunc e receiveFrame _receiveFrame fc
;            crc -> R10,R11
;             ix -> <dead>
;            now -> R22
;        handler -> y+10
;            len -> R12
;            msg -> y+9
;         source -> y+8
;           last -> R10
;           dest -> y+7
;          first -> y+6
;          rxmsg -> R20,R21
;          frame -> y+22
	.even
_receiveFrame::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 1214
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
	.dbline 1215
;    CanRxHandler handler = rxHandler;
	lds R2,_rxHandler
	lds R3,_rxHandler+1
	std y+11,R3
	std y+10,R2
	.dbline 1219
;    CanRxMessage* rxmsg;  // the message buffer to fill
;    unsigned char ix;     // loop counter
; 
;    unsigned char source = ((frame->id1 << 2) | (frame->id2 >> 6))
	ldd R30,y+22
	ldd R31,y+23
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
	.dbline 1221
;                         & CANADDRMASK;
;    unsigned char dest   = frame->id2 & CANADDRMASK;
	ldd R30,y+22
	ldd R31,y+23
	ldd R24,z+1
	andi R24,63
	std y+7,R24
	.dbline 1222
;    unsigned char msg    = frame->id3;
	ldd R30,y+22
	ldd R31,y+23
	ldd R2,z+2
	std y+9,R2
	.dbline 1223
;    unsigned char first  = frame->id4 & CANMSG_FIRST;
	ldd R30,y+22
	ldd R31,y+23
	ldd R24,z+3
	andi R24,16
	std y+6,R24
	.dbline 1224
;    unsigned char last   = frame->id4 & CANMSG_LAST;
	ldd R30,y+22
	ldd R31,y+23
	ldd R24,z+3
	andi R24,8
	mov R10,R24
	.dbline 1225
;    unsigned char len    = frame->len;
	ldd R12,z+4
	.dbline 1226
;    unsigned char now    = getTickCount();
	xcall _getTickCount
	mov R22,R16
	.dbline 1229
; 
;    // if this is a single-frame message, pass it on to handler
;    if (first && last)
	ldd R0,y+6
	tst R0
	breq L125
X42:
	tst R10
	breq L125
X43:
	.dbline 1230
;    {
	.dbline 1231
;       if (handler != NULL)
	ldd R0,y+10
	ldd R1,y+11
	tst R0
	brne X44
	tst R1
	breq L127
X44:
	.dbline 1232
;          handler(source, dest, msg, frame->len, frame->data);
	ldd R24,y+22
	ldd R25,y+23
	adiw R24,5
	std y+5,R25
	std y+4,R24
	ldd R30,y+22
	ldd R31,y+23
	ldd R2,z+4
	clr R3
	std y+3,R3
	std y+2,R2
	ldd R0,y+9
	std y+0,R0
	ldd R18,y+7
	ldd R16,y+8
	ldd R30,y+10
	ldd R31,y+11
	xcall xicallx
L127:
	.dbline 1233
;       return 1;
	ldi R16,1
	xjmp L124
L125:
	.dbline 1237
;    }
; 
;    // find the receive buffer for this stream
;    rxmsg = getRxMessageOf(source, dest, msg);
	ldd R0,y+9
	std y+0,R0
	ldd R18,y+7
	ldd R16,y+8
	xcall _getRxMessageOf
	movw R20,R16
	.dbline 1240
; 
;    // for a new message, get an empty buffer
;    if (first && rxmsg == NULL)
	ldd R0,y+6
	tst R0
	breq L129
X45:
	cpi R16,0
	cpc R16,R17
	brne L129
X46:
	.dbline 1241
;    {
	.dbline 1242
;       clearOldRxMessages(now);
	mov R16,R22
	xcall _clearOldRxMessages
	.dbline 1243
;       rxmsg = getEmptyRxMessage();
	xcall _getEmptyRxMessage
	movw R14,R16
	movw R20,R14
	.dbline 1246
; 
;       // give targetted message priority over broadcast
;       if (rxmsg == NULL && dest == localAddr)
	cpi R16,0
	cpc R16,R17
	brne L131
X47:
	lds R2,_localAddr
	ldd R0,y+7
	cp R0,R2
	brne L131
X48:
	.dbline 1247
;       {
	.dbline 1248
;          rxmsg = getRxMessageForAddr(CANBCAST);
	ldi R16,63
	xcall _getRxMessageForAddr
	movw R14,R16
	movw R20,R14
	.dbline 1249
;       }
L131:
	.dbline 1250
;    }
L129:
	.dbline 1253
; 
;    // if we cannot find a receive buffer, we have to discard
;    if (rxmsg == NULL)
	cpi R20,0
	cpc R20,R21
	brne L133
X49:
	.dbline 1254
;    {
	.dbline 1255
;       return 0;
	clr R16
	xjmp L124
L133:
	.dbline 1259
;    }
; 
;    // for the first frame, fill in the message info
;    if (first)
	ldd R0,y+6
	tst R0
	brne X58
	xjmp L135
X58:
X50:
	.dbline 1260
;    {
	.dbline 1261
;       rxmsg->source  = source;
	movw R30,R20
	ldd R0,y+8
	std z+0,R0
	.dbline 1262
;       rxmsg->dest    = dest;
	ldd R0,y+7
	std z+1,R0
	.dbline 1263
;       rxmsg->msg     = msg;
	ldd R0,y+9
	std z+2,R0
	.dbline 1264
;       rxmsg->rxstart = now;
	std z+3,R22
	.dbline 1265
;       rxmsg->datalen = readUint(&frame->data[0]);
	ldd R16,y+22
	ldd R17,y+23
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _readUint
	movw R22,R16
	movw R30,R20
	std z+5,R23
	std z+4,R22
	.dbline 1266
;       rxmsg->crc     = readUint(&frame->data[2]);
	ldd R16,y+22
	ldd R17,y+23
	subi R16,249  ; offset = 7
	sbci R17,255
	xcall _readUint
	movw R22,R16
	movw R30,R20
	std z+7,R23
	std z+6,R22
	.dbline 1269
; 
;       // if first frame is not full length or message is too long, discard
;       if (len != CANMAXLEN || rxmsg->datalen > CANMAXMSG)
	mov R24,R12
	cpi R24,8
	brne L139
X51:
	ldi R24,260
	ldi R25,1
	ldd R2,z+4
	ldd R3,z+5
	cp R24,R2
	cpc R25,R3
	brsh L137
X52:
L139:
	.dbline 1270
;       {
	.dbline 1271
;          clearRxMessage(rxmsg);
	movw R16,R20
	xcall _clearRxMessage
	.dbline 1272
;          return 0;
	clr R16
	xjmp L124
L137:
	.dbline 1276
;       }
; 
;       // copy the data
;       memcpy(rxmsg->data, &frame->data[CANMSGHDR], CANMAXLEN - CANMSGHDR);
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+22
	ldd R19,y+23
	subi R18,247  ; offset = 9
	sbci R19,255
	movw R16,R20
	subi R16,246  ; offset = 10
	sbci R17,255
	xcall _memcpy
	.dbline 1278
; 
;       rxmsg->rxcount = CANMAXLEN - CANMSGHDR;
	ldi R24,4
	ldi R25,0
	movw R30,R20
	std z+9,R25
	std z+8,R24
	.dbline 1279
;    }
	xjmp L136
L135:
	.dbline 1283
; 
;    // otherwise just copy the data and increment rxcount
;    else
;    {
	.dbline 1284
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
	brlo L140
X53:
	.dbline 1285
;       {
	.dbline 1286
;          memcpy(&rxmsg->data[rxmsg->rxcount], frame->data, len);
	clr R3
	std y+1,R3
	std y+0,R2
	ldd R18,y+22
	ldd R19,y+23
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R24,R30
	adiw R24,10
	ldd R16,z+8
	ldd R17,z+9
	add R16,R24
	adc R17,R25
	xcall _memcpy
	.dbline 1287
;       }
L140:
	.dbline 1288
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
	.dbline 1289
;    }
L136:
	.dbline 1292
; 
;    // on the last frame, check the crc and process the message
;    if (last)
	tst R10
	brne X59
	xjmp L142
X59:
X54:
	.dbline 1293
;    {
	.dbline 1294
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
	.dbline 1295
;       if (rxmsg->rxcount == rxmsg->datalen && rxmsg->crc == crc)
	movw R30,R20
	ldd R2,z+4
	ldd R3,z+5
	ldd R4,z+8
	ldd R5,z+9
	cp R4,R2
	cpc R5,R3
	brne L144
X55:
	ldd R2,z+6
	ldd R3,z+7
	cp R2,R16
	cpc R3,R17
	brne L144
X56:
	.dbline 1296
;       {
	.dbline 1297
;          if (handler != NULL)
	ldd R0,y+10
	ldd R1,y+11
	tst R0
	brne X57
	tst R1
	breq L146
X57:
	.dbline 1298
;             handler(source, dest, msg, rxmsg->datalen, rxmsg->data);
	movw R24,R30
	adiw R24,10
	std y+5,R25
	std y+4,R24
	ldd R2,z+4
	ldd R3,z+5
	std y+3,R3
	std y+2,R2
	ldd R0,y+9
	std y+0,R0
	ldd R18,y+7
	ldd R16,y+8
	ldd R30,y+10
	ldd R31,y+11
	xcall xicallx
L146:
	.dbline 1299
;          clearRxMessage(rxmsg);
	movw R16,R20
	xcall _clearRxMessage
	.dbline 1300
;          return 1;
	ldi R16,1
	xjmp L124
L144:
	.dbline 1302
;       }
;    }
L142:
	.dbline 1304
; 
;    return 0;
	clr R16
	.dbline -2
L124:
	.dbline 0 ; func end
	adiw R28,12
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r crc 10 i
	.dbsym l ix 7 c
	.dbsym r now 22 c
	.dbsym l handler 10 pfV
	.dbsym r len 12 c
	.dbsym l msg 9 c
	.dbsym l source 8 c
	.dbsym r last 10 c
	.dbsym l dest 7 c
	.dbsym l first 6 c
	.dbsym r rxmsg 20 pS[.3]
	.dbsym l frame 22 pS[.2]
	.dbend
	.dbfunc e canReceive _canReceive fV
;           done -> R10
;             ix -> R20
	.even
_canReceive::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 1333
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
	.dbline 1335
;    unsigned char ix;        // loop counter
;    unsigned char done = 0;  // counts how many full messages processed
	clr R10
	.dbline 1337
; 
;    for (ix = 0; ix < RXBLEN && (rxwp != rxrp) && !done; ix++)
	clr R20
	xjmp L152
L149:
	.dbline 1338
;    {
	.dbline 1339
;       done = receiveFrame(&rxbuff[rxrp & RXBMSK]);
	lds R24,_rxrp
	andi R24,31
	ldi R25,13
	mul R25,R24
	movw R16,R0
	ldi R24,<_rxbuff
	ldi R25,>_rxbuff
	add R16,R24
	adc R17,R25
	xcall _receiveFrame
	mov R10,R16
	.dbline 1340
;       rxrp++;
	lds R24,_rxrp
	subi R24,255    ; addi 1
	sts _rxrp,R24
	.dbline 1341
;    }
L150:
	.dbline 1337
	inc R20
L152:
	.dbline 1337
	cpi R20,32
	brsh L154
X60:
	lds R2,_rxrp
	lds R3,_rxwp
	cp R3,R2
	breq L154
X61:
	tst R10
	breq L149
X62:
L154:
	.dbline -2
L148:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r done 10 c
	.dbsym r ix 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\candrv.c
_rxMessage:
	.blkb 1080
	.dbsym s rxMessage _rxMessage A[1080:4]S[.3]
_txbuff::
	.blkb 832
	.dbsym e txbuff _txbuff A[832:64]S[.2]
_rxbuff::
	.blkb 416
	.dbsym e rxbuff _rxbuff A[416:32]S[.2]
; }
