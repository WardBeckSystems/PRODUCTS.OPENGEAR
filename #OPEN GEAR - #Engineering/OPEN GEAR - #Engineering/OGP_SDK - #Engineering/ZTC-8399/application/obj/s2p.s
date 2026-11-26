	.module s2p.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\s2p.c
	.dbfunc e s2pInit _s2pInit fV
	.even
_s2pInit::
	.dbline -1
	.dbline 90
; // Filename: s2p.c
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
; //      Interface to the SN74HC594 shift register.
; 
; 
; /*** HEADER FILES TO INCLUDE  ***/
; #include "iocan128v.h"
; #include "macros.h"
; 
; #include "s2p.h"
; 
; /*** PORT DEFINITION          ***/
; #define S2P_PORT     PORTA
; #define S2P_DIR      DDRA
; #define S2P_DATA     BIT(PA5)
; #define S2P_LOAD     BIT(PA6)
; #define S2P_CLK      BIT(PA7)
; 
; // the number of shift registers
; #define S2P_BITS     32
; 
; // toggle the specified lines high or low
; #define SET_LOW(port,data)  (port &= ~(data))
; #define SET_HIGH(port,data) (port |=  (data))
; 
; #define setBit(data, val) (data[(val)>>3] |= BIT((val)&0x07))
; #define clrBit(data, val) (data[(val)>>3] &= ~BIT((val)&0x07))
; #define getBit(data, val) (data[(val)>>3] & BIT((val)&0x07))
; 
; /******************************************************************************
;  * NAME:
;  *    s2pInit
;  *
;  * SYNOPSIS:
;  *    void s2pInit(void)
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * DESCRIPTION:
;  *    This function initializes the interface to shift register.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 June 2005)
;  *       Created.
;  *****************************************************************************/
; void s2pInit(void) 
; {
	.dbline 92
;    // set the data, clock and load bits low
;    SET_LOW(S2P_PORT, S2P_DATA);
	cbi 0x2,5
	.dbline 93
;    SET_LOW(S2P_PORT, S2P_LOAD);
	cbi 0x2,6
	.dbline 94
;    SET_LOW(S2P_PORT, S2P_CLK);
	cbi 0x2,7
	.dbline 97
; 
;    // set the port direction
;    S2P_DIR |= (S2P_DATA | S2P_LOAD | S2P_CLK);
	in R24,0x1
	ori R24,224
	out 0x1,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e s2pWrite _s2pWrite fV
;          index -> R20
;           data -> R10,R11
	.even
_s2pWrite::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 122
; }
; 
; /******************************************************************************
;  * NAME:
;  *    s2pWrite
;  *
;  * SYNOPSIS:
;  *    void s2pWrite(unsigned char *data)
;  *
;  * PARAMETERS:
;  *    data - pointer to a 4-byte bitmap
;  *
;  * DESCRIPTION:
;  *    This function writes the specified data to the shift register,
;  *    most-significant bit first.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 June 2005)
;  *       Created.
;  *****************************************************************************/
; void s2pWrite(unsigned char *data) 
; {
	.dbline 126
;     unsigned char index;
; 
;     // make sure we are initialized
;     s2pInit();
	xcall _s2pInit
	.dbline 128
;     
;     for (index = S2P_BITS; index > 0; index--)
	ldi R20,32
	xjmp L6
L3:
	.dbline 129
;     {
	.dbline 130
;         if (getBit(data, index - 1))
	mov R24,R20
	clr R25
	sbiw R24,1
	movw R2,R24
	movw R18,R24
	andi R18,7
	andi R19,0
	ldi R16,1
	ldi R17,0
	xcall lsl16
	movw R30,R2
	asr R31
	ror R30
	asr R31
	ror R30
	asr R31
	ror R30
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	clr R3
	and R2,R16
	and R3,R17
	tst R2
	brne X0
	tst R3
	breq L7
X0:
	.dbline 131
;            SET_HIGH(S2P_PORT, S2P_DATA);
	sbi 0x2,5
	xjmp L8
L7:
	.dbline 133
;         else
;            SET_LOW(S2P_PORT, S2P_DATA);
	cbi 0x2,5
L8:
	.dbline 136
; 
;         // toggle the clock high to shift in the value
;         SET_HIGH(S2P_PORT, S2P_CLK);
	sbi 0x2,7
	.dbline 137
;         SET_LOW(S2P_PORT, S2P_CLK);
	cbi 0x2,7
	.dbline 138
;     }
L4:
	.dbline 128
	dec R20
L6:
	.dbline 128
	ldi R24,0
	cp R24,R20
	brlo L3
X1:
	.dbline 141
; 
;     // toggle the load line high to store the values
;     SET_HIGH(S2P_PORT, S2P_LOAD);
	sbi 0x2,6
	.dbline 142
;     SET_LOW(S2P_PORT, S2P_LOAD);
	cbi 0x2,6
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r index 20 c
	.dbsym r data 10 pc
	.dbend
	.area lit(rom, con, rel)
L10:
	.byte 0,0
	.byte 0,0
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\s2p.c
	.dbfunc e s2pClear _s2pClear fV
;           data -> y+0
	.even
_s2pClear::
	sbiw R28,4
	.dbline -1
	.dbline 166
; }
; 
; /******************************************************************************
;  * NAME:
;  *    s2pClear
;  *
;  * SYNOPSIS:
;  *    void s2pClear(void)
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * DESCRIPTION:
;  *    Clear the serial-to-parallel output by writing 0 to each register.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 June 2005)
;  *       Created.
;  *****************************************************************************/
; void s2pClear(void) 
; {
	.dbline 167
;    unsigned char data[] = { 0, 0, 0, 0 };
	ldi R24,<L10
	ldi R25,>L10
	movw R30,R28
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgncblk
	.dbline 168
;    s2pWrite(data);
	movw R16,R28
	xcall _s2pWrite
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l data 0 A[4:4]c
	.dbend
	.area lit(rom, con, rel)
L12:
	.byte 0,0
	.byte 0,0
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\s2p.c
	.dbfunc e s2pWriteBit _s2pWriteBit fV
;           data -> y+0
;            val -> R20
	.even
_s2pWriteBit::
	st -y,R20
	mov R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 193
; }
; 
; /******************************************************************************
;  * NAME:
;  *    s2pWriteBit
;  *
;  * SYNOPSIS:
;  *    void s2pWriteBit(unsigned char val)
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * DESCRIPTION:
;  *    This writes a 1 to the specified serial-to-parallel register,
;  *    and 0 to all others.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 June 2005)
;  *       Created.
;  *****************************************************************************/
; void s2pWriteBit(unsigned char val) 
; {
	.dbline 194
;    unsigned char data[] = {0, 0, 0, 0 };
	ldi R24,<L12
	ldi R25,>L12
	movw R30,R28
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgncblk
	.dbline 195
;    if (val < S2P_BITS)
	cpi R20,32
	brsh L13
X2:
	.dbline 196
;       setBit(data, val);
	movw R24,R28
	mov R2,R20
	clr R3
	asr R3
	ror R2
	asr R3
	ror R2
	asr R3
	ror R2
	add R2,R24
	adc R3,R25
	movw R4,R2
	mov R17,R20
	andi R17,7
	ldi R16,1
	xcall lsl8
	movw R30,R4
	ldd R2,z+0
	or R2,R16
	std z+0,R2
L13:
	.dbline 197
;    s2pWrite(data);
	movw R16,R28
	xcall _s2pWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,4
	ld R20,y+
	ret
	.dbsym l data 0 A[4:4]c
	.dbsym r val 20 c
	.dbend
; }   
; 
