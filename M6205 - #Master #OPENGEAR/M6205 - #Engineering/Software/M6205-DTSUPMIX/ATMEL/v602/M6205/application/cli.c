/*******************************************************************************
 * FILENAME:
 *    cli.c
 *
 * PROJECT:
 *    openGear CAN demo
 *
 * FILE DESCRIPTION:
 *    Command-line interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (18 August 2010)
 *        Created.
 *
 ******************************************************************************/

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "cli.h"

#include "altspi.h"
#include "cs8416.h"
#include "gs2962.h"
#include "gs2970.h"
#include "leds.h"
#include "portcli.h"
#include "sigstat.h"
#include "util.h"
#include "boardtype.h"
#include "wbsutils.h"

#include "common/adclib.h"
#include "common/checkarg.h"
#include "common/command.h"
#include "common/hexio.h"
#include "common/product.h"
#include "common/stackchk.h"

// maximum number of registers to read
#define MAX_BYTES  256
#define MAX_WORDS  128

#define ALT_REG_COUNT 64               // number of registers in fpga
#define DES_REG_COUNT 64               // number of registers in GS2970
#define SER_REG_COUNT 64               // number of registers in GS2962
#define AES_REG_COUNT 32               // number of registers in CS8416

/**********************************************/
/* static declaration of menu functions    */
/**********************************************/
// local avr functions
static void showAdc(int argc, char* argv[]);
// altera fpga access
static void cmdAltRead(int argc, char* argv[]);
static void cmdAltWrite(int argc, char* argv[]);
static void cmdAltDump(int argc, char* argv[]);
// GS2970 deserializer access
static void cmdDesRead(int argc, char* argv[]);
static void cmdDesWrite(int argc, char* argv[]);
static void cmdDesDump(int argc, char* argv[]);
static void cmdDesVid(int argc, char* argv[]);
// GS2962 serializer access
static void cmdSerRead(int argc, char* argv[]);
static void cmdSerWrite(int argc, char* argv[]);
static void cmdSerDump(int argc, char* argv[]);
static void cmdSerVid(int argc, char* argv[]);
// CS8416 audio access
static void cmdAes1Read(int argc, char* argv[]);
static void cmdAes1Write(int argc, char* argv[]);
static void cmdAes1Dump(int argc, char* argv[]);
static void cmdAes2Read(int argc, char* argv[]);
static void cmdAes2Write(int argc, char* argv[]);
static void cmdAes2Dump(int argc, char* argv[]);

static void appRun(int argc, char* argv[]);
static void appPause(int argc, char* argv[]);
static void appLoop(int argc, char* argv[]);

static void cmdRstSer(int argc, char* argv[]);

// structure for holding menu info
const MenuItem menuItems[] =
{
   { &showAdc,      "adc",    "sample the ADC" },
#ifdef CLI_AVAILABLE
   { &cliRWPort,    "port",   "read or write an I/O port" },
   { &cliAllPorts,  "ports",  "read value (and direction) for all I/O ports" },
   { &cliRWPin,     "pin",    "read or write an I/O pin" },
   { &cmdAltRead,   "altr",   "read one or more registers from the FPGA" },
   { &cmdAltWrite,  "altw",   "write one or more registers to the FPGA" },
   { &cmdAltDump,   "altd",   "display all registers from the FPGA" },
   { &cmdDesRead,   "desr",   "read one or more registers from the GS2970" },
   { &cmdDesWrite,  "desw",   "write one or more registers to the GS2970" },
   { &cmdDesDump,   "desd",   "display a register bank from the GS2970" },
   { &cmdDesVid,    "desv",   "display the GS2970 primary video registers" },
   { &cmdSerRead,   "serr",   "read one or more registers from the GS2962" },
   { &cmdSerWrite,  "serw",   "write one or more registers to the GS2962" },
   { &cmdSerDump,   "serd",   "display a register bank from the GS2962" },
   { &cmdSerVid,    "serv",   "display the GS2962 primary video registers" },
   { &cmdAes1Read,  "aes1r",  "read one or more registers from AES 1" },
   { &cmdAes1Write, "aes1w",  "write one or more registers to AES 1" },
   { &cmdAes1Dump,  "aes1d",  "display all registers from AES 1" },
   { &cmdAes2Read,  "aes2r",  "read one or more registers from AES 2" },
   { &cmdAes2Write, "aes2w",  "write one or more registers to AES 2" },
   { &cmdAes2Dump,  "aes2d",  "display all registers from AES 2" },
   { &appRun,       "run",    "run the application loop continuously" },
   { &appPause,     "pause",  "pause the application loop" },
   { &appLoop,      "loop",   "run a single loop of the application" },
   { &cmdRstSer,	"rstser", "reset the serializer" },
#endif
};
#define MENUSIZE (sizeof(menuItems)/sizeof(MenuItem))

