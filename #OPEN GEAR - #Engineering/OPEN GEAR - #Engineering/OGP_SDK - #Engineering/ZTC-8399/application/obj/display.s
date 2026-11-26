	.module display.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\display.c
	.area lit(rom, con, rel)
_ASCII_NUM::
	.byte 14,17
	.byte 19,21
	.byte 25,17
	.byte 14
	.byte 4,12
	.byte 4,4
	.byte 4,4
	.byte 14
	.byte 14,17
	.byte 1,2
	.byte 4,8
	.byte 31
	.byte 31,2
	.byte 4,2
	.byte 1,17
	.byte 14
	.byte 2,6
	.byte 10,18
	.byte 31,2
	.byte 2
	.byte 31,16
	.byte 30,1
	.byte 1,17
	.byte 14
	.byte 6,8
	.byte 16,30
	.byte 17,17
	.byte 14
	.byte 31,1
	.byte 2,4
	.byte 8,8
	.byte 8
	.byte 14,17
	.byte 17,14
	.byte 17,17
	.byte 14
	.byte 14,17
	.byte 17,15
	.byte 1,2
	.byte 12
	.dbsym e ASCII_NUM _ASCII_NUM A[70:10:7]kc
_ASCII_CAP1::
	.byte 0,0
	.byte 0,0
	.byte 0,0
	.byte 0
	.byte 14,17
	.byte 17,17
	.byte 31,17
	.byte 17
	.byte 30,17
	.byte 17,30
	.byte 17,17
	.byte 30
	.byte 14,17
	.byte 16,16
	.byte 16,17
	.byte 14
	.byte 28,18
	.byte 17,17
	.byte 17,18
	.byte 28
	.byte 31,16
	.byte 16,30
	.byte 16,16
	.byte 31
	.byte 31,16
	.byte 16,30
	.byte 16,16
	.byte 16
	.byte 14,17
	.byte 16,23
	.byte 17,17
	.byte 15
	.byte 17,17
	.byte 17,31
	.byte 17,17
	.byte 17
	.byte 14,4
	.byte 4,4
	.byte 4,4
	.byte 14
	.byte 14,2
	.byte 2,2
	.byte 2,18
	.byte 12
	.byte 17,18
	.byte 20,24
	.byte 20,18
	.byte 17
	.byte 16,16
	.byte 16,16
	.byte 16,16
	.byte 31
	.byte 17,27
	.byte 21,21
	.byte 17,17
	.byte 17
	.byte 17,17
	.byte 25,21
	.byte 19,17
	.byte 17
	.byte 14,17
	.byte 17,17
	.byte 17,17
	.byte 14
	.dbsym e ASCII_CAP1 _ASCII_CAP1 A[112:16:7]kc
_ASCII_CAP2::
	.byte 30,17
	.byte 17,30
	.byte 16,16
	.byte 16
	.byte 14,17
	.byte 17,17
	.byte 21,18
	.byte 13
	.byte 30,17
	.byte 17,30
	.byte 20,18
	.byte 17
	.byte 15,16
	.byte 16,14
	.byte 1,1
	.byte 30
	.byte 31,4
	.byte 4,4
	.byte 4,4
	.byte 4
	.byte 17,17
	.byte 17,17
	.byte 17,17
	.byte 14
	.byte 17,17
	.byte 17,17
	.byte 17,10
	.byte 4
	.byte 17,17
	.byte 17,21
	.byte 21,21
	.byte 10
	.byte 17,17
	.byte 10,4
	.byte 10,17
	.byte 17
	.byte 17,17
	.byte 17,10
	.byte 4,4
	.byte 4
	.byte 31,1
	.byte 2,4
	.byte 8,16
	.byte 31
	.byte 0,4
	.byte 4,31
	.byte 4,4
	.byte 0
	.byte 0,0
	.byte 0,0
	.byte 12,4
	.byte 8
	.byte 0,0
	.byte 0,31
	.byte 0,0
	.byte 0
	.byte 0,0
	.byte 0,0
	.byte 0,12
	.byte 12
	.byte 0,1
	.byte 2,4
	.byte 8,16
	.byte 0
	.dbsym e ASCII_CAP2 _ASCII_CAP2 A[112:16:7]kc
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\display.c
	.dbfunc e InitDisplay _InitDisplay fV
	.even
