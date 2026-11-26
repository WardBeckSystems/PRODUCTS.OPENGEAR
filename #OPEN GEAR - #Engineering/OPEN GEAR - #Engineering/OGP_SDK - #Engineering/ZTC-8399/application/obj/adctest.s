	.module adctest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
_lastUpdate:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.dbsym s lastUpdate _lastUpdate c
L3:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.dbfunc e showSlotAndCurrent _showSlotAndCurrent fV
	.dbsym s stage L3 c
;            val -> R12,R13
;        display -> y+4
;            now -> R10
	.even
_showSlotAndCurrent::
	xcall push_xgset30FC
	sbiw R28,16
	.dbline -1
	.dbline 61
; // Filename: adctest.c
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
; //      Functions to display ADC values on the front LED display.
; 
; 
; #include <stdio.h>
; 
; #include "common/clock.h"
; #include "common/adclib.h"
; 
; #include "adctest.h"
; #include "display.h"
; #include "ztcboard.h"
; 
; // this is the last time we printed something
; static unsigned char lastUpdate = 0;
; 
; /**
;  *  Cycle through slot number, load current, logic current.
;  */
; void showSlotAndCurrent(void)
; {
	.dbline 64
;    static unsigned char stage = 0;   // what are we showing
; 
;    unsigned char now = getSecond();  // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 68
;    unsigned int val;                 // temp variable for power & voltage
;    char display[12];                 // where to format display
; 
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R16,R2
	brne X6
	xjmp L4
X6:
X0:
	.dbline 69
;    {
	.dbline 70
;       switch (stage)
	lds R20,L3
	clr R21
	cpi R20,0
	cpc R20,R21
	breq L9
X1:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L11
X2:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L13
X3:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L15
X4:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X7
	xjmp L17
X7:
X5:
	xjmp L6
L9:
	.dbline 73
;       {
;          case 0:
;             csprintf(display, "Slot %2d ", getSlotID());
	xcall _getSlotID
	mov R2,R16
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L10
	ldi R19,>L10
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 74
;             break;
	xjmp L7
L11:
	.dbline 76
;          case 1:
;             csprintf(display, "Load%4d", getLoadCurrent());
	xcall _getLoadCurrent
	movw R12,R16
	std y+1,R13
	std y+0,R12
	ldi R18,<L12
	ldi R19,>L12
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 77
;             break;
	xjmp L7
L13:
	.dbline 79
;          case 2:
;             csprintf(display, "LDV %4d", getLogicCurrent());
	xcall _getLogicCurrent
	movw R12,R16
	std y+1,R13
	std y+0,R12
	ldi R18,<L14
	ldi R19,>L14
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 80
;             break;
	xjmp L7
L15:
	.dbline 82
;          case 3:
;             val = getSupplyVoltage();
	xcall _getSupplyVoltage
	movw R12,R16
	.dbline 83
;             csprintf(display, "RAIL%2d.%d", val / 1000, (val / 100) % 10);
	ldi R18,100
	ldi R19,0
	xcall div16u
	ldi R18,10
	ldi R19,0
	xcall mod16u
	std y+3,R17
	std y+2,R16
	ldi R18,1000
	ldi R19,3
	movw R16,R12
	xcall div16u
	std y+1,R17
	std y+0,R16
	ldi R18,<L16
	ldi R19,>L16
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 84
;             break;
	xjmp L7
L17:
L6:
	.dbline 87
;          case 4:
;          default:
;             val = getPowerConsumption();
	xcall _getPowerConsumption
	movw R14,R16
	movw R12,R14
	.dbline 88
;             csprintf(display, "PWR %2d.%d", val / 1000, (val / 100) % 10);
	ldi R18,100
	ldi R19,0
	xcall div16u
	ldi R18,10
	ldi R19,0
	xcall mod16u
	std y+3,R17
	std y+2,R16
	ldi R18,1000
	ldi R19,3
	movw R16,R12
	xcall div16u
	std y+1,R17
	std y+0,R16
	ldi R18,<L18
	ldi R19,>L18
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 89
;             break;
L7:
	.dbline 91
;       }
;       writeDisplay(display);
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _writeDisplay
	.dbline 93
; 
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 94
;       stage = (stage + 1) % 5;
	ldi R17,5
	lds R16,L3
	subi R16,255    ; addi 1
	xcall mod8u
	sts L3,R16
	.dbline 95
;    }
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,16
	xjmp pop_xgset30FC
	.dbsym r val 12 i
	.dbsym l display 4 A[12:12]c
	.dbsym r now 10 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
L20:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.dbfunc e showRawAdc _showRawAdc fV
	.dbsym s channel L20 c
;        display -> y+4
;            now -> R10
	.even
_showRawAdc::
	st -y,R10
	sbiw R28,16
	.dbline -1
	.dbline 102
; }
; 
; /**
;  *  Cycle through raw ADC values.
;  */
; void showRawAdc(void)
; {
	.dbline 105
;    static unsigned char channel = 0; // channel to display
; 
;    unsigned char now = getSecond();  // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 108
;    char display[12];                 // where to format display
; 
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R16,R2
	breq L21
X8:
	.dbline 109
;    {
	.dbline 110
;       csprintf(display, "ADC%d%4d", channel, getAdcValue(channel));
	lds R16,L20
	xcall _getAdcValue
	std y+3,R17
	std y+2,R16
	lds R2,L20
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L23
	ldi R19,>L23
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 111
;       writeDisplay(display);
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _writeDisplay
	.dbline 113
; 
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 114
;       channel = (channel + 1) % ADC_CHANNELS;
	ldi R17,8
	lds R16,L20
	subi R16,255    ; addi 1
	xcall mod8u
	sts L20,R16
	.dbline 115
;    }
L21:
	.dbline -2
L19:
	.dbline 0 ; func end
	adiw R28,16
	ld R10,y+
	ret
	.dbsym l display 4 A[12:12]c
	.dbsym r now 10 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
L25:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
L26:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\adctest.c
	.dbfunc e showAvgPower _showAvgPower fV
	.dbsym s total L26 l
	.dbsym s count L25 c
;          power -> R12,R13
;        display -> y+4
;            now -> R10
	.even
_showAvgPower::
	xcall push_xgsetF03C
	sbiw R28,16
	.dbline -1
	.dbline 122
; }
; 
; /**
;  *  Display the average power consumption
;  */
; void showAvgPower(void)
; {
	.dbline 126
;    static unsigned char count = 0;   // number of samples
;    static unsigned long total = 0;   // sum of readings
; 
;    unsigned char now = getSecond();  // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 130
;    char display[12];                 // where to format display
; 
;    // take a sample and add it to the total
;    count++;
	lds R24,L25
	subi R24,255    ; addi 1
	sts L25,R24
	.dbline 131
;    total += getPowerConsumption();
	xcall _getPowerConsumption
	movw R2,R16
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	lds R8,L26+2
	lds R9,L26+2+1
	lds R6,L26
	lds R7,L26+1
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	sts L26+1,R7
	sts L26,R6
	sts L26+2+1,R9
	sts L26+2,R8
	.dbline 134
; 
;    // on update, compute and print the average power
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R10,R2
	brne X11
	xjmp L27
X11:
X9:
	.dbline 135
;    {
	.dbline 136
;       unsigned int power = 0;
	clr R12
	clr R13
	.dbline 137
;       if (count != 0)
	lds R2,L25
	tst R2
	breq L29
X10:
	.dbline 138
;          power = (unsigned int) (total / count);
	clr R3
	clr R4
	clr R5
	movw R16,R6
	movw R18,R8
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32u
	movw R12,R16
L29:
	.dbline 140
; 
;       csprintf(display, "PWR %2d.%d", power / 1000, (power / 100) % 10);
	ldi R18,100
	ldi R19,0
	movw R16,R12
	xcall div16u
	ldi R18,10
	ldi R19,0
	xcall mod16u
	std y+3,R17
	std y+2,R16
	ldi R18,1000
	ldi R19,3
	movw R16,R12
	xcall div16u
	std y+1,R17
	std y+0,R16
	ldi R18,<L18
	ldi R19,>L18
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 141
;       writeDisplay(display);
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _writeDisplay
	.dbline 144
; 
;       // reset the sum to start another reading
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 145
;       total = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts L26+1,R21
	sts L26,R20
	sts L26+2+1,R23
	sts L26+2,R22
	.dbline 146
;       count = 0;
	clr R2
	sts L25,R2
	.dbline 147
;    }
L27:
	.dbline -2
L24:
	.dbline 0 ; func end
	adiw R28,16
	xjmp pop_xgsetF03C
	.dbsym r power 12 i
	.dbsym l display 4 A[12:12]c
	.dbsym r now 10 c
	.dbend
	.dbfunc e showSlotID _showSlotID fV
;        display -> y+2
	.even
_showSlotID::
	sbiw R28,14
	.dbline -1
	.dbline 154
; }
; 
; /**
;  *  Display the slot ID
;  */
; void showSlotID(void)
; {
	.dbline 156
;    char display[12];  // where to format display
;    csprintf(display, "Slot %2d ", getSlotID());
	xcall _getSlotID
	mov R2,R16
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L10
	ldi R19,>L10
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _csprintf
	.dbline 157
;    writeDisplay(display);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _writeDisplay
	.dbline -2
L31:
	.dbline 0 ; func end
	adiw R28,14
	ret
	.dbsym l display 2 A[12:12]c
	.dbend
	.dbfunc e printAdcReport _printAdcReport fV
;          volts -> R12,R13
;          power -> R10,R11
	.even
_printAdcReport::
	xcall push_xgset30FC
	sbiw R28,10
	.dbline -1
	.dbline 164
; }
; 
; /**
;  *  Print an Adc report to debug console.
;  */
; void printAdcReport(void)
; {
	.dbline 165
;    unsigned int power = getPowerConsumption();
	xcall _getPowerConsumption
	movw R10,R16
	.dbline 166
;    unsigned int volts = getSupplyVoltage();
	xcall _getSupplyVoltage
	movw R12,R16
	.dbline 168
; 
;    cprintf("P: %2d.%d  V: %2d.%d  L: %4d  C: %4d\n",
	xcall _getLoadCurrent
	movw R14,R16
	xcall _getLogicCurrent
	movw R20,R16
	std y+9,R21
	std y+8,R20
	std y+7,R15
	std y+6,R14
	ldi R18,100
	ldi R19,0
	movw R16,R12
	xcall div16u
	ldi R18,10
	ldi R19,0
	xcall mod16u
	std y+5,R17
	std y+4,R16
	ldi R18,1000
	ldi R19,3
	movw R16,R12
	xcall div16u
	std y+3,R17
	std y+2,R16
	ldi R18,100
	ldi R19,0
	movw R16,R10
	xcall div16u
	ldi R18,10
	ldi R19,0
	xcall mod16u
	std y+1,R17
	std y+0,R16
	ldi R18,1000
	ldi R19,3
	movw R16,R10
	xcall div16u
	movw R18,R16
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,10
	xjmp pop_xgset30FC
	.dbsym r volts 12 i
	.dbsym r power 10 i
	.dbend
	.area lit(rom, con, rel)
L33:
	.byte 'P,58,32,37,50,'d,46,37,'d,32,32,'V,58,32,37,50
	.byte 'd,46,37,'d,32,32,'L,58,32,37,52,'d,32,32,'C,58
	.byte 32,37,52,'d,10,0
L23:
	.byte 'A,'D,'C,37,'d,37,52,'d,0
L18:
	.byte 'P,'W,'R,32,37,50,'d,46,37,'d,0
L16:
	.byte 'R,'A,'I,'L,37,50,'d,46,37,'d,0
L14:
	.byte 'L,'D,'V,32,37,52,'d,0
L12:
	.byte 'L,'o,'a,'d,37,52,'d,0
L10:
	.byte 'S,'l,'o,'t,32,37,50,'d,32,0
;            power / 1000, (power / 100) % 10,
;            volts / 1000, (volts / 100) % 10,
;            getLoadCurrent(),
;            getLogicCurrent());
; }
; 
