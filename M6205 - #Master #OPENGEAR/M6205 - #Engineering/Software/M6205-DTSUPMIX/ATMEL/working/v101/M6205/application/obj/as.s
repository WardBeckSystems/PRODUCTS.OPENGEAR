	.module as.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\as.c
	.dbfunc e asMain _asMain fV
	.even
_asMain::
	.dbline -1
	.dbline 41
; /********************************************************************************/
; /*      Module:		as.c														*/
; /*																				*/
; /* Description:		EEPROM Data Loader Used for Active Serial Configuring of the*/
; /* 					Altera Cyclone I / II. Made for interface using the
; /*					AT90CAN128 micro controller		   		  		            */
; /*Package Used:		AT90CAN128Driver   											*/
; /*		  																		*/
; /* 						   		   	   											*/
; /*    Revision:		October 14, 2009   		Peter Lo							*/		  
; /********************************************************************************/
; 
; ////////////////////////
; ////** INCLUDES ** ////
; ///////////////////////
; #include <macros.h>
; #include <stdio.h> //Ali-Add
; 
; #include "common/as.h"
; //#include "alteraConfigData.h"
; 
; // AT90CAN128Driver package
; #include "common/AT90CAN128Driver.h"
; #include "common/common.h"
; 
; // Card specific includes for AS I/O pin definitions
; //#include "D6202B.h"
; 
; /*******************************************************************************
; /* Name:          asMain()
; /* Parameters:    None 
; /*
; /* Return Value:  None
; /*
; /* Description:   Step by Step Simulation of data retrieval from the 
; /* 				  CAN bus buffer.  Use as reference when setting up the
; /* 				  Serial Flash memory programmer.  Created specifically for
; /*				  d6202a (altera config data corresponds to this card).
; /******************************************************************************/
; void asMain()
; {
	.dbline 48
;  	 //int page = 0, bal_byte=0, byte_per_page=256, i=0, j=0;
; 	 //unsigned char status=1;
; 	 //long int file_size;
; 	 //char dataArrayCopy[256] = {0x00};
; 	 //char *data;
; 	 
; 	 asInit();
	xcall _asInit
	.dbline 49
; 	 asProgramStart();
	xcall _asProgramStart
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e asInit _asInit fV
	.even
_asInit::
	sbiw R28,6
	.dbline -1
	.dbline 161
; //	 asBulkErase();
; //	 asPageProgramStart();
; 	 
; /*	 // following is an example of program flow
; 	 file_size = asGetArrayLength(alteraConfigData);
; 	 page = file_size/256;
; 	
; 	 bal_byte = file_size%256;
; 	
; 	 if(bal_byte) //if there is balance after divide, program the balance in the next page
; 	 {
; 		page++;
; 	 }
; 	 
; 	 for(i=0; i<page; i++ )
;    	 {
; 	  	if((i == (page - 1)) && (bal_byte != 0))	//if the last page has has been truncated less than 256
;      	{
; 		 	 byte_per_page = bal_byte;
;   	    }	
; 	 	
; 		for (j=0; j<byte_per_page; j++)
; 		{ 
; 		  dataArrayCopy[j] = alteraConfigData[(i*256)+j];
; 		}
; 		
; 		data = &dataArrayCopy[0];
; 		
; 		if (byte_per_page < 256)
; 		{
; 		   NOP();
; 		}
; 		else
; 		{
; 		}
; 		   
; 		asProg(dataArrayCopy, i, byte_per_page);
; 		if ((status=asVerify(dataArrayCopy, i, byte_per_page))==0)
; 		{
; 		   NOP();
; 		}
; 	 }
; 	 
; 	 asProgramDone();
; */
; }
; 
; /*******************************************************************************
; /* Name:          asPageProgramStart()
; /* Parameters:    None 
; /*
; /* Return Value:  None
; /*
; /* Description:   Function sends command to Flash Memory to let it know that
; /* 				  programming of flash memory is about to commence programming
; /*				  a page
; /******************************************************************************/
; /*Ali-Rem Start void asPageProgramStart()
; {
; 	//=========== Page Program command Start=========//
; 	atmelWrite( &NCSPORT, NCSPIN, 0 );
; 	asProgramByteMsb( AS_WRITE_ENABLE );
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
; 
; } */ //Ali-Rem End
; /*******************************************************************************
; /* Name:          asGetASArrayLength
; /* Parameters:    inputArray[]
; /*				  - array which size will be counted for
; /*				  EOFCOUNTER
; /*				  - constant to be defined in header file representing the number
; 				  	of consequtive 0xFF's, which represents end of array.  
; /*
; /* Return Value:  long int, array size in # of bytes
; /*
; /* Description:   When array contains EOFCOUNTER 0xFF's in a row, end of array is
;    				  reached and array size is returned.  This function used in 
; 				  Altera BootLoader to count end of .rbf and .rpd file extensions
; /******************************************************************************												
; 
; long int asGetArrayLength( const char inputArray[] )
; {
; 	long int arraySize =0;
; 	int endOfFile = 0;
; 
; 	while (endOfFile != EOFCOUNTER){
; 		 
; 		 WDR();
; 		 if (inputArray[arraySize]== 0xff){
; 		 	endOfFile++;
; 		 }
; 		 else{
; 		 	endOfFile = 0;
; 		 }
; 		 
; 		 arraySize++;
; 	}
; 	return arraySize;
; }
; 
; /********************************************************************************/
; /*	Name:			asInit 														*/
; /*																				*/
; /*	Parameters:		None														*/
; /*																				*/
; /*																				*/
; /*	Return Value:	None														*/
; /*																				*/
; /*	Descriptions:	Initializes Active Serial configuration programming pins	*/
; /********************************************************************************/
; void asInit()
; {
	.dbline 163
; 
; 	 atmelIOPortInit(&DCLKPORT, DCLKPIN, &DCLKDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 164
; 	 atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,51
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,52
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 165
; 	 atmelIOPortInit(&CONFDONEPORT, CONFDONEPIN, &CONFDONEDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,51
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R19,0
	ldi R16,52
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 167
; //Ali-Rem	 atmelIOPortInit(&NSTATUSPORT, NSTATUSPIN,&NSTATUSDDR, IOPORTIN, PULLUP);
; 	 atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 168
; 	 atmelIOPortInit(&NCEPORT, NCEPIN, &NCEDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 169
; 	 atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 170
; 	 atmelIOPortInit(&DATAOUTPORT, DATAOUTPIN, &DATAOUTDDR, IOPORTIN, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+3,R3
	std y+2,R2
	ldi R24,45
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,8
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e asProgramStart _asProgramStart fV
	.even
_asProgramStart::
	sbiw R28,2
	.dbline -1
	.dbline 188
; 	 #ifdef MSEL0PIN
; 	 		atmelIOPortInit(&MSEL0PORT, MSEL0PIN, &MSEL0DDR, IOPORTOUT, PULLDOWN);
; 	 #endif
; 	 
; }
; 
; /*******************************************************************************
; /* Name:          asProgramStart()
; /* Parameters:    None  
; /*
; /* Return Value:  None
; /*
; /* Description:   Readys the Serial Flash Memory device to accept operational
; /* 				  instructions.  Also disables the FPGA from accessing serial
; /*				  flash memory.
; /******************************************************************************/
; void asProgramStart(void)
; {
	.dbline 191
; 	// Drive NCONFIG to reset FPGA before programming Serial Flash Memory
; //Ali-Rem	atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 );
; 	atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 ); //Ali-Add
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	ldi R19,0
	ldi R16,52
	ldi R17,0
	xcall _atmelWrite
	.dbline 194
; 
; 	// Drive NCE to disable FPGA from accessing Serial Flash Memory
; 	atmelWrite( &NCEPORT, NCEPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 197
; 	
; 	// Drive NCS to high when not acessing Serial Flash Memory
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc e asProgramDone _asProgramDone fV
	.even
_asProgramDone::
	sbiw R28,6
	.dbline -1
	.dbline 211
; }
; 
; 
; /*******************************************************************************
; /* Name:          asProgramDone(void)
; /* Parameters:    None  
; /*
; /* Return Value:  None
; /*
; /* Description:   Releases control of Serial flash memory device and enables
; /* 				  FPGA.
; /******************************************************************************/
; void asProgramDone(void)
; {
	.dbline 214
; 	// Drive NCS to high when not acessing EPCS
; 	//atmelWrite( &NCSPORT, NCSPIN, 1 );
; 	atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 217
; 	
; 	// Change unused pins after Active Serial is complete, to input pins
; 	atmelIOPortInit(&DCLKPORT, DCLKPIN, &DCLKDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 218
; 	atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,45
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 221
; 	
; 	// Drive NCE to enable FPGA
; 	atmelWrite( &NCEPORT, NCEPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 227
; 	
; 	// Drive NCONFIG from low to high to reset FPGA (Here N-config has a pull
; 	// up resistor connected to it, therefore make this an input also with pull
; 	// up to drive NCONFIG HIGH so pins do not fight each other.
; 	
; 	atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,51
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,52
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e asProg _asProg fV
;              i -> <dead>
;   arrayCounter -> y+6
;  byte_per_page -> R14,R15
;       bal_byte -> R14,R15
;         status -> R14,R15
;      StatusReg -> R14,R15
;       one_byte -> R14,R15
;           page -> R14,R15
;   EPCS_Address -> y+2
;              j -> R10,R11
;            bit -> R14,R15
;   bytesPerPage -> y+20
;      pageCount -> R10,R11
; alteraConfigData -> R12,R13
	.even
_asProg::
	xcall push_xgsetF0FC
	movw R10,R18
	movw R12,R16
	sbiw R28,10
	.dbline -1
	.dbline 437
; 	//atmelWrite( &NCONFIGPORT, NCONFIGPIN, 1 ); TRY PLO
; 
; 	
; }
; 
; /********************************************************************************/
; /*	Name:			asProg														*/
; /*																				*/
; /*	Parameters:		char alteraConfigData[]				 						*/
; /*					- altera configuration data									*/
; /*					int pageCount					 							*/
; /*					- Page number of data.  									*/
; /*					int bytesPerPage 											*/
; /*					- bytes of data on a page.  Bytes per page ranges from		*/
; /*					  0 - 256.													*/
; /*	Return Value:	None														*/
; /*																				*/
; /*	Descriptions:	program the data to serial flash memory	device				*/
; /*																				*/
; /********************************************************************************/
; /*void asProg( char alteraConfigData[], int pageCount, int bytesPerPage )
; {
; 	int			page = 0;
; 	int         one_byte = 0;
; 	long int    EPCS_Address =0;
; 	int         StatusReg =0;
; 	int			i,j;		
; 	int			status = 0;
; 	int         bal_byte = 0;
; 	int         byte_per_page = 256;
; 	int			bit=0;
; 	long int 	arrayCounter = 0;
; 	
;  //     cprintf("FPGA page upgrade in\n"); //Ali-Add
; 
; //Ali-Rem	 	atmelWrite( &NCSPORT, NCSPIN, 1 ); // debug purpose.  remove plo
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
; 		asProgramByteMsb( AS_WRITE_ENABLE );
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
; 	
; 		// SEND PAGE PROGRAM COMMAND AND PAGE ADDRESS TO EEPROM	
; 		asProgramByteMsb( AS_PAGE_PROGRAM );		
; 		EPCS_Address = ((long int)pageCount)*256;
; 		asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
; 		asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
; 		asProgramByteMsb( EPCS_Address & 0xFF);
; 
; 		// Progaram a byte
; 		for(j=0; j<bytesPerPage; j++)
; 		{
; 	     	 
; 			 	WDR();
; 			 	// PROGRAM BIT 7
; 				bit = alteraConfigData[j];
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				//PROGRAM BIT 6
; 				bit = alteraConfigData[j] << 1;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				// PROGRAM BIT 5
; 				bit = alteraConfigData[j] << 2;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				// PROGRAM BIT 4
; 				bit = alteraConfigData[j] << 3;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				// PROGRAM BIT 3
; 				bit = alteraConfigData[j] << 4;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				// PROGRAM BIT 2
; 				bit = alteraConfigData[j] << 5;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				// PROGRAM BIT 1
; 				bit = alteraConfigData[j] << 6;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;
; 				
; 				// PROGRAM BIT 0
; 				bit = alteraConfigData[j] << 7;
; 				bit = bit & 0x80;
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
; 				if (bit == 0x80)
; 				{
; 	   			   ASDIPORT |= ASDIPIN;
; 				}
; 				else
; 				{
; 	 				ASDIPORT &= ~ASDIPIN;
; 				}
; 				DCLKPORT |= DCLKPIN;	
; 			//arrayCounter++; 
; 		// END OF BYTE PROGRAM LOOP
; 		}
; 		
; 		// READ STATUS REGISTER AND POLL 'WRITE IN PROGRESS' BIT
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
; /*		atmelWrite( &NCSPORT, NCSPIN, 0 );
; 		asProgramByteMsb( AS_READ_STATUS );		
; 		asReadByteMsb(&StatusReg);
;       cprintf("FPGA page upgrade at While\n"); //Ali-Add
; 
; 		while((StatusReg & 0x01))
; 		{
; 			WDR();
; 			asReadByteMsb(&StatusReg);
; 		}
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
;       cprintf("FPGA page upgrade out\n"); //Ali-Add*/
; 
; //}*/
; 
; void asProg( char alteraConfigData[], int pageCount, int bytesPerPage )
; {
	.dbline 438
; 	int			page = 0;
	.dbline 439
; 	int         one_byte = 0;
	.dbline 440
; 	long int    EPCS_Address =0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+2,R20
	std y+3,R21
	std y+4,R22
	std y+5,R23
	.dbline 441
; 	int         StatusReg =0;
	.dbline 443
; 	int			i,j;		
; 	int			status = 0;
	.dbline 444
; 	int         bal_byte = 0;
	.dbline 445
; 	int         byte_per_page = 256;
	ldi R24,256
	ldi R25,1
	movw R14,R24
	.dbline 446
; 	int			bit=0;
	clr R15
	.dbline 447
; 	long int 	arrayCounter = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+6,R20
	std y+7,R21
	std y+8,R22
	std y+9,R23
	.dbline 452
; 	
;  //     cprintf("FPGA page upgrade in\n"); //Ali-Add
; 
; //Ali-Rem	 	atmelWrite( &NCSPORT, NCSPIN, 1 ); // debug purpose.  remove plo
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 453
; 		asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 454
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 455
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 458
; 	
; 		// SEND PAGE PROGRAM COMMAND AND PAGE ADDRESS TO EEPROM	
; 		asProgramByteMsb( AS_PAGE_PROGRAM );		
	ldi R16,2
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 459
; 		EPCS_Address = ((long int)pageCount)*256;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldi R20,0
	ldi R21,1
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32s
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 460
; 		asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
	ldi R20,0
	ldi R21,0
	ldi R22,255
	ldi R23,0
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	movw R16,R4
	xcall _asProgramByteMsb
	.dbline 461
; 		asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
	ldi R20,0
	ldi R21,255
	ldi R22,0
	ldi R23,0
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	and R16,R20
	and R17,R21
	and R18,R22
	and R19,R23
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall asr32
	xcall _asProgramByteMsb
	.dbline 462
; 		asProgramByteMsb( EPCS_Address & 0xFF);
	ldi R20,255
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	movw R16,R2
	xcall _asProgramByteMsb
	.dbline 465
; 
; 		// Progaram a byte
; 		for(j=0; j<bytesPerPage; j++)
	clr R10
	clr R11
	xjmp L9
L6:
	.dbline 466
; 		{
	.dbline 468
; 	     	 
; 			 	WDR();
	wdr
	.dbline 470
; 			 	// PROGRAM BIT 0
; 				bit = alteraConfigData[j];
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	.dbline 471
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 474
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 476
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L10
X0:
	.dbline 477
; 				{
	.dbline 478
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 479
; 				}
	xjmp L11
L10:
	.dbline 481
; 				else
; 				{
	.dbline 482
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 483
; 				}
L11:
	.dbline 484
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 487
; 				
; 				//PROGRAM BIT 1
; 				bit = alteraConfigData[j] >> 1;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	asr R15
	ror R14
	.dbline 488
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 491
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 493
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L12
X1:
	.dbline 494
; 				{
	.dbline 495
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 496
; 				}
	xjmp L13
L12:
	.dbline 498
; 				else
; 				{
	.dbline 499
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 500
; 				}
L13:
	.dbline 501
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 504
; 				
; 				// PROGRAM BIT 2
; 				bit = alteraConfigData[j] >> 2;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 505
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 508
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 510
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L14
X2:
	.dbline 511
; 				{
	.dbline 512
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 513
; 				}
	xjmp L15
L14:
	.dbline 515
; 				else
; 				{
	.dbline 516
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 517
; 				}
L15:
	.dbline 518
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 521
; 				
; 				// PROGRAM BIT 3
; 				bit = alteraConfigData[j] >> 3;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 522
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 525
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 527
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L16
X3:
	.dbline 528
; 				{
	.dbline 529
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 530
; 				}
	xjmp L17
L16:
	.dbline 532
; 				else
; 				{
	.dbline 533
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 534
; 				}
L17:
	.dbline 535
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 538
; 				
; 				// PROGRAM BIT 4
; 				bit = alteraConfigData[j] >> 4;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 539
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 542
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 544
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L18
X4:
	.dbline 545
; 				{
	.dbline 546
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 547
; 				}
	xjmp L19
L18:
	.dbline 549
; 				else
; 				{
	.dbline 550
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 551
; 				}
L19:
	.dbline 552
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 555
; 				
; 				// PROGRAM BIT 5
; 				bit = alteraConfigData[j] >> 5;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	clr R17
	ldi R18,5
	ldi R19,0
	xcall asr16
	movw R14,R16
	.dbline 556
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 559
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 561
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L20
X5:
	.dbline 562
; 				{
	.dbline 563
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 564
; 				}
	xjmp L21
L20:
	.dbline 566
; 				else
; 				{
	.dbline 567
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 568
; 				}
L21:
	.dbline 569
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 572
; 				
; 				// PROGRAM BIT 6
; 				bit = alteraConfigData[j] >> 6;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	clr R17
	ldi R18,6
	ldi R19,0
	xcall asr16
	movw R14,R16
	.dbline 573
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 576
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 578
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L22
X6:
	.dbline 579
; 				{
	.dbline 580
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 581
; 				}
	xjmp L23
L22:
	.dbline 583
; 				else
; 				{
	.dbline 584
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 585
; 				}
L23:
	.dbline 586
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 589
; 				
; 				// PROGRAM BIT 7
; 				bit = alteraConfigData[j] >> 7;
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	clr R17
	ldi R18,7
	ldi R19,0
	xcall asr16
	movw R14,R16
	.dbline 590
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 593
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 594
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L24
X7:
	.dbline 595
; 				{
	.dbline 596
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 597
; 				}
	xjmp L25
L24:
	.dbline 599
; 				else
; 				{
	.dbline 600
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 601
; 				}
L25:
	.dbline 602
; 				DCLKPORT |= DCLKPIN;	
	sbi 0xe,2
	.dbline 605
; 			//arrayCounter++; 
; 		// END OF BYTE PROGRAM LOOP
; 		}
L7:
	.dbline 465
	movw R24,R10
	adiw R24,1
	movw R10,R24
L9:
	.dbline 465
	ldd R0,y+20
	ldd R1,y+21
	cp R10,R0
	cpc R11,R1
	brge X9
	xjmp L6
X9:
X8:
	.dbline 608
; 		
; 		// READ STATUS REGISTER AND POLL 'WRITE IN PROGRESS' BIT
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L5:
	.dbline 0 ; func end
	adiw R28,10
	xjmp pop_xgsetF0FC
	.dbsym l i 3 I
	.dbsym l arrayCounter 6 L
	.dbsym r byte_per_page 14 I
	.dbsym r bal_byte 14 I
	.dbsym r status 14 I
	.dbsym r StatusReg 14 I
	.dbsym r one_byte 14 I
	.dbsym r page 14 I
	.dbsym l EPCS_Address 2 L
	.dbsym r j 10 I
	.dbsym r bit 14 I
	.dbsym l bytesPerPage 20 I
	.dbsym r pageCount 10 I
	.dbsym r alteraConfigData 12 pc
	.dbend
	.dbfunc e asIsEraseComplete _asIsEraseComplete fc
;      StatusReg -> y+2
	.even
_asIsEraseComplete::
	sbiw R28,4
	.dbline -1
	.dbline 625
; /*		atmelWrite( &NCSPORT, NCSPIN, 0 );
; 		asProgramByteMsb( AS_READ_STATUS );		
; 		asReadByteMsb(&StatusReg);
;       cprintf("FPGA page upgrade at While\n"); //Ali-Add
; 
; 		while((StatusReg & 0x01))
; 		{
; 			WDR();
; 			asReadByteMsb(&StatusReg);
; 		}
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
;       cprintf("FPGA page upgrade out\n"); //Ali-Add*/
; 
; }
; //Ali-Add Start
; unsigned char asIsEraseComplete(void)
; {
	.dbline 626
;    int StatusReg = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 628
;    
;    atmelWrite( &NCSPORT, NCSPIN, 0 );
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 629
;    asProgramByteMsb( AS_READ_STATUS );
	ldi R16,5
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 630
;    asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	.dbline 631
;    atmelWrite( &NCSPORT, NCSPIN, 1 ); 
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 633
;    
;    if (StatusReg & 0x01)
	ldd R2,y+2
	ldd R3,y+3
	sbrs R2,0
	rjmp L27
X10:
	.dbline 634
;       return 0;
	clr R16
	xjmp L26
L27:
	.dbline 636
;    else
;       return 1;	
	ldi R16,1
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l StatusReg 2 I
	.dbend
	.dbfunc e asBulkErase _asBulkErase fV
;      StatusReg -> R10,R11
;         status -> R10,R11
	.even
_asBulkErase::
	st -y,R10
	st -y,R11
	sbiw R28,2
	.dbline -1
	.dbline 651
; }
; //Ali-Add End
; 
; /********************************************************************************/
; /*	Name:			asBulkErase													*/
; /*																				*/
; /*	Parameters:		None														*/
; /*																				*/
; /*	Return Value:	None														*/
; /*																				*/
; /*	Descriptions:	Erase entire flash memory									*/
; /*																				*/
; /********************************************************************************/
; void asBulkErase(void)
; {
	.dbline 652
; 	int status =0;
	clr R10
	clr R11
	.dbline 653
; 	int StatusReg =0;
	.dbline 656
; 
; 	//=========== Bulk erase command Start ===========//
; 	atmelWrite(&NCSPORT, NCSPIN, 0);	
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 657
; 	asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 658
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 659
; 	atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 660
; 	asProgramByteMsb( AS_ERASE_BULK );
	ldi R16,199
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 661
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r StatusReg 10 I
	.dbsym r status 10 I
	.dbend
	.area lit(rom, con, rel)
L31:
	.byte 0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\as.c
	.dbfunc e asVerify _asVerify fc
;   EPCS_Address -> y+260
;         status -> R10,R11
;    stored_byte -> y+4
;       one_byte -> y+2
;              i -> R12,R13
;       pageSize -> y+274
;     pageNumber -> R12,R13
; alteraConfigData -> R14,R15
	.even
_asVerify::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R14,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,12  ; offset = 264
	.dbline -1
	.dbline 699
; /*Ali-Rem Start	atmelWrite( &NCSPORT, NCSPIN, 0 );
; 	
; 	asProgramByteMsb( AS_READ_STATUS );
; 
; 	//Erase in proress	
; 	asReadByteMsb(&StatusReg);
; 	while((StatusReg & 0x01))
; 	{
; 		WDR();
; 		asReadByteMsb(&StatusReg);
; 	}
; 	//Erase End
; 
; 	atmelWrite( &NCSPORT, NCSPIN, 1 ); */ //Ali-Rem End
; 
; 
; 	//=========== Bulk erase command End ============//
; 
; }
; 
; /********************************************************************************/
; /*	Name:			asVerify													*/
; /*																				*/
; /*	Parameters:		char alteraConfigData[]
; /*					- altera config data buffer
; /*					int pageNumber					 							*/
; /*					- page number of altera configuration data to verify		*/
; /*					int pageSize
; /*					- number of bytes in page.  Ranges from 0 - 256 			*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	verifies that data within alteraConfigData[] array matches
; /*				    the data in specified page of serial flash memory       	*/
; /*																				*/
; /********************************************************************************/
; unsigned char asVerify(char alteraConfigData[], int pageNumber, int pageSize )
; {
	.dbline 701
; 	//=========== Readback Program command Start=========//
; 	int		status=1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 703
; 	int     i;
; 	char     stored_byte[256] ={0};
	ldi R24,<L31
	ldi R25,>L31
	movw R30,R28
	adiw R30,4
	ldi R16,256
	ldi R17,1
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgncblk
	.dbline 704
; 	int     one_byte = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 705
; 	long int EPCS_Address = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	movw R30,R28
	subi R30,252  ; addi 260
	sbci R31,254
	std z+0,R20
	std z+1,R21
	std z+2,R22
	std z+3,R23
	.dbline 707
; 	
; 	atmelWrite( &NCSPORT, NCSPIN, 0 ); //added by plo
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 710
; 
; 	// WRITE COMMAND TO SERIAL FLASH MEMORY TO START READING AT SPECIFIED LOCATION
; 	EPCS_Address = ((long int)pageNumber)*256;
	movw R2,R12
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldi R20,0
	ldi R21,1
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32s
	movw R30,R28
	subi R30,252  ; addi 260
	sbci R31,254
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 711
; 	asProgramByteMsb( AS_READ_BYTES );
	ldi R16,3
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 712
; 	asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
	ldi R20,0
	ldi R21,0
	ldi R22,255
	ldi R23,0
	movw R30,R28
	subi R30,252  ; addi 260
	sbci R31,254
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	movw R16,R4
	xcall _asProgramByteMsb
	.dbline 713
; 	asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
	ldi R20,0
	ldi R21,255
	ldi R22,0
	ldi R23,0
	movw R30,R28
	subi R30,252  ; addi 260
	sbci R31,254
	ldd R16,z+0
	ldd R17,z+1
	ldd R18,z+2
	ldd R19,z+3
	and R16,R20
	and R17,R21
	and R18,R22
	and R19,R23
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall asr32
	xcall _asProgramByteMsb
	.dbline 714
; 	asProgramByteMsb( EPCS_Address & 0xFF);
	ldi R20,255
	ldi R21,0
	ldi R22,0
	ldi R23,0
	movw R30,R28
	subi R30,252  ; addi 260
	sbci R31,254
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	movw R16,R2
	xcall _asProgramByteMsb
	.dbline 718
; 
; 		// START READING DATA IN PAGE, ONE BYTE AT A TIME, AND COMPARE IT TO alteraConfigData[] Array
; 		// make status=0 when there is a discrepancy else status=1.
; 		for(i=0; i<pageSize; i++)
	clr R12
	clr R13
	xjmp L35
L32:
	.dbline 719
; 		{
	.dbline 721
; 			// read one byte from the EPCS
; 			   asReadByteLsb(&one_byte);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteLsb
	.dbline 722
; 			   stored_byte[i]=one_byte;
	movw R24,R28
	adiw R24,4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,y+2
	ldd R3,y+3
	std z+0,R2
	.dbline 724
; 
; 			if(one_byte != alteraConfigData[i])
	movw R30,R12
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	clr R3
	ldd R4,y+2
	ldd R5,y+3
	cp R4,R2
	cpc R5,R3
	breq L36
X11:
	.dbline 725
; 			{
	.dbline 726
; 				status = 0;
	clr R10
	clr R11
	.dbline 727
; 				break;
	xjmp L34
L36:
	.dbline 729
; 			}
; 			WDR();
	wdr
	.dbline 730
; 		}
L33:
	.dbline 718
	movw R24,R12
	adiw R24,1
	movw R12,R24
L35:
	.dbline 718
	movw R30,R28
	subi R30,238  ; addi 274
	sbci R31,254
	ldd R0,z+0
	ldd R1,z+1
	cp R12,R0
	cpc R13,R1
	brlt L32
X12:
L34:
	.dbline 732
; 		
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 735
; 		
; 		//=========== Readback Program command End==========//
; 		return status;
	mov R16,R10
	.dbline -2
L30:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,12  ; offset = 264
	xjmp pop_xgsetF0FC
	.dbsym l EPCS_Address 260 L
	.dbsym r status 10 I
	.dbsym l stored_byte 4 A[256:256]c
	.dbsym l one_byte 2 I
	.dbsym r i 12 I
	.dbsym l pageSize 274 I
	.dbsym r pageNumber 12 I
	.dbsym r alteraConfigData 14 pc
	.dbend
	.dbfunc e asProgramByteLsb _asProgramByteLsb fV
;         status -> R12,R13
;              i -> R20,R21
;            bit -> R22,R23
;       one_byte -> R10,R11
	.even
_asProgramByteLsb::
	xcall push_xgsetF03C
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 752
; }
; 
; /********************************************************************************/
; /*	Name:			asProgramByteLsb											*/
; /*																				*/
; /*	Parameters:		int one_byte					 							*/
; /*					- The byte to send to ASDI pin.								*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	Dump to ASDI pin bit by bit, from least significant			*/
; /*					bit to most significant bit. A positive edge clock pulse	*/
; /*					is also asserted.											*/
; /*																				*/
; /********************************************************************************/
; void asProgramByteLsb( int one_byte )
; {
	.dbline 753
; 	int	bit = 0;
	clr R22
	clr R23
	.dbline 754
; 	int i = 0;
	clr R20
	clr R21
	.dbline 755
; 	int status = 0;
	clr R12
	clr R13
	.dbline 758
; 	
; 	// write from LSB to MSB 
; 	for ( i = 0; i < 8; i++ )
L39:
	.dbline 759
; 	{
	.dbline 760
; 		bit = one_byte >> i;
	movw R18,R20
	movw R16,R10
	xcall asr16
	movw R22,R16
	.dbline 761
; 		bit = bit & 0x1;
	andi R22,1
	andi R23,0
	.dbline 764
; 		
; 		// Dump to DATA0 and insert a positive edge pulse at the same time 
; 		atmelWrite( &DCLKPORT, DCLKPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 765
; 		atmelWrite( &ASDIPORT, ASDIPIN, bit );
	std y+1,R23
	std y+0,R22
	ldi R18,16
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 766
; 		atmelWrite( &DCLKPORT, DCLKPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 767
; 	}
L40:
	.dbline 758
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 758
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L39
X13:
	.dbline -2
L38:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r status 12 I
	.dbsym r i 20 I
	.dbsym r bit 22 I
	.dbsym r one_byte 10 I
	.dbend
	.dbfunc e asProgramByteMsb _asProgramByteMsb fV
;         status -> R10,R11
;      data_byte -> y+0
;       one_byte -> y+4
	.even
_asProgramByteMsb::
	st -y,r17
	st -y,r16
	st -y,R10
	st -y,R11
	sbiw R28,2
	.dbline -1
	.dbline 784
; }
; 
; /********************************************************************************/
; /*	Name:			asProgramByteMsb											*/
; /*																				*/
; /*	Parameters:		int one_byte					 							*/
; /*					- The byte to send to ASDI pin.											*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	Convert MSB to LSB and Dump to ASDI pin bit by bit,			*/
; /*					from most significant bit to least significant bit.			*/
; /*					A positive edge clock pulse	is also asserted.				*/
; /*																				*/
; /********************************************************************************/
; void asProgramByteMsb( int one_byte )
; {
	.dbline 785
; 	int status = 0;
	clr R10
	clr R11
	.dbline 786
; 	int data_byte = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 789
; 
; 	//Convert MSB to LSB before programming
; 	asLsbToMsb(&one_byte, &data_byte);
	movw R18,R28
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _asLsbToMsb
	.dbline 792
; 	
; 	//After conversion, MSB will goes out first
; 	asProgramByteLsb(data_byte); 
	ldd R16,y+0
	ldd R17,y+1
	xcall _asProgramByteLsb
	.dbline -2
L43:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	adiw R28,2
	ret
	.dbsym r status 10 I
	.dbsym l data_byte 0 I
	.dbsym l one_byte 4 I
	.dbend
	.dbfunc e asReadByteLsb _asReadByteLsb fV
;         status -> R14,R15
;           mask -> R22,R23
;            bit -> R12,R13
;              i -> R20,R21
;       one_byte -> R10,R11
	.even
_asReadByteLsb::
	xcall push_xgsetF0FC
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 809
; }
; 
; /********************************************************************************/
; /*	Name:			asReadByteLsb												*/
; /*																				*/
; /*	Parameters:		int *one_byte					 							*/
; /*					- The byte to read.											*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	read DATA0 pin bit by bit, from least significant    		*/
; /*					bit to most significant bit. A positive edge clock pulse	*/
; /*					is also asserted. (read during positive edge)				*/
; /*																				*/
; /********************************************************************************/
; void asReadByteLsb( int *one_byte )
; {
	.dbline 810
; 	int	bit = 0;
	clr R12
	clr R13
	.dbline 811
; 	int mask = 0x01;
	ldi R22,1
	ldi R23,0
	.dbline 813
; 	int i;
; 	int status = 0;
	clr R14
	clr R15
	.dbline 815
; 
; 	*one_byte = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 818
; 	
; 	// read from from LSB to MSB 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L45:
	.dbline 819
; 	{
	.dbline 821
; 		// Dump to DATA0 and insert a positive edge pulse at the same time 
; 		atmelWrite( &DCLKPORT, DCLKPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 822
; 		atmelWrite( &DCLKPORT, DCLKPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 823
; 		bit = atmelReadPin( &DATAOUTPORT, DATAOUTPIN);
	ldi R18,8
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelReadPin
	movw R12,R16
	.dbline 825
; 
; 		if (bit!=0) //if bit is true
	cpi R16,0
	cpc R16,R17
	breq L49
X14:
	.dbline 826
; 			*one_byte |= (mask << i);	
	movw R18,R20
	movw R16,R22
	xcall lsl16
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	or R2,R16
	or R3,R17
	std z+1,R3
	std z+0,R2
L49:
	.dbline 827
; 	}
L46:
	.dbline 818
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 818
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L45
X15:
	.dbline -2
L44:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r status 14 I
	.dbsym r mask 22 I
	.dbsym r bit 12 I
	.dbsym r i 20 I
	.dbsym r one_byte 10 pI
	.dbend
	.dbfunc e asReadByteMsb _asReadByteMsb fV
;         status -> R12,R13
;      data_byte -> y+0
;       one_byte -> R10,R11
	.even
_asReadByteMsb::
	xcall push_xgset003C
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 844
; }
; 
; /********************************************************************************/
; /*	Name:			asReadByteMsb												*/
; /*																				*/
; /*	Parameters:		int one_byte					 							*/
; /*					- The byte to read.											*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	read from DATA0 pin bit by bit, from most significant		*/
; /*					bit to least significant bit. A positive edge clock pulse	*/
; /*					is also asserted. (read during positive edge)				*/
; /*																				*/
; /********************************************************************************/
; void asReadByteMsb( int *one_byte )
; {
	.dbline 845
; 	int status = 0;
	clr R12
	clr R13
	.dbline 846
; 	int data_byte = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 848
; 
; 	asReadByteLsb(&data_byte);
	movw R16,R28
	xcall _asReadByteLsb
	.dbline 851
; 
; 	//After conversion, MSB will come in first
; 	asLsbToMsb(&data_byte, one_byte);
	movw R18,R10
	movw R16,R28
	xcall _asLsbToMsb
	.dbline -2
L51:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r status 12 I
	.dbsym l data_byte 0 I
	.dbsym r one_byte 10 pI
	.dbend
	.dbfunc e asLsbToMsb _asLsbToMsb fV
;           mask -> R14,R15
;           temp -> R22,R23
;              i -> R20,R21
;       out_byte -> R10,R11
;        in_byte -> R12,R13
	.even
_asLsbToMsb::
	xcall push_xgsetF0FC
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 868
; }
; 
; /********************************************************************************/
; /*	Name:			asLsbToMsb													*/
; /*																				*/
; /*	Parameters:		int *in_byte					 							*/
; /*					- The byte to convert.										*/
; /*					int *out_byte												*/
; /*					- The converted byte										*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	Convert LSB to MSB											*/
; /*																				*/
; /********************************************************************************/
; void asLsbToMsb( int *in_byte, int *out_byte)
; {
	.dbline 873
; 	int		mask;
; 	int		i;
; 	int     temp;
; 
; 	*out_byte = 0x00;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 876
; 	
; 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L53:
	.dbline 877
; 	{	
	.dbline 878
; 		temp = *in_byte >> i;
	movw R30,R12
	ldd R16,z+0
	ldd R17,z+1
	movw R18,R20
	xcall asr16
	movw R22,R16
	.dbline 879
; 		mask = 0x80 >> i;
	ldi R16,128
	ldi R17,0
	movw R18,R20
	xcall asr16
	movw R14,R16
	.dbline 881
; 		
; 		if(temp & 0x01)	//if lsb is set inbyte, set msb for outbyte
	sbrs R22,0
	rjmp L57
X16:
	.dbline 882
; 		{
	.dbline 883
; 			*out_byte |= mask;
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	or R2,R16
	or R3,R17
	std z+1,R3
	std z+0,R2
	.dbline 884
; 		}
L57:
	.dbline 886
; 
; 	}
L54:
	.dbline 876
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 876
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L53
X17:
	.dbline -2
L52:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r mask 14 I
	.dbsym r temp 22 I
	.dbsym r i 20 I
	.dbsym r out_byte 10 pI
	.dbsym r in_byte 12 pI
	.dbend
; }
; 
; 
; /********************************************************************************/
; /*	Name:			as_silicon_id												*/
; /*																				*/
; /*	Parameters:		int file_size					 							*/
; /*					- file size to check for the correct programming file.		*/
; /*																				*/
; /*	Return Value:	None.														*/
; /*																				*/
; /*	Descriptions:	check silicon id to determine:								*/
; /*					EPCS devices.												*/
; /*					RPD file size.												*/
; /*																				*/
; /********************************************************************************/
; /*
; int as_silicon_id(int file_size, int epcsDensity)
; {
; 	//=========== Read silicon id command Start=========//
; 	int	status;
; 	int silicon_ID = 0;
; 				
; 		status = bb_write( NCS, 0 );
; 		if ( status != CB_OK )
; 			return status;
; 		
; 		if (epcsDensity != 128)		//for EPCS1, EPCS4, EPCS16, EPCS64
; 		{
; 			status = asProgramByteMsb( AS_READ_SILICON_ID );
; 			if ( status != CB_OK )
; 				return status;		
; 		
; 			status = asProgramByteMsb(0x00);		//3 Dummy bytes
; 			status = asProgramByteMsb(0x00);
; 			status = asProgramByteMsb(0x00);
; 		}
; 		else						// for EPCS128
; 		{
; 			status = asProgramByteMsb( AS_CHECK_SILICON_ID );
; 			if ( status != CB_OK )
; 				return status;	
; 
; 			status = asProgramByteMsb(0x00);		//2 Dummy bytes
; 			status = asProgramByteMsb(0x00);
; 		}
; 		
; 		status = bb_flush();	
; 		if ( status != CB_OK )	
; 			return status;		
; 
; 		// read silicon byte from the EPCS
; 		status = asReadByteMsb(&silicon_ID);
; 		if ( status != CB_OK )
; 			return status;
; 
; 		// determine the required RPD file size and EPCS devices
; 		if(silicon_ID == EPCS1_ID)
; 		{
; 			EPCS_device = EPCS1;
; 		}
; 		else if(silicon_ID == EPCS4_ID)
; 		{
; 			EPCS_device = EPCS4;
; 		}
; 		else if(silicon_ID == EPCS16_ID)		
; 		{
; 			EPCS_device = EPCS16;
; 		}
; 		else if(silicon_ID == EPCS64_ID)		
; 		{
; 			EPCS_device = EPCS64;
; 		}
; 		else if(silicon_ID == EPCS128_ID)		
; 		{
; 			EPCS_device = EPCS128;
; 		}
; 		else
; 		{
; 			fprintf( stdout, "\nError: Unsupported Device");
; 			status = CB_AS_UNSUPPORTED_DEVICE;
; 			return status;
; 		}
; 
; 		fprintf( stdout, "\nInfo: Silicon ID - 0x%x \n", silicon_ID);
; 		fprintf( stdout, "Info: Serial Configuration Device - EPCS%d\n", EPCS_device);
; 			
; 		RPD_file_size = EPCS_device * 131072;	//To calculate the maximum file size for the EPCS
; 		
; 		if(file_size > RPD_file_size && file_size != DEV_READBACK)
; 		{
; 			fprintf( stdout, "\nError: Wrong programming file");
; 			return CB_AS_WRONG_RPD_FILE;
; 		}
; 
; 		status = bb_write( NCS, 1 );
; 		if ( status != CB_OK )
; 			return status;
; 
; 		status = bb_flush();	
; 		if ( status != CB_OK )	
; 			return status;
; 		
; 	//=========== Readback Program command End==========//
; 
; 	return CB_OK;
; }
; 
; */
; 
; 
; /********************************************************************************/
; /*	Name:			Example for reading Serial Flash Memory ID   				*/
; /*																				*/
; /*	Parameters:		FILE* finputid												*/
; /*					- programming file pointer.									*/
; /*																				*/
; /*	Return Value:	Error Code													*/
; /*																				*/
; /*	Descriptions:	Get programming file size, parse through every single byte	*/
; /*					and dump to parallel port.									*/
; /*																				*/
; /*					FPGA access to the EPCS is disable when the programming 	*/
; /*					starts.														*/
; /*																				*/
; /*																				*/
; /********************************************************************************/
; /*
; void asProgram( unsigned char *alteraConfigData, int file_size)
; {
; 	int status = 0;
; 	int file_id = 0;
; 	//long int file_size = 0;
; 
; 
; 	
; 	
; 	
; 	/* Open RPD file for programming - REMOVED PLO
; 	status = as_open( file_path, &file_id, &file_size );
; 	if ( status != CB_OK )
; 		return status;*/
; 
; 	//file_size = asGetArrayLength(alteraConfigData);
; 	/* Disable FPGA access to EPCS */
; //	asProgramStart();
; 	
; 
; 
; 	/* Read EPCS silicon ID */
; 	//as_silicon_id(file_size, epcsDensity);
; 	//if ( status != CB_OK )
; 	//	return status;
; 	
; 
; 
; 	/* EPCS Bulk Erase */
; //	asBulkErase( );
; 	//if ( status != CB_OK )
; 	//	return status;
; 
; 	
; 	/* Start EPCS Programming */
; //	asProg( alteraConfigData, file_size );
; 	//if ( status != CB_OK )
; 	//	return status;
; 	
; 
; 	/* Start EPCS Verifying */
; 	//status = as_verify( file_id, file_size );
; 	//if ( status != CB_OK )
; 	//	return status;
; 	
; 
; 
; 	/* Enable FPGA access to EPCS */
; 	
; //	asProgramDone();
; 	//if ( status != CB_OK )
; 	//	return status;	
; 	
; 	
; 	//as_close( file_id );
; 	//if ( status != CB_OK )
; 	//	return status;
; 
; 
; 
; 	//return CB_OK;
; 	
; //}