/**********************************************/
/* static implementation of menu functions    */
/**********************************************/

/**
 *  \fn     void showVersion(int argc, char *argv[])
 *  \brief  Display the product name, software version and date stamp
 *  \param
 *  \return void
 */
void showVersion(int argc, char* argv[])
{
   char name[32];
   char rev[32];
   flagUnusedArguments(argc, argv);

   cprintf("%s v%s", getProductName(name), getSoftwareRevString(rev));
   cprintf(" - built %S, %S\n", __DATE__, __TIME__);
}

#define ADC_BIN      32  // bin size in counts
#define MAX_BIN      32  // number of bins in 10-bit register
#define ADC_ROUND    16  // half-bin used for rounding

/**
 *  Converts a 10-bit adc value to a bin using
 * the openGear standard resistor values.
 */
static unsigned int adcToBin(unsigned int value)
{
   return MAX_BIN - (value + ADC_ROUND) / ADC_BIN;
}

/** read and display the adc values */
static void showAdc(int argc, char* argv[])
{
    uint16 adc;
    float  converted;
    uint8  channel;
    flagUnusedArguments(argc, argv);

    for (channel = 0; channel < ADC_CHANNELS; channel++)
    {
        adc = getAdcValue(channel);
        cprintf("adc %d = %4d  (%d)\n", channel, adc, adcToBin(adc));
    }
}

/** display one or more registers from the FPGA */
static void displayAltReg(uint8 addr, uint8 count)
{
   uint8 data[MAX_WORDS];
   uint8 ix;

   if (count > MAX_WORDS)
      count = MAX_WORDS;

   for (ix = 0; ix < count; ix++)
      data[ix] = alteraRead(addr + ix);
         
   cprintf("Reading fpga registers:\n");
   displayByteReg(data, count, addr);
}

/** read one or more registers from the FPGA */
static void cmdAltRead(int argc, char* argv[])
{
   if (argc <= 1)
   {
      cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
   }
   else
   {
      uint8 data[MAX_BYTES];
      uint8 addr = parseHex(argv[1]);
      uint16 ix;
      uint16 count = 1;

      if (argc > 2)
         count = atoi(argv[2]);

      displayAltReg(addr, count);
   }
}

/** write one or more registers to the FPGA */
static void cmdAltWrite(int argc, char* argv[])
{
   uint8 start = 2;
   if (argc <= start)
   {
      cprintf("usage: %s addr value [more values]\n", argv[0]);
   }
   else
   {
      uint8 addr = parseHex(argv[1]);
      uint8 data[16];
      uint8 count = 0;
      uint8 ix;
      for (ix = start; ix < argc; ix++)
      {
         data[ix - start] = parseHex(argv[ix]);
      }
      count = ix - 2;
      for (ix = 0; ix < count; ix++)
         alteraWrite(addr + ix, data[ix]);
      cprintf("Setting fpga register values:\n");
      displayByteReg(data, count, addr);
      // readback
      displayAltReg(addr, count);
   } 
}

/** display all registers from the FPGA */
static void cmdAltDump(int argc, char* argv[])
{
   displayAltReg(0x00, ALT_REG_COUNT);
   flagUnusedArguments(argc, argv);
}

/** display one or more registers from the GS2970 */
static void displayDesReg(uint16 addr, uint8 count)
{
   uint16 data[MAX_WORDS];
   uint16 ix;

   if (count > MAX_WORDS)
      count = MAX_WORDS;

   for (ix = 0; ix < count; ix++)
      data[ix] = gs2970Read(addr + ix);
         
   cprintf("Reading GS2970 registers:\n");
   displayWordReg(data, count, addr);
}

/** read one or more registers from the GS2970 */
static void cmdDesRead(int argc, char* argv[])
{
   if (argc <= 1)
   {
      cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
   }
   else
   {
      uint16 addr = parseHex(argv[1]);
      uint16 count = 1;

      if (argc > 2)
         count = atoi(argv[2]);

      displayDesReg(addr, count);
   }
}

