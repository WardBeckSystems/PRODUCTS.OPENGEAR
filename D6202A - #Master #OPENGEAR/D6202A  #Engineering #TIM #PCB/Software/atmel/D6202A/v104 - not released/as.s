	.module as.c
	.area text(rom, con, rel)
	.dbfile H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.c
	.dbfunc e asMain _asMain fV
	.even
_asMain::
	.dbline -1
	.dbline 38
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
; #include "as.h"
; //#include "alteraConfigData.h"
; 
; // AT90CAN128Driver package
; #include "AT90CAN128Driver/AT90CAN128Driver.h"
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
	.dbline 45
;  	 //int page = 0, bal_byte=0, byte_per_page=256, i=0, j=0;
; 	 //unsigned char status=1;
; 	 //long int file_size;
; 	 //char dataArrayCopy[256] = {0x00};
; 	 //char *data;
; 	 
; 	 asInit();
	xcall _asInit
	.dbline 46
; 	 asProgramStart();
	xcall _asProgramStart
	.dbline 47
; 	 asBulkErase();
	xcall _asBulkErase
	.dbline 48
; 	 asPageProgramStart();
	xcall _asPageProgramStart
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e asPageProgramStart _asPageProgramStart fV
	.even
_asPageProgramStart::
	sbiw R28,2
	.dbline -1
	.dbline 105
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
	.dbline 107
; 	//=========== Page Program command Start=========//
; 	atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 108
; 	asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 109
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc e asInit _asInit fV
	.even
