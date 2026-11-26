/********************************************************************************/
/*      Module:		as.c														*/
/*																				*/
/* Description:		EEPROM Data Loader Used for Active Serial Configuring of the*/
/* 					Altera Cyclone I / II. Made for interface using the
/*					AT90CAN128 micro controller		   		  		            */
/*Package Used:		AT90CAN128Driver   											*/
/*		  																		*/
/* 						   		   	   											*/
/*    Revision:		October 14, 2009   		Peter Lo							*/		  
/********************************************************************************/

////////////////////////
////** INCLUDES ** ////
///////////////////////
#include <macros.h>
#include <stdio.h> //Ali-Add

#include "common/as.h"
//#include "alteraConfigData.h"

// AT90CAN128Driver package
#include "common/AT90CAN128Driver.h"
#include "common/common.h"

// Card specific includes for AS I/O pin definitions
//#include "D6202B.h"

/*******************************************************************************
/* Name:          asMain()
/* Parameters:    None 
/*
/* Return Value:  None
/*
/* Description:   Step by Step Simulation of data retrieval from the 
/* 				  CAN bus buffer.  Use as reference when setting up the
/* 				  Serial Flash memory programmer.  Created specifically for
/*				  d6202a (altera config data corresponds to this card).
/******************************************************************************/
void asMain()
{
 	 //int page = 0, bal_byte=0, byte_per_page=256, i=0, j=0;
	 //unsigned char status=1;
	 //long int file_size;
	 //char dataArrayCopy[256] = {0x00};
	 //char *data;
	 
	 asInit();
	 asProgramStart();
//	 asBulkErase();
//	 asPageProgramStart();
	 
/*	 // following is an example of program flow
	 file_size = asGetArrayLength(alteraConfigData);
	 page = file_size/256;
	
	 bal_byte = file_size%256;
	
	 if(bal_byte) //if there is balance after divide, program the balance in the next page
	 {
		page++;
	 }
	 
	 for(i=0; i<page; i++ )
   	 {
	  	if((i == (page - 1)) && (bal_byte != 0))	//if the last page has has been truncated less than 256
     	{
		 	 byte_per_page = bal_byte;
  	    }	
	 	
		for (j=0; j<byte_per_page; j++)
		{ 
		  dataArrayCopy[j] = alteraConfigData[(i*256)+j];
		}
		
		data = &dataArrayCopy[0];
		
		if (byte_per_page < 256)
		{
		   NOP();
		}
		else
		{
		}
		   
		asProg(dataArrayCopy, i, byte_per_page);
		if ((status=asVerify(dataArrayCopy, i, byte_per_page))==0)
		{
		   NOP();
		}
	 }
	 
	 asProgramDone();
*/
}

/*******************************************************************************
/* Name:          asPageProgramStart()
/* Parameters:    None 
/*
/* Return Value:  None
/*
/* Description:   Function sends command to Flash Memory to let it know that
/* 				  programming of flash memory is about to commence programming
/*				  a page
/******************************************************************************/
/*Ali-Rem Start void asPageProgramStart()
{
	//=========== Page Program command Start=========//
	atmelWrite( &NCSPORT, NCSPIN, 0 );
	asProgramByteMsb( AS_WRITE_ENABLE );
	atmelWrite( &NCSPORT, NCSPIN, 1 );

} */ //Ali-Rem End
/*******************************************************************************
/* Name:          asGetASArrayLength
/* Parameters:    inputArray[]
/*				  - array which size will be counted for
/*				  EOFCOUNTER
/*				  - constant to be defined in header file representing the number
				  	of consequtive 0xFF's, which represents end of array.  
/*
/* Return Value:  long int, array size in # of bytes
/*
/* Description:   When array contains EOFCOUNTER 0xFF's in a row, end of array is
   				  reached and array size is returned.  This function used in 
				  Altera BootLoader to count end of .rbf and .rpd file extensions
/******************************************************************************												

long int asGetArrayLength( const char inputArray[] )
{
	long int arraySize =0;
	int endOfFile = 0;

	while (endOfFile != EOFCOUNTER){
		 
		 WDR();
		 if (inputArray[arraySize]== 0xff){
		 	endOfFile++;
		 }
		 else{
		 	endOfFile = 0;
		 }
		 
		 arraySize++;
	}
	return arraySize;
}

/********************************************************************************/
/*	Name:			asInit 														*/
/*																				*/
/*	Parameters:		None														*/
/*																				*/
/*																				*/
/*	Return Value:	None														*/
/*																				*/
/*	Descriptions:	Initializes Active Serial configuration programming pins	*/
/********************************************************************************/
void asInit()
{

	 atmelIOPortInit(&DCLKPORT, DCLKPIN, &DCLKDDR, IOPORTOUT, PULLDOWN);
	 atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTOUT, PULLDOWN);
	 atmelIOPortInit(&CONFDONEPORT, CONFDONEPIN, &CONFDONEDDR, IOPORTIN, PULLUP);
