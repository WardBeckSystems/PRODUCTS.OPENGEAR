	.module as.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\as.c
	.dbfunc e asMain _asMain fV
	.even
_asMain::
	.dbline -1
	.dbline 46
; /********************************************************************************/
; /*      Module:		as.c														*/
; /*																				*/
; /* Description:		Serial Flash Memory Data Loader Used for Active Serial Configuring of the*/
; /* 					Altera Cyclone I / II. AT90CAN128Driver interface.
; /*						   		   	   	   							 		   	*/	   
; /*					Flash memories supported:						 		   	*/
; /*						  i.  M25PXX  Default						 		    */
; /*						  ii. AT25F512A  (#define AT25F512A to enable)          */
; /*Package Used:		AT90CAN128Driver   											*/
; /*		  																		*/
; /* 						   		   	   											*/
; /*    Revision:		October 14, 2009   		Peter Lo
; 	  						- Created
; /*	  				November 17, 2009		Peter Lo	
; 							- Added AT25F512A flash memory support to package    */		  
; /********************************************************************************/
; 
; ////////////////////////
; ////** INCLUDES ** ////
; ///////////////////////
; #include "common.h"
; #include <macros.h>
; #include "as.h"
; //#include "alteraConfigData.h"
; 
; // AT90CAN128Driver package
; //#include "AT90CAN128Driver/AT90CAN128Driver.h"
; #include "AT90CAN128Driver.h"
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
	.dbline 53
;  	 //int page = 0, bal_byte=0, byte_per_page=256, i=0, j=0;
; 	 //unsigned char status=1;
; 	 //long int file_size;
; 	 //char dataArrayCopy[256] = {0x00};
; 	 //char *data;
; 	 
; 	 asInit();
	xcall _asInit
	.dbline 54
; 	 asProgramStart();
	xcall _asProgramStart
	.dbline 55
; 	 asBulkErase();
	xcall _asBulkErase
	.dbline 56
; 	 asPageProgramStart();
	xcall _asPageProgramStart
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e asPageProgramStart _asPageProgramStart fV
	.even
_asPageProgramStart::
	sbiw R28,2
	.dbline -1
	.dbline 113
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
; void asPageProgramStart()
; {
	.dbline 115
; 	//=========== Page Program command Start=========//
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
	.dbline 116
; 	asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 117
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
	.dbfunc e asInit _asInit fV
	.even
_asInit::
	sbiw R28,6
	.dbline -1
	.dbline 166
; 
; }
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
	.dbline 168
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
	.dbline 173
; 	 #ifdef NCONFIGPIN
; 	 		atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTOUT, PULLDOWN);
; 	 #endif
; 	 #ifdef ALTERARESETPIN
; 	 		atmelIOPortInit(&ALTERARESETPORT, ALTERARESETPIN, &ALTERARESETDDR, IOPORTOUT, PULLDOWN);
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
	.dbline 175
; 	 #endif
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
	.dbline 179
; 	 #ifdef NSTATUSPIN
; 	 atmelIOPortInit(&NSTATUSPORT, NSTATUSPIN,&NSTATUSDDR, IOPORTIN, PULLUP);
; 	 #endif 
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
	.dbline 180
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
	.dbline 181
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
	.dbline 182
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
L4:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e asProgramStart _asProgramStart fV
	.even
_asProgramStart::
	sbiw R28,2
	.dbline -1
	.dbline 200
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
	.dbline 206
