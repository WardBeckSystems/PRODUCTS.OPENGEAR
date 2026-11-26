#include "common.h"

/*******************************************************************************
** Description: 	Active Serial Loader input / output pin definitions 	
** 		  NOTE: 	Copy these pin definitions to card specific .h file					              **
*******************************************************************************/
/*
#define DCLKPIN	  	 (1<<PORTA3)
#define DCLKPORT     PORTA
#define DCLKDDR	  	 DDRA
#define NCONFIGPIN	 (1<<PORTA4)
#define NCONFIGPORT  PORTA
#define NCONFIGDDR	 DDRA
#define CONFDONEPIN  (1<<PORTA7)
#define CONFDONEPORT PORTA
#define CONFDONEDDR  DDRA
#define NSTATUSPIN	 (1<<PORTA6)
#define NSTATUSPORT  PORTA
#define NSTATUSDDR	 DDRA
#define NCSPIN		 (1<<PORTA0)
#define NCSPORT	  	 PORTA
#define NCSDDR		 DDRA
#define NCEPIN		 (1<<PORTA1)
#define NCEPORT	  	 PORTA
#define NCEDDR		 DDRA
#define ASDIPIN	  	 (1<<PORTA2)
#define ASDIPORT     PORTA
#define ASDIDDR	  	 DDRA
#define DATAOUTPIN	 (1<<PORTA5)
#define DATAOUTPORT  PORTA
#define DATAOUTDDR	 DDRA
#define MSEL0PIN	 (1<<PORTE7)
#define MSEL0PORT    PORTE
#define MSEL0DDR	 DDRE
*/


/*///////////////////////*/
/* AS Instruction Set    */
/*///////////////////////*/
#define AS_WRITE_ENABLE				0x06
#define AS_WRITE_DISABLE			0x04
#define AS_READ_STATUS	    		0x05
#define AS_WRITE_STATUS	    		0x01
#define AS_READ_BYTES   			0x03
#define AS_FAST_READ_BYTES  		0x0B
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
void asProg( char alteraConfigData[], int pageCount, int bytesPerPage ); //This One
void asProgramDone(void);
void asProgramByteMsb( int one_byte );
void asProgramByteLsb( int one_byte );
void asReadByteMsb( int *one_byte );
void asReadByteLsb( int *one_byte );
void asLsbToMsb( int *in_byte, int *out_byte);
void sendConfigData(long int file_size );
void asPageProgramStart(void);
unsigned char asVerify(char alteraConfigData[], int pageNumber, int pageSize ); //This One too

unsigned char asIsEraseComplete(void);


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