//Ali-Rem	 atmelIOPortInit(&NSTATUSPORT, NSTATUSPIN,&NSTATUSDDR, IOPORTIN, PULLUP);
	 atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, IOPORTOUT, PULLDOWN);
	 atmelIOPortInit(&NCEPORT, NCEPIN, &NCEDDR, IOPORTOUT, PULLDOWN);
	 atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, IOPORTOUT, PULLDOWN);
	 atmelIOPortInit(&DATAOUTPORT, DATAOUTPIN, &DATAOUTDDR, IOPORTIN, PULLDOWN);
	 #ifdef MSEL0PIN
	 		atmelIOPortInit(&MSEL0PORT, MSEL0PIN, &MSEL0DDR, IOPORTOUT, PULLDOWN);
	 #endif
	 
}

/*******************************************************************************
/* Name:          asProgramStart()
/* Parameters:    None  
/*
/* Return Value:  None
/*
/* Description:   Readys the Serial Flash Memory device to accept operational
/* 				  instructions.  Also disables the FPGA from accessing serial
/*				  flash memory.
/******************************************************************************/
void asProgramStart(void)
{
	// Drive NCONFIG to reset FPGA before programming Serial Flash Memory
//Ali-Rem	atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 );
	atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 ); //Ali-Add

	// Drive NCE to disable FPGA from accessing Serial Flash Memory
	atmelWrite( &NCEPORT, NCEPIN, 1 );
	
	// Drive NCS to high when not acessing Serial Flash Memory
	atmelWrite( &NCSPORT, NCSPIN, 1 );
}


/*******************************************************************************
/* Name:          asProgramDone(void)
/* Parameters:    None  
/*
/* Return Value:  None
/*
/* Description:   Releases control of Serial flash memory device and enables
/* 				  FPGA.
/******************************************************************************/
void asProgramDone(void)
{
	// Drive NCS to high when not acessing EPCS
	//atmelWrite( &NCSPORT, NCSPIN, 1 );
	atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, IOPORTIN, PULLUP);
	
	// Change unused pins after Active Serial is complete, to input pins
	atmelIOPortInit(&DCLKPORT, DCLKPIN, &DCLKDDR, IOPORTIN, PULLUP);
	atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, IOPORTIN, PULLUP);
	
	// Drive NCE to enable FPGA
	atmelWrite( &NCEPORT, NCEPIN, 0 );
	
	// Drive NCONFIG from low to high to reset FPGA (Here N-config has a pull
	// up resistor connected to it, therefore make this an input also with pull
	// up to drive NCONFIG HIGH so pins do not fight each other.
	
	atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTIN, PULLUP);
	//atmelWrite( &NCONFIGPORT, NCONFIGPIN, 1 ); TRY PLO

	
}

