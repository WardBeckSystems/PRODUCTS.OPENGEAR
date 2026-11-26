// Filename: display.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Interface to Infineon SCE5741 dot-matrix LED display.


/*** HEADER FILES TO INCLUDE  ***/
#include "iocan128v.h"
#include "macros.h"
#include <stdio.h>

#include "display.h"

/*** PORT DEFINITION          ***/
#define DISPLAY_PORT    PORTC
#define DISPCLK_PORT    PORTC
#define DISPRST_PORT    PORTC
#define DISPLOAD_PORT   PORTG

#define DISPLAY_DIR     DDRC
#define DISPCLK_DIR     DDRC
#define DISPRST_DIR     DDRC
#define DISPLOAD_DIR    DDRG

#define DISPLAY_DATA    BIT(PC7)
#define DISPLAY_SDCLK   BIT(PC6)
#define DISPLAY_RESET   BIT(PC5)
#define DISPLAY_LOAD1   BIT(PG0)
#define DISPLAY_LOAD2   BIT(PG1)

#define DISPLAY_BANK    0x04  // 4 bytes per bank
#define ADDRESS_MASK    0x03  // address must be 0 to 3

/*** CONSTANT DEFINITIONS     ***/
#define SIZE_OF_BYTE            8

#define DISPLAY_DELAY           3
#define MAX_DISPLAY_CHARS       8
#define MAX_DISPLAY_ROWS        7

/**** Character Bit Maps *****/
const char ASCII_NUM[10][7] = {
    0x0E, 0x11, 0x13, 0x15, 0x19, 0x11, 0x0E, // Bit map for '0'
    0x04, 0x0C, 0x04, 0x04, 0x04, 0x04, 0x0E, // Bit map for '1'
    0x0E, 0x11, 0x01, 0x02, 0x04, 0x08, 0x1F, // Bit map for '2'
    0x1F, 0x02, 0x04, 0x02, 0x01, 0x11, 0x0E, // Bit map for '3'
    0x02, 0x06, 0x0A, 0x12, 0x1F, 0x02, 0x02, // Bit map for '4'
    0x1F, 0x10, 0x1E, 0x01, 0x01, 0x11, 0x0E, // Bit map for '5'
    0x06, 0x08, 0x10, 0x1E, 0x11, 0x11, 0x0E, // Bit map for '6'
    0x1F, 0x01, 0x02, 0x04, 0x08, 0x08, 0x08, // Bit map for '7'
    0x0E, 0x11, 0x11, 0x0E, 0x11, 0x11, 0x0E, // Bit map for '8'
    0x0E, 0x11, 0x11, 0x0F, 0x01, 0x02, 0x0C, // Bit map for '9'
};
const char ASCII_CAP1[16][7] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, // Bit map for ' '
    0x0E, 0x11, 0x11, 0x11, 0x1F, 0x11, 0x11, // Bit map for 'A'
    0x1E, 0x11, 0x11, 0x1E, 0x11, 0x11, 0x1E, // Bit map for 'B'
    0x0E, 0x11, 0x10, 0x10, 0x10, 0x11, 0x0E, // Bit map for 'C'
    0x1C, 0x12, 0x11, 0x11, 0x11, 0x12, 0x1C, // Bit map for 'D'
    0x1F, 0x10, 0x10, 0x1E, 0x10, 0x10, 0x1F, // Bit map for 'E'
    0x1F, 0x10, 0x10, 0x1E, 0x10, 0x10, 0x10, // Bit map for 'F'
    0x0E, 0x11, 0x10, 0x17, 0x11, 0x11, 0x0F, // Bit map for 'G'
    0x11, 0x11, 0x11, 0x1F, 0x11, 0x11, 0x11, // Bit map for 'H'
    0x0E, 0x04, 0x04, 0x04, 0x04, 0x04, 0x0E, // Bit map for 'I'
    0x0E, 0x02, 0x02, 0x02, 0x02, 0x12, 0x0C, // Bit map for 'J'
    0x11, 0x12, 0x14, 0x18, 0x14, 0x12, 0x11, // Bit map for 'K'
    0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x1F, // Bit map for 'L'
    0x11, 0x1B, 0x15, 0x15, 0x11, 0x11, 0x11, // Bit map for 'M'
    0x11, 0x11, 0x19, 0x15, 0x13, 0x11, 0x11, // Bit map for 'N'
    0x0E, 0x11, 0x11, 0x11, 0x11, 0x11, 0x0E, // Bit map for 'O'
};
const char ASCII_CAP2[16][7] = {
    0x1E, 0x11, 0x11, 0x1E, 0x10, 0x10, 0x10, // Bit map for 'P'
    0x0E, 0x11, 0x11, 0x11, 0x15, 0x12, 0x0D, // Bit map for 'Q'
    0x1E, 0x11, 0x11, 0x1E, 0x14, 0x12, 0x11, // Bit map for 'R'
    0x0F, 0x10, 0x10, 0x0E, 0x01, 0x01, 0x1E, // Bit map for 'S'
    0x1F, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, // Bit map for 'T'
    0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x0E, // Bit map for 'U'
    0x11, 0x11, 0x11, 0x11, 0x11, 0x0A, 0x04, // Bit map for 'V'
    0x11, 0x11, 0x11, 0x15, 0x15, 0x15, 0x0A, // Bit map for 'W'
    0x11, 0x11, 0x0A, 0x04, 0x0A, 0x11, 0x11, // Bit map for 'X'
    0x11, 0x11, 0x11, 0x0A, 0x04, 0x04, 0x04, // Bit map for 'Y'
    0x1F, 0x01, 0x02, 0x04, 0x08, 0x10, 0x1F, // Bit map for 'Z'
    0x00, 0x04, 0x04, 0x1F, 0x04, 0x04, 0x00, // Bit map for '+'
    0x00, 0x00, 0x00, 0x00, 0x0C, 0x04, 0x08, // Bit map for ','
    0x00, 0x00, 0x00, 0x1F, 0x00, 0x00, 0x00, // Bit map for '-'
    0x00, 0x00, 0x00, 0x00, 0x00, 0x0C, 0x0C, // Bit map for '.'
    0x00, 0x01, 0x02, 0x04, 0x08, 0x10, 0x00, // Bit map for '/'
};

