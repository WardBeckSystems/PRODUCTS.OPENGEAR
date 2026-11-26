/*******************************************************************************
 * FILENAME:
 *    portcli.c
 *
 * PROJECT:
 *    openGear CAN demo
 *
 * FILE DESCRIPTION:
 *    I/O Port access via command-line interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (18 August 2010)
 *        Created.
 *
 ******************************************************************************/

#include <ioCAN128v.h>
#include <macros.h>

#include <stdio.h>
#include <string.h>

#include "common/checkarg.h"
#include "common/hexio.h"
#include "common/types.h"

#define MAX_PORT 7

/**
 * Variable:   outport
 * 
 * The array of all the output ports pointer
*/
volatile unsigned char * outport[MAX_PORT] =
{
   &PORTA,
   &PORTB,
   &PORTC,
   &PORTD,
   &PORTE,
   &PORTF,
   &PORTG,
};

/**
 * Variable:   inport
 * 
 * The array of all the input ports pointer
*/
volatile unsigned char * inport[MAX_PORT] =
{
   &PINA,
   &PINB,
   &PINC,
   &PIND,
   &PINE,
   &PINF,
   &PING,
};

/**
 * Variable:   portdir
 * 
 * The array of all the direction ports pointer
*/
volatile unsigned char * portdir[MAX_PORT] =
{
   &DDRA,
   &DDRB,
   &DDRC,
   &DDRD,
   &DDRE,
   &DDRF,
   &DDRG,
};

/**
 *  Function:     binString
 *      writes a value to a string in binary
 *  
 *  Param:
 *
 *    buff - place to write - minimum 10 characters
 *    val  - byte to be written
 *  
 *  Return:
 *    the string passed
 */
static char* binString(char* buff, uint8 val)
{
   if (buff)
   {
      uint8 ix;
      uint8 jx = 0;
      for (ix = 0, jx = 0; ix < 8; ix++, jx++)
      {
         if (ix == 4)
         {
            buff[jx] = ' ';
            jx++;
         }
         buff[jx] = (val & BIT(7 - ix) ? '1' : '0');
      }
      buff[jx] = 0;
   }
   return buff;
}

/**
 *  read or write an I/O port
 */
void cliRWPort(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("usage:  %s port [value]\n", argv[0]);
   }
   else
   {
      uint8 port   = *argv[1];
      uint8 pindex = port - 'a';
      if (pindex >= MAX_PORT)
      {
         cprintf("Invalid port:  %c\n", port);
      }
      else
      {
         uint8 portval;
         char buffer[12];

         if (argc > 2)
         {
            uint8 value = parseHex(argv[2]);
            *outport[pindex] = value;
         }
         portval = *inport[pindex];
         cprintf("Port %c is %02x  %s\n", port, portval, binString(buffer, portval));
      }
   }
}

/**
 *  read direction and value for all I/O ports
 */
void cliAllPorts(int argc, char* argv[])
{
   uint8 ix;
   uint8 portval;
   char buffer[12];

   for (ix = 0; ix < MAX_PORT; ix++)
   {
      uint8 portval = *inport[ix];
      uint8 portddr = *portdir[ix];

      cprintf("Port %c: ", 'A' + ix);
      cprintf("%02x  %s   ", portval, binString(buffer, portval));
      cprintf("dir %02x  %s", portddr, binString(buffer, portddr));
      cprintf("\n");
   }
   flagUnusedArguments(argc, argv);
}

/**
 *  read or write an individual I/O pin
 */
void cliRWPin(int argc, char* argv[])
{
   if (argc < 3)
   {
      cprintf("usage:  %s port pin [value]\n", argv[0]);
   }
   else
   {
      uint8 port   = *argv[1];
      uint8 pindex = port - 'a';
      uint8 pin    = parseHex(argv[2]);
      if (pindex >= MAX_PORT || pin > 7)
      {
         cprintf("Invalid pin:  %c%d\n", port, pin);
      }
      else
      {
         uint8 pinval;

         if (argc > 3)
         {
            uint8 val = parseHex(argv[3]);
            if (val > 0)
            {
               *outport[pindex] |= BIT(pin);
            }
            else
            {
               *outport[pindex] &= ~BIT(pin);
            }
            _NOP();
         }

         pinval = ((*inport[pindex]) >> pin) & 0x01;
         cprintf("Pin %c%d is %d\n", port, pin, pinval);
      }
   }
}