/********************************************************************************/
/*	Name:			asProg														*/
/*																				*/
/*	Parameters:		char alteraConfigData[]				 						*/
/*					- altera configuration data									*/
/*					int pageCount					 							*/
/*					- Page number of data.  									*/
/*					int bytesPerPage 											*/
/*					- bytes of data on a page.  Bytes per page ranges from		*/
/*					  0 - 256.													*/
/*	Return Value:	None														*/
/*																				*/
/*	Descriptions:	program the data to serial flash memory	device				*/
/*																				*/
/********************************************************************************/
/*void asProg( char alteraConfigData[], int pageCount, int bytesPerPage )
{
	int			page = 0;
	int         one_byte = 0;
	long int    EPCS_Address =0;
	int         StatusReg =0;
	int			i,j;		
	int			status = 0;
	int         bal_byte = 0;
	int         byte_per_page = 256;
	int			bit=0;
	long int 	arrayCounter = 0;
	
 //     cprintf("FPGA page upgrade in\n"); //Ali-Add

//Ali-Rem	 	atmelWrite( &NCSPORT, NCSPIN, 1 ); // debug purpose.  remove plo
		atmelWrite( &NCSPORT, NCSPIN, 0 );
		asProgramByteMsb( AS_WRITE_ENABLE );
		atmelWrite( &NCSPORT, NCSPIN, 1 );
		atmelWrite( &NCSPORT, NCSPIN, 0 );
	
		// SEND PAGE PROGRAM COMMAND AND PAGE ADDRESS TO EEPROM	
		asProgramByteMsb( AS_PAGE_PROGRAM );		
		EPCS_Address = ((long int)pageCount)*256;
		asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
		asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
		asProgramByteMsb( EPCS_Address & 0xFF);

		// Progaram a byte
		for(j=0; j<bytesPerPage; j++)
		{
	     	 
			 	WDR();
			 	// PROGRAM BIT 7
				bit = alteraConfigData[j];
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				//PROGRAM BIT 6
				bit = alteraConfigData[j] << 1;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 5
				bit = alteraConfigData[j] << 2;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 4
				bit = alteraConfigData[j] << 3;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 3
				bit = alteraConfigData[j] << 4;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 2
				bit = alteraConfigData[j] << 5;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 1
				bit = alteraConfigData[j] << 6;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 0
				bit = alteraConfigData[j] << 7;
				bit = bit & 0x80;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				if (bit == 0x80)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;	
			//arrayCounter++; 
		// END OF BYTE PROGRAM LOOP
		}
		
		// READ STATUS REGISTER AND POLL 'WRITE IN PROGRESS' BIT
		atmelWrite( &NCSPORT, NCSPIN, 1 );
/*		atmelWrite( &NCSPORT, NCSPIN, 0 );
		asProgramByteMsb( AS_READ_STATUS );		
		asReadByteMsb(&StatusReg);
      cprintf("FPGA page upgrade at While\n"); //Ali-Add

		while((StatusReg & 0x01))
		{
			WDR();
			asReadByteMsb(&StatusReg);
		}
		atmelWrite( &NCSPORT, NCSPIN, 1 );
      cprintf("FPGA page upgrade out\n"); //Ali-Add*/

//}*/

void asProg( char alteraConfigData[], int pageCount, int bytesPerPage )
{
	int			page = 0;
	int         one_byte = 0;
	long int    EPCS_Address =0;
	int         StatusReg =0;
	int			i,j;		
	int			status = 0;
	int         bal_byte = 0;
	int         byte_per_page = 256;
	int			bit=0;
	long int 	arrayCounter = 0;
	
 //     cprintf("FPGA page upgrade in\n"); //Ali-Add

//Ali-Rem	 	atmelWrite( &NCSPORT, NCSPIN, 1 ); // debug purpose.  remove plo
		atmelWrite( &NCSPORT, NCSPIN, 0 );
		asProgramByteMsb( AS_WRITE_ENABLE );
		atmelWrite( &NCSPORT, NCSPIN, 1 );
		atmelWrite( &NCSPORT, NCSPIN, 0 );
	
		// SEND PAGE PROGRAM COMMAND AND PAGE ADDRESS TO EEPROM	
		asProgramByteMsb( AS_PAGE_PROGRAM );		
		EPCS_Address = ((long int)pageCount)*256;
		asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
		asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
		asProgramByteMsb( EPCS_Address & 0xFF);

		// Progaram a byte
		for(j=0; j<bytesPerPage; j++)
		{
	     	 
			 	WDR();
			 	// PROGRAM BIT 0
				bit = alteraConfigData[j];
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				//PROGRAM BIT 1
				bit = alteraConfigData[j] >> 1;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 2
				bit = alteraConfigData[j] >> 2;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 3
				bit = alteraConfigData[j] >> 3;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 4
				bit = alteraConfigData[j] >> 4;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 5
				bit = alteraConfigData[j] >> 5;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 6
				bit = alteraConfigData[j] >> 6;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;
				
				// PROGRAM BIT 7
				bit = alteraConfigData[j] >> 7;
				bit = bit & 0x1;
		
					// Dump to ASDI and insert a positive edge pulse at the same time 
				DCLKPORT &= ~DCLKPIN;
				if (bit == 1)
				{
	   			   ASDIPORT |= ASDIPIN;
				}
				else
				{
	 				ASDIPORT &= ~ASDIPIN;
				}
				DCLKPORT |= DCLKPIN;	
			//arrayCounter++; 
		// END OF BYTE PROGRAM LOOP
		}
		
		// READ STATUS REGISTER AND POLL 'WRITE IN PROGRESS' BIT
		atmelWrite( &NCSPORT, NCSPIN, 1 );
/*		atmelWrite( &NCSPORT, NCSPIN, 0 );
		asProgramByteMsb( AS_READ_STATUS );		
		asReadByteMsb(&StatusReg);
      cprintf("FPGA page upgrade at While\n"); //Ali-Add

		while((StatusReg & 0x01))
		{
			WDR();
			asReadByteMsb(&StatusReg);
		}
		atmelWrite( &NCSPORT, NCSPIN, 1 );
      cprintf("FPGA page upgrade out\n"); //Ali-Add*/

}
//Ali-Add Start
unsigned char asIsEraseComplete(void)
{
   int StatusReg = 0;
   
   atmelWrite( &NCSPORT, NCSPIN, 0 );
   asProgramByteMsb( AS_READ_STATUS );
   asReadByteMsb(&StatusReg);
   atmelWrite( &NCSPORT, NCSPIN, 1 ); 
   
   if (StatusReg & 0x01)
      return 0;
   else
      return 1;	
}
//Ali-Add End