/*** VARIABLE DEFINITIONS     ***/
// where to store the display data
static char display[MAX_DISPLAY_CHARS];

/*** FUNCTION PROTOTYPES      ***/
void SendDisplayByte(char data, char bank);
void WriteCharacter(char data, char addr);
void WaitFor(char delay);

// toggle the specified lines high or low
#define SET_LOW(port,data)  (port &= ~(data))
#define SET_HIGH(port,data) (port |=  (data))

/******************************************************************************
 * NAME: InitDisplay
 *    
 *
 * SYNOPSIS: void InitDisplay(void)
 *    
 *
 * PARAMETERS:
 *    none
 *
 * DESCRIPTION:
 *    This function sets the I/O direction for the display port pins.
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Glenn Greig (13 June 2005)
 *       Created.
 *****************************************************************************/
void InitDisplay(void) 
{
   // set the port pins (note everything is inverted on the test card
   SET_HIGH(DISPLAY_PORT, DISPLAY_DATA);
   SET_LOW(DISPCLK_PORT, DISPLAY_SDCLK);
   SET_HIGH(DISPRST_PORT, DISPLAY_RESET);
   SET_HIGH(DISPLOAD_PORT, DISPLAY_LOAD1);
   SET_HIGH(DISPLOAD_PORT, DISPLAY_LOAD2);

   // set the port direction
   DISPLAY_DIR  |= DISPLAY_DATA;
   DISPCLK_DIR  |= DISPLAY_SDCLK;
   DISPRST_DIR  |= DISPLAY_RESET;
   DISPLOAD_DIR |= DISPLAY_LOAD1;
   DISPLOAD_DIR |= DISPLAY_LOAD2;

   SET_LOW(DISPRST_PORT, DISPLAY_RESET);
   SET_HIGH(DISPRST_PORT, DISPLAY_RESET);
}