_asInit::
	sbiw R28,6
	.dbline -1
	.dbline 158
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
	.dbline 160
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
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,8
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 161
; 	 atmelIOPortInit(&NCONFIGPORT, NCONFIGPIN, &NCONFIGDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 162
; 	 atmelIOPortInit(&CONFDONEPORT, CONFDONEPIN, &CONFDONEDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,128
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 163
; 	 atmelIOPortInit(&NSTATUSPORT, NSTATUSPIN,&NSTATUSDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,64
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 164
; 	 atmelIOPortInit(&NCSPORT, NCSPIN, &NCSDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 165
; 	 atmelIOPortInit(&NCEPORT, NCEPIN, &NCEDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 166
; 	 atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 167
; 	 atmelIOPortInit(&DATAOUTPORT, DATAOUTPIN, &DATAOUTDDR, IOPORTIN, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+3,R3
	std y+2,R2
	ldi R24,33
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,32
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline -2
L5:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e asProgramStart _asProgramStart fV
	.even
_asProgramStart::
	sbiw R28,2
	.dbline -1
	.dbline 182
; 	// atmelIOPortInit(&MSEL0PORT, MSEL0PIN, &MSEL0DDR, IOPORTOUT, PULLDOWN);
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
	.dbline 184
; 	// Drive NCONFIG to reset FPGA before programming Serial Flash Memory
; 	atmelWrite( &NCONFIGPORT, NCONFIGPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,16
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 187
; 
; 	// Drive NCE to disable FPGA from accessing Serial Flash Memory
; 	atmelWrite( &NCEPORT, NCEPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 190
; 	
; 	// Drive NCS to high when not acessing Serial Flash Memory
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc e asProgramDone _asProgramDone fV
	.even
_asProgramDone::
	sbiw R28,6
	.dbline -1
	.dbline 204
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
	.dbline 207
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
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 210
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
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,8
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 211
; 	atmelIOPortInit(&ASDIPORT, ASDIPIN, &ASDIDDR, IOPORTIN, PULLUP);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,4
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 214
; 	
; 	// Drive NCE to enable FPGA
; 	atmelWrite( &NCEPORT, NCEPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 220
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
	ldi R24,33
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline -2
L7:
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
	.dbline 242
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
; void asProg( char alteraConfigData[], int pageCount, int bytesPerPage )
; {
	.dbline 243
; 	int			page = 0;
	.dbline 244
; 	int         one_byte = 0;
	.dbline 245
; 	long int    EPCS_Address =0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+4,R20
	std y+5,R21
	std y+6,R22
	std y+7,R23
	.dbline 246
; 	int         StatusReg =0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 248
; 	int			i,j;		
; 	int			status = 0;
	.dbline 249
; 	int         bal_byte = 0;
	.dbline 250
; 	int         byte_per_page = 256;
	.dbline 251
; 	int			bit=0;
	clr R14
	clr R15
	.dbline 252
; 	long int 	arrayCounter = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+8,R20
	std y+9,R21
	std y+10,R22
	std y+11,R23
	.dbline 254
; 	
; 	 	atmelWrite( &NCSPORT, NCSPIN, 1 ); // debug purpose.  remove plo
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 255
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 256
; 		asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 257
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 258
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 261
; 	
; 		// SEND PAGE PROGRAM COMMAND AND PAGE ADDRESS TO EEPROM	
; 		asProgramByteMsb( AS_PAGE_PROGRAM );		
	ldi R16,2
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 262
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
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 263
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
	.dbline 264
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
	.dbline 265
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
	.dbline 268
; 
; 		// Progaram a byte
; 		for(j=0; j<bytesPerPage; j++)
	clr R10
	clr R11
	xjmp L12
L9:
	.dbline 269
; 		{
	.dbline 271
; 	     	 
; 			 	WDR();
	wdr
	.dbline 273
; 			 	// PROGRAM BIT 0
; 				bit = alteraConfigData[j];
	movw R30,R10
	add R30,R12
	adc R31,R13
	ldd R14,z+0
	clr R15
	.dbline 274
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 277
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 279
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L13
X0:
	.dbline 280
; 				{
	.dbline 281
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 282
; 				}
	xjmp L14
L13:
	.dbline 284
; 				else
; 				{
	.dbline 285
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 286
; 				}
L14:
	.dbline 287
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 290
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
	.dbline 291
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 294
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 296
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L15
X1:
	.dbline 297
; 				{
	.dbline 298
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 299
; 				}
	xjmp L16
L15:
	.dbline 301
; 				else
; 				{
	.dbline 302
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 303
; 				}
L16:
	.dbline 304
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 307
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
	.dbline 308
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 311
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 313
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L17
X2:
	.dbline 314
; 				{
	.dbline 315
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 316
; 				}
	xjmp L18
L17:
	.dbline 318
; 				else
; 				{
	.dbline 319
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 320
; 				}
L18:
	.dbline 321
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 324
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
	.dbline 325
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 328
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 330
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L19
X3:
	.dbline 331
; 				{
	.dbline 332
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 333
; 				}
	xjmp L20
L19:
	.dbline 335
; 				else
; 				{
	.dbline 336
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 337
; 				}
L20:
	.dbline 338
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 341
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
	.dbline 342
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 345
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 347
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L21
X4:
	.dbline 348
; 				{
	.dbline 349
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 350
; 				}
	xjmp L22
L21:
	.dbline 352
; 				else
; 				{
	.dbline 353
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 354
; 				}
L22:
	.dbline 355
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 358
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
	.dbline 359
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 362
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 364
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L23
X5:
	.dbline 365
; 				{
	.dbline 366
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 367
; 				}
	xjmp L24
L23:
	.dbline 369
; 				else
; 				{
	.dbline 370
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 371
; 				}
L24:
	.dbline 372
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 375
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
	.dbline 376
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 379
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 381
; 				
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L25
X6:
	.dbline 382
; 				{
	.dbline 383
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 384
; 				}
	xjmp L26
L25:
	.dbline 386
; 				else
; 				{
	.dbline 387
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 388
; 				}
L26:
	.dbline 389
; 				DCLKPORT |= DCLKPIN;
	sbi 0x2,3
	.dbline 392
; 				
; 				// PROGRAM 7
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
	.dbline 393
; 				bit = bit & 0x1;
	movw R24,R14
	andi R24,1
	andi R25,0
	movw R14,R24
	.dbline 396
; 		
; 					// Dump to ASDI and insert a positive edge pulse at the same time 
; 				DCLKPORT &= ~DCLKPIN;
	cbi 0x2,3
	.dbline 397
; 				if (bit == 1)
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L27
X7:
	.dbline 398
; 				{
	.dbline 399
; 	   			   ASDIPORT |= ASDIPIN;
	sbi 0x2,2
	.dbline 400
; 				}
	xjmp L28
L27:
	.dbline 402
; 				else
; 				{
	.dbline 403
; 	 				ASDIPORT &= ~ASDIPIN;
	cbi 0x2,2
	.dbline 404
; 				}
L28:
	.dbline 405
; 				DCLKPORT |= DCLKPIN;	
	sbi 0x2,3
	.dbline 408
; 			//arrayCounter++; 
; 		// END OF BYTE PROGRAM LOOP
; 		}
L10:
	.dbline 268
	movw R24,R10
	adiw R24,1
	movw R10,R24
L12:
	.dbline 268
	ldd R0,y+22
	ldd R1,y+23
	cp R10,R0
	cpc R11,R1
	brge X10
	xjmp L9
X10:
X8:
	.dbline 411
; 		
; 		// READ STATUS REGISTER AND POLL 'WRITE IN PROGRESS' BIT
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 412
; 		atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 413
; 		asProgramByteMsb( AS_READ_STATUS );		
	ldi R16,5
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 414
; 		asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	xjmp L30
L29:
	.dbline 417
; 
; 		while((StatusReg & 0x01))
; 		{
	.dbline 418
; 			WDR();
	wdr
	.dbline 419
; 			asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	.dbline 420
; 		}
L30:
	.dbline 416
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,0
	rjmp L29
X9:
	.dbline 421
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L8:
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
	.dbsym l bytesPerPage 22 I
	.dbsym r pageCount 10 I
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
	.dbline 436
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
	.dbline 437
; 	int status =0;
	clr R10
	clr R11
	.dbline 438
; 	int StatusReg =0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 441
; 
; 	//=========== Bulk erase command Start ===========//
; 	atmelWrite(&NCSPORT, NCSPIN, 0);	
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 442
; 	asProgramByteMsb( AS_WRITE_ENABLE );
	ldi R16,6
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 443
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 444
; 	atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 445
; 	asProgramByteMsb( AS_ERASE_BULK );
	ldi R16,199
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 446
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 447
; 	atmelWrite( &NCSPORT, NCSPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 449
; 	
; 	asProgramByteMsb( AS_READ_STATUS );
	ldi R16,5
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 452
; 
; 	//Erase in proress	
; 	asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	xjmp L34
L33:
	.dbline 454
; 	while((StatusReg & 0x01))
; 	{
	.dbline 455
; 		WDR();
	wdr
	.dbline 456
; 		asReadByteMsb(&StatusReg);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteMsb
	.dbline 457
; 	}
L34:
	.dbline 453
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,0
	rjmp L33
X11:
	.dbline 460
; 	//Erase End
; 
; 	atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r status 10 I
	.dbsym l StatusReg 2 I
	.dbend
	.area lit(rom, con, rel)
L37:
	.byte 0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0
	.area text(rom, con, rel)
	.dbfile H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.c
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
	.dbline 484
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
	.dbline 486
; 	//=========== Readback Program command Start=========//
; 	int		status=1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 488
; 	int     i;
; 	char     stored_byte[256] ={0};
	ldi R24,<L37
	ldi R25,>L37
	movw R30,R28
	adiw R30,4
	ldi R16,256
	ldi R17,1
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgncblkx
	.dbline 489
; 	int     one_byte = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 490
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
	.dbline 492
; 	
; 	atmelWrite( &NCSPORT, NCSPIN, 0 ); //added by plo
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 495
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
	.dbline 496
; 	asProgramByteMsb( AS_READ_BYTES );
	ldi R16,3
	ldi R17,0
	xcall _asProgramByteMsb
	.dbline 497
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
	.dbline 498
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
	.dbline 499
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
	.dbline 503
; 
; 		// START READING DATA IN PAGE, ONE BYTE AT A TIME, AND COMPARE IT TO alteraConfigData[] Array
; 		// make status=0 when there is a discrepancy else status=1.
; 		for(i=0; i<pageSize; i++)
	clr R12
	clr R13
	xjmp L41
L38:
	.dbline 504
; 		{
	.dbline 506
; 			// read one byte from the EPCS
; 			   asReadByteLsb(&one_byte);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _asReadByteLsb
	.dbline 507
; 			   stored_byte[i]=one_byte;
	movw R24,R28
	adiw R24,4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,y+2
	ldd R3,y+3
	std z+0,R2
	.dbline 509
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
	breq L42
X12:
	.dbline 510
; 			{
	.dbline 511
; 				status = 0;
	clr R10
	clr R11
	.dbline 512
; 				break;
	xjmp L40
L42:
	.dbline 514
; 			}
; 			WDR();
	wdr
	.dbline 515
; 		}
L39:
	.dbline 503
	movw R24,R12
	adiw R24,1
	movw R12,R24
L41:
	.dbline 503
	movw R30,R28
	subi R30,238  ; addi 274
	sbci R31,254
	ldd R0,z+0
	ldd R1,z+1
	cp R12,R0
	cpc R13,R1
	brlt L38
X13:
L40:
	.dbline 517
; 		
; 		atmelWrite( &NCSPORT, NCSPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 520
; 		
; 		//=========== Readback Program command End==========//
; 		return status;
	mov R16,R10
	.dbline -2
L36:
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
	.dbline 537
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
	.dbline 538
; 	int	bit = 0;
	clr R22
	clr R23
	.dbline 539
; 	int i = 0;
	.dbline 540
; 	int status = 0;
	clr R12
	clr R13
	.dbline 543
; 	
; 	// write from LSB to MSB 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L45:
	.dbline 544
; 	{
	.dbline 545
; 		bit = one_byte >> i;
	movw R18,R20
	movw R16,R10
	xcall asr16
	movw R22,R16
	.dbline 546
; 		bit = bit & 0x1;
	andi R22,1
	andi R23,0
	.dbline 549
; 		
; 		// Dump to DATA0 and insert a positive edge pulse at the same time 
; 		atmelWrite( &DCLKPORT, DCLKPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 550
; 		atmelWrite( &ASDIPORT, ASDIPIN, bit );
	std y+1,R23
	std y+0,R22
	ldi R18,4
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 551
; 		atmelWrite( &DCLKPORT, DCLKPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,8
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 552
; 	}
L46:
	.dbline 543
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 543
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L45
X14:
	.dbline -2
L44:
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
	.dbline 569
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
	.dbline 570
; 	int status = 0;
	clr R10
	clr R11
	.dbline 571
; 	int data_byte = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 574
; 
; 	//Convert MSB to LSB before programming
; 	asLsbToMsb(&one_byte, &data_byte);
	movw R18,R28
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _asLsbToMsb
	.dbline 577
; 	
; 	//After conversion, MSB will goes out first
; 	asProgramByteLsb(data_byte); 
	ldd R16,y+0
	ldd R17,y+1
	xcall _asProgramByteLsb
	.dbline -2
L49:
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
	.dbline 594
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
	.dbline 595
; 	int	bit = 0;
	clr R12
	clr R13
	.dbline 596
; 	int mask = 0x01;
	ldi R22,1
	ldi R23,0
	.dbline 598
; 	int i;
; 	int status = 0;
	clr R14
	clr R15
	.dbline 600
; 
; 	*one_byte = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 603
; 	
; 	// read from from LSB to MSB 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L51:
	.dbline 604
; 	{
	.dbline 606
; 		// Dump to DATA0 and insert a positive edge pulse at the same time 
; 		atmelWrite( &DCLKPORT, DCLKPIN, 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 607
; 		atmelWrite( &DCLKPORT, DCLKPIN, 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,8
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelWrite
	.dbline 608
; 		bit = atmelReadPin( &DATAOUTPORT, DATAOUTPIN);
	ldi R18,32
	ldi R19,0
	ldi R16,34
	ldi R17,0
	xcall _atmelReadPin
	movw R12,R16
	.dbline 610
; 
; 		if (bit!=0) //if bit is true
	cpi R16,0
	cpc R16,R17
	breq L55
X15:
	.dbline 611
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
L55:
	.dbline 612
; 	}
L52:
	.dbline 603
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 603
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L51
X16:
	.dbline -2
L50:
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
	.dbline 629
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
	.dbline 630
; 	int status = 0;
	clr R12
	clr R13
	.dbline 631
; 	int data_byte = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 633
; 
; 	asReadByteLsb(&data_byte);
	movw R16,R28
	xcall _asReadByteLsb
	.dbline 636
; 
; 	//After conversion, MSB will come in first
; 	asLsbToMsb(&data_byte, one_byte);
	movw R18,R10
	movw R16,R28
	xcall _asLsbToMsb
	.dbline -2
L57:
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
	.dbline 653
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
	.dbline 658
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
	.dbline 661
; 	
; 
; 	for ( i = 0; i < 8; i++ )
	clr R20
	clr R21
L59:
	.dbline 662
; 	{	
	.dbline 663
; 		temp = *in_byte >> i;
	movw R30,R12
	ldd R16,z+0
	ldd R17,z+1
	movw R18,R20
	xcall asr16
	movw R22,R16
	.dbline 664
; 		mask = 0x80 >> i;
	ldi R16,128
	ldi R17,0
	movw R18,R20
	xcall asr16
	movw R14,R16
	.dbline 666
; 		
; 		if(temp & 0x01)	//if lsb is set inbyte, set msb for outbyte
	sbrs R22,0
	rjmp L63
X17:
	.dbline 667
; 		{
	.dbline 668
; 			*out_byte |= mask;
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	or R2,R16
	or R3,R17
	std z+1,R3
	std z+0,R2
	.dbline 669
; 		}
L63:
	.dbline 671
; 
; 	}
L60:
	.dbline 661
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 661
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L59
X18:
	.dbline -2
L58:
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
