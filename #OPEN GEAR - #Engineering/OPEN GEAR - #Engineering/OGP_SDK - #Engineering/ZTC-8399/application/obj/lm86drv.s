	.module lm86drv.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\lm86drv.c
	.area lit(rom, con, rel)
_clockpins::
	.byte 1,1
	.byte 1,1
	.dbsym e clockpins _clockpins A[4:4]kc
_datapins::
	.byte 2,4
	.byte 8,16
	.dbsym e datapins _datapins A[4:4]kc
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\lm86drv.c
	.dbfunc e lm86Open _lm86Open fV
;        channel -> R16
	.even
_lm86Open::
	.dbline -1
	.dbline 90
; // Filename: lm86drv.c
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
; //      Driver for communicating with the LM86 temperature sensor
; //      from the Atmel AT90CAN128.
; 
; 
; /*** HEADER FILES TO INCLUDE  ***/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "lm86drv.h"
; 
; /*** CONSTANT DEFINITIONS     ***/
; #define LM86_PORT       PORTA
; #define LM86_PIN        PINA
; #define LM86_CLOCK      PORTA
; #define LM86_DIR        DDRA
; 
; #define LM86_ADDR       0x98   // bus address for the LM86
; #define LM86_READ       0x01   // indicates we are reading
; #define LM86_WRITE      0x00   // indicates we are writing
; 
; /*** VARIABLE DECLARATIONS    ***/
; 
; static unsigned char  lm86_clk;       // clock pin
; static unsigned char  lm86_data;      // data pin
; 
; /** clock pin for each channel */
; const char clockpins[4] =
; {
;    BIT(PA0),
;    BIT(PA0),
;    BIT(PA0),
;    BIT(PA0)
; };
; 
; /** data pin for each channel */
; const char datapins[4] =
; {
;    BIT(PA1),
;    BIT(PA2),
;    BIT(PA3),
;    BIT(PA4)
; };
; 
; /**
;  *  initialize communications with the selected channel
;  */
; void lm86Open(char channel)
; {
	.dbline 92
;    // first set the pins to be used
;    lm86_data = datapins[channel & 0x03];
	ldi R24,<_datapins
	ldi R25,>_datapins
	mov R30,R16
	clr R31
	andi R30,3
	andi R31,0
	add R30,R24
	adc R31,R25
	elpm R2,Z
	sts _lm86_data,R2
	.dbline 93
;    lm86_clk  = clockpins[channel & 0x03];
	ldi R24,<_clockpins
	ldi R25,>_clockpins
	mov R30,R16
	clr R31
	andi R30,3
	andi R31,0
	add R30,R24
	adc R31,R25
	elpm R2,Z
	sts _lm86_clk,R2
	.dbline 96
;    
;    // set both clock and data high
;    LM86_PORT |= lm86_data;
	lds R2,_lm86_data
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 97
;    LM86_PORT |= lm86_data;
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 100
; 
;    // configure clock and data as outputs
;    LM86_DIR |= lm86_data;
	in R3,0x1
	or R3,R2
	out 0x1,R3
	.dbline 101
;    LM86_DIR |= lm86_clk;
	lds R2,_lm86_clk
	in R3,0x1
	or R3,R2
	out 0x1,R3
	.dbline 103
;    
;    _NOP();
	nop
	.dbline 106
; 
;    // transition data line low to set the start condition
;    LM86_PORT &= ~lm86_data;
	lds R2,_lm86_data
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 107
;    _NOP();
	nop
	.dbline 110
; 
;    // now transition clock low to be ready to send data
;    LM86_PORT &= ~lm86_clk;
	lds R2,_lm86_clk
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 111
;    _NOP();
	nop
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r channel 16 c
	.dbend
	.dbfunc e lm86Close _lm86Close fV
	.even
_lm86Close::
	.dbline -1
	.dbline 118
; }
; 
; /**
;  *  terminate communications with the lm86
;  */
; void lm86Close()
; {
	.dbline 120
;    // set clock low
;    LM86_PORT &= ~lm86_clk;
	lds R2,_lm86_clk
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 121
;    _NOP();
	nop
	.dbline 124
;    
;    // output data low
;    LM86_PORT &= ~lm86_data;
	lds R2,_lm86_data
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 125
;    LM86_DIR  |= lm86_data;
	lds R2,_lm86_data
	in R3,0x1
	or R3,R2
	out 0x1,R3
	.dbline 126
;    _NOP();
	nop
	.dbline 129
;    
;    // set clock high
;    LM86_PORT |= lm86_clk;
	lds R2,_lm86_clk
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 130
;    _NOP();
	nop
	.dbline 133
;    
;    // transition the data high (stop condition)
;    LM86_PORT |= lm86_data;
	lds R2,_lm86_data
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 134
;    _NOP();
	nop
	.dbline 137
; 
;    // release the control lines (configure to inputs)
;    LM86_DIR &= ~lm86_data;
	com R2
	in R3,0x1
	and R3,R2
	out 0x1,R3
	.dbline 138
;    LM86_DIR &= ~lm86_clk;
	lds R2,_lm86_clk
	com R2
	in R3,0x1
	and R3,R2
	out 0x1,R3
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e lm86SendByte _lm86SendByte fV
;       bitcount -> R20
;           data -> R16
	.even
_lm86SendByte::
	st -y,R20
	.dbline -1
	.dbline 146
; }
; 
; /**
;  *  send one byte to the lm86
;  *  comms must be started first with lm86Open() 
;  */
; void lm86SendByte(char data)
; {
	.dbline 148
;    // transfer 9 bits 
;    char bitcount = 9;
	ldi R20,9
	.dbline 151
;    
;    // make sure data line is configured for output
;    LM86_DIR |= lm86_data;
	lds R2,_lm86_data
	in R3,0x1
	or R3,R2
	out 0x1,R3
	xjmp L5
L4:
	.dbline 155
;    
;    // send bits MSB first
;    while (bitcount--)
;    {
	.dbline 157
;       // set the data line
;       if (data & 0x80)
	sbrs R16,7
	rjmp L7
X0:
	.dbline 158
;          LM86_PORT |= lm86_data;
	lds R2,_lm86_data
	in R3,0x2
	or R3,R2
	out 0x2,R3
	xjmp L8
L7:
	.dbline 160
;       else
;          LM86_PORT &= ~lm86_data;
	lds R2,_lm86_data
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
L8:
	.dbline 162
;          
;       _NOP();
	nop
	.dbline 165
;       
;       // toggle the clock high, then low
;       LM86_PORT |= lm86_clk;
	lds R2,_lm86_clk
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 166
;       _NOP();
	nop
	.dbline 168
;       
;       LM86_PORT &= ~lm86_clk;
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 169
;       _NOP();
	nop
	.dbline 172
;       
;       // shift the data left
;       data <<= 1;
	lsl R16
	.dbline 173
;    }
L5:
	.dbline 154
	mov R2,R20
	clr R3
	subi R20,1
	tst R2
	brne L4
X1:
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r bitcount 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e lm86ReadByte _lm86ReadByte fc
;       bitcount -> R18
;           data -> R16
	.even
_lm86ReadByte::
	.dbline -1
	.dbline 181
; }
;    
; /**
;  *  read one byte from the lm86
;  *  comms must be started first with lm86Open() 
;  */
; unsigned char lm86ReadByte(void)
; {
	.dbline 183
;    // transfer 8 bits 
;    char bitcount = 8;
	ldi R18,8
	.dbline 186
; 
;    // the input byte
;    char data = 0;
	clr R16
	.dbline 189
;    
;    // make sure data line is configured for input
;    LM86_DIR &= ~lm86_data;
	lds R2,_lm86_data
	com R2
	in R3,0x1
	and R3,R2
	out 0x1,R3
	xjmp L11
L10:
	.dbline 193
;    
;    // read bits MSB first
;    while (bitcount--)
;    {
	.dbline 195
;       // shift previous results left
;       data <<= 1;
	lsl R16
	.dbline 198
; 
;       // toggle the clock high
;       LM86_PORT |= lm86_clk;
	lds R2,_lm86_clk
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 199
;       _NOP();
	nop
	.dbline 202
; 
;       // sample the data line
;       if (LM86_PIN & lm86_data)
	lds R2,_lm86_data
	in R3,0x0
	and R3,R2
	breq L13
X2:
	.dbline 203
;          data |= 0x01;
	ori R16,1
	xjmp L14
L13:
	.dbline 205
;       else
;          data |= 0x00;
L14:
	.dbline 208
; 
;       // toggle the clock back low
;       LM86_PORT &= ~lm86_clk;
	lds R2,_lm86_clk
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 209
;       _NOP();
	nop
	.dbline 210
;    }
L11:
	.dbline 192
	mov R2,R18
	clr R3
	subi R18,1
	tst R2
	brne L10
X3:
	.dbline 213
;    
;    // toggle the clock high and low again for acknowledge
;    LM86_PORT |= lm86_clk;
	lds R2,_lm86_clk
	in R3,0x2
	or R3,R2
	out 0x2,R3
	.dbline 214
;    _NOP();
	nop
	.dbline 215
;    LM86_PORT &= ~lm86_clk;
	com R2
	in R3,0x2
	and R3,R2
	out 0x2,R3
	.dbline 216
;    _NOP();
	nop
	.dbline 218
; 
;    return data;
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbsym r bitcount 18 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e lm86SendCommand _lm86SendCommand fV
;        command -> R10
;        channel -> R12
	.even
_lm86SendCommand::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 225
; }
;    
; /**
;  *  send a command to the LM86
;  */
; void lm86SendCommand(char channel, char command)
; {
	.dbline 226
;    lm86Open(channel);
	mov R16,R12
	xcall _lm86Open
	.dbline 227
;    lm86SendByte(LM86_ADDR | LM86_WRITE);
	ldi R16,152
	xcall _lm86SendByte
	.dbline 228
;    lm86SendByte(command);
	mov R16,R10
	xcall _lm86SendByte
	.dbline 229
;    lm86Close();
	xcall _lm86Close
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r command 10 c
	.dbsym r channel 12 c
	.dbend
	.dbfunc e lm86ReadTemp _lm86ReadTemp fc
;           temp -> R10
;        channel -> R10
	.even
_lm86ReadTemp::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 236
; }
; 
; /**
;  *  read the local temperature from the LM86
;  */
; char lm86ReadTemp(char channel)
; {
	.dbline 238
;    char temp;
;    lm86SendCommand(channel, 0);
	clr R18
	mov R16,R10
	xcall _lm86SendCommand
	.dbline 239
;    lm86Open(channel);
	mov R16,R10
	xcall _lm86Open
	.dbline 240
;    lm86SendByte(LM86_ADDR | LM86_READ);
	ldi R16,153
	xcall _lm86SendByte
	.dbline 241
;    temp = lm86ReadByte();
	xcall _lm86ReadByte
	mov R10,R16
	.dbline 242
;    lm86Close();
	xcall _lm86Close
	.dbline 243
;    return temp;
	mov R16,R10
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r channel 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\lm86drv.c
_lm86_data:
	.blkb 1
	.dbsym s lm86_data _lm86_data c
_lm86_clk:
	.blkb 1
	.dbsym s lm86_clk _lm86_clk c
; }
