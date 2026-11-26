	.module temptest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
_lastUpdate:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
	.dbsym s lastUpdate _lastUpdate c
	.area lit(rom, con, rel)
_padNumber::
	.byte 10,11
	.byte 3,20
	.dbsym e padNumber _padNumber A[4:4]kc
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
	.dbfunc s displayTemperature _displayTemperature fV
;        display -> y+4
;         sensor -> R10
	.even
_displayTemperature:
	st -y,R10
	mov R10,R16
	sbiw R28,16
	.dbline -1
	.dbline 65
; // Filename: temptest.c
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
; //      Functions to display temperature values on the front LED display.
; 
; 
; #include <stdio.h>
; 
; #include "common/clock.h"
; 
; #include "display.h"
; #include "lm86drv.h"
; #include "temptest.h"
; 
; // this is the last time we printed something
; static unsigned char lastUpdate = 0;
; 
; #define MAX_SENSOR 4
; 
; // the pad number for each measurement
; const unsigned char padNumber[MAX_SENSOR] = { 10, 11, 3, 20 };
; 
; /**
;  *  display the temperature for the specified sensor
;  */
; static void displayTemperature(unsigned char sensor)
; {
	.dbline 68
;    char display[12];   // where to format display output
; 
;    sensor %= MAX_SENSOR;
	ldi R17,4
	mov R16,R10
	xcall mod8u
	mov R10,R16
	.dbline 69
;    csprintf(display, "Temp%d%3d", sensor + 1, lm86ReadTemp(sensor));
	xcall _lm86ReadTemp
	mov R2,R16
	clr R3
	std y+3,R3
	std y+2,R2
	mov R24,R10
	clr R25
	adiw R24,1
	std y+1,R25
	std y+0,R24
	ldi R18,<L3
	ldi R19,>L3
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 70
;    writeDisplay(display);
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _writeDisplay
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,16
	ld R10,y+
	ret
	.dbsym l display 4 A[12:12]c
	.dbsym r sensor 10 c
	.dbend
	.dbfunc s showTemperature _showTemperature fV
;            now -> R10
;         sensor -> R12
	.even
_showTemperature:
	st -y,R10
	st -y,R12
	mov R12,R16
	.dbline -1
	.dbline 77
; }
;    
; /**
;  *  show the temperature from the specified sensor.
;  */
; static void showTemperature(unsigned char sensor)
; {
	.dbline 78
;    unsigned char now = getSecond();  // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 80
;    
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R16,R2
	breq L5
X0:
	.dbline 81
;    {
	.dbline 82
;       displayTemperature(sensor);
	mov R16,R12
	xcall _displayTemperature
	.dbline 83
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 84
;    }
L5:
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r now 10 c
	.dbsym r sensor 12 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
L8:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\temptest.c
	.dbfunc e cycleTemperature _cycleTemperature fV
	.dbsym s sensor L8 c
;            now -> R10
	.even
_cycleTemperature::
	st -y,R10
	.dbline -1
	.dbline 91
; }
; 
; /**
;  *  cycle through the temperature sensors.
;  */
; void cycleTemperature(void)
; {
	.dbline 93
;    static unsigned char sensor = 0;  // which sensor to display
;    unsigned char now = getSecond();  // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 95
;    
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R16,R2
	breq L9
X1:
	.dbline 96
;    {
	.dbline 97
;       sensor = (sensor + 1) % MAX_SENSOR;
	ldi R17,4
	lds R16,L8
	subi R16,255    ; addi 1
	xcall mod8u
	sts L8,R16
	.dbline 98
;       displayTemperature(sensor);
	xcall _displayTemperature
	.dbline 99
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 100
;    }
L9:
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r now 10 c
	.dbend
	.dbfunc s findMaxTemperature _findMaxTemperature fc
;           temp -> R14
;        maxchan -> R10
;        maxtemp -> R12
;         sensor -> R20
	.even
_findMaxTemperature:
	xcall push_xgset30FC
	.dbline -1
	.dbline 107
; }
; 
; /**
;  *  show the maximum temperature at any time.
;  */
; static unsigned char findMaxTemperature(void)
; {
	.dbline 108
;    unsigned char sensor  = 0;       // loop variable 
	.dbline 109
;    unsigned char maxchan = 0;       // hottest channel found
	clr R10
	.dbline 110
;    char maxtemp = lm86ReadTemp(0);  // max temperature
	clr R16
	xcall _lm86ReadTemp
	mov R12,R16
	.dbline 113
;    
;    // find the maximum temperature
;    for (sensor = 1; sensor < MAX_SENSOR; sensor++)
	ldi R20,1
	xjmp L15
L12:
	.dbline 114
;    {
	.dbline 115
;       char temp = lm86ReadTemp(sensor);
	mov R16,R20
	xcall _lm86ReadTemp
	mov R14,R16
	.dbline 116
;       if (temp > maxtemp)
	mov R2,R12
	clr R3
	mov R4,R14
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L16
X2:
	.dbline 117
;       {
	.dbline 118
;          maxchan = sensor;
	mov R10,R20
	.dbline 119
;          maxtemp = temp;
	mov R12,R4
	.dbline 120
;       }
L16:
	.dbline 121
;    }
L13:
	.dbline 113
	inc R20
L15:
	.dbline 113
	cpi R20,4
	brlo L12
X3:
	.dbline 122
;    return maxchan;
	mov R16,R10
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r temp 14 c
	.dbsym r maxchan 10 c
	.dbsym r maxtemp 12 c
	.dbsym r sensor 20 c
	.dbend
	.dbfunc e showMaxTemperature _showMaxTemperature fV
;         sensor -> R12
;        display -> y+4
;            now -> R10
	.even
_showMaxTemperature::
	xcall push_xgset00FC
	sbiw R28,16
	.dbline -1
	.dbline 129
; }
; 
; /**
;  *  show the maximum temperature at any time.
;  */
; void showMaxTemperature(void)
; {
	.dbline 130
;    unsigned char now = getSecond();  // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 133
;    char display[12];                 // where to format display output
;    
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R16,R2
	breq L19
X4:
	.dbline 134
;    {
	.dbline 135
;       unsigned char sensor = findMaxTemperature();
	xcall _findMaxTemperature
	mov R12,R16
	.dbline 136
;       csprintf(display, "TMAX%d%3d", sensor + 1, lm86ReadTemp(sensor));
	xcall _lm86ReadTemp
	mov R14,R16
	mov R2,R14
	clr R3
	std y+3,R3
	std y+2,R2
	mov R24,R12
	clr R25
	adiw R24,1
	std y+1,R25
	std y+0,R24
	ldi R18,<L21
	ldi R19,>L21
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 137
;       writeDisplay(display);
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _writeDisplay
	.dbline 138
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 139
;    }
L19:
	.dbline -2
L18:
	.dbline 0 ; func end
	adiw R28,16
	xjmp pop_xgset00FC
	.dbsym r sensor 12 c
	.dbsym l display 4 A[12:12]c
	.dbsym r now 10 c
	.dbend
	.dbfunc e showTemperature1 _showTemperature1 fV
	.even
_showTemperature1::
	.dbline -1
	.dbline 146
; }
; 
; /**
;  *  show the temperature at sensor 1.
;  */
; void showTemperature1(void)
; {
	.dbline 147
;    showTemperature(0);
	clr R16
	xcall _showTemperature
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e showTemperature2 _showTemperature2 fV
	.even
_showTemperature2::
	.dbline -1
	.dbline 154
; }
; 
; /**
;  *  show the temperature at sensor 2.
;  */
; void showTemperature2(void)
; {
	.dbline 155
;    showTemperature(1);
	ldi R16,1
	xcall _showTemperature
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e showTemperature3 _showTemperature3 fV
	.even
_showTemperature3::
	.dbline -1
	.dbline 162
; }
; 
; /**
;  *  show the temperature at sensor 3.
;  */
; void showTemperature3(void)
; {
	.dbline 163
;    showTemperature(2);
	ldi R16,2
	xcall _showTemperature
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e showTemperature4 _showTemperature4 fV
	.even
_showTemperature4::
	.dbline -1
	.dbline 170
; }
; 
; /**
;  *  show the temperature at sensor 4.
;  */
; void showTemperature4(void)
; {
	.dbline 171
;    showTemperature(3);
	ldi R16,3
	xcall _showTemperature
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e printTemperatureReport _printTemperatureReport fV
	.even
_printTemperatureReport::
	st -y,R10
	st -y,R12
	sbiw R28,6
	.dbline -1
	.dbline 178
; }
; 
; /**
;  *  Print the temperatures to the debug console.
;  */
; void printTemperatureReport(void)
; {
	.dbline 179
;    cprintf("T1:%3d  T2:%3d  T3:%3d  T4:%3d\n",
	clr R16
	xcall _lm86ReadTemp
	mov R10,R16
	ldi R16,1
	xcall _lm86ReadTemp
	mov R12,R16
	ldi R16,2
	xcall _lm86ReadTemp
	mov R4,R16
	ldi R16,3
	push R4
	xcall _lm86ReadTemp
	pop R4
	mov R2,R16
	clr R3
	std y+5,R3
	std y+4,R2
	mov R2,R4
	clr R3
	std y+3,R3
	std y+2,R2
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R10
	clr R19
	ldi R16,<L27
	ldi R17,>L27
	xcall _cprintf
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,6
	ld R12,y+
	ld R10,y+
	ret
	.dbend
	.area lit(rom, con, rel)
L27:
	.byte 'T,49,58,37,51,'d,32,32,'T,50,58,37,51,'d,32,32
	.byte 'T,51,58,37,51,'d,32,32,'T,52,58,37,51,'d,10,0
L21:
	.byte 'T,'M,'A,'X,37,'d,37,51,'d,0
L3:
	.byte 'T,'e,'m,'p,37,'d,37,51,'d,0
;            lm86ReadTemp(0),
;            lm86ReadTemp(1),
;            lm86ReadTemp(2),
;            lm86ReadTemp(3));
; }
; 