_InitDisplay::
	.dbline -1
	.dbline 163
; // Filename: display.c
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
; //      Interface to Infineon SCE5741 dot-matrix LED display.
; 
; 
; /*** HEADER FILES TO INCLUDE  ***/
; #include "iocan128v.h"
; #include "macros.h"
; #include <stdio.h>
; 
; #include "display.h"
; 
; /*** PORT DEFINITION          ***/
; #define DISPLAY_PORT    PORTC
; #define DISPCLK_PORT    PORTC
; #define DISPRST_PORT    PORTC
; #define DISPLOAD_PORT   PORTG
; 
; #define DISPLAY_DIR     DDRC
; #define DISPCLK_DIR     DDRC
; #define DISPRST_DIR     DDRC
; #define DISPLOAD_DIR    DDRG
; 
; #define DISPLAY_DATA    BIT(PC7)
; #define DISPLAY_SDCLK   BIT(PC6)
; #define DISPLAY_RESET   BIT(PC5)
; #define DISPLAY_LOAD1   BIT(PG0)
; #define DISPLAY_LOAD2   BIT(PG1)
; 
; #define DISPLAY_BANK    0x04  // 4 bytes per bank
; #define ADDRESS_MASK    0x03  // address must be 0 to 3
; 
; /*** CONSTANT DEFINITIONS     ***/
; #define SIZE_OF_BYTE            8
; 
; #define DISPLAY_DELAY           3
; #define MAX_DISPLAY_CHARS       8
; #define MAX_DISPLAY_ROWS        7
; 
; /**** Character Bit Maps *****/
; const char ASCII_NUM[10][7] = {
;     0x0E, 0x11, 0x13, 0x15, 0x19, 0x11, 0x0E, // Bit map for '0'
;     0x04, 0x0C, 0x04, 0x04, 0x04, 0x04, 0x0E, // Bit map for '1'
;     0x0E, 0x11, 0x01, 0x02, 0x04, 0x08, 0x1F, // Bit map for '2'
;     0x1F, 0x02, 0x04, 0x02, 0x01, 0x11, 0x0E, // Bit map for '3'
;     0x02, 0x06, 0x0A, 0x12, 0x1F, 0x02, 0x02, // Bit map for '4'
;     0x1F, 0x10, 0x1E, 0x01, 0x01, 0x11, 0x0E, // Bit map for '5'
;     0x06, 0x08, 0x10, 0x1E, 0x11, 0x11, 0x0E, // Bit map for '6'
;     0x1F, 0x01, 0x02, 0x04, 0x08, 0x08, 0x08, // Bit map for '7'
;     0x0E, 0x11, 0x11, 0x0E, 0x11, 0x11, 0x0E, // Bit map for '8'
;     0x0E, 0x11, 0x11, 0x0F, 0x01, 0x02, 0x0C, // Bit map for '9'
; };
; const char ASCII_CAP1[16][7] = {
;     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, // Bit map for ' '
;     0x0E, 0x11, 0x11, 0x11, 0x1F, 0x11, 0x11, // Bit map for 'A'
;     0x1E, 0x11, 0x11, 0x1E, 0x11, 0x11, 0x1E, // Bit map for 'B'
;     0x0E, 0x11, 0x10, 0x10, 0x10, 0x11, 0x0E, // Bit map for 'C'
;     0x1C, 0x12, 0x11, 0x11, 0x11, 0x12, 0x1C, // Bit map for 'D'
;     0x1F, 0x10, 0x10, 0x1E, 0x10, 0x10, 0x1F, // Bit map for 'E'
;     0x1F, 0x10, 0x10, 0x1E, 0x10, 0x10, 0x10, // Bit map for 'F'
;     0x0E, 0x11, 0x10, 0x17, 0x11, 0x11, 0x0F, // Bit map for 'G'
;     0x11, 0x11, 0x11, 0x1F, 0x11, 0x11, 0x11, // Bit map for 'H'
;     0x0E, 0x04, 0x04, 0x04, 0x04, 0x04, 0x0E, // Bit map for 'I'
;     0x0E, 0x02, 0x02, 0x02, 0x02, 0x12, 0x0C, // Bit map for 'J'
;     0x11, 0x12, 0x14, 0x18, 0x14, 0x12, 0x11, // Bit map for 'K'
;     0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x1F, // Bit map for 'L'
;     0x11, 0x1B, 0x15, 0x15, 0x11, 0x11, 0x11, // Bit map for 'M'
;     0x11, 0x11, 0x19, 0x15, 0x13, 0x11, 0x11, // Bit map for 'N'
;     0x0E, 0x11, 0x11, 0x11, 0x11, 0x11, 0x0E, // Bit map for 'O'
; };
; const char ASCII_CAP2[16][7] = {
;     0x1E, 0x11, 0x11, 0x1E, 0x10, 0x10, 0x10, // Bit map for 'P'
;     0x0E, 0x11, 0x11, 0x11, 0x15, 0x12, 0x0D, // Bit map for 'Q'
;     0x1E, 0x11, 0x11, 0x1E, 0x14, 0x12, 0x11, // Bit map for 'R'
;     0x0F, 0x10, 0x10, 0x0E, 0x01, 0x01, 0x1E, // Bit map for 'S'
;     0x1F, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, // Bit map for 'T'
;     0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x0E, // Bit map for 'U'
;     0x11, 0x11, 0x11, 0x11, 0x11, 0x0A, 0x04, // Bit map for 'V'
;     0x11, 0x11, 0x11, 0x15, 0x15, 0x15, 0x0A, // Bit map for 'W'
;     0x11, 0x11, 0x0A, 0x04, 0x0A, 0x11, 0x11, // Bit map for 'X'
;     0x11, 0x11, 0x11, 0x0A, 0x04, 0x04, 0x04, // Bit map for 'Y'
;     0x1F, 0x01, 0x02, 0x04, 0x08, 0x10, 0x1F, // Bit map for 'Z'
;     0x00, 0x04, 0x04, 0x1F, 0x04, 0x04, 0x00, // Bit map for '+'
;     0x00, 0x00, 0x00, 0x00, 0x0C, 0x04, 0x08, // Bit map for ','
;     0x00, 0x00, 0x00, 0x1F, 0x00, 0x00, 0x00, // Bit map for '-'
;     0x00, 0x00, 0x00, 0x00, 0x00, 0x0C, 0x0C, // Bit map for '.'
;     0x00, 0x01, 0x02, 0x04, 0x08, 0x10, 0x00, // Bit map for '/'
; };
; 
; /*** VARIABLE DEFINITIONS     ***/
; // where to store the display data
; static char display[MAX_DISPLAY_CHARS];
; 
; /*** FUNCTION PROTOTYPES      ***/
; void SendDisplayByte(char data, char bank);
; void WriteCharacter(char data, char addr);
; void WaitFor(char delay);
; 
; // toggle the specified lines high or low
; #define SET_LOW(port,data)  (port &= ~(data))
; #define SET_HIGH(port,data) (port |=  (data))
; 
; /******************************************************************************
;  * NAME: InitDisplay
;  *    
;  *
;  * SYNOPSIS: void InitDisplay(void)
;  *    
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * DESCRIPTION:
;  *    This function sets the I/O direction for the display port pins.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (13 June 2005)
;  *       Created.
;  *****************************************************************************/
; void InitDisplay(void) 
; {
	.dbline 165
;    // set the port pins (note everything is inverted on the test card
;    SET_HIGH(DISPLAY_PORT, DISPLAY_DATA);
	sbi 0x8,7
	.dbline 166
;    SET_LOW(DISPCLK_PORT, DISPLAY_SDCLK);
	cbi 0x8,6
	.dbline 167
;    SET_HIGH(DISPRST_PORT, DISPLAY_RESET);
	sbi 0x8,5
	.dbline 168
;    SET_HIGH(DISPLOAD_PORT, DISPLAY_LOAD1);
	sbi 0x14,0
	.dbline 169
;    SET_HIGH(DISPLOAD_PORT, DISPLAY_LOAD2);
	sbi 0x14,1
	.dbline 172
; 
;    // set the port direction
;    DISPLAY_DIR  |= DISPLAY_DATA;
	sbi 0x7,7
	.dbline 173
;    DISPCLK_DIR  |= DISPLAY_SDCLK;
	sbi 0x7,6
	.dbline 174
;    DISPRST_DIR  |= DISPLAY_RESET;
	sbi 0x7,5
	.dbline 175
;    DISPLOAD_DIR |= DISPLAY_LOAD1;
	sbi 0x13,0
	.dbline 176
;    DISPLOAD_DIR |= DISPLAY_LOAD2;
	sbi 0x13,1
	.dbline 178
; 
;    SET_LOW(DISPRST_PORT, DISPLAY_RESET);
	cbi 0x8,5
	.dbline 179
;    SET_HIGH(DISPRST_PORT, DISPLAY_RESET);
	sbi 0x8,5
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SendDisplayByte _SendDisplayByte fV
;     bankEnable -> R10
;          index -> R20
;           bank -> R18
;        outbyte -> R16
	.even
_SendDisplayByte::
	xcall push_xgset300C
	.dbline -1
	.dbline 202
; }
; 
; /******************************************************************************
;  * NAME: SendDisplayByte
;  *    
;  *
;  * SYNOPSIS: void SendDisplayByte(char dbyte)
;  *    
;  *
;  * PARAMETERS: dbyte is databyte to be sent to display
;  *    
;  *
;  * DESCRIPTION:This function sends one byte to the display using a bit-banging method
;  *             after the byte is sent there is a 600ns delay to allow the display
;  *                 to process the byte.
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void SendDisplayByte(char outbyte, char bank) 
; {
	.dbline 204
;     unsigned char index;
;     char bankEnable = (bank ? DISPLAY_LOAD1 : DISPLAY_LOAD2);
	tst R18
	breq L3
X0:
	ldi R20,1
	ldi R21,0
	xjmp L4
L3:
	ldi R20,2
	ldi R21,0
L4:
	mov R10,R20
	.dbline 207
; 
;     // Drop the load line to begin transfer
;     SET_LOW(DISPLOAD_PORT, bankEnable);
	mov R2,R10
	com R2
	in R3,0x14
	and R3,R2
	out 0x14,R3
	.dbline 209
;     
;     for (index = 0; index < SIZE_OF_BYTE; index++)
	clr R20
	xjmp L8
L5:
	.dbline 210
;     {
	.dbline 211
;         if (outbyte & 0x01)
	sbrs R16,0
	rjmp L9
X1:
	.dbline 212
;            SET_HIGH(DISPLAY_PORT, DISPLAY_DATA);
	sbi 0x8,7
	xjmp L10
L9:
	.dbline 214
;         else
;            SET_LOW(DISPLAY_PORT, DISPLAY_DATA);
	cbi 0x8,7
L10:
	.dbline 217
; 
;         //  pulse SDCLK
;         SET_HIGH(DISPCLK_PORT, DISPLAY_SDCLK);
	sbi 0x8,6
	.dbline 218
;         SET_LOW(DISPCLK_PORT, DISPLAY_SDCLK);
	cbi 0x8,6
	.dbline 220
; 
;         outbyte >>= 1;
	lsr R16
	.dbline 221
;     }
L6:
	.dbline 209
	inc R20
L8:
	.dbline 209
	cpi R20,8
	brlo L5
X2:
	.dbline 224
; 
;     // Raise the load line to end transfer
;     SET_HIGH(DISPLOAD_PORT, bankEnable);
	in R2,0x14
	or R2,R10
	out 0x14,R2
	.dbline 227
; 
;     // wait for display to process data
;     for (index = 0; index < DISPLAY_DELAY; index++)
	clr R20
	xjmp L14
L11:
	.dbline 228
;     {
	.dbline 230
; //        NOP();
;     }
L12:
	.dbline 227
	inc R20
L14:
	.dbline 227
	cpi R20,3
	brlo L11
X3:
	.dbline 232
; 
;     return;             
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r bankEnable 10 c
	.dbsym r index 20 c
	.dbsym r bank 18 c
	.dbsym r outbyte 16 c
	.dbend
	.dbfunc e WriteCharacter _WriteCharacter fV
;            ptr -> R10,R11
;           bank -> R22
;          index -> R20
;           addr -> R10
;      character -> R20
	.even
_WriteCharacter::
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 257
; }
; 
; /******************************************************************************
;  * NAME: WriteCharacter
;  *    
;  *
;  * SYNOPSIS: void WriteCharacter(char character, char addr)
;  *    
;  *
;  * PARAMETERS: void
;  *    
;  *
;  * DESCRIPTION: This function finds the bit pattern for the ASCII character
;  *              The address of the display is sent first and then the 7 byte bit map
;  *              is sent to the display
;  *              
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: 
;  *                  Michael Pala December 6, 2002
;  *    
;  *****************************************************************************/
; void WriteCharacter(char character, char addr) 
; {
	.dbline 262
;     const char *ptr; // pointer to the table of row bytes
;     char index;      // loop index
;     char bank;       // which bank to write
;     
;     bank = addr & DISPLAY_BANK;
	mov R22,R10
	andi R22,4
	.dbline 263
;     addr = addr & ADDRESS_MASK; 
	mov R24,R10
	andi R24,3
	mov R10,R24
	.dbline 266
;     
;     // send the address byte
;     SendDisplayByte(addr | 0xA0, bank);
	mov R18,R22
	mov R16,R24
	ori R16,160
	xcall _SendDisplayByte
	.dbline 269
;     
;     // convert character to upper case
;     if (character >= 'a' && character <= 'z')
	cpi R20,97
	brlo L16
X4:
	ldi R24,122
	cp R24,R20
	brlo L16
X5:
	.dbline 270
;         character -= 0x20;
	subi R20,32
L16:
	.dbline 273
;         
;     // find the display table for this character
;     switch (character & 0xF0)
	mov R24,R20
	clr R25
	andi R24,240
	andi R25,0
	movw R10,R24
	cpi R24,48
	ldi R30,0
	cpc R25,R30
	breq L24
X6:
	ldi R24,48
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brlt L28
X7:
L27:
	movw R24,R10
	cpi R24,32
	ldi R30,0
	cpc R25,R30
	breq L21
X8:
	xjmp L18
L28:
	movw R24,R10
	cpi R24,64
	ldi R30,0
	cpc R25,R30
	breq L25
X9:
	cpi R24,64
	ldi R30,0
	cpc R25,R30
	brge X14
	xjmp L18
X14:
X10:
L29:
	movw R24,R10
	cpi R24,80
	ldi R30,0
	cpc R25,R30
	breq L26
X11:
	xjmp L18
L21:
	.dbline 276
;     {
;         case (0x20):
;             if (character == ' ')
	cpi R20,32
	brne L22
X12:
	.dbline 277
;                 ptr = (const char *)ASCII_CAP1[(character & 0x0F)];
	mov R24,R20
	andi R24,15
	ldi R25,7
	mul R25,R24
	movw R10,R0
	ldi R24,<_ASCII_CAP1
	ldi R25,>_ASCII_CAP1
	add R10,R24
	adc R11,R25
	xjmp L19
L22:
	.dbline 279
;             else
;                 ptr = (const char *)ASCII_CAP2[(character & 0x0F)];
	mov R24,R20
	andi R24,15
	ldi R25,7
	mul R25,R24
	movw R10,R0
	ldi R24,<_ASCII_CAP2
	ldi R25,>_ASCII_CAP2
	add R10,R24
	adc R11,R25
	.dbline 280
;             break;
	xjmp L19
L24:
	.dbline 282
;         case (0x30):         
;             ptr = (const char *)ASCII_NUM[(character & 0x0F)];
	mov R24,R20
	andi R24,15
	ldi R25,7
	mul R25,R24
	movw R10,R0
	ldi R24,<_ASCII_NUM
	ldi R25,>_ASCII_NUM
	add R10,R24
	adc R11,R25
	.dbline 283
;             break;
	xjmp L19
L25:
	.dbline 285
;         case (0x40):         
;             ptr = (const char *)ASCII_CAP1[(character & 0x0F)];
	mov R24,R20
	andi R24,15
	ldi R25,7
	mul R25,R24
	movw R10,R0
	ldi R24,<_ASCII_CAP1
	ldi R25,>_ASCII_CAP1
	add R10,R24
	adc R11,R25
	.dbline 286
;             break;
	xjmp L19
L26:
	.dbline 288
;         case (0x50):         
;             ptr = (const char *)ASCII_CAP2[(character & 0x0F)];
	mov R24,R20
	andi R24,15
	ldi R25,7
	mul R25,R24
	movw R10,R0
	ldi R24,<_ASCII_CAP2
	ldi R25,>_ASCII_CAP2
	add R10,R24
	adc R11,R25
	.dbline 289
;             break;
	xjmp L19
L18:
	.dbline 291
;         default:
;             character = ' ';
	ldi R20,32
	.dbline 292
;             ptr = (const char *)ASCII_CAP1[(character & 0x0F)];
	mov R24,R20
	andi R24,15
	ldi R25,7
	mul R25,R24
	movw R10,R0
	ldi R24,<_ASCII_CAP1
	ldi R25,>_ASCII_CAP1
	add R10,R24
	adc R11,R25
	.dbline 293
;             break;
L19:
	.dbline 297
;     }
; 
;     // send a byte for each row of the character
;     for(index = 0; index < MAX_DISPLAY_ROWS; index++)
	clr R20
	xjmp L33
L30:
	.dbline 298
;     {
	.dbline 299
;         SendDisplayByte(ptr[index], bank);
	mov R18,R22
	mov R30,R20
	clr R31
	add R30,R10
	adc R31,R11
	elpm R16,Z
	xcall _SendDisplayByte
	.dbline 300
;     }
L31:
	.dbline 297
	inc R20
L33:
	.dbline 297
	cpi R20,7
	brlo L30
X13:
	.dbline 301
;     return;
	.dbline -2
L15:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r ptr 10 pkc
	.dbsym r bank 22 c
	.dbsym r index 20 c
	.dbsym r addr 10 c
	.dbsym r character 20 c
	.dbend
	.dbfunc e WaitFor _WaitFor fV
;              i -> R20,R21
;          count -> R16
	.even
_WaitFor::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 324
; }
; 
; /******************************************************************************
;  * NAME: WaitFor
;  *    
;  *
;  * SYNOPSIS: void WaitFor(char count)
;  *    
;  *
;  * PARAMETERS: char count is the delay multiplier
;  *    
;  *
;  * DESCRIPTION: waists time
;  *    
;  *
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void WaitFor(char count) // seems to wait for a good amount of time. Useful for displays. 
; { 
	xjmp L36
L35:
	.dbline 327
;     unsigned int i;
;     while (count--) 
;     {
	.dbline 328
;         for (i = 0xFFFF; i; i--);
	ldi R20,65535
	ldi R21,255
	xjmp L41
L38:
	.dbline 328
L39:
	.dbline 328
	subi R20,1
	sbci R21,0
L41:
	.dbline 328
	cpi R20,0
	cpc R20,R21
	brne L38
X15:
	.dbline 329
;     }
L36:
	.dbline 326
	mov R2,R16
	clr R3
	subi R16,1
	tst R2
	brne L35
X16:
	.dbline -2
L34:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 i
	.dbsym r count 16 c
	.dbend
	.dbfunc e UpdateDisplay _UpdateDisplay fV
;              i -> R20
	.even
_UpdateDisplay::
	st -y,R20
	.dbline -1
	.dbline 352
; }
; 
; /******************************************************************************
;  * NAME: UpdateDisplay
;  *    
;  *
;  * SYNOPSIS: void UpdateDisplay(void)
;  *    
;  *
;  * PARAMETERS: void
;  *    
;  *
;  * DESCRIPTION: sends charaters for the diplay[] array to the display
;  *    
;  *
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void UpdateDisplay(void) 
; {
	.dbline 354
;     char i;
;     InitDisplay();
	xcall _InitDisplay
	.dbline 355
;     for (i = 0; i < MAX_DISPLAY_CHARS; i++) 
	clr R20
	xjmp L46
L43:
	.dbline 356
;     {
	.dbline 357
;         WriteCharacter(display[i], i);
	mov R18,R20
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _WriteCharacter
	.dbline 358
;     }
L44:
	.dbline 355
	inc R20
L46:
	.dbline 355
	cpi R20,8
	brlo L43
X17:
	.dbline -2
L42:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbend
	.dbfunc e clearDisplay _clearDisplay fV
;              i -> R20
	.even
_clearDisplay::
	st -y,R20
	.dbline -1
	.dbline 382
; }
; 
; /******************************************************************************
;  * NAME: 
;  *    clearDisplay
;  *
;  * SYNOPSIS:
;  *    void clearDisplay(void)
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * DESCRIPTION:
;  *    This function clears the display (really).
;  *
;  * OUTPUTS:
;  *    void
;  *
;  * REVISION HISTORY: Provideo
;  *    Glenn Greig (22 Jun 2005)
;  *       Created.
;  *****************************************************************************/
; void clearDisplay(void) 
; {
	.dbline 384
;     char i;
;     for (i = 0; i < MAX_DISPLAY_CHARS; i++) 
	clr R20
	xjmp L51
L48:
	.dbline 385
;     {
	.dbline 386
;         display[i] = ' ';
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,32
	std z+0,R24
	.dbline 387
;     }
L49:
	.dbline 384
	inc R20
L51:
	.dbline 384
	cpi R20,8
	brlo L48
X18:
	.dbline 388
;     UpdateDisplay();
	xcall _UpdateDisplay
	.dbline -2
L47:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbend
	.dbfunc e writeDisplay _writeDisplay fV
;              i -> R20
;           data -> R10,R11
	.even
_writeDisplay::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 411
; }
; 
; /******************************************************************************
;  * NAME: WriteDisplay
;  *    
;  *
;  * SYNOPSIS: void writeDisplay(char *data)
;  *    
;  *
;  * PARAMETERS: char *data is the address of the message to be displayed
;  *    
;  *
;  * DESCRIPTION:This function writes a four letter sequence to the display
;  *             Characters must be of ASCII 7-bit type
;  *
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void writeDisplay(char *data) 
; {
	.dbline 413
;     char i;
;     clearDisplay();
	xcall _clearDisplay
	.dbline 415
;     
;     for (i = 0; i < MAX_DISPLAY_CHARS && data[i] != 0; i++) 
	clr R20
	xjmp L56
L53:
	.dbline 416
;     {
	.dbline 417
;         display[i] = data[i];
	mov R30,R20
	clr R31
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 418
;     }
L54:
	.dbline 415
	inc R20
L56:
	.dbline 415
	cpi R20,8
	brsh L57
X19:
	mov R30,R20
	clr R31
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	tst R2
	brne L53
X20:
L57:
	.dbline 419
;     UpdateDisplay();
	xcall _UpdateDisplay
	.dbline -2
L52:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r i 20 c
	.dbsym r data 10 pc
	.dbend
	.dbfunc e cwriteDisplay _cwriteDisplay fV
;              i -> R20
;           data -> R10,R11
	.even
_cwriteDisplay::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 442
; }
; 
; /******************************************************************************
;  * NAME: WriteDisplay
;  *    
;  *
;  * SYNOPSIS: void cwriteDisplay(const char *data)
;  *    
;  *
;  * PARAMETERS: const char *data is the address of the message to be displayed
;  *    
;  *
;  * DESCRIPTION:This function writes a four letter sequence to the display
;  *             Characters must be of ASCII 7-bit type
;  *
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void cwriteDisplay(const char *data) 
; {
	.dbline 444
;     char i;
;     clearDisplay();
	xcall _clearDisplay
	.dbline 446
;     
;     for (i = 0; i < MAX_DISPLAY_CHARS && data[i] != 0; i++) 
	clr R20
	xjmp L62
L59:
	.dbline 447
;     {
	.dbline 448
;         display[i] = data[i];
	mov R30,R20
	clr R31
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 449
;     }
L60:
	.dbline 446
	inc R20
L62:
	.dbline 446
	cpi R20,8
	brsh L63
X21:
	mov R30,R20
	clr R31
	add R30,R10
	adc R31,R11
	elpm R2,Z
	tst R2
	brne L59
X22:
L63:
	.dbline 450
;     UpdateDisplay();
	xcall _UpdateDisplay
	.dbline -2
L58:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r i 20 c
	.dbsym r data 10 pkc
	.dbend
	.dbfunc e ScrollString _ScrollString fV
;          index -> R20
;              j -> R20
;              i -> R22
;           wait -> R10
;        message -> R12,R13
	.even
_ScrollString::
	xcall push_xgsetF03C
	mov R10,R18
	movw R12,R16
	.dbline -1
	.dbline 473
; }
; 
; /******************************************************************************
;  * NAME: ScrollString
;  *    
;  *
;  * SYNOPSIS: void ScrollString(const char *message, char wait)
;  *    
;  *
;  * PARAMETERS: const char *message points to start of message
;  *             char wait is the delay multiplier
;  *
;  * DESCRIPTION: Scrolls a message across the display
;  *    
;  *
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void ScrollString(const char *message, char wait) 
; {
	.dbline 474
;     char i, j, index = 0;
	clr R20
	.dbline 475
;     for (i = 0; i < MAX_DISPLAY_CHARS; i++) // wipe current display
	clr R22
	xjmp L68
L65:
	.dbline 476
;     { 
	.dbline 477
;         display[i] = ' ';
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,32
	std z+0,R24
	.dbline 478
;     }
L66:
	.dbline 475
	inc R22
L68:
	.dbline 475
	cpi R22,8
	brlo L65
X23:
	.dbline 479
;         UpdateDisplay();
	xcall _UpdateDisplay
	.dbline 481
; //    SendDisplayByte(CLEAR_DISPLAY);
;     WaitFor(wait);
	mov R16,R10
	xcall _WaitFor
	xjmp L70
L69:
	.dbline 483
;     while (message[index]) 
;     {
	.dbline 484
;         for (i = 0; i < 3; i++) 
	clr R22
	xjmp L75
L72:
	.dbline 485
;         {
	.dbline 486
;             display[i] = display[i + 1];
	ldi R24,<_display+1
	ldi R25,>_display+1
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 487
;         }
L73:
	.dbline 484
	inc R22
L75:
	.dbline 484
	cpi R22,3
	brlo L72
X24:
	.dbline 488
;         display[3] = message[index++];
	mov R2,R20
	clr R3
	subi R20,255    ; addi 1
	mov R30,R2
	clr R31
	add R30,R12
	adc R31,R13
	elpm R2,Z
	sts _display+3,R2
	.dbline 489
;         UpdateDisplay();
	xcall _UpdateDisplay
	.dbline 490
;         WaitFor(wait);
	mov R16,R10
	xcall _WaitFor
	.dbline 491
;     }
L70:
	.dbline 482
	mov R30,R20
	clr R31
	add R30,R12
	adc R31,R13
	elpm R2,Z
	tst R2
	brne L69
X25:
	.dbline 492
;     for (j = 0; j < MAX_DISPLAY_CHARS; j++) 
	clr R20
	xjmp L81
L78:
	.dbline 493
;     {
	.dbline 494
;         for (i = 0; i < MAX_DISPLAY_CHARS-1; i++) 
	clr R22
	xjmp L85
L82:
	.dbline 495
;         {
	.dbline 496
;             display[i] = display[i + 1];
	ldi R24,<_display+1
	ldi R25,>_display+1
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_display
	ldi R25,>_display
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 497
;         }
L83:
	.dbline 494
	inc R22
L85:
	.dbline 494
	cpi R22,7
	brlo L82
X26:
	.dbline 498
;         display[3] = ' ';
	ldi R24,32
	sts _display+3,R24
	.dbline 499
;         UpdateDisplay();
	xcall _UpdateDisplay
	.dbline 500
;         WaitFor(wait);
	mov R16,R10
	xcall _WaitFor
	.dbline 501
;     }
L79:
	.dbline 492
	inc R20
L81:
	.dbline 492
	cpi R20,8
	brlo L78
X27:
	.dbline -2
L64:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r index 20 c
	.dbsym r j 20 c
	.dbsym r i 22 c
	.dbsym r wait 10 c
	.dbsym r message 12 pkc
	.dbend
	.dbfunc e WriteDisplayNumber _WriteDisplayNumber fV
;         number -> R10,R11
	.even
_WriteDisplayNumber::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 524
; }
; 
; /******************************************************************************
;  * NAME: WriteDisplayNumber
;  *    
;  *
;  * SYNOPSIS: void WriteDisplayNumber(unsigned int number)
;  *    
;  *
;  * PARAMETERS: unsigned int number is 4 numbers to display
;  *    
;  *
;  * DESCRIPTION: converts the numbers to ascii and sends them to the display
;  *    
;  *
;  * OUTPUTS: void
;  *    
;  *
;  * REVISION HISTORY: Provideo
;  *    
;  *****************************************************************************/
; void WriteDisplayNumber(unsigned int number) 
; {
	.dbline 525
;    csprintf(display, "%4.4d", number);
	std y+1,R11
	std y+0,R10
	ldi R18,<L89
	ldi R19,>L89
	ldi R16,<_display
	ldi R17,>_display
	xcall _csprintf
	.dbline 526
;    UpdateDisplay(); 
	xcall _UpdateDisplay
	.dbline -2
L88:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r number 10 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\display.c
_display:
	.blkb 8
	.dbsym s display _display A[8:8]c
	.area lit(rom, con, rel)
L89:
	.byte 37,52,46,52,'d,0
; }
; 
; 