/********************************************************************************/
/*	Name:			asBulkErase													*/
/*																				*/
/*	Parameters:		None														*/
/*																				*/
/*	Return Value:	None														*/
/*																				*/
/*	Descriptions:	Erase entire flash memory									*/
/*																				*/
/********************************************************************************/
void asBulkErase(void)
{
	int status =0;
	int StatusReg =0;

	//=========== Bulk erase command Start ===========//
	atmelWrite(&NCSPORT, NCSPIN, 0);	
	asProgramByteMsb( AS_WRITE_ENABLE );
	atmelWrite( &NCSPORT, NCSPIN, 1 );
	atmelWrite( &NCSPORT, NCSPIN, 0 );
	asProgramByteMsb( AS_ERASE_BULK );
	atmelWrite( &NCSPORT, NCSPIN, 1 );
/*Ali-Rem Start	atmelWrite( &NCSPORT, NCSPIN, 0 );
	
	asProgramByteMsb( AS_READ_STATUS );

	//Erase in proress	
	asReadByteMsb(&StatusReg);
	while((StatusReg & 0x01))
	{
		WDR();
		asReadByteMsb(&StatusReg);
	}
	//Erase End

	atmelWrite( &NCSPORT, NCSPIN, 1 ); */ //Ali-Rem End


	//=========== Bulk erase command End ============//

}

/********************************************************************************/
/*	Name:			asVerify													*/
/*																				*/
/*	Parameters:		char alteraConfigData[]
/*					- altera config data buffer
/*					int pageNumber					 							*/
/*					- page number of altera configuration data to verify		*/
/*					int pageSize
/*					- number of bytes in page.  Ranges from 0 - 256 			*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	verifies that data within alteraConfigData[] array matches
/*				    the data in specified page of serial flash memory       	*/
/*																				*/
/********************************************************************************/
unsigned char asVerify(char alteraConfigData[], int pageNumber, int pageSize )
{
	//=========== Readback Program command Start=========//
	int		status=1;
	int     i;
	char     stored_byte[256] ={0};
	int     one_byte = 0;
	long int EPCS_Address = 0;
	
	atmelWrite( &NCSPORT, NCSPIN, 0 ); //added by plo

	// WRITE COMMAND TO SERIAL FLASH MEMORY TO START READING AT SPECIFIED LOCATION
	EPCS_Address = ((long int)pageNumber)*256;
	asProgramByteMsb( AS_READ_BYTES );
	asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
	asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
	asProgramByteMsb( EPCS_Address & 0xFF);

		// START READING DATA IN PAGE, ONE BYTE AT A TIME, AND COMPARE IT TO alteraConfigData[] Array
		// make status=0 when there is a discrepancy else status=1.
		for(i=0; i<pageSize; i++)
		{
			// read one byte from the EPCS
			   asReadByteLsb(&one_byte);
			   stored_byte[i]=one_byte;

			if(one_byte != alteraConfigData[i])
			{
				status = 0;
				break;
			}
			WDR();
		}
		
		atmelWrite( &NCSPORT, NCSPIN, 1 );
		
		//=========== Readback Program command End==========//
		return status;
}

