#ifndef __COMMON_H
#define __COMMON_H

#include <ioCAN128v.h>
#include <macros.h>
#include <string.h>
#include "M6205.h"
#include "gennum.h"
#include "sharc.h"
#include "altera.h"
#include "DolbyMetadataReader.h"
#include "cs84xx.h"
#include "Dashboard1.h"
#include "SDI.h"
#include "AES.h"
#include "CAT552.h"

#define YES					1
#define NO					0

#define NO_LOCK				0
#define LOCK				1

#define ON					1
#define OFF					0

#define FIXED				1
#define VARIABLE			0

#define NOT_AVAILABLE		255

#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define NO0					0x30
#define NO1					0x31
#define NO2					0x32
#define NO3					0x33
#define NO4					0x34
#define NO5					0x35
#define NO6					0x36
#define NO7					0x37
#define NO8					0x38
#define NO9					0x39

#define chA	  	  		 			0x41
#define chB	  	  		 			0x42
#define chC	  	  		 			0x43
#define chD	  	  		 			0x44
#define chE  	  		 			0x45
#define chF	  	  		 			0x46
#define chG	  	  		 			0x47
#define chH	  	  		 			0x48
#define chI	  	  		 			0x49
#define chJ	  	  		 			0x4A
#define chK	  	  		 			0x4B
#define chL	  	  		 			0x4C
#define chM	  	  		 			0x4D
#define chN	  	  		 			0x4E
#define chO	  	  		 			0x4F
#define chP  	  		 			0x50
#define chQ	  	  		 			0x51
#define chR	  	  		 			0x52
#define chS	  	  		 			0x53
#define chT	  	  		 			0x54
#define chU	  	  		 			0x55
#define chV	  	  		 			0x56
#define chW	  	  		 			0x57
#define chX	  	  		 			0x58
#define chY	  	  		 			0x59
#define chZ	  	  		 			0x5A

#define cha	  	  		 			0x61
#define chb	  	  		 			0x62
#define chc	  	  		 			0x63
#define chd	  	  		 			0x64
#define che	  	  		 			0x65
#define chf	  	  		 			0x66
#define chg	  	  		 			0x67
#define chh	  	  		 			0x68
#define chi	  	  		 			0x69
#define chj	  	  		 			0x6A
#define chk	  	  		 			0x6B
#define chl	  	  		 			0x6C
#define chm	  	  		 			0x6D
#define chn	  	  		 			0x6E
#define cho	  	  		 			0x6F
#define chp	  	  		 			0x70
#define chq	  	  		 			0x71
#define chr	  	  		 			0x72
#define chs	  	  		 			0x73
#define cht	  	  		 			0x74
#define chu	  	  		 			0x75
#define chv	  	  		 			0x76
#define chw	  	  		 			0x77
#define chx	  	  		 			0x78
#define chy	  	  		 			0x79
#define chz	  	  		 			0x7A

#define SPACE						0x20
#define COLON						0x3A
#define PLUS						0x2B
#define DOT							0x2E
#define F_SLASH						0x2F
#define DASH						0x2D
#define NULL						0x00
#define OPEN_BRACKET				0x28
#define CLOSED_BRACKET				0x29
#define POUND						0x23
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06
#define PERCENT						0x25
#define QUESTION					0x3F
#define COMMA						0x2C
#define RIGHT_ARROW					0x3E
#define LEFT_ARROW					0x3C
#define ASTERISK					0x2A
#define UNDERSCORE					0x5F

#define INTERRUPT
#define TRANSMIT_MOB

#define BOARD_ISSUE_ADDRESS			2

#define DEBUG
#define CAN_ENABLED
//#define METADATA_DETECTION
//#define RAW_DATA
#define SDI_RESET_ENABLED
//#define GPI_ENABLED
//#define EXTERNAL_AES_INPUTS
#define ALTERA_CHECK

extern void wait(int time);
extern void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer);
extern unsigned char INVERT_DATA(unsigned char data);
extern unsigned int INVERT_INT_DATA(unsigned int data);

extern unsigned char group_sel2, group_sel2;
extern unsigned char pDolby_card_installed;
extern unsigned char gpi1_active, gpi2_active;
extern unsigned char raw_data_tx;

extern unsigned char slot_address;

#define CAT552_MAP_ERROR_ENABLED

#define CAT552_RESET_PORT	PORTC
#define	cat552_reset_pin	BIT1

#define CAT1					BIT0
#define CAT2					BIT1
#define NO_CAT					0

#define ERROR					0
#define OK						1

#define DOLBY_DECODER_ERROR_PIN	 		 PINC & BIT2
#define DOLBY_ERROR_COUNTER				 2000
#define DOLBY_AUDIO_CAT_ERROR_FLAG 		 ALTERA18 & BIT6
#define DOLBY_CAT_AUDIO_ERROR_COUNTER	 10000
#define DOLBY_AUDIO_SILENCE_ERROR_FLAG 	 ALTERA18 & BIT5

#endif
