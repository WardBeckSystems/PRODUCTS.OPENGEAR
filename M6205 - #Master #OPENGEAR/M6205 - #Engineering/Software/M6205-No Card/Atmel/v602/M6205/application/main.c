/*******************************************************************************
 * FILENAME:
 *    main.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Mainline application code for the M6205.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/

#include <ioCAN128v.h>
#include <macros.h>

// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

// includes from ZeusAVR common
#include "common/adclib.h"
#include "common/checkarg.h"
#include "common/clock.h"
#include "common/command.h"
#include "common/gearos.h"
#include "common/ogp.h"
#include "common/product.h"
#include "common/stackchk.h"
#include "common/timers.h"
#include "common/wdgavr.h"
#include "common/upgrade.h"

#include "framework/cansetup.h"
#include "framework/statmon.h"

// includes from this project
#include "altera.h"
#include "altspi.h"
#include "bits.h"
#include "cli.h"
#include "cs8416.h"
#include "dbmenus.h"
#include "dboids.h"
#include "dbparams.h"
#include "gs2970.h"
#include "gs2962.h"
#include "leds.h"
#include "settings.h"
#include "tasklist.h"
#include "util.h"
#include "dtsserial.h"
#include "boardtype.h"
#include "applogvals.h"
#include "mib.h"

/** parameters to be monitored regularly */
static const MonitoredParam monParams[] =
{
#ifdef NLC_LOG
   {  OID_NLC_LOG_1,     1 },
#else
   {  OID_SDI_STATUS,    1 },   // report signal status every 1 seconds
#ifndef M6205A
#ifndef DOLBY_DECODER
   {  OID_DTS_STATUS,    1 },   // report signal status every 1 seconds
#else
   {  OID_DOLBY_STATUS,  1 },   // report signal status every 1 seconds
#endif
#endif
#endif
//Ali-Rem   {  OID_VOLTAGE,      30 },   // report voltage every 30 seconds
//Ali-Rem   {  OID_HEADROOM,     30 },   // report CPU headroom every 30 seconds
};
#define MON_COUNT  (sizeof(monParams) / sizeof(MonitoredParam))

/** initialize all ports */
void initPorts(void)
{
   // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)

   // Pins A[7:0] need pull-up to be able to read DIP switches
   PORTA = 0xFF;
   DDRA  = 0;

   // PB3 is DSP_RESET (active low), PB4 and PB5 are serial outputs to FPGA
   PORTB = 0;
//Ali-Rem   DDRB  = (BIT5 | BIT4 | BIT3);
#ifndef DOLBY_DECODER
   DDRB  = (BIT5 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0); //Ali-Add
#else
   DDRB  = (BIT5 | BIT4 | BIT3 ); //Ali-Add
#endif

   // Pins C[7:4] need pull-up to be able to read DIP switches
   // DOLBY_RESET is on PC1, SD_RESET is on PC3
   PORTC = 0xF0;
//Ali-Rem   DDRC  = (BIT1 | BIT3);
   DDRC  = (BIT1 | BIT2); //Ali-Add
   // CS8416 reset on PD1 and SPI on PD[2:3]
   // CAN will look after its own pins
   PORTD = 0;
   DDRD  = (BIT3 | BIT2 | BIT1);

   // FPGA serial clock, data and select on PE5, PE6 and PE7
   PORTE = 0;
//Ali-Rem   DDRE  = (BIT7 | BIT6 | BIT5);
   DDRE  = (BIT7 | BIT6 | BIT5 | BIT0); //Ali-Add

   // PF3 is output synch pulse to FPGA
   PORTF = 0;
   DDRF  = (BIT3);

   // FPGA reset (BIT3) and AES chip select (BIT0 and BIT1)
//Ali-Rem   PORTG = (BIT1 | BIT0);  // AES not selected
   PORTG = (BIT2 | BIT1 | BIT0);
//Ali-Rem   DDRG  = (BIT3 | BIT1 | BIT0);
   DDRG  = (BIT3 | BIT2 | BIT1 | BIT0); //Ali-Add
}

