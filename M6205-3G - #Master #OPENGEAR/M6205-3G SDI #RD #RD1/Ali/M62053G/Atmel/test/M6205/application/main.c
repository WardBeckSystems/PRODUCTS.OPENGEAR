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

/** parameters to be monitored regularly */
static const MonitoredParam monParams[] =
{
   {  OID_SDI_STATUS,    1 },   // report signal status every 2 seconds
   {  OID_DOLBY_STATUS,  1 },   // report signal status every 2 seconds
   {  OID_VOLTAGE,      30 },   // report voltage every 30 seconds
   {  OID_HEADROOM,     30 },   // report CPU headroom every 30 seconds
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
   DDRB  = (BIT5 | BIT4 | BIT3);

   // Pins C[7:4] need pull-up to be able to read DIP switches
   // DOLBY_RESET is on PC1, SD_RESET is on PC3
   PORTC = 0xF0;
   DDRC  = (BIT1 | BIT3);

   // CS8416 reset on PD1 and SPI on PD[2:3]
   // CAN will look after its own pins
   PORTD = 0;
   DDRD  = (BIT3 | BIT2 | BIT1);

   // FPGA serial clock, data and select on PE5, PE6 and PE7
   PORTE = 0;
   DDRE  = (BIT7 | BIT6 | BIT5);

   // PF3 is output synch pulse to FPGA
   PORTF = 0;
   DDRF  = (BIT3);

   // FPGA reset (BIT3) and AES chip select (BIT0 and BIT1)
   PORTG = (BIT1 | BIT0);  // AES not selected
   DDRG  = (BIT3 | BIT1 | BIT0);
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
   while (!isAlteraReady() && getSecond() < 5)
      WDR();

   // if the FPGA is loaded, bring it out of reset
   if (isAlteraReady())
   {
      enableAltera();
      waitMillis(10);
      // toggle it low to make sure it gets a negative edge
      disableAltera();
      waitMillis(10);
      enableAltera();
      waitMillis(10);
      alteraInitSpi();
   }
   
   // bring the serdes hardware out of reset
   {
      // bring the GS2970 out of reset
      uint8 temp = alteraRead(0x16);
      temp |= 0x10;
      alteraWrite(0x16, temp);
      waitMillis(10);

      // bring the GS2962 out of reset
      temp = alteraRead(0x14);
      temp |= 0x10;
      alteraWrite(0x14, temp);
      waitMillis(10);

      // put the fpga in loopback mode to get clock to lock up
      alteraWrite(0x0d, 0x01);  // put in loopback mode
      alteraWrite(0x0d, 0x00);  // then back to normal mode
   }

   // init the LED registers
   initLeds();
   
   // enable and initialize the audio receivers
   cs8416Enable();
   cs8416Init(1);
   cs8416Init(2);

   // initialize the deserializer and serializer
   gs2970Init();
   gs2962Init();

   // set up the product info
   setBaseProductInfo("Ward-Beck Systems",
                      "M6205CE400",
                      "MD-SDI Embedded Audio Processor w/ Dolby Decoding",
                      "", // MIB base address
                      MAIN_SOFTWARE);

   // load settings from dips or EEprom
   initSettings();

   // initialize the Dashboard parameter list
   initParams();

   // initialize the Dashboard menus
   initMenus();

   // initialize the status monitor
   initStatusMonitor(monParams, MON_COUNT);

   // initialize the command line menu
   initCli();
   initStackCheck();

   // notify the control system that we have restarted
   ogpSendRestartTrap();

   // send a startup banner
   showVersion(0, NULL);

   // Initialize the OS
   initTaskList();

   // now just run the OS
   osRun();
}
