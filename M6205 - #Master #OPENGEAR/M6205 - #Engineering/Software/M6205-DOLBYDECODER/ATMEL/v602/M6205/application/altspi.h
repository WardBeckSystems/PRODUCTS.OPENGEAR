/*******************************************************************************
 * FILENAME:
 *    altspi.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Altera Serial Peripheral Interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _ALTSPI_H
#define _ALTSPI_H

#include <ioCAN128v.h>
#include <macros.h>

#include "bits.h"
#include "common/types.h"

// definition of registers
#define ALTERA_REG_LED_1    0x0F          // controls the main LEDs
#define ALTERA_REG_LED_2    0x0E          // secondary LED register
#define ALTERA_REG_EXT_CS   0x11          // controls CS to Gennum devices


#define ALTERA_REG_VIDEO_XLNX_HDEMBD	  0x04
#define ALTERA_REG_CONTROL_STATUS		  0x09
#define ALTERA_REG_VIDEO_1		  		  0x10
#define ALTERA_REG_FPGA_MODE		  	  0x0D
#define ALTERA_REG_SER_RESET		 	  0x14
#define ALTERA_REG_DES_RESET		 	  0x16
#define ALTERA_REG_DIALNORM		  		  0x21
#define ALTERA_REG_AUDIO_GROUPS	  		  0x22
#define ALTERA_REG_DOLBY_RESET	  		  0x24
#define ALTERA_REG_CH01_SEL 			  0x50
#define ALTERA_REG_CH02_SEL 			  0x51
#define ALTERA_REG_CH03_SEL 			  0x52
#define ALTERA_REG_CH04_SEL 			  0x53
#define ALTERA_REG_CH05_SEL 			  0x54
#define ALTERA_REG_CH06_SEL 			  0x55
#define ALTERA_REG_CH07_SEL 			  0x56
#define ALTERA_REG_CH08_SEL 			  0x57
#define ALTERA_REG_CH09_SEL 			  0x58
#define ALTERA_REG_CH10_SEL 			  0x59
#define ALTERA_REG_CH11_SEL 			  0x5A
#define ALTERA_REG_CH12_SEL 			  0x5B
#define ALTERA_REG_CH13_SEL 			  0x5C
#define ALTERA_REG_CH14_SEL 			  0x5D
#define ALTERA_REG_CH15_SEL 			  0x5E
#define ALTERA_REG_CH16_SEL 			  0x5F
#define ALTERA_REG_CH1_SEL_IN 			  0x60
#define ALTERA_REG_CH2_SEL_IN 			  0x61
#define ALTERA_REG_CH3_SEL_IN 			  0x62
#define ALTERA_REG_CH4_SEL_IN 			  0x63
#define ALTERA_REG_CH5_SEL_IN 			  0x64
#define ALTERA_REG_CH6_SEL_IN 			  0x65
#define ALTERA_REG_CH7_SEL_IN 			  0x66
#define ALTERA_REG_CH8_SEL_IN 			  0x67

// definition of values
#define ALTERA_CS_GS2970    0x01          // selects the GS2970
#define ALTERA_CS_GS2962    0x02          // selects the GS2962
#define ALTERA_CS_NONE      0x00          // deselect all devices

#define ALTERA_READ_FLAG    0x80          // set MSB of address for read

// IO pins
#define ALTERA_CS_HIGH     (PORTE |= BIT7)   // CS on PE7, active high
#define ALTERA_CS_LOW      (PORTE &= ~BIT7)

#define ALTERA_SCLK_HIGH   (PORTE |= BIT5)   // SCLK on PE5
#define ALTERA_SCLK_LOW    (PORTE &= ~BIT5)

#define ALTERA_MOSI_HIGH   (PORTE |= BIT6)   // serial data out on PE6
#define ALTERA_MOSI_LOW    (PORTE &= ~BIT6)

#define ALTERA_MISO_READ   (PIND & BIT0)     // serial data in on PD0

// function prototypes

/** initialize the io pins to talk to the altera */
void  alteraInitSpi(void);

/** read an 8-bit value from the specified address */
uint8 alteraRead(uint8 address);

/** write an 8-bit value to the specified address */
void alteraWrite(uint8 address, uint8 value);

#endif