/** this is the main test loop */
void main(void)
{
   RAMPZ = 0;
   
   // Set the watchdog to 1 second
   wdgEnable(WDT_1000MS);

   // turn on the power LED
   initPorts();

   // Initialize the system clock
   clockInit();

   // initialize the CAN bus
   setupCan();

   // Enable interrupts
   SEI();

   // wait up to 10 seconds for FPGA to load
   while (!isAlteraReady() && getSecond() < 10)
   {   
      updateClock();
	  WDR();
   }

   // set CS, CLK and MOSI lines to HIGH for DTS SPI
#ifndef M6205A
#ifndef DOLBY_DECODER
   initDtsSpi();	 
#endif
#endif

   // if the FPGA is loaded, bring it out of reset
   if (isAlteraReady())
   {
      enableAltera();
      waitMillis(25);
      // toggle it low to make sure it gets a negative edge
      disableAltera();
      waitMillis(25);
      enableAltera();
      waitMillis(25);
      alteraInitSpi();
   }
   
   // bring the serdes hardware out of reset
   {
      // bring the GS2970 out of reset
      uint8 temp = alteraRead(0x16);
      temp |= 0x10;
      alteraWrite(ALTERA_REG_DES_RESET, temp);
      waitMillis(10);

      // bring the GS2962 out of reset
      temp = alteraRead(0x14);
      temp |= 0x10;
      alteraWrite(ALTERA_REG_SER_RESET, temp);
      waitMillis(10);

      // put the fpga in loopback mode to get clock to lock up
      alteraWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
      alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
   }

   // init the LED registers
   initLeds();
   
   // enable and initialize the audio receivers
   cs8416Reset();
   cs8416Enable();
   cs8416Init(1);
   cs8416Init(2);

   // initialize the deserializer and serializer
   gs2970Init();
   gs2962Init();

   // set up the product info
   setBaseProductInfo("Ward-Beck Systems",
#ifdef DOLBY_DECODER
                      "M6205A-3G+DD",
#endif					  
#ifdef DTS_UPMIX	  
	   				  "M6205A-3G+UM",
#endif
#ifdef DTS_MULTIMERGE
                      "M6205A-3G+MM",
#endif
#ifdef DTS_NLC
	   		  		  "M6205A-3G+NLC",
#endif 
#ifdef M6205A
	   		 		  "M6205A-3G",
#endif					  
//                      "3GM6205-PTYPE",				  
	
#ifdef DOLBY_DECODER
	   				  "SD/HD/3G SDI Embedded Audio Processor w/ Dolby Decoder", 
#endif
#ifdef DTS_UPMIX
	   				  "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix", 
#endif
#ifdef DTS_MULTIMERGE
   	   				  "SD/HD/3G SDI Embedded Audio Processor w/ DTS MultiMerge", 
#endif
#ifdef DTS_NLC
   	   				  "SD/HD/3G SDI Embedded Audio Processor w/ DTS NLC",
#endif
#ifdef M6205A
   	   				  "SD/HD/3G SDI Embedded Audio Processor",
#endif
                      "", // MIB base address
                      MAIN_SOFTWARE);

   // load routing settings from EEprom
#ifdef COMP_ROUT
   initRouting();
#endif

   // initialize the Dashboard parameter list
   initParams();

   // initialize the logging values list
#ifdef NLC_LOG
   initLogVals();
#endif

   // load settings from dips or EEprom
   initSettings();

   // send output audio routing values to FPGA
   writeMuxAudio2FPGA();
   
   // send daughter board input audio routing values to FPGA
   writeDboardInputs2FPGA();

   // initialize the Dashboard menus
   initMenus();

   // initialize the SNMP tables
   //initMib();

   // initialize the status monitor
   initStatusMonitor(monParams, MON_COUNT);

   // initialize the command line menu
#ifdef CLI_AVAILABLE
   initCli();
#endif   
//Ali-Rem   initStackCheck();

   // notify the control system that we have restarted
   ogpSendRestartTrap();

   // send a startup banner
   //showVersion(0, NULL);

   // Initialize the OS
   initTaskList();

   // now just run the OS
   osRun();
}