/********************************************************************************/
/*	Name:			asProgramByteLsb											*/
/*																				*/
/*	Parameters:		int one_byte					 							*/
/*					- The byte to send to ASDI pin.								*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	Dump to ASDI pin bit by bit, from least significant			*/
/*					bit to most significant bit. A positive edge clock pulse	*/
/*					is also asserted.											*/
/*																				*/
/********************************************************************************/
void asProgramByteLsb( int one_byte )
{
	int	bit = 0;
	int i = 0;
	int status = 0;
	
	// write from LSB to MSB 
	for ( i = 0; i < 8; i++ )
	{
		bit = one_byte >> i;
		bit = bit & 0x1;
		
		// Dump to DATA0 and insert a positive edge pulse at the same time 
		atmelWrite( &DCLKPORT, DCLKPIN, 0 );
		atmelWrite( &ASDIPORT, ASDIPIN, bit );
		atmelWrite( &DCLKPORT, DCLKPIN, 1 );
	}
}

/********************************************************************************/
/*	Name:			asProgramByteMsb											*/
/*																				*/
/*	Parameters:		int one_byte					 							*/
/*					- The byte to send to ASDI pin.											*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	Convert MSB to LSB and Dump to ASDI pin bit by bit,			*/
/*					from most significant bit to least significant bit.			*/
/*					A positive edge clock pulse	is also asserted.				*/
/*																				*/
/********************************************************************************/
void asProgramByteMsb( int one_byte )
{
	int status = 0;
	int data_byte = 0;

	//Convert MSB to LSB before programming
	asLsbToMsb(&one_byte, &data_byte);
	
	//After conversion, MSB will goes out first
	asProgramByteLsb(data_byte); 
}

/********************************************************************************/
/*	Name:			asReadByteLsb												*/
/*																				*/
/*	Parameters:		int *one_byte					 							*/
/*					- The byte to read.											*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	read DATA0 pin bit by bit, from least significant    		*/
/*					bit to most significant bit. A positive edge clock pulse	*/
/*					is also asserted. (read during positive edge)				*/
/*																				*/
/********************************************************************************/
void asReadByteLsb( int *one_byte )
{
	int	bit = 0;
	int mask = 0x01;
	int i;
	int status = 0;

	*one_byte = 0;
	
	// read from from LSB to MSB 
	for ( i = 0; i < 8; i++ )
	{
		// Dump to DATA0 and insert a positive edge pulse at the same time 
		atmelWrite( &DCLKPORT, DCLKPIN, 0 );
		atmelWrite( &DCLKPORT, DCLKPIN, 1 );
		bit = atmelReadPin( &DATAOUTPORT, DATAOUTPIN);

		if (bit!=0) //if bit is true
			*one_byte |= (mask << i);	
	}
}

/********************************************************************************/
/*	Name:			asReadByteMsb												*/
/*																				*/
/*	Parameters:		int one_byte					 							*/
/*					- The byte to read.											*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	read from DATA0 pin bit by bit, from most significant		*/
/*					bit to least significant bit. A positive edge clock pulse	*/
/*					is also asserted. (read during positive edge)				*/
/*																				*/
/********************************************************************************/
void asReadByteMsb( int *one_byte )
{
	int status = 0;
	int data_byte = 0;

	asReadByteLsb(&data_byte);

	//After conversion, MSB will come in first
	asLsbToMsb(&data_byte, one_byte);
}

/********************************************************************************/
/*	Name:			asLsbToMsb													*/
/*																				*/
/*	Parameters:		int *in_byte					 							*/
/*					- The byte to convert.										*/
/*					int *out_byte												*/
/*					- The converted byte										*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	Convert LSB to MSB											*/
/*																				*/
/********************************************************************************/
void asLsbToMsb( int *in_byte, int *out_byte)
{
	int		mask;
	int		i;
	int     temp;

	*out_byte = 0x00;
	

	for ( i = 0; i < 8; i++ )
	{	
		temp = *in_byte >> i;
		mask = 0x80 >> i;
		
		if(temp & 0x01)	//if lsb is set inbyte, set msb for outbyte
		{
			*out_byte |= mask;
		}

	}
}


