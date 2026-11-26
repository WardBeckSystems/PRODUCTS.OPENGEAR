	.module adclib.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\adclib.c
	.dbfunc e getAdcValue _getAdcValue fi
;        channel -> R16
	.even
_getAdcValue::
	.dbline -1
	.dbline 75
; // Filename: adclib.c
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
; //      Driver for the AVR internal 10-bit ADC.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "common/adclib.h"
; 
; #define ADC_BIN      32  // bin size in counts
; #define MAX_BIN      32  // number of bins in 10-bit register
; #define ADC_ROUND    16  // half-bin used for rounding
; 
; /*****************************************************************************
;  * NAME:
;  *    getAdcValue
;  *
;  * SYNOPSYS:
;  *    unsigned int getAdcValue(unsigned char channel)
;  *
;  * DESCRIPTION:
;  *    Reads the specified ADC channel
;  *
;  * PARAMETERS:
;  *    channel - which channel to read (0-7)
;  *
;  * RETURNS:
;  *    Returns the 10-bit value as an unsigned int
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (15 Feb 2005)
;  *        Created.
;  ****************************************************************************/
; unsigned int getAdcValue(unsigned char channel)
; {
	.dbline 76
;    if (channel < ADC_CHANNELS)
	cpi R16,8
	brsh L2
X0:
	.dbline 77
;    {
	.dbline 79
;       // select the channel and external Vcc reference
;       ADMUX  = BIT(REFS0) | (channel & 0x07);
	mov R24,R16
	andi R24,7
	ori R24,64
	sts 124,R24
	.dbline 81
;       // turn on the ADC and set the clock divisor
;       ADCSRA = BIT(ADEN) | BIT(ADPS2) | BIT(ADPS1) | BIT(ADPS0);
	ldi R24,135
	sts 122,R24
	.dbline 83
;       // start the conversion
;       ADCSRA |= BIT(ADSC);
	lds R24,122
	ori R24,64
	sts 122,R24
L4:
	.dbline 87
;       
;       // spin until it is done
;       while (ADCSRA & BIT(ADSC))
;          ;
L5:
	.dbline 86
	lds R2,122
	sbrc R2,6
	rjmp L4
X1:
	.dbline 88
;       return ADC;
	lds R16,120
	lds R17,120+1
	xjmp L1
L2:
	.dbline 91
;    }
;    
;    return 0;
	clr R16
	clr R17
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r channel 16 c
	.dbend
	.dbfunc e getAdcBin _getAdcBin fi
;        channel -> R10
	.even
_getAdcBin::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 116
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getAdcBin
;  *
;  * SYNOPSYS:
;  *    unsigned int getAdcBin(unsigned char channel)
;  *
;  * DESCRIPTION:
;  *    Reads the specified ADC channel and converts it to a bin using
;  *    the Zeus standard resistor values.
;  *
;  * PARAMETERS:
;  *    channel - which channel to read (0-7)
;  *
;  * RETURNS:
;  *    Returns the scaled value (0 to 31)
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (15 Feb 2005)
;  *        Created.
;  ****************************************************************************/
; unsigned int getAdcBin(unsigned char channel)
; {
	.dbline 117
;    return MAX_BIN - (getAdcValue(channel) + ADC_ROUND) / ADC_BIN;
	mov R16,R10
	xcall _getAdcValue
	ldi R18,5
	ldi R19,0
	subi R16,240  ; offset = 16
	sbci R17,255
	xcall lsr16
	movw R2,R16
	ldi R16,32
	ldi R17,0
	sub R16,R2
	sbc R17,R3
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r channel 10 c
	.dbend
	.dbfunc e getAdcLetter _getAdcLetter fc
;            adc -> R12,R13
;        channel -> R10
	.even
_getAdcLetter::
	xcall push_xgset003C
	mov R10,R16
	.dbline -1
	.dbline 142
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getAdcBin
;  *
;  * SYNOPSYS:
;  *    unsigned int getAdcBin(unsigned char channel)
;  *
;  * DESCRIPTION:
;  *    Reads the specified ADC channel and converts it to a letter using
;  *    the Zeus standard resistor values.  Used for board type and rev.
;  *
;  * PARAMETERS:
;  *    channel - which channel to read (0-7)
;  *
;  * RETURNS:
;  *    Returns the scaled value (@, A, B, etc.)
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (15 Feb 2005)
;  *        Created.
;  ****************************************************************************/
; unsigned char getAdcLetter(unsigned char channel)
; {
	.dbline 143
;    unsigned int   adc = getAdcBin(channel);
	mov R16,R10
	xcall _getAdcBin
	movw R12,R16
	.dbline 145
;    
;    if ( adc )
	cpi R16,0
	cpc R16,R17
	breq L9
X2:
	.dbline 146
;         return '@' + getAdcBin(channel);
	mov R16,R10
	xcall _getAdcBin
	subi R16,192  ; offset = 64
	sbci R17,255
	xjmp L8
L9:
	.dbline 148
;    else
;         return ' ';
	ldi R16,32
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r adc 12 i
	.dbsym r channel 10 c
	.dbend
	.dbfunc e getSlotID _getSlotID fc
	.even
_getSlotID::
	.dbline -1
	.dbline 172
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getSlotID
;  *
;  * SYNOPSYS:
;  *    unsigned char getSlotID(void)
;  *
;  * DESCRIPTION:
;  *    Reads the slot ID from ADC channel 0.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * RETURNS:
;  *    Returns the slot ID (1 to 32) - or 0 for the FINC
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (15 Feb 2005)
;  *        Created.
;  ****************************************************************************/
; unsigned char getSlotID(void)
; {
	.dbline 174
; #ifndef FINC_AVR
;    return 1 + getAdcBin(ADC_SLOTID);
	clr R16
	xcall _getAdcBin
	subi R16,255  ; offset = 1
	sbci R17,255
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getRearModuleType _getRearModuleType fI
	.even
_getRearModuleType::
	.dbline -1
	.dbline 201
; #else
;    return 0;
; #endif
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getRearModuleType
;  *
;  * SYNOPSYS:
;  *    int getRearModuleType(void)
;  *
;  * DESCRIPTION:
;  *    Reads the rear module type from ADC channel 1.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * RETURNS:
;  *    Returns the rear module type (0 to 31); 0 = none.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 Apr 2006)
;  *        Created.
;  ****************************************************************************/
; int getRearModuleType(void)
; {
	.dbline 202
;    return getAdcBin(ADC_BMTYPE);
	ldi R16,1
	xcall _getAdcBin
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getOptionCardType _getOptionCardType fI
	.even
_getOptionCardType::
	.dbline -1
	.dbline 226
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getOptionCardType
;  *
;  * SYNOPSYS:
;  *    int getOptionCardType(void)
;  *
;  * DESCRIPTION:
;  *    Reads the option card type from ADC channel 4.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * RETURNS:
;  *    Returns the option card type (0 to 31); 0 = none.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (16 Apr 2006)
;  *        Created.
;  ****************************************************************************/
; int getOptionCardType(void)
; {
	.dbline 227
;    return getAdcBin(ADC_DAUGHTER);
	ldi R16,4
	xcall _getAdcBin
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getBoardType _getBoardType fI
	.even
_getBoardType::
	.dbline -1
	.dbline 234
; }
; 
; /**
;  * Read the board type from ADC channel 5.
;  */
; int getBoardType(void)
; {
	.dbline 235
;    return getAdcBin(ADC_BOARDTYPE);
	ldi R16,5
	xcall _getAdcBin
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getBoardIssue _getBoardIssue fI
	.even
_getBoardIssue::
	.dbline -1
	.dbline 259
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getBoardIssue
;  *
;  * SYNOPSYS:
;  *    int getBoardIssue(void)
;  *
;  * DESCRIPTION:
;  *    Reads the board issue from ADC.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * RETURNS:
;  *    Returns the board issue.
;  *
;  * REVISION HISTORY:
;  *    Joel Duggan (25 Feb 2008)
;  *        Created.
;  ****************************************************************************/
; int getBoardIssue(void)
; {
	.dbline 260
;    return getAdcBin(ADC_BOARDISSUE);
	ldi R16,7
	xcall _getAdcBin
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getBoardRevision _getBoardRevision fI
	.even
_getBoardRevision::
	.dbline -1
	.dbline 284
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    getBoardRevision
;  *
;  * SYNOPSYS:
;  *    int getBoardRevision(void)
;  *
;  * DESCRIPTION:
;  *    Reads the board revision from ADC.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * RETURNS:
;  *    Returns the board revision.
;  *
;  * REVISION HISTORY:
;  *    Joel Duggan (25 Feb 2008)
;  *        Created.
;  ****************************************************************************/
; int getBoardRevision(void)
; {
	.dbline 285
;    return getAdcBin(ADC_BOARDREV);
	ldi R16,6
	xcall _getAdcBin
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
; }