/******************************************************************************
 * NAME: SendDisplayByte
 *    
 *
 * SYNOPSIS: void SendDisplayByte(char dbyte)
 *    
 *
 * PARAMETERS: dbyte is databyte to be sent to display
 *    
 *
 * DESCRIPTION:This function sends one byte to the display using a bit-banging method
 *             after the byte is sent there is a 600ns delay to allow the display
 *                 to process the byte.
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void SendDisplayByte(char outbyte, char bank) 
{
    unsigned char index;
    char bankEnable = (bank ? DISPLAY_LOAD1 : DISPLAY_LOAD2);

    // Drop the load line to begin transfer
    SET_LOW(DISPLOAD_PORT, bankEnable);
    
    for (index = 0; index < SIZE_OF_BYTE; index++)
    {
        if (outbyte & 0x01)
           SET_HIGH(DISPLAY_PORT, DISPLAY_DATA);
        else
           SET_LOW(DISPLAY_PORT, DISPLAY_DATA);

        //  pulse SDCLK
        SET_HIGH(DISPCLK_PORT, DISPLAY_SDCLK);
        SET_LOW(DISPCLK_PORT, DISPLAY_SDCLK);

        outbyte >>= 1;
    }

    // Raise the load line to end transfer
    SET_HIGH(DISPLOAD_PORT, bankEnable);

    // wait for display to process data
    for (index = 0; index < DISPLAY_DELAY; index++)
    {
//        NOP();
    }

    return;             
}

/******************************************************************************
 * NAME: WriteCharacter
 *    
 *
 * SYNOPSIS: void WriteCharacter(char character, char addr)
 *    
 *
 * PARAMETERS: void
 *    
 *
 * DESCRIPTION: This function finds the bit pattern for the ASCII character
 *              The address of the display is sent first and then the 7 byte bit map
 *              is sent to the display
 *              
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: 
 *                  Michael Pala December 6, 2002
 *    
 *****************************************************************************/
void WriteCharacter(char character, char addr) 
{
    const char *ptr; // pointer to the table of row bytes
    char index;      // loop index
    char bank;       // which bank to write
    
    bank = addr & DISPLAY_BANK;
    addr = addr & ADDRESS_MASK; 
    
    // send the address byte
    SendDisplayByte(addr | 0xA0, bank);
    
    // convert character to upper case
    if (character >= 'a' && character <= 'z')
        character -= 0x20;
        
    // find the display table for this character
    switch (character & 0xF0)
    {
        case (0x20):
            if (character == ' ')
                ptr = (const char *)ASCII_CAP1[(character & 0x0F)];
            else
                ptr = (const char *)ASCII_CAP2[(character & 0x0F)];
            break;
        case (0x30):         
            ptr = (const char *)ASCII_NUM[(character & 0x0F)];
            break;
        case (0x40):         
            ptr = (const char *)ASCII_CAP1[(character & 0x0F)];
            break;
        case (0x50):         
            ptr = (const char *)ASCII_CAP2[(character & 0x0F)];
            break;
        default:
            character = ' ';
            ptr = (const char *)ASCII_CAP1[(character & 0x0F)];
            break;
    }

    // send a byte for each row of the character
    for(index = 0; index < MAX_DISPLAY_ROWS; index++)
    {
        SendDisplayByte(ptr[index], bank);
    }
    return;
}

