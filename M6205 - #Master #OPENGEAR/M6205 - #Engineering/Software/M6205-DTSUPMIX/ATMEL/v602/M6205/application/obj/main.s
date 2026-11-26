	.module main.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\main.c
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
	.dbfile C:\Ali\Projects\v602\M6205\application\main.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 83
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
; #include "applogvals.h"
; #include "mib.h"
; 
; /** parameters to be monitored regularly */
; static const MonitoredParam monParams[] =
; {
; #ifdef NLC_LOG
;    {  OID_NLC_LOG_1,     1 },
; #else
;    {  OID_SDI_STATUS,    1 },   // report signal status every 1 seconds
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    {  OID_DTS_STATUS,    1 },   // report signal status every 1 seconds
; #else
;    {  OID_DOLBY_STATUS,  1 },   // report signal status every 1 seconds
; #endif
; #endif
; #endif
; //Ali-Rem   {  OID_VOLTAGE,      30 },   // report voltage every 30 seconds
; //Ali-Rem   {  OID_HEADROOM,     30 },   // report CPU headroom every 30 seconds
; };
; #define MON_COUNT  (sizeof(monParams) / sizeof(MonitoredParam))
; 
; /** initialize all ports */
; void initPorts(void)
; {
	.dbline 87
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // Pins A[7:0] need pull-up to be able to read DIP switches
;    PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 88
;    DDRA  = 0;
	clr R2
	out 0x1,R2
	.dbline 91
; 
;    // PB3 is DSP_RESET (active low), PB4 and PB5 are serial outputs to FPGA
;    PORTB = 0;
	out 0x5,R2
	.dbline 94
; //Ali-Rem   DDRB  = (BIT5 | BIT4 | BIT3);
; #ifndef DOLBY_DECODER
;    DDRB  = (BIT5 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0); //Ali-Add
	ldi R24,63
	out 0x4,R24
	.dbline 101
; #else
;    DDRB  = (BIT5 | BIT4 | BIT3 ); //Ali-Add
; #endif
; 
;    // Pins C[7:4] need pull-up to be able to read DIP switches
;    // DOLBY_RESET is on PC1, SD_RESET is on PC3
;    PORTC = 0xF0;
	ldi R24,240
	out 0x8,R24
	.dbline 103
; //Ali-Rem   DDRC  = (BIT1 | BIT3);
;    DDRC  = (BIT1 | BIT2); //Ali-Add
	ldi R24,6
	out 0x7,R24
	.dbline 106
;    // CS8416 reset on PD1 and SPI on PD[2:3]
;    // CAN will look after its own pins
;    PORTD = 0;
	out 0xb,R2
	.dbline 107
;    DDRD  = (BIT3 | BIT2 | BIT1);
	ldi R24,14
	out 0xa,R24
	.dbline 110
; 
;    // FPGA serial clock, data and select on PE5, PE6 and PE7
;    PORTE = 0;
	out 0xe,R2
	.dbline 112
; //Ali-Rem   DDRE  = (BIT7 | BIT6 | BIT5);
;    DDRE  = (BIT7 | BIT6 | BIT5 | BIT0); //Ali-Add
	ldi R24,225
	out 0xd,R24
	.dbline 115
; 
;    // PF3 is output synch pulse to FPGA
;    PORTF = 0;
	out 0x11,R2
	.dbline 116
;    DDRF  = (BIT3);
	ldi R24,8
	out 0x10,R24
	.dbline 120
; 
;    // FPGA reset (BIT3) and AES chip select (BIT0 and BIT1)
; //Ali-Rem   PORTG = (BIT1 | BIT0);  // AES not selected
;    PORTG = (BIT2 | BIT1 | BIT0);
	ldi R24,7
	out 0x14,R24
	.dbline 122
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
	.even
_main::
	sbiw R28,5
	.dbline -1
	.dbline 127
; }
; 
; /** this is the main test loop */
; void main(void)
; {
	.dbline 128
;    RAMPZ = 0;
	clr R2
	out 0x3b,R2
	.dbline 131
;    
;    // Set the watchdog to 1 second
;    wdgEnable(WDT_1000MS);
	ldi R16,6
	xcall _wdgEnable
	.dbline 134
; 
;    // turn on the power LED
;    initPorts();
	xcall _initPorts
	.dbline 137
; 
;    // Initialize the system clock
;    clockInit();
	xcall _clockInit
	.dbline 140
; 
;    // initialize the CAN bus
;    setupCan();
	xcall _setupCan
	.dbline 143
; 
;    // Enable interrupts
;    SEI();
	sei
	xjmp L8
L7:
	.dbline 147
; 
;    // wait up to 10 seconds for FPGA to load
;    while (!isAlteraReady() && getSecond() < 10)
;    {   
	.dbline 148
;       updateClock();
	xcall _updateClock
	.dbline 149
; 	  WDR();
	wdr
	.dbline 150
;    }
L8:
	.dbline 146
	xcall _isAlteraReady
	tst R16
	brne L10
X0:
	xcall _getSecond
	cpi R16,10
	brlo L7
X1:
L10:
	.dbline 155
; 
;    // set CS, CLK and MOSI lines to HIGH for DTS SPI
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    initDtsSpi();	 
	xcall _initDtsSpi
	.dbline 160
; #endif
; #endif
; 
;    // if the FPGA is loaded, bring it out of reset
;    if (isAlteraReady())
	xcall _isAlteraReady
	mov R10,R16
	tst R16
	breq L11
X2:
	.dbline 161
;    {
	.dbline 162
;       enableAltera();
	xcall _enableAltera
	.dbline 163
;       waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 165
;       // toggle it low to make sure it gets a negative edge
;       disableAltera();
	xcall _disableAltera
	.dbline 166
;       waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 167
;       enableAltera();
	xcall _enableAltera
	.dbline 168
;       waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 169
;       alteraInitSpi();
	xcall _alteraInitSpi
	.dbline 170
;    }
L11:
	.dbline 173
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 175
;       // bring the GS2970 out of reset
;       uint8 temp = alteraRead(0x16);
	ldi R16,22
	xcall _alteraRead
	mov R10,R16
	mov R20,R10
	.dbline 176
;       temp |= 0x10;
	ori R20,16
	.dbline 177
;       alteraWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraWrite
	.dbline 178
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 181
; 
;       // bring the GS2962 out of reset
;       temp = alteraRead(0x14);
	ldi R16,20
	xcall _alteraRead
	mov R10,R16
	mov R20,R10
	.dbline 182
;       temp |= 0x10;
	ori R20,16
	.dbline 183
;       alteraWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraWrite
	.dbline 184
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 187
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraWrite
	.dbline 188
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraWrite
	.dbline 189
;    }
	.dbline 192
