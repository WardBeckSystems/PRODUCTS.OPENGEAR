	.module ZTC8399.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ZTC8399.c
	.area lit(rom, con, rel)
_menu::
	.word PL_showVersion
	.word L4
	.word L5
	.word PL_showInfo
	.word L6
	.word L7
	.word PL_showADC
	.word L8
	.word L9
	.word PL_setTime
	.word L10
	.word L11
	.word PL_showTemp
	.word L12
	.word L13
	.word PL_setLed
	.word L14
	.word L15
	.word PL_setReport
	.word L16
	.word L17
	.word PL_showText
	.word L18
	.word L19
	.word PL_doS2P
	.word L20
	.word L21
	.word PL_pokeMem
	.word L22
	.word L23
	.word PL_displayMem
	.word L24
	.word L25
	.word PL_showCanErr
	.word L26
	.word L27
	.word PL_setDelay
	.word L28
	.word L29
	.word PL_getSetDelay
	.word L30
	.word L31
	.dbstruct 0 6 sMenuItem
	.dbfield 0 handler pfV
	.dbfield 2 name pkc
	.dbfield 4 description pkc
	.dbend
	.dbsym e menu _menu A[84:14]kS[sMenuItem]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ZTC8399.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 106
; // Filename: ZTC8399.c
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
; //      Main application for the Zeus Test Card.
; //      Built with ImageCraft ICCAVR compiler v 7.00A
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; // includes from ZeusAVR common
; #include "common/adclib.h"
; #include "common/checkarg.h"
; #include "common/clock.h"
; #include "common/command.h"
; #include "common/gearos.h"
; #include "common/leds.h"
; #include "common/menufun.h"
; #include "common/ogp.h"
; #include "common/product.h"
; #include "common/stackchk.h"
; #include "common/timers.h"
; #include "common/wdgavr.h"
; 
; #include "framework/cansetup.h"
; 
; // includes from this project
; #include "adctest.h"
; #include "cmdfuncs.h"
; #include "stattest.h"
; #include "testfunc.h"
; #include "testparams.h"
; #include "temptest.h"
; #include "vsync.h"
; #include "ztcmenus.h"
; #include "ztcmib.h"
; #include "ztcparams.h"
; #include "ztcstatus.h"
; #include "ztctasks.h"
; 
; // structure for holding menu info
; const MenuItem menu[] =
; {
;    { &showVersion,  "ver",    "show the software version" },
;    { showInfo,      "info",   "display product info" },
;    { &showADC,      "adc",    "sample the ADC" },
;    { &setTime,      "time",   "show the current time" },
;    { &showTemp,     "temp",   "display temperature readings" },
;    { &setLed,       "led",    "turn leds on or off" },
;    { &setReport,    "report", "toggle status reporting on or off" },
;    { &showText,     "text",   "display text on LED display" },
;    { &doS2P,        "s2p",    "output a value on the shift register" },
;    { &pokeMem,      "poke",   "set a value in memory" },
;    { &displayMem,   "dump",   "display memory content" },
;    { &showCanErr,   "canerr", "display CAN error count (0 to clear)" },
;    { &setDelay,     "sdly",   "set the data safe set delay" },
;    { &getSetDelay,  "gdly",   "get the data safe set delay" },
; };
; #define MENUSIZE (sizeof(menu)/sizeof(MenuItem))
; 
; /** initialize all ports to inputs */
; void initPorts(void)
; {
	.dbline 107
;    DDRA = 0;
	clr R2
	out 0x1,R2
	.dbline 108
;    DDRB = 0;
	out 0x4,R2
	.dbline 109
;    DDRC = 0;
	out 0x7,R2
	.dbline 110
;    DDRD = 0;
	out 0xa,R2
	.dbline 111
;    DDRE = 0;
	out 0xd,R2
	.dbline 112
;    DDRF = 0;
	out 0x10,R2
	.dbline 113
;    DDRG = 0;
	out 0x13,R2
	.dbline 114
;    LED_PORT = 0;
	out 0x14,R2
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	sbiw R28,5
	.dbline -1
	.dbline 119
; }
; 
; /** this is the main test loop */
; void main(void)
; {
	.dbline 120
;    RAMPZ = 0;
	clr R2
	out 0x3b,R2
	.dbline 123
;    
;    // Set the watchdog to 1 second
;    wdgEnable(WDT_1000MS);
	ldi R16,6
	xcall _wdgEnable
	.dbline 126
; 
;    // turn on the power LED
;    initPorts();
	xcall _initPorts
	.dbline 127
;    setPowerLed();
	sbi 0x13,4
	.dbline 130
; 
;    // Initialize the system clock
;    clockInit();
	xcall _clockInit
	.dbline 133
; 
;    // initialize the CAN bus
;    setupCan();
	xcall _setupCan
	.dbline 136
; 
;    // Enable interrupts
;    SEI();
	sei
	.dbline 139
; 
;    // set up the product info
;    setBaseProductInfo("Ross Video Ltd.",
	ldi R24,1
	std y+4,R24
	ldi R24,<L37
	ldi R25,>L37
	std y+3,R25
	std y+2,R24
	ldi R24,<L36
	ldi R25,>L36
	std y+1,R25
	std y+0,R24
	ldi R18,<L35
	ldi R19,>L35
	ldi R16,<L34
	ldi R17,>L34
	xcall _setBaseProductInfo
	.dbline 146
;                       "ZTC-8399",
;                       "Zeus Test Card",
;                       "27399.1.1.15",
;                       MAIN_SOFTWARE);
; 
;    // initialize all parameters to defaults
;    initParams();
	xcall _initParams
	.dbline 147
;    incrementBootCount();
	xcall _incrementBootCount
	.dbline 150
; 
;    // initialize remote and local menus
;    initMenus();
	xcall _initMenus
	.dbline 153
; 
;    // initialize the SNMP tables
;    initZtcMib();
	xcall _initZtcMib
	.dbline 156
; 
;    // initialize the status monitor
;    initZtcMonitor();
	xcall _initZtcMonitor
	.dbline 159
; 
;    // initialize the command line menu
;    initCliMenu(menu, MENUSIZE);
	ldi R18,14
	ldi R16,<_menu
	ldi R17,>_menu
	xcall _initCliMenu
	.dbline 160
;    initStackCheck();
	xcall _initStackCheck
	.dbline 161
;    showVersion(0, NULL);
	clr R18
	clr R19
	clr R16
	clr R17
	xcall _showVersion
	.dbline 164
; 
;    // Initialize the OS
;    initZtcTasks();
	xcall _initZtcTasks
	.dbline 167
; 
;    // ready to go - turn off the alarm led
;    clearAlarmLed();
	sbi 0x13,3
	.dbline 170
; 
;    // notify the control system that we have restarted
;    ogpSendRestartTrap();
	xcall _ogpSendRestartTrap
	.dbline 173
; 
;    // now just run the OS
;    osRun();
	xcall _osRun
	.dbline -2
L33:
	.dbline 0 ; func end
	adiw R28,5
	ret
	.dbend
	.area lit(rom, con, rel)
L37:
	.byte 50,55,51,57,57,46,49,46,49,46,49,53,0
L36:
	.byte 'Z,'e,'u,'s,32,'T,'e,'s,'t,32,'C,'a,'r,'d,0
L35:
	.byte 'Z,'T,'C,45,56,51,57,57,0
L34:
	.byte 'R,'o,'s,'s,32,'V,'i,'d,'e,'o,32,'L,'t,'d,46,0
L31:
	.byte 'g,'e,'t,32,'t,'h,'e,32,'d,'a,'t,'a,32,'s,'a,'f
	.byte 'e,32,'s,'e,'t,32,'d,'e,'l,'a,'y,0
L30:
	.byte 'g,'d,'l,'y,0
L29:
	.byte 's,'e,'t,32,'t,'h,'e,32,'d,'a,'t,'a,32,'s,'a,'f
	.byte 'e,32,'s,'e,'t,32,'d,'e,'l,'a,'y,0
L28:
	.byte 's,'d,'l,'y,0
L27:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'C,'A,'N,32,'e,'r,'r,'o
	.byte 'r,32,'c,'o,'u,'n,'t,32,40,48,32,'t,'o,32,'c,'l
	.byte 'e,'a,'r,41,0
L26:
	.byte 'c,'a,'n,'e,'r,'r,0
L25:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'m,'e,'m,'o,'r,'y,32,'c
	.byte 'o,'n,'t,'e,'n,'t,0
L24:
	.byte 'd,'u,'m,'p,0
L23:
	.byte 's,'e,'t,32,'a,32,'v,'a,'l,'u,'e,32,'i,'n,32,'m
	.byte 'e,'m,'o,'r,'y,0
L22:
	.byte 'p,'o,'k,'e,0
L21:
	.byte 'o,'u,'t,'p,'u,'t,32,'a,32,'v,'a,'l,'u,'e,32,'o
	.byte 'n,32,'t,'h,'e,32,'s,'h,'i,'f,'t,32,'r,'e,'g,'i
	.byte 's,'t,'e,'r,0
L20:
	.byte 's,50,'p,0
L19:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'t,'e,'x,'t,32,'o,'n,32
	.byte 'L,'E,'D,32,'d,'i,'s,'p,'l,'a,'y,0
L18:
	.byte 't,'e,'x,'t,0
L17:
	.byte 't,'o,'g,'g,'l,'e,32,'s,'t,'a,'t,'u,'s,32,'r,'e
	.byte 'p,'o,'r,'t,'i,'n,'g,32,'o,'n,32,'o,'r,32,'o,'f
	.byte 'f,0
L16:
	.byte 'r,'e,'p,'o,'r,'t,0
L15:
	.byte 't,'u,'r,'n,32,'l,'e,'d,'s,32,'o,'n,32,'o,'r,32
	.byte 'o,'f,'f,0
L14:
	.byte 'l,'e,'d,0
L13:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'t,'e,'m,'p,'e,'r,'a,'t
	.byte 'u,'r,'e,32,'r,'e,'a,'d,'i,'n,'g,'s,0
L12:
	.byte 't,'e,'m,'p,0
L11:
	.byte 's,'h,'o,'w,32,'t,'h,'e,32,'c,'u,'r,'r,'e,'n,'t
	.byte 32,'t,'i,'m,'e,0
L10:
	.byte 't,'i,'m,'e,0
L9:
	.byte 's,'a,'m,'p,'l,'e,32,'t,'h,'e,32,'A,'D,'C,0
L8:
	.byte 'a,'d,'c,0
L7:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'p,'r,'o,'d,'u,'c,'t,32
	.byte 'i,'n,'f,'o,0
L6:
	.byte 'i,'n,'f,'o,0
L5:
	.byte 's,'h,'o,'w,32,'t,'h,'e,32,'s,'o,'f,'t,'w,'a,'r
	.byte 'e,32,'v,'e,'r,'s,'i,'o,'n,0
L4:
	.byte 'v,'e,'r,0
; }
	.area  func_lit
PL_getSetDelay:	.word `_getSetDelay
PL_setDelay:	.word `_setDelay
PL_showCanErr:	.word `_showCanErr
PL_displayMem:	.word `_displayMem
PL_pokeMem:	.word `_pokeMem
PL_doS2P:	.word `_doS2P
PL_showText:	.word `_showText
PL_setReport:	.word `_setReport
PL_setLed:	.word `_setLed
PL_showTemp:	.word `_showTemp
PL_setTime:	.word `_setTime
PL_showADC:	.word `_showADC
PL_showInfo:	.word `_showInfo
PL_showVersion:	.word `_showVersion