/******************************************************************************
 * NAME: WaitFor
 *    
 *
 * SYNOPSIS: void WaitFor(char count)
 *    
 *
 * PARAMETERS: char count is the delay multiplier
 *    
 *
 * DESCRIPTION: waists time
 *    
 *
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void WaitFor(char count) // seems to wait for a good amount of time. Useful for displays. 
{ 
    unsigned int i;
    while (count--) 
    {
        for (i = 0xFFFF; i; i--);
    }
}

/******************************************************************************
 * NAME: UpdateDisplay
 *    
 *
 * SYNOPSIS: void UpdateDisplay(void)
 *    
 *
 * PARAMETERS: void
 *    
 *
 * DESCRIPTION: sends charaters for the diplay[] array to the display
 *    
 *
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void UpdateDisplay(void) 
{
    char i;
    InitDisplay();
    for (i = 0; i < MAX_DISPLAY_CHARS; i++) 
    {
        WriteCharacter(display[i], i);
    }
}

/******************************************************************************
 * NAME: 
 *    clearDisplay
 *
 * SYNOPSIS:
 *    void clearDisplay(void)
 *
 * PARAMETERS:
 *    none
 *
 * DESCRIPTION:
 *    This function clears the display (really).
 *
 * OUTPUTS:
 *    void
 *
 * REVISION HISTORY: Provideo
 *    Glenn Greig (22 Jun 2005)
 *       Created.
 *****************************************************************************/
void clearDisplay(void) 
{
    char i;
    for (i = 0; i < MAX_DISPLAY_CHARS; i++) 
    {
        display[i] = ' ';
    }
    UpdateDisplay();
}

/******************************************************************************
 * NAME: WriteDisplay
 *    
 *
 * SYNOPSIS: void writeDisplay(char *data)
 *    
 *
 * PARAMETERS: char *data is the address of the message to be displayed
 *    
 *
 * DESCRIPTION:This function writes a four letter sequence to the display
 *             Characters must be of ASCII 7-bit type
 *
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void writeDisplay(char *data) 
{
    char i;
    clearDisplay();
    
    for (i = 0; i < MAX_DISPLAY_CHARS && data[i] != 0; i++) 
    {
        display[i] = data[i];
    }
    UpdateDisplay();
}

/******************************************************************************
 * NAME: WriteDisplay
 *    
 *
 * SYNOPSIS: void cwriteDisplay(const char *data)
 *    
 *
 * PARAMETERS: const char *data is the address of the message to be displayed
 *    
 *
 * DESCRIPTION:This function writes a four letter sequence to the display
 *             Characters must be of ASCII 7-bit type
 *
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void cwriteDisplay(const char *data) 
{
    char i;
    clearDisplay();
    
    for (i = 0; i < MAX_DISPLAY_CHARS && data[i] != 0; i++) 
    {
        display[i] = data[i];
    }
    UpdateDisplay();
}

/******************************************************************************
 * NAME: ScrollString
 *    
 *
 * SYNOPSIS: void ScrollString(const char *message, char wait)
 *    
 *
 * PARAMETERS: const char *message points to start of message
 *             char wait is the delay multiplier
 *
 * DESCRIPTION: Scrolls a message across the display
 *    
 *
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void ScrollString(const char *message, char wait) 
{
    char i, j, index = 0;
    for (i = 0; i < MAX_DISPLAY_CHARS; i++) // wipe current display
    { 
        display[i] = ' ';
    }
        UpdateDisplay();
//    SendDisplayByte(CLEAR_DISPLAY);
    WaitFor(wait);
    while (message[index]) 
    {
        for (i = 0; i < 3; i++) 
        {
            display[i] = display[i + 1];
        }
        display[3] = message[index++];
        UpdateDisplay();
        WaitFor(wait);
    }
    for (j = 0; j < MAX_DISPLAY_CHARS; j++) 
    {
        for (i = 0; i < MAX_DISPLAY_CHARS-1; i++) 
        {
            display[i] = display[i + 1];
        }
        display[3] = ' ';
        UpdateDisplay();
        WaitFor(wait);
    }
}

/******************************************************************************
 * NAME: WriteDisplayNumber
 *    
 *
 * SYNOPSIS: void WriteDisplayNumber(unsigned int number)
 *    
 *
 * PARAMETERS: unsigned int number is 4 numbers to display
 *    
 *
 * DESCRIPTION: converts the numbers to ascii and sends them to the display
 *    
 *
 * OUTPUTS: void
 *    
 *
 * REVISION HISTORY: Provideo
 *    
 *****************************************************************************/
void WriteDisplayNumber(unsigned int number) 
{
   csprintf(display, "%4.4d", number);
   UpdateDisplay(); 
}


