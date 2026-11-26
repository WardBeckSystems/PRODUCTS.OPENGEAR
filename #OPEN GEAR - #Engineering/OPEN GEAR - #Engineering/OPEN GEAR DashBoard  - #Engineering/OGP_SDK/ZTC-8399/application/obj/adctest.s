	.module adctest.c
	.area text(rom, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
_lastUpdate:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.dbsym s lastUpdate _lastUpdate c
L3:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.area text(rom, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.dbfunc e showSlotAndCurrent _showSlotAndCurrent fV
	.even
_showSlotAndCurrent::
	.dbline 0 ; func end
	ret
	.dbend
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L20:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.area text(rom, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.dbfunc e showRawAdc _showRawAdc fV
	.even
_showRawAdc::
	.dbline 0 ; func end
	ret
	.dbend
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L25:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L26:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.area text(rom, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
	.dbfunc e showAvgPower _showAvgPower fV
	.even
_showAvgPower::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e showSlotID _showSlotID fV
	.even
_showSlotID::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e printAdcReport _printAdcReport fV
	.even
_printAdcReport::
	.dbline 0 ; func end
	ret
	.dbend
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L33:
	.blkb 38
	.area idata
	.byte 'P,58,32,37,50,'d,46,37,'d,32,32,'V,58,32,37,50
	.byte 'd,46,37,'d,32,32,'L,58,32,37,52,'d,32,32,'C,58
	.byte 32,37,52,'d,10,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L23:
	.blkb 9
	.area idata
	.byte 'A,'D,'C,37,'d,37,52,'d,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L18:
	.blkb 11
	.area idata
	.byte 'P,'W,'R,32,37,50,'d,46,37,'d,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L16:
	.blkb 11
	.area idata
	.byte 'R,'A,'I,'L,37,50,'d,46,37,'d,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L14:
	.blkb 8
	.area idata
	.byte 'L,'D,'V,32,37,52,'d,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L12:
	.blkb 8
	.area idata
	.byte 'L,'o,'a,'d,37,52,'d,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
L10:
	.blkb 10
	.area idata
	.byte 'S,'l,'o,'t,32,37,50,'d,32,0
	.area data(ram, con, rel)
	.dbfile C:\OGP_SDK\ZTC-8399\application\adctest.c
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
;    static unsigned char stage = 0;   // what are we showing
; 
;    unsigned char now = getSecond();  // current time in seconds
;    unsigned int val;                 // temp variable for power & voltage
;    char display[12];                 // where to format display
; 
;    if (now != lastUpdate)
;    {
;       switch (stage)
;       {
;          case 0:
;             csprintf(display, "Slot %2d ", getSlotID());
;             break;
;          case 1:
;             csprintf(display, "Load%4d", getLoadCurrent());
;             break;
;          case 2:
;             csprintf(display, "LDV %4d", getLogicCurrent());
;             break;
;          case 3:
;             val = getSupplyVoltage();
;             csprintf(display, "RAIL%2d.%d", val / 1000, (val / 100) % 10);
;             break;
;          case 4:
;          default:
;             val = getPowerConsumption();
;             csprintf(display, "PWR %2d.%d", val / 1000, (val / 100) % 10);
;             break;
;       }
;       writeDisplay(display);
; 
;       lastUpdate = now;
;       stage = (stage + 1) % 5;
;    }
; }
; 
; /**
;  *  Cycle through raw ADC values.
;  */
; void showRawAdc(void)
; {
;    static unsigned char channel = 0; // channel to display
; 
;    unsigned char now = getSecond();  // current time in seconds
;    char display[12];                 // where to format display
; 
;    if (now != lastUpdate)
;    {
;       csprintf(display, "ADC%d%4d", channel, getAdcValue(channel));
;       writeDisplay(display);
; 
;       lastUpdate = now;
;       channel = (channel + 1) % ADC_CHANNELS;
;    }
; }
; 
; /**
;  *  Display the average power consumption
;  */
; void showAvgPower(void)
; {
;    static unsigned char count = 0;   // number of samples
;    static unsigned long total = 0;   // sum of readings
; 
;    unsigned char now = getSecond();  // current time in seconds
;    char display[12];                 // where to format display
; 
;    // take a sample and add it to the total
;    count++;
;    total += getPowerConsumption();
; 
;    // on update, compute and print the average power
;    if (now != lastUpdate)
;    {
;       unsigned int power = 0;
;       if (count != 0)
;          power = (unsigned int) (total / count);
; 
;       csprintf(display, "PWR %2d.%d", power / 1000, (power / 100) % 10);
;       writeDisplay(display);
; 
;       // reset the sum to start another reading
;       lastUpdate = now;
;       total = 0;
;       count = 0;
;    }
; }
; 
; /**
;  *  Display the slot ID
;  */
; void showSlotID(void)
; {
;    char display[12];  // where to format display
;    csprintf(display, "Slot %2d ", getSlotID());
;    writeDisplay(display);
; }
; 
; /**
;  *  Print an Adc report to debug console.
;  */
; void printAdcReport(void)
; {
;    unsigned int power = getPowerConsumption();
;    unsigned int volts = getSupplyVoltage();
; 
;    cprintf("P: %2d.%d  V: %2d.%d  L: %4d  C: %4d\n",
;            power / 1000, (power / 100) % 10,
;            volts / 1000, (volts / 100) % 10,
;            getLoadCurrent(),
;            getLogicCurrent());
; }
; 
