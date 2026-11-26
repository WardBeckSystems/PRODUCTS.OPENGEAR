	.module testfunc.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testfunc.c
	.area lit(rom, con, rel)
_testmenu::
	.word PL_showSlotID
	.word 0
	.word PL_showAvgPower
	.word 0
	.word PL_showSlotAndCurrent
	.word 0
	.word PL_showRawAdc
	.word 0
	.word PL_bmioTestAll
	.word PL_bmioAllOff
	.word PL_bmioCycleBncs
	.word PL_bmioAllOff
	.word PL_bmioCycleBncAndAudio
	.word PL_bmioAllOff
	.word PL_runStatusTest
	.word PL_stopStatusTest
	.word PL_runErrorTest
	.word PL_stopErrorTest
	.word PL_doNothing
	.word 0
	.word PL_cycleTemperature
	.word 0
	.word PL_showTemperature1
	.word 0
	.word PL_showTemperature2
	.word 0
	.word PL_showTemperature3
	.word 0
	.word PL_showTemperature4
	.word 0
	.word PL_showMaxTemperature
	.word 0
	.dbstruct 0 4 .2
	.dbfield 0 run pfV
	.dbfield 2 stop pfV
	.dbend
	.dbsym e testmenu _testmenu A[64:16]kS[.2]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testfunc.c
_prevSelection:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testfunc.c
	.dbsym s prevSelection _prevSelection c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testfunc.c
	.dbfunc e doNothing _doNothing fV
	.even
_doNothing::
	.dbline -1
	.dbline 99
; // Filename: testfunc.c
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
; //      Functions to display info based on the selected position of the
; //      rotary switch.
; 
; 
; #include "common/types.h"
; #include "common/clock.h"
; 
; #include "adctest.h"
; #include "display.h"
; #include "rotary.h"
; #include "stattest.h"
; #include "temptest.h"
; #include "bmiotest.h"
; 
; // how often to run
; #define TEST_INTERVAL 50
; 
; // this is a placeholder for undefined tests
; void doNothing(void);
; 
; // all test function handlers must follow this prototype
; typedef void (*TestFunction)(void);
; 
; typedef struct
; {
;    TestFunction run;   // function to run when selected
;    TestFunction stop;  // function to run when deselected
; } TestEntry;
; 
; // this is the array of test functions
; const TestEntry testmenu[] =
; {
;    { showSlotID,               NULL },            // position 0
;    { showAvgPower,             NULL },            // position 1
;    { showSlotAndCurrent,       NULL },            // position 2
;    { showRawAdc,               NULL },            // position 3
;    { bmioTestAll,              bmioAllOff },      // position 4
;    { bmioCycleBncs,            bmioAllOff },      // position 5
;    { bmioCycleBncAndAudio,     bmioAllOff },      // position 6
;    { runStatusTest,            stopStatusTest },  // position 7
;    { runErrorTest,             stopErrorTest },   // position 8
;    { doNothing,                NULL },            // position 9
;    { cycleTemperature,         NULL },            // position A
;    { showTemperature1,         NULL },            // position B
;    { showTemperature2,         NULL },            // position C
;    { showTemperature3,         NULL },            // position D
;    { showTemperature4,         NULL },            // position E
;    { showMaxTemperature,       NULL }             // position F
; };
; 
; #define TESTCOUNT (sizeof(testmenu)/sizeof(TestEntry))
; 
; // keep track of what function was selected before
; static unsigned char prevSelection = 0;
; 
; /** clears the display */
; void doNothing(void)
; {
	.dbline 100
;    clearDisplay();
	xcall _clearDisplay
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e doTestFunction _doTestFunction fV
;           func -> R10,R11
;           func -> R10,R11
;       selected -> R20
	.even
_doTestFunction::
	xcall push_xgset300C
	.dbline -1
	.dbline 107
; }
; 
; /**
;  *  Run a test function and update the LED display
;  */
; void doTestFunction(void)
; {
	.dbline 108
;    unsigned char selected = readRotarySwitch();
	xcall _readRotarySwitch
	mov R20,R16
	.dbline 111
; 
;    // if we changed selection, reset to stage 0
;    if (selected != prevSelection && prevSelection < TESTCOUNT)
	lds R2,_prevSelection
	cp R16,R2
	breq L5
X0:
	mov R24,R2
	cpi R24,16
	brsh L5
X1:
	.dbline 112
;    {
	.dbline 113
;       TestFunction func = testmenu[prevSelection].stop;
	ldi R24,<_testmenu+2
	ldi R25,>_testmenu+2
	mov R30,R2
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R10,Z+
	elpm R11,Z
	.dbline 114
;       if (func)
	tst R10
	brne X2
	tst R11
	breq L8
X2:
	.dbline 115
;          func();
	movw R30,R10
	xcall xicallx
L8:
	.dbline 116
;    }
L5:
	.dbline 117
;    prevSelection = selected;
	sts _prevSelection,R20
	.dbline 120
;       
;    // if it is a valid selection, run the test function
;    if (selected < TESTCOUNT)
	cpi R20,16
	brsh L10
X3:
	.dbline 121
;    {
	.dbline 122
;       TestFunction func = testmenu[selected].run;
	ldi R24,<_testmenu
	ldi R25,>_testmenu
	mov R30,R20
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R10,Z+
	elpm R11,Z
	.dbline 124
;          
;       if (func)
	tst R10
	brne X4
	tst R11
	breq L12
X4:
	.dbline 125
;          func();
	movw R30,R10
	xcall xicallx
	xjmp L13
L12:
	.dbline 127
;       else
;          clearDisplay();
	xcall _clearDisplay
L13:
	.dbline 128
;    }
L10:
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r func 10 pfV
	.dbsym r func 10 pfV
	.dbsym r selected 20 c
	.dbend
; } 
	.area  func_lit
PL_showMaxTemperature:	.word `_showMaxTemperature
PL_showTemperature4:	.word `_showTemperature4
PL_showTemperature3:	.word `_showTemperature3
PL_showTemperature2:	.word `_showTemperature2
PL_showTemperature1:	.word `_showTemperature1
PL_cycleTemperature:	.word `_cycleTemperature
PL_doNothing:	.word `_doNothing
PL_stopErrorTest:	.word `_stopErrorTest
PL_runErrorTest:	.word `_runErrorTest
PL_stopStatusTest:	.word `_stopStatusTest
PL_runStatusTest:	.word `_runStatusTest
PL_bmioCycleBncAndAudio:	.word `_bmioCycleBncAndAudio
PL_bmioCycleBncs:	.word `_bmioCycleBncs
PL_bmioAllOff:	.word `_bmioAllOff
PL_bmioTestAll:	.word `_bmioTestAll
PL_showRawAdc:	.word `_showRawAdc
PL_showSlotAndCurrent:	.word `_showSlotAndCurrent
PL_showAvgPower:	.word `_showAvgPower
PL_showSlotID:	.word `_showSlotID