/********************************************************************************/
/*	Name:			as_silicon_id												*/
/*																				*/
/*	Parameters:		int file_size					 							*/
/*					- file size to check for the correct programming file.		*/
/*																				*/
/*	Return Value:	None.														*/
/*																				*/
/*	Descriptions:	check silicon id to determine:								*/
/*					EPCS devices.												*/
/*					RPD file size.												*/
/*																				*/
/********************************************************************************/
/*
int as_silicon_id(int file_size, int epcsDensity)
{
	//=========== Read silicon id command Start=========//
	int	status;
	int silicon_ID = 0;
				
		status = bb_write( NCS, 0 );
		if ( status != CB_OK )
			return status;
		
		if (epcsDensity != 128)		//for EPCS1, EPCS4, EPCS16, EPCS64
		{
			status = asProgramByteMsb( AS_READ_SILICON_ID );
			if ( status != CB_OK )
				return status;		
		
			status = asProgramByteMsb(0x00);		//3 Dummy bytes
			status = asProgramByteMsb(0x00);
			status = asProgramByteMsb(0x00);
		}
		else						// for EPCS128
		{
			status = asProgramByteMsb( AS_CHECK_SILICON_ID );
			if ( status != CB_OK )
				return status;	

			status = asProgramByteMsb(0x00);		//2 Dummy bytes
			status = asProgramByteMsb(0x00);
		}
		
		status = bb_flush();	
		if ( status != CB_OK )	
			return status;		

		// read silicon byte from the EPCS
		status = asReadByteMsb(&silicon_ID);
		if ( status != CB_OK )
			return status;

		// determine the required RPD file size and EPCS devices
		if(silicon_ID == EPCS1_ID)
		{
			EPCS_device = EPCS1;
		}
		else if(silicon_ID == EPCS4_ID)
		{
			EPCS_device = EPCS4;
		}
		else if(silicon_ID == EPCS16_ID)		
		{
			EPCS_device = EPCS16;
		}
		else if(silicon_ID == EPCS64_ID)		
		{
			EPCS_device = EPCS64;
		}
		else if(silicon_ID == EPCS128_ID)		
		{
			EPCS_device = EPCS128;
		}
		else
		{
			fprintf( stdout, "\nError: Unsupported Device");
			status = CB_AS_UNSUPPORTED_DEVICE;
			return status;
		}

		fprintf( stdout, "\nInfo: Silicon ID - 0x%x \n", silicon_ID);
		fprintf( stdout, "Info: Serial Configuration Device - EPCS%d\n", EPCS_device);
			
		RPD_file_size = EPCS_device * 131072;	//To calculate the maximum file size for the EPCS
		
		if(file_size > RPD_file_size && file_size != DEV_READBACK)
		{
			fprintf( stdout, "\nError: Wrong programming file");
			return CB_AS_WRONG_RPD_FILE;
		}

		status = bb_write( NCS, 1 );
		if ( status != CB_OK )
			return status;

		status = bb_flush();	
		if ( status != CB_OK )	
			return status;
		
	//=========== Readback Program command End==========//

	return CB_OK;
}

*/


/********************************************************************************/
/*	Name:			Example for reading Serial Flash Memory ID   				*/
/*																				*/
/*	Parameters:		FILE* finputid												*/
/*					- programming file pointer.									*/
/*																				*/
/*	Return Value:	Error Code													*/
/*																				*/
/*	Descriptions:	Get programming file size, parse through every single byte	*/
/*					and dump to parallel port.									*/
/*																				*/
/*					FPGA access to the EPCS is disable when the programming 	*/
/*					starts.														*/
/*																				*/
/*																				*/
/********************************************************************************/
/*
void asProgram( unsigned char *alteraConfigData, int file_size)
{
	int status = 0;
	int file_id = 0;
	//long int file_size = 0;


	
	
	
	/* Open RPD file for programming - REMOVED PLO
	status = as_open( file_path, &file_id, &file_size );
	if ( status != CB_OK )
		return status;*/

	//file_size = asGetArrayLength(alteraConfigData);
	/* Disable FPGA access to EPCS */
//	asProgramStart();
	


	/* Read EPCS silicon ID */
	//as_silicon_id(file_size, epcsDensity);
	//if ( status != CB_OK )
	//	return status;
	


	/* EPCS Bulk Erase */
//	asBulkErase( );
	//if ( status != CB_OK )
	//	return status;

	
	/* Start EPCS Programming */
//	asProg( alteraConfigData, file_size );
	//if ( status != CB_OK )
	//	return status;
	

	/* Start EPCS Verifying */
	//status = as_verify( file_id, file_size );
	//if ( status != CB_OK )
	//	return status;
	


	/* Enable FPGA access to EPCS */
	
//	asProgramDone();
	//if ( status != CB_OK )
	//	return status;	
	
	
	//as_close( file_id );
	//if ( status != CB_OK )
	//	return status;



	//return CB_OK;
	
//}