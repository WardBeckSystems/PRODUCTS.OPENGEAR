	.module main.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\v601\M6205\application\main.c
	.area lit(rom, con, rel)
_monParams:
	.word 3073
	.word 1
	.word 3840
	.word 1
	.dbstruct 0 4 .4
	.dbfield 0 oid i
	.dbfield 2 interval i
	.dbend
	.dbsym s monParams _monParams A[8:2]kS[.4]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\v601\M6205\application\main.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 86
; /*******************************************************************************
;  * FILENAME:
;  *    main.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Mainline application code for the M6205.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  ******************************************************************************/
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
; #include "common/ogp.h"
; #include "common/product.h"
; #include "common/stackchk.h"
; #include "common/timers.h"
; #include "common/wdgavr.h"
; #include "common/upgrade.h"
; 
; #include "framework/cansetup.h"
; #include "framework/statmon.h"
; 
; // includes from this project
; #include "altera.h"
; #include "altspi.h"
; #include "bits.h"
; #include "cli.h"
; #include "cs8416.h"
; #include "dbmenus.h"
; #include "dboids.h"
; #include "dbparams.h"
; #include "gs2970.h"
; #include "gs2962.h"
; #include "leds.h"
; #include "settings.h"
; #include "tasklist.h"
; #include "util.h"
; #include "dtsserial.h"
; #include "boardtype.h"
; 
; /** parameters to be monitored regularly */
; static const MonitoredParam monParams[] =
; {
; //#ifndef DTS_NLC
;    {  OID_SDI_STATUS,    1 },   // report signal status every 1 seconds
; //#endif
; #ifndef DOLBY_DECODER
;    {  OID_DTS_STATUS,    1 },   // report signal status every 1 seconds
; #endif
; #ifdef DOLBY_DECODER
;    {  OID_DOLBY_STATUS,  1 },   // report signal status every 1 seconds
; #endif
; #ifdef DTS_NLC
; //   {  OID_NLC_IN_SHORT_AVG, 1},
; //   {  OID_NLC_IN_TRUE_PEAK, 5},
; //   {  OID_NLC_OUT_SHORT_AVG, 1},
; //   {  OID_NLC_OUT_TRUE_PEAK, 5},
; //   {  OID_NLC_OUT_CORRECTION, 5},
; //   {  OID_NLC_OUT_COMPRESSION, 5},
; #endif
; //Ali-Rem   {  OID_VOLTAGE,      30 },   // report voltage every 30 seconds
; //Ali-Rem   {  OID_HEADROOM,     30 },   // report CPU headroom every 30 seconds
; };
; #define MON_COUNT  (sizeof(monParams) / sizeof(MonitoredParam))
; 
; /** initialize all ports */
; void initPorts(void)
; {
	.dbline 90
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // Pins A[7:0] need pull-up to be able to read DIP switches
;    PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 91
;    DDRA  = 0;
	clr R2
	out 0x1,R2
	.dbline 94
; 
;    // PB3 is DSP_RESET (active low), PB4 and PB5 are serial outputs to FPGA
;    PORTB = 0;
	out 0x5,R2
	.dbline 96
; //Ali-Rem   DDRB  = (BIT5 | BIT4 | BIT3);
;    DDRB  = (BIT5 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0); //Ali-Add
	ldi R24,63
	out 0x4,R24
	.dbline 100
; 
;    // Pins C[7:4] need pull-up to be able to read DIP switches
;    // DOLBY_RESET is on PC1, SD_RESET is on PC3
;    PORTC = 0xF0;
	ldi R24,240
	out 0x8,R24
	.dbline 102
; //Ali-Rem   DDRC  = (BIT1 | BIT3);
;    DDRC  = (BIT1 | BIT2); //Ali-Add
	ldi R24,6
	out 0x7,R24
	.dbline 105
;    // CS8416 reset on PD1 and SPI on PD[2:3]
;    // CAN will look after its own pins
;    PORTD = 0;
	out 0xb,R2
	.dbline 106
;    DDRD  = (BIT3 | BIT2 | BIT1);
	ldi R24,14
	out 0xa,R24
	.dbline 109
; 
;    // FPGA serial clock, data and select on PE5, PE6 and PE7
;    PORTE = 0;
	out 0xe,R2
	.dbline 111
; //Ali-Rem   DDRE  = (BIT7 | BIT6 | BIT5);
;    DDRE  = (BIT7 | BIT6 | BIT5 | BIT0); //Ali-Add
	ldi R24,225
	out 0xd,R24
	.dbline 114
; 
;    // PF3 is output synch pulse to FPGA
;    PORTF = 0;
	out 0x11,R2
	.dbline 115
;    DDRF  = (BIT3);
	ldi R24,8
	out 0x10,R24
	.dbline 119
; 
;    // FPGA reset (BIT3) and AES chip select (BIT0 and BIT1)
; //Ali-Rem   PORTG = (BIT1 | BIT0);  // AES not selected
;    PORTG = (BIT2 | BIT1 | BIT0);
	ldi R24,7
	out 0x14,R24
	.dbline 121
; //Ali-Rem   DDRG  = (BIT3 | BIT1 | BIT0);
;    DDRG  = (BIT3 | BIT2 | BIT1 | BIT0); //Ali-Add
	ldi R24,15
	out 0x13,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
;           temp -> R20
;   dtsReadyTime -> y+9
;  fpgaReadyTime -> y+5
	.even
_main::
	sbiw R28,13
	.dbline -1
	.dbline 126
; }
; 
; /** this is the main test loop */
; void main(void)
; {
	.dbline 130
;    unsigned long fpgaReadyTime; 
;    unsigned long dtsReadyTime; 
;    
;    RAMPZ = 0;
	clr R2
	out 0x3b,R2
	.dbline 133
;    
;    // Set the watchdog to 1 second
;    wdgEnable(WDT_1000MS);
	ldi R16,6
	xcall _wdgEnable
	.dbline 136
; 
;    // turn on the power LED
;    initPorts();
	xcall _initPorts
	.dbline 139
; 
;    // Initialize the system clock
;    clockInit();
	xcall _clockInit
	.dbline 142
; 
;    // initialize the CAN bus
;    setupCan();
	xcall _setupCan
	.dbline 145
; 
;    // Enable interrupts
;    SEI();
	sei
	.dbline 152
; 
;    // wait up to 10 seconds for FPGA to load
; //Ali-Rem   while (!isAlteraReady() && getSecond() < 5)
; //Ali-Rem      WDR();
; 
; //Ali-Add Start
;    fpgaReadyTime = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+5,R24
	std y+6,R25
	std y+7,R26
	std y+8,R27
	xjmp L8
L7:
	.dbline 154
;    while (!isAlteraReady() && (fpgaReadyTime < 100000))
;    {
	.dbline 155
;       fpgaReadyTime++;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+5
	ldd R3,y+6
	ldd R4,y+7
	ldd R5,y+8
	add R2,R24
	adc R3,R25
	adc R4,R26
	adc R5,R27
	std y+5,R2
	std y+6,R3
	std y+7,R4
	std y+8,R5
	.dbline 156
; 	  WDR();
	wdr
	.dbline 157
;    } 
L8:
	.dbline 153
	xcall _isAlteraReady
	tst R16
	brne L10
X0:
	ldi R24,160
	ldi R25,134
	ldi R26,1
	ldi R27,0
	ldd R2,y+5
	ldd R3,y+6
	ldd R4,y+7
	ldd R5,y+8
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brlo L7
X1:
L10:
	.dbline 161
; //Ali-Add End
; 
;    // if the FPGA is loaded, bring it out of reset
;    if (isAlteraReady())
	xcall _isAlteraReady
	tst R16
	breq L11
X2:
	.dbline 162
;    {
	.dbline 163
;       enableAltera();
	xcall _enableAltera
	.dbline 164
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 166
;       // toggle it low to make sure it gets a negative edge
;       disableAltera();
	xcall _disableAltera
	.dbline 167
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 168
;       enableAltera();
	xcall _enableAltera
	.dbline 169
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 170
;       alteraInitSpi();
	xcall _alteraInitSpi
	.dbline 172
; #ifndef DOLBY_DECODER
; 	  initDtsSpi();	 
	xcall _initDtsSpi
	.dbline 174
; #endif	   
;    }
L11:
	.dbline 177
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 179
;       // bring the GS2970 out of reset
;       uint8 temp = alteraRead(0x16);
	ldi R16,22
	xcall _alteraRead
	mov R10,R16
	mov R20,R10
	.dbline 180
;       temp |= 0x10;
	ori R20,16
	.dbline 181
;       alteraWrite(0x16, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraWrite
	.dbline 182
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 185
; 
;       // bring the GS2962 out of reset
;       temp = alteraRead(0x14);
	ldi R16,20
	xcall _alteraRead
	mov R10,R16
	mov R20,R10
	.dbline 186
;       temp |= 0x10;
	ori R20,16
	.dbline 187
;       alteraWrite(0x14, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraWrite
	.dbline 188
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 191
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraWrite(0x0d, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraWrite
	.dbline 192
;       alteraWrite(0x0d, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraWrite
	.dbline 193
;    }
	.dbline 196
; 
;    // init the LED registers
;    initLeds();
	xcall _initLeds
	.dbline 199
;    
;    // enable and initialize the audio receivers
;    cs8416Reset();
	xcall _cs8416Reset
	.dbline 200
;    cs8416Enable();
	xcall _cs8416Enable
	.dbline 201
;    cs8416Init(1);
	ldi R16,1
	xcall _cs8416Init
	.dbline 202
;    cs8416Init(2);
	ldi R16,2
	xcall _cs8416Init
	.dbline 205
; 
;    // initialize the deserializer and serializer
;    gs2970Init();
	xcall _gs2970Init
	.dbline 206
;    gs2962Init();
	xcall _gs2962Init
	.dbline 209
; 
;    // set up the product info
;    setBaseProductInfo("Ward-Beck Systems",
	ldi R24,1
	std y+4,R24
	ldi R24,<L16
	ldi R25,>L16
	std y+3,R25
	std y+2,R24
	ldi R24,<L15
	ldi R25,>L15
	std y+1,R25
	std y+0,R24
	ldi R18,<L14
	ldi R19,>L14
	ldi R16,<L13
	ldi R17,>L13
	xcall _setBaseProductInfo
	.dbline 240
; #ifdef DOLBY_DECODER
;                       "M6205CE400",
; #endif					  
; #ifdef DTS_UPMIX	  
; 	   				  "M6205-3G-UM",
; #endif
; #ifdef DTS_MULTIMERGE
;                       "M6205A-3G+MM",
; #endif
; #ifdef DTS_NLC
; 	   		  		  "M6205-3G-NLC",
; #endif 
; //                      "3GM6205-PTYPE",				  
; 	
; #ifdef DOLBY_DECODER
; 	   				  "SD/HD/3G SDI Embedded Audio Processor w/ Dolby Decoder", 
; #endif
; #ifdef DTS_UPMIX
; 	   				  "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix", 
; #endif
; #ifdef DTS_MULTIMERGE
;    	   				  "SD/HD/3G SDI Embedded Audio Processor w/ DTS MultiMerge", 
; #endif
; #ifdef DTS_NLC
;    	   				  "SD/HD/3G SDI Embedded Audio Processor w/ DTS NLC",
; #endif					   
;                       "", // MIB base address
;                       MAIN_SOFTWARE);
; 
;    // load settings from dips or EEprom
;    initSettings();
	xcall _initSettings
	.dbline 243
; 
;    // initialize the Dashboard parameter list
;    initParams();
	xcall _initParams
	.dbline 246
; 
;    // load settings from dips or EEprom
;    initSettings();
	xcall _initSettings
	.dbline 249
; 
;    // initialize the Dashboard menus
;    initMenus();
	xcall _initMenus
	.dbline 252
; 
;    // initialize the status monitor
;    initStatusMonitor(monParams, MON_COUNT);
	ldi R18,2
	ldi R16,<_monParams
	ldi R17,>_monParams
	xcall _initStatusMonitor
	.dbline 258
; 
;    // initialize the command line menu
; #ifdef CLI_AVAILABLE
;    initCli();
; #endif   
;    initStackCheck();
	xcall _initStackCheck
	.dbline 261
; 
;    // notify the control system that we have restarted
;    ogpSendRestartTrap();
	xcall _ogpSendRestartTrap
	.dbline 264
; 
;    // send a startup banner
;    showVersion(0, NULL);
	clr R18
	clr R19
	clr R16
	clr R17
	xcall _showVersion
	.dbline 275
; 
; #ifndef DOLBY_DECODER
; //   while (!isDtsSpiReady() && dtsReadyTime++ < 100000)
; //      WDR();
; //   if (isDtsSpiReady())
; //      initDtsBoard(); //Ali-Add
; #endif
; 
; 
;    // Initialize the OS
;    initTaskList();
	xcall _initTaskList
	.dbline 278
; 
;    // now just run the OS
;    osRun();
	xcall _osRun
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,13
	ret
	.dbsym r temp 20 c
	.dbsym l dtsReadyTime 9 l
	.dbsym l fpgaReadyTime 5 l
	.dbend
	.area lit(rom, con, rel)
L16:
	.byte 0
L15:
	.byte 'S,'D,47,'H,'D,47,51,'G,32,'S,'D,'I,32,'E,'m,'b
	.byte 'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,32,'P,'r,'o,'c
	.byte 'e,'s,'s,'o,'r,32,'w,47,32,'D,'T,'S,32,'M,'u,'l
	.byte 't,'i,'M,'e,'r,'g,'e,0
L14:
	.byte 'M,54,50,48,53,'A,45,51,'G,43,'M,'M,0
L13:
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
; }
