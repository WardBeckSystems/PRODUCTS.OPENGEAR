	.module as.c
	.area text(rom, con, rel)
	.dbfile H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.c
	.dbfunc e asMain _asMain fV
	.even
_asMain::
	.dbline -1
	.dbline 39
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
; #include "common.h"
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
	.dbline 46
;  	 //int page = 0, bal_byte=0, byte_per_page=256, i=0, j=0;
; 	 //unsigned char status=1;
; 	 //long int file_size;
; 	 //char dataArrayCopy[256] = {0x00};
; 	 //char *data;
; 	 
; 	 asInit();
	xcall _asInit
	.dbline 47
; 	 asProgramStart();
	xcall _asProgramStart
	.dbline 48
; 	 asBulkErase();
	xcall _asBulkErase
	.dbline 49
; 	 asPageProgramStart();
	xcall _asPageProgramStart
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e asPageProgramStart _asPageProgramStart fV
	.even
_asPageProgramStart::
	.dbline 0 ; func end
	ret
	.dbend
