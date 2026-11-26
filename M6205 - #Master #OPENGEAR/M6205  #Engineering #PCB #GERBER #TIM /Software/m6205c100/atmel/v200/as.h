#include "common.h"

/*******************************************************************************
** Description: 	Active Serial Loader input / output pin definitions 	
** 		  NOTE: 	Copy these pin definitions to card specific .h file					              **
*******************************************************************************/
/*
// DCLK: data clock
#define DCLKPIN	  	 (1<<PORTA3)
#define DCLKPORT     PORTA
#define DCLKDDR	  	 DDRA
// NCONFIG: used to hold altera in reset.  If ALTERARESET is defined, this pin is not neccessary
//#define NCONFIGPIN	 (1<<PORTA4)
//#define NCONFIGPORT  PORTA
//#define NCONFIGDDR	 DDRA
// CONFDONE: confirmation of successful fpga configuration
#define CONFDONEPIN  (1<<PORTA7)
#define CONFDONEPORT PORTA
#define CONFDONEDDR  DDRA
// NSTATUS: fpga configuration-error flag pin
//#define NSTATUSPIN	 (1<<PORTA6)
//#define NSTATUSPORT  PORTA
//#define NSTATUSDDR	 DDRA
// NCS: active serial flash select pin
#define NCSPIN		 (1<<PORTA0)
#define NCSPORT	  	 PORTA
#define NCSDDR		 DDRA
// 
#define NCEPIN		 (1<<PORTA1)
#define NCEPORT	  	 PORTA
#define NCEDDR		 DDRA
// ASDI:data output from micro-controller
#define ASDIPIN	  	 (1<<PORTA2)
#define ASDIPORT     PORTA
#define ASDIDDR	  	 DDRA
// DATAOUT:data input to micro-controller
#define DATAOUTPIN	 (1<<PORTA5)
#define DATAOUTPORT  PORTA
#define DATAOUTDDR	 DDRA

//#define MSEL0PIN	 (1<<PORTE7)
//#define MSEL0PORT    PORTE
//#define MSEL0DDR	 DDRE
//#define ALTERARESETPIN 	 (1<<PORT)
//#define ALTERARESETPORT  PORT
//#define ALTERARESETDDR 	 DDR
*/

/*******************************************************************************
** Description: 	Active Serial Flash Memory Loader. Flash Memory type definition
** 					Software will default to M25PXX if no memory device is uncommented 	
** 		  NOTE: 	Copy this section to card specific .h file					              **
*******************************************************************************/
// #define AT25F512A



/*******************************************/
/* Sesrial Flash Memory Instruction Set    */
/*******************************************/
	   #define AS_WRITE_ENABLE				0x06
	   #define AS_WRITE_DISABLE				0x04
	   #define AS_READ_STATUS	    		0x05
	   #define AS_WRITE_STATUS	    		0x01
	   #define AS_READ_BYTES   				0x03
	   #define AS_FAST_READ_BYTES  			0x0B
	   #define AS_PAGE_PROGRAM				0x02
	   #define AS_ERASE_SECTOR				0xD8
	   #define AS_ERASE_BULK				0xC7
	   #define AS_READ_SILICON_ID			0xAB
	   #define AS_CHECK_SILICON_ID			0x9F


/*///////////////////////*/
/* Function Prototypes   */
/*///////////////////////*/
void asProgram( const char alteraConfigData[]);
void asMain(void);
void asInit(void);
//long int asGetArrayLength( const char inputArray[]);
void asProgramStart(void);
void asBulkErase( void );
void asProg( char alteraConfigData[], unsigned int pageCount, unsigned int bytesPerPage );
void asProgramDone(void);
void asProgramByteMsb( int one_byte );
void asProgramByteLsb( int one_byte );
void asReadByteMsb( int *one_byte );
void asReadByteLsb( int *one_byte );
void asLsbToMsb( int *in_byte, int *out_byte);
void sendConfigData(long int file_size );
void asPageProgramStart(void);
unsigned char asVerify(char alteraConfigData[], unsigned int pageNumber, unsigned int pageSize );


/*///////////////////////*/
/* Silicon ID for EPCS   */
/*///////////////////////*/
/*
#define EPCS1_ID	0x10
#define EPCS4_ID	0x12
#define EPCS16_ID	0x14
#define EPCS64_ID	0x16
#define EPCS128_ID	0x18
*/

/*///////////////////////*/
/* EPCS device			 */
/*///////////////////////*/
/*
#define EPCS1		1	
#define EPCS4		4	
#define EPCS16		16	
#define EPCS64		64
#define EPCS128		128
*/