/** write one or more registers to the GS2970 */
static void cmdDesWrite(int argc, char* argv[])
{
   uint8 start = 2;
   if (argc <= start)
   {
      cprintf("usage: %s addr value [more values]\n", argv[0]);
   }
   else
   {
      uint16 addr = parseHex(argv[1]);
      uint16 data[16];
      uint8 count = 0;
      uint8 ix;
      for (ix = start; ix < argc; ix++)
      {
         data[ix - start] = parseHex(argv[ix]);
      }
      count = ix - 2;
      for (ix = 0; ix < count; ix++)
         gs2970Write(addr + ix, data[ix]);
      cprintf("Set GS2970 register values:\n");
      displayWordReg(data, count, addr);
      // readback
      displayDesReg(addr, count);
   } 
}

/** display a bank of registers from the GS2970 */
static void cmdDesDump(int argc, char* argv[])
{
   uint16 addr = 0xffff;
   uint8 count = 0;
   
   if (argc >= 2)
   {
      char* base = argv[1];
      if (cstrcmp("vid", base) == 0)
      {
         addr = 0x000;
         count = MAX_WORDS;
      }
      else if (cstrcmp("sd", base) == 0)
      {
         addr = 0x400;
         count = MAX_WORDS;
      }
      else if (cstrcmp("hd", base) == 0)
      {
         addr = 0x200;
         count = MAX_WORDS;
      }
   }
   
   if (count > 0)
   {
      displayDesReg(addr, count);
   }
   else
   {
      cprintf("usage:  %s [vid|sd|hd] where sd/hd are audio banks\n", argv[0]);
   }
}

/** display the main video registers from the GS2970 */
static void cmdDesVid(int argc, char* argv[])
{
   displayDesReg(0x00, 40);
   flagUnusedArguments(argc, argv);
}

/** display one or more registers from the GS2962 */
static void displaySerReg(uint16 addr, uint8 count)
{
   uint16 data[MAX_WORDS];
   uint16 ix;

   if (count > MAX_WORDS)
      count = MAX_WORDS;

   for (ix = 0; ix < count; ix++)
      data[ix] = gs2962Read(addr + ix);
         
   cprintf("Reading GS2962 registers:\n");
   displayWordReg(data, count, addr);
}

/** read one or more registers from the GS2962 */
static void cmdSerRead(int argc, char* argv[])
{
   if (argc <= 1)
   {
      cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
   }
   else
   {
      uint16 addr = parseHex(argv[1]);
      uint16 count = 1;

      if (argc > 2)
         count = atoi(argv[2]);

      displaySerReg(addr, count);
   }
}

/** write one or more registers to the GS2962 */
static void cmdSerWrite(int argc, char* argv[])
{
   uint8 start = 2;
   if (argc <= start)
   {
      cprintf("usage: %s addr value [more values]\n", argv[0]);
   }
   else
   {
      uint16 addr = parseHex(argv[1]);
      uint16 data[16];
      uint8 count = 0;
      uint8 ix;
      for (ix = start; ix < argc; ix++)
      {
         data[ix - start] = parseHex(argv[ix]);
      }
      count = ix - 2;
      for (ix = 0; ix < count; ix++)
         gs2962Write(addr + ix, data[ix]);
      cprintf("Set GS2962 register values:\n");
      displayWordReg(data, count, addr);
      // readback
      displaySerReg(addr, count);
   } 
}

/** display a bank of registers from the GS2962 */
static void cmdSerDump(int argc, char* argv[])
{
   uint16 addr = 0xffff;
   uint8 count = 0;
   
   if (argc >= 2)
   {
      char* base = argv[1];
      if (cstrcmp("vid", base) == 0)
      {
         addr = 0x000;
         count = 48;
      }
      else if (cstrcmp("anc1", base) == 0)
      {
         addr = 0x40;
         count = 64;
      }
      else if (cstrcmp("anc2", base) == 0)
      {
         addr = 0x80;
         count = 64;
      }
      else if (cstrcmp("anc3", base) == 0)
      {
         addr = 0xC0;
         count = 64;
      }
      else if (cstrcmp("anc4", base) == 0)
      {
         addr = 0x100;
         count = 64;
      }
      else if (cstrcmp("xtra", base) == 0)
      {
         addr = 0x20A;
         count = 8;
      }
   }
   
   if (count > 0)
   {
      displaySerReg(addr, count);
   }
   else
   {
      cprintf("usage:  %s [vid|anc1|anc2|anc3|anc4|xtra]\n", argv[0]);
   }
}