; 	// Drive NCONFIG (or ALTERARESET) to reset FPGA before programming Serial Flash Memory
; 	#ifdef NCONFIGPIN
; 		   atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 );
; 	#endif
; 	#ifdef ALTERARESETPIN
; 		   atmelWrite( &ALTERARESETPORT, ALTERARESETPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,52
	ldi R17,0
	xcall _atmelWrite
	.dbline 210
; 	#endif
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
	.dbline 213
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
L5:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc e asProgramDone _asProgramDone fV
	.even
_asProgramDone::
	sbiw R28,6
	.dbline -1
	.dbline 227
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
	.dbline 230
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
	.dbline 233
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
	.dbline 234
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
	.dbline 237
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
	.dbline 247
; 	
; 	// Drive NCONFIG from low to high to reset FPGA (Here N-config has a pull
; 	// up resistor connected to it, therefore make this an input also with pull
; 	// up to drive NCONFIG HIGH so pins do not fight each other.
; 	
; 	#ifdef NCONFIGPIN
; 		   atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTIN, PULLUP);
; 	#endif
; 	#ifdef ALTERARESETPIN
; 		   atmelWrite(&ALTERARESETPORT, ALTERARESETPIN, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	ldi R19,0
	ldi R16,52
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e asProg _asProg fV
;              i -> <dead>
;   arrayCounter -> y+8
;  byte_per_page -> R14,R15
;       bal_byte -> R14,R15
;         status -> R14,R15
;       one_byte -> R14,R15
;           page -> R14,R15
;   EPCS_Address -> y+4
;      StatusReg -> y+2
;              j -> R10,R11
;            bit -> R14,R15
;   bytesPerPage -> y+22
;      pageCount -> R10,R11
; alteraConfigData -> R12,R13
	.even
_asProg::
	xcall push_xgsetF0FC
	movw R10,R18
	movw R12,R16
	sbiw R28,12
	.dbline -1
	.dbline 269
; 	#endif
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
; void asProg( char alteraConfigData[], unsigned int pageCount, unsigned int bytesPerPage )
; {
	.dbline 270
; 	int			page = 0;
	.dbline 271
; 	int         one_byte = 0;
	.dbline 272
; 	long int    EPCS_Address =0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+4,R20
	std y+5,R21
	std y+6,R22
	std y+7,R23
	.dbline 273
; 	int         StatusReg =0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 275
; 	int			i,j;		
; 	int			status = 0;
	.dbline 276
; 	int         bal_byte = 0;
	.dbline 277
; 	int         byte_per_page = 256;
	.dbline 278
; 	int			bit=0;
	clr R14
	clr R15
	.dbline 279
; 	long int 	arrayCounter = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+8,R20
	std y+9,R21
	std y+10,R22
	std y+11,R23
	.dbline 281
; 	
; 	 	atmelWrite( &NCSPORT, NCSPIN, 1 ); // debug purpose.  remove plo
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 282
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
	.dbline 283
; 		asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 284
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
	.dbline 285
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
	.dbline 288
; 	
; 		// SEND PAGE PROGRAM COMMAND AND PAGE ADDRESS TO EEPROM	
; 		asProgramByteMsb( AS_PAGE_PROGRAM );		
	ldi R16,2
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 289
; 		EPCS_Address = (long int)(pageCount)*256;
	movw R2,R10
	clr R4
	clr R5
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
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 290
; 		asProgramByteMsb( ((EPCS_Address & 0xFF0000)>>16));
	ldi R20,0
	ldi R21,0
	ldi R22,255
	ldi R23,0
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	movw R16,R4
	xcall _asProgramByteMsb
	.dbline 291
; 		asProgramByteMsb( ((EPCS_Address & 0x00FF00)>>8) );
	ldi R20,0
	ldi R21,255
	ldi R22,0
	ldi R23,0
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	and R16,R20
	and R17,R21
	and R18,R22
	and R19,R23
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall asr32
	xcall _asProgramByteMsb
	.dbline 292
; 		asProgramByteMsb( EPCS_Address & 0xFF);
	ldi R20,255
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	movw R16,R2
	xcall _asProgramByteMsb
	.dbline 295
; 
; 		// Progaram a byte
; 		for(j=0; j<bytesPerPage; j++)
	clr R10
	clr R11
	xjmp L11
L8:
	.dbline 296
; 		{
	.dbline 298
; 	     	 
; 			 	WDR();
	wdr
	.dbline 300
; 			 	// PROGRAM BIT 0
; 				bit = alteraConfigData[j];
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	.dbline 301
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 304
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 306
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L12
X0:
	.dbline 307
; 				{
	.dbline 308
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 309
; 				}
	xjmp L13
L12:
	.dbline 311
; 				else
; 				{
	.dbline 312
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 313
; 				}
L13:
	.dbline 314
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 317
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
	.dbline 318
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 321
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 323
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L14
X1:
	.dbline 324
; 				{
	.dbline 325
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 326
; 				}
	xjmp L15
L14:
	.dbline 328
; 				else
; 				{
	.dbline 329
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 330
; 				}
L15:
	.dbline 331
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 334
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
	.dbline 335
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 338
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 340
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L16
X2:
	.dbline 341
; 				{
	.dbline 342
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 343
; 				}
	xjmp L17
L16:
	.dbline 345
; 				else
; 				{
	.dbline 346
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 347
; 				}
L17:
	.dbline 348
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 351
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
	.dbline 352
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 355
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 357
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L18
X3:
	.dbline 358
; 				{
	.dbline 359
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 360
; 				}
	xjmp L19
L18:
	.dbline 362
; 				else
; 				{
	.dbline 363
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 364
; 				}
L19:
	.dbline 365
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 368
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
	.dbline 369
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 372
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 374
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L20
X4:
	.dbline 375
; 				{
	.dbline 376
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 377
; 				}
	xjmp L21
L20:
	.dbline 379
; 				else
; 				{
	.dbline 380
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 381
; 				}
L21:
	.dbline 382
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 385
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
	.dbline 386
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 389
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 391
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L22
X5:
	.dbline 392
; 				{
	.dbline 393
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 394
; 				}
	xjmp L23
L22:
	.dbline 396
; 				else
; 				{
	.dbline 397
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 398
; 				}
L23:
	.dbline 399
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 402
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
	.dbline 403
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 406
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 408
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L24
X6:
	.dbline 409
; 				{
	.dbline 410
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 411
; 				}
	xjmp L25
L24:
	.dbline 413
; 				else
; 				{
	.dbline 414
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 415
; 				}
L25:
	.dbline 416
; 				DCLKPORT |= DCLKPIN;
	sbi 0xe,2
	.dbline 419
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
	.dbline 420
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 423
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0xe,2
	.dbline 424
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L26
X7:
	.dbline 425
; 				{
	.dbline 426
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0xe,4
	.dbline 427
; 				}
	xjmp L27
L26:
	.dbline 429
; 				else
; 				{
	.dbline 430
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0xe,4
	.dbline 431
; 				}
L27:
	.dbline 432
; 				DCLKPORT |= DCLKPIN;	
	sbi 0xe,2
	.dbline 435
; 			//arrayCounter++; 
; 		// END OF BYTE PROGRAM LOOP
; 		}
L9:
	.dbline 295
	movw R24,R10
	adiw R24,1
	movw R10,R24
L11:
	.dbline 295
	ldd R0,y+22
	ldd R1,y+23
	cp R10,R0
	cpc R11,R1
	brsh X10
	xjmp L8
X10:
X8:
	.dbline 438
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
	.dbline 439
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
	.dbline 440
; 		asProgramByteMsb( AS_READ_STATUS );		
	ldi R16,5
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 441
; 		asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	xjmp L29
L28:
	.dbline 444
; 
; 		while((StatusReg & 0x01))
; 		{
	.dbline 445
; 			WDR();
	wdr
	.dbline 446
; 			asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	.dbline 447
; 		}
L29:
	.dbline 443
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,0
	rjmp L28
X9:
	.dbline 448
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
L7:
	.dbline 0 ; func end
	adiw R28,12
	xjmp pop_xgsetF0FC
	.dbsym l i 3 I
	.dbsym l arrayCounter 8 L
	.dbsym r byte_per_page 14 I
	.dbsym r bal_byte 14 I
	.dbsym r status 14 I
	.dbsym r one_byte 14 I
	.dbsym r page 14 I
	.dbsym l EPCS_Address 4 L
	.dbsym l StatusReg 2 I
	.dbsym r j 10 I
	.dbsym r bit 14 I
	.dbsym l bytesPerPage 22 i
	.dbsym r pageCount 10 i
	.dbsym r alteraConfigData 12 pc
	.dbend
	.dbfunc e asBulkErase _asBulkErase fV
;         status -> R10,R11
;      StatusReg -> y+2
	.even
_asBulkErase::
	st -y,R10
	st -y,R11
	sbiw R28,4
	.dbline -1
	.dbline 463
; 
; }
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
	.dbline 464
; 	int status =0;
	clr R10
	clr R11
	.dbline 465
; 	int StatusReg =0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 468
; 
; 	//=========== Bulk erase command Start ===========//
; 	atmelWrite(&NCSPORT, NCSPIN, 0);	
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 469
; 	asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 470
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
	.dbline 471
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
	.dbline 472
; 	asProgramByteMsb( AS_ERASE_BULK );
	ldi R16,199
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 473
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
	.dbline 474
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
	.dbline 476
; 	
; 	asProgramByteMsb( AS_READ_STATUS );
	ldi R16,5
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 479
; 
; 	//Erase in proress	
; 	asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	xjmp L33
L32:
	.dbline 481
; 	while((StatusReg & 0x01))
; 	{
	.dbline 482
; 		WDR();
	wdr
	.dbline 483
; 		asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	.dbline 484
; 	}
L33:
	.dbline 480
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,0
	rjmp L32
X11:
	.dbline 487
; 	//Erase End
; 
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
L31:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r status 10 I
	.dbsym l StatusReg 2 I
	.dbend
	.area lit(rom, con, rel)
L36:
	.byte 0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\as.c
	.dbfunc e asVerify _asVerify fc
;   EPCS_Address -> y+260
;         status -> R10,R11
;    stored_byte -> y+4
;       one_byte -> y+2
;              i -> R14,R15
;       pageSize -> y+274
;     pageNumber -> R14,R15
; alteraConfigData -> R12,R13
	.even
_asVerify::
	xcall push_xgsetF0FC
	movw R14,R18
	movw R12,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,12  ; offset = 264
	.dbline -1
	.dbline 511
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
; unsigned char asVerify(char alteraConfigData[], unsigned int pageNumber, unsigned int pageSize )
; {
	.dbline 513
; 	//=========== Readback Program command Start=========//
; 	int		status=1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 515
; 	int     i;
; 	char     stored_byte[256] ={0};
	ldi R24,<L36
	ldi R25,>L36
	movw R30,R28
	adiw R30,4
	ldi R16,256
	ldi R17,1
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgncblkx
	.dbline 516
; 	int     one_byte = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 517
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
	.dbline 519
; 	
; 	atmelWrite( &NCSPORT, NCSPIN, 0 ); //added by plo
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 522
; 
; 	// WRITE COMMAND TO SERIAL FLASH MEMORY TO START READING AT SPECIFIED LOCATION
; 	EPCS_Address = (long int)(pageNumber)*256;
	movw R2,R14
	clr R4
	clr R5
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
	.dbline 523
; 	asProgramByteMsb( AS_READ_BYTES );
	ldi R16,3
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 524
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
	.dbline 525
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
	.dbline 526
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
	.dbline 530
; 
; 		// START READING DATA IN PAGE, ONE BYTE AT A TIME, AND COMPARE IT TO alteraConfigData[] Array
; 		// make status=0 when there is a discrepancy else status=1.
; 		for(i=0; i<pageSize; i++)
	clr R14
	clr R15
	xjmp L40
L37:
	.dbline 531
; 		{
	.dbline 533
; 			// read one byte from the EPCS
; 			   asReadByteLsb(&one_byte);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteLsb
	.dbline 534
; 			   stored_byte[i]=one_byte;
	movw R24,R28
	adiw R24,4
	movw R30,R14
	add R30,R24
	adc R31,R25
	ldd R2,y+2
	ldd R3,y+3
	std z+0,R2
	.dbline 536
; 
; 			if(one_byte != alteraConfigData[i])
	movw R30,R14
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	clr R3
	ldd R4,y+2
	ldd R5,y+3
	cp R4,R2
	cpc R5,R3
	breq L41
X12:
	.dbline 537
; 			{
	.dbline 538
; 				status = 0;
	clr R10
	clr R11
	.dbline 540
; 				//break;
; 			}
L41:
	.dbline 541
; 			WDR();
	wdr
	.dbline 542
; 		}
L38:
	.dbline 530
	movw R24,R14
	adiw R24,1
	movw R14,R24
L40:
	.dbline 530
	movw R30,R28
	subi R30,238  ; addi 274
	sbci R31,254
	ldd R0,z+0
	ldd R1,z+1
	cp R14,R0
	cpc R15,R1
	brlo L37
X13:
	.dbline 543
; 		if (pageSize != 256)
	movw R24,R0
	cpi R24,0
	ldi R30,1
	cpc R25,R30
	breq L43
X14:
	.dbline 544
; 		{
	.dbline 545
; 		   NOP();
	nop
	.dbline 546
; 		}
L43:
	.dbline 548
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
	.dbline 551
; 		
; 		//=========== Readback Program command End==========//
; 		return status;
	mov R16,R10
	.dbline -2
L35:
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
	.dbsym r i 14 I
	.dbsym l pageSize 274 i
	.dbsym r pageNumber 14 i
	.dbsym r alteraConfigData 12 pc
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
	.dbline 568
; }
; 
; /********************************************************************************/
; /*	Name:			asProgramByteLsb											*/
; /*																				*/
; /*	Parameters:		int one_byte					 							*/
; /*					- The byte to send to ASDI pin.											*/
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
	.dbline 569
; 	int	bit = 0;
	clr R22
	clr R23
	.dbline 570
; 	int i = 0;
	.dbline 571
; 	int status = 0;
	clr R12
	clr R13
	.dbline 574
; 	
; 	// write from LSB to MSB 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L46:
	.dbline 575
; 	{
	.dbline 576
; 		bit = one_byte >> i;
	movw R18,R20
	movw R16,R10
	xcall asr16
	movw R22,R16
	.dbline 577
; 		bit = bit & 0x1;
	andi R22,1
	andi R23,0
	.dbline 580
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
	.dbline 581
; 		atmelWrite( &ASDIPORT, ASDIPIN, bit );
	std y+1,R23
	std y+0,R22
	ldi R18,16
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelWrite
	.dbline 582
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
	.dbline 583
; 	}
L47:
	.dbline 574
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 574
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L46
X15:
	.dbline -2
L45:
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
	.dbline 600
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
	.dbline 601
; 	int status = 0;
	clr R10
	clr R11
	.dbline 602
; 	int data_byte = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 605
; 
; 	//Convert MSB to LSB before programming
; 	asLsbToMsb(&one_byte, &data_byte);
	movw R18,R28
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _asLsbToMsb
	.dbline 608
; 	
; 	//After conversion, MSB will goes out first
; 	asProgramByteLsb(data_byte); 
	ldd R16,y+0
	ldd R17,y+1
	xcall _asProgramByteLsb
	.dbline -2
L50:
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
	.dbline 625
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
	.dbline 626
; 	int	bit = 0;
	clr R12
	clr R13
	.dbline 627
; 	int mask = 0x01;
	ldi R22,1
	ldi R23,0
	.dbline 629
; 	int i;
; 	int status = 0;
	clr R14
	clr R15
	.dbline 631
; 
; 	*one_byte = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 634
; 	
; 	// read from from LSB to MSB 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L52:
	.dbline 635
; 	{
	.dbline 637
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
	.dbline 638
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
	.dbline 639
; 		bit = atmelReadPin( &DATAOUTPORT, DATAOUTPIN);
	ldi R18,8
	ldi R19,0
	ldi R16,46
	ldi R17,0
	xcall _atmelReadPin
	movw R12,R16
	.dbline 641
; 
; 		if (bit!=0) //if bit is true
	cpi R16,0
	cpc R16,R17
	breq L56
X16:
	.dbline 642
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
L56:
	.dbline 643
; 	}
L53:
	.dbline 634
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 634
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L52
X17:
	.dbline -2
L51:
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
	.dbline 660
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
	.dbline 661
; 	int status = 0;
	clr R12
	clr R13
	.dbline 662
; 	int data_byte = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 664
; 
; 	asReadByteLsb(&data_byte);
	movw R16,R28
	xcall _asReadByteLsb
	.dbline 667
; 
; 	//After conversion, MSB will come in first
; 	asLsbToMsb(&data_byte, one_byte);
	movw R18,R10
	movw R16,R28
	xcall _asLsbToMsb
	.dbline -2
L58:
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
	.dbline 684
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
	.dbline 689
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
	.dbline 692
; 	
; 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L60:
	.dbline 693
; 	{	
	.dbline 694
; 		temp = *in_byte >> i;
	movw R30,R12
	ldd R16,z+0
	ldd R17,z+1
	movw R18,R20
	xcall asr16
	movw R22,R16
	.dbline 695
; 		mask = 0x80 >> i;
	ldi R16,128
	ldi R17,0
	movw R18,R20
	xcall asr16
	movw R14,R16
	.dbline 697
; 		
; 		if(temp & 0x01)	//if lsb is set inbyte, set msb for outbyte
	sbrs R22,0
	rjmp L64
X18:
	.dbline 698
; 		{
	.dbline 699
; 			*out_byte |= mask;
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	or R2,R16
	or R3,R17
	std z+1,R3
	std z+0,R2
	.dbline 700
; 		}
L64:
	.dbline 702
; 
; 	}
L61:
	.dbline 692
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 692
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L60
X19:
	.dbline -2
L59:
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