; 
;    // init the LED registers
;    initLeds();
	xcall _initLeds
	.dbline 195
;    
;    // enable and initialize the audio receivers
;    cs8416Reset();
	xcall _cs8416Reset
	.dbline 196
;    cs8416Enable();
	xcall _cs8416Enable
	.dbline 197
;    cs8416Init(1);
	ldi R16,1
	xcall _cs8416Init
	.dbline 198
;    cs8416Init(2);
	ldi R16,2
	xcall _cs8416Init
	.dbline 201
; 
;    // initialize the deserializer and serializer
;    gs2970Init();
	xcall _gs2970Init
	.dbline 202
;    gs2962Init();
	xcall _gs2962Init
	.dbline 205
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
	.dbline 243
; #ifdef DOLBY_DECODER
;                       "M6205A-3G+DD",
; #endif					  
; #ifdef DTS_UPMIX	  
; 	   				  "M6205A-3G+UM",
; #endif
; #ifdef DTS_MULTIMERGE
;                       "M6205A-3G+MM",
; #endif
; #ifdef DTS_NLC
; 	   		  		  "M6205A-3G+NLC",
; #endif 
; #ifdef M6205A
; 	   		 		  "M6205A-3G",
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
; #ifdef M6205A
;    	   				  "SD/HD/3G SDI Embedded Audio Processor",
; #endif
;                       "", // MIB base address
;                       MAIN_SOFTWARE);
; 
;    // load routing settings from EEprom
; #ifdef COMP_ROUT
;    initRouting();
	xcall _initRouting
	.dbline 247
; #endif
; 
;    // initialize the Dashboard parameter list
;    initParams();
	xcall _initParams
	.dbline 255
; 
;    // initialize the logging values list
; #ifdef NLC_LOG
;    initLogVals();
; #endif
; 
;    // load settings from dips or EEprom
;    initSettings();
	xcall _initSettings
	.dbline 258
; 
;    // send output audio routing values to FPGA
;    writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 261
;    
;    // send daughter board input audio routing values to FPGA
;    writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 264
; 
;    // initialize the Dashboard menus
;    initMenus();
	xcall _initMenus
	.dbline 270
; 
;    // initialize the SNMP tables
;    //initMib();
; 
;    // initialize the status monitor
;    initStatusMonitor(monParams, MON_COUNT);
	ldi R18,2
	ldi R16,<_monParams
	ldi R17,>_monParams
	xcall _initStatusMonitor
	.dbline 279
; 
;    // initialize the command line menu
; #ifdef CLI_AVAILABLE
;    initCli();
; #endif   
; //Ali-Rem   initStackCheck();
; 
;    // notify the control system that we have restarted
;    ogpSendRestartTrap();
	xcall _ogpSendRestartTrap
	.dbline 285
; 
;    // send a startup banner
;    //showVersion(0, NULL);
; 
;    // Initialize the OS
;    initTaskList();
	xcall _initTaskList
	.dbline 288
; 
;    // now just run the OS
;    osRun();
	xcall _osRun
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,5
	ret
	.dbsym r temp 20 c
	.dbend
	.area lit(rom, con, rel)
L16:
	.byte 0
L15:
	.byte 'S,'D,47,'H,'D,47,51,'G,32,'S,'D,'I,32,'E,'m,'b
	.byte 'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,32,'P,'r,'o,'c
	.byte 'e,'s,'s,'o,'r,32,'w,47,32,'D,'T,'S,32,'U,'p,'M
	.byte 'i,'x,0
L14:
	.byte 'M,54,50,48,53,'A,45,51,'G,43,'U,'M,0
L13:
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
; }
