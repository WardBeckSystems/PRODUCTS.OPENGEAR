	.module rotary.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\rotary.c
	.dbfunc e readRotarySwitch _readRotarySwitch fc
	.even
_readRotarySwitch::
	.dbline -1
	.dbline 78
; // Filename: rotary.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Interface to the rotary switch on the front card edge of the ZTC-8399.
; 
; 
; /*** HEADER FILES TO INCLUDE  ***/
; #include "iocan128v.h"
; #include "macros.h"
; 
; #include "rotary.h"
; 
; /*** PORT DEFINITION          ***/
; #define ROTARY_PORT    PINB
; #define ROTARY_DIR     DDRB
; #define ROTARY_BITS    0x0F
; #define ROTARY_SHIFT   4
; 
; /******************************************************************************
;  * NAME:
;  *    readRotarySwitch
;  *
;  * SYNOPSIS: 
;  *    unsigned char readRotarySwitch(void)
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * DESCRIPTION:
;  *    This function reads the position of the rotary switch (0 to 15).
;  *
;  * OUTPUTS:
;  *    returns the value read
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 June 2005)
;  *       Created.
;  *****************************************************************************/
; unsigned char readRotarySwitch(void) 
; {
	.dbline 80
;    // make sure rotary switch pins are defined as input 
;    ROTARY_DIR &= ~(ROTARY_BITS << ROTARY_SHIFT);
	in R24,0x4
	andi R24,15
	out 0x4,R24
	.dbline 82
;    // read the port; mask and shift to get the value
;    return ROTARY_BITS - ((ROTARY_PORT >> ROTARY_SHIFT) & ROTARY_BITS);
	in R24,0x3
	swap R24
	andi R24,#0x0F
	andi R24,15
	ldi R16,15
	sub R16,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
; }