/** display the main video registers from the GS2962 */
static void cmdSerVid(int argc, char* argv[])
{
   displaySerReg(0x00, 40);
   flagUnusedArguments(argc, argv);
}

/** display one or more registers from the CS8416 */
static void displayAesReg(uint8 device, uint8 addr, uint8 count)
{
   uint8 data[MAX_WORDS];
   uint8 ix;

   if (count > MAX_WORDS)
      count = MAX_WORDS;

   for (ix = 0; ix < count; ix++)
      data[ix] = cs8416Read(device, addr + ix);
         
   cprintf("Reading CS8416[%d] registers:\n", device);
   displayByteReg(data, count, addr);
}

/** read one or more registers from the CS8416 */
static void cmdAesRead(uint8 device, int argc, char* argv[])
{
   if (argc <= 1)
   {
      cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
   }
   else
   {
      uint8 addr = parseHex(argv[1]);
      uint8 count = 1;

      if (argc > 2)
         count = atoi(argv[2]);

      displayAesReg(device, addr, count);
   }
}

/** write one or more registers to the CS8416 */
static void cmdAesWrite(uint8 device, int argc, char* argv[])
{
   uint8 start = 2;
   if (argc <= start)
   {
      cprintf("usage: %s addr value [more values]\n", argv[0]);
   }
   else
   {
      uint8 addr = parseHex(argv[1]);
      uint8 data[16];
      uint8 count = 0;
      uint8 ix;
      for (ix = start; ix < argc; ix++)
      {
         data[ix - start] = parseHex(argv[ix]);
      }
      count = ix - 2;
      for (ix = 0; ix < count; ix++)
         cs8416Write(device, addr + ix, data[ix]);
      cprintf("Set CS8416[%d] register values:\n", device);
      displayByteReg(data, count, addr);
      // readback
      displayAesReg(device, addr, count);
   } 
}

/** display a bank of registers from the CS8416 */
static void cmdAesDump(uint8 device, int argc, char* argv[])
{
   displayAesReg(device, 0x00, 40);
   flagUnusedArguments(argc, argv);
}

/** read one or more registers from AES 1 */
static void cmdAes1Read(int argc, char* argv[])
{
   cmdAesRead(1, argc, argv);
}

/** write one or more registers on AES 1 */
static void cmdAes1Write(int argc, char* argv[])
{
   cmdAesWrite(1, argc, argv);
}

/** display all registers from AES 1 */
static void cmdAes1Dump(int argc, char* argv[])
{
   cmdAesDump(1, argc, argv);
}

/** read one or more registers from AES 2 */
static void cmdAes2Read(int argc, char* argv[])
{
   cmdAesRead(2, argc, argv);
}

/** write one or more registers on AES 2 */
static void cmdAes2Write(int argc, char* argv[])
{
   cmdAesWrite(2, argc, argv);
}

/** display all registers from AES 2 */
static void cmdAes2Dump(int argc, char* argv[])
{
   cmdAesDump(2, argc, argv);
}

/** DEBUG: signal the app to run */
#include "apptask.h"
/** run the application loop continuously */
static void appRun(int argc, char* argv[])
{
   setRunControl(2);
   flagUnusedArguments(argc, argv);
}

/** pause the application loop */
static void appPause(int argc, char* argv[])
{
   setRunControl(0);
   flagUnusedArguments(argc, argv);
}

/** run a single loop of the application */
static void appLoop(int argc, char* argv[])
{
   setRunControl(1);
   flagUnusedArguments(argc, argv);
}

/**
 *  initialize the command line interface
 */
void  initCli(void)
{
   initCliMenu(menuItems, MENUSIZE);
}


void resInitSer(void)
{
   alteraWrite(ALTERA_REG_SER_RESET, 0x00);
   waitMillis(100);
   alteraWrite(ALTERA_REG_SER_RESET, 0x10);
   gs2962Init();
}

static void cmdRstSer(int argc, char* argv[])
{
   cprintf("Resetting Serializer\n");
   resInitSer();
   flagUnusedArguments(argc, argv);
}