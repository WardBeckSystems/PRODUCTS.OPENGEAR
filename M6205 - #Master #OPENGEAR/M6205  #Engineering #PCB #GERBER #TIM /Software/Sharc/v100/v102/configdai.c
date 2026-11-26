#include <sru.h>
#include <def21262.h>

// This function will setup the SRU Registers
void InitDAI()
{
	// Enable pull-up resistors on unused DAI pins, dip switches,inputs
	* (volatile int *)DAI_PIN_PULLUP = 0xfffff;

///////////////////////////////////////////////////////////////////	
//FLAGS 
//dip switch in
	//Generating Code for connecting : PIN1 to FLAG10 DIP SWITCH 1
	SRU (LOW, PBEN01_I); 	//low = input only
	SRU (DAI_PB01_O, FLAG10_I); 


	//Generating Code for connecting : PIN2 to FLAG11 DIP SWITCH 2
	SRU (LOW, PBEN02_I); 
	SRU (DAI_PB02_O, FLAG11_I); 


	//Generating Code for connecting : PIN3 to FLAG12 DIP SWITCH 3
	SRU (LOW, PBEN03_I); 
	SRU (DAI_PB03_O, FLAG12_I); 

	//Generating Code for connecting : PIN4 to FLAG13 DIP SWITCH 4
	SRU (LOW, PBEN04_I); 
	SRU (DAI_PB04_O, FLAG13_I); 
//////////////	
	
	//Generating Code for connecting : PIN14 LOW for CS8416 reset
	SRU (HIGH, PBEN14_I); 
	SRU (LOW,DAI_PB14_I); //in reset
	
///////////////////////////////////////////////////////////////////
//Sport0 Audio in/out	

	//Generating Code for connecting : PIN8 to SPORT1_CLK_I
	SRU (LOW, PBEN08_I); 
	SRU (DAI_PB08_O, SPORT1_CLK_I); 

	//Generating Code for connecting : PIN9 to SPORT1_FS_I
 	SRU (LOW, PBEN09_I); 
	SRU (DAI_PB09_O, SPORT1_FS_I); 
	
	//Generating Code for connecting : PIN10 to SPORT1_DA_I
	SRU (LOW, PBEN10_I); 
	SRU (DAI_PB10_O, SPORT1_DA_I); 
	
	//Generating Code for connecting : SPORT0_DA_O to PIN17  
	SRU (HIGH, PBEN17_I); 
	SRU (SPORT0_DA_O,DAI_PB17_I); 		
	
	//Generating Code for connecting : SPORT0_FS to PIN19
	SRU (HIGH , PBEN19_I); 
	SRU (SPORT1_FS_O,DAI_PB19_I); 		
	//SRU (DAI_PB19_O, SPORT0_FS_I); 
	SRU (SPORT1_FS_O, SPORT0_FS_I); 
	
	//Generating Code for connecting : SPORT0_CLK to PIN18
 	SRU (HIGH, PBEN18_I); 
	SRU (SPORT1_CLK_O,DAI_PB18_I); 		
	//SRU (DAI_PB18_O, SPORT0_CLK_I); 
	SRU (SPORT1_CLK_O, SPORT0_CLK_I); 
	
//////////////////////////////////////////////////////////////////
//Sport2/3 CS8416 control	

	//Master is Sport2
	//Generating Code for connecting : PIN11 to SPORT2_DA_I
	SRU (LOW, PBEN11_I); 
	SRU (DAI_PB11_O, SPORT3_DA_I); 	//RX data

	//Generating Code for connecting : SPORT2_CLK_O to PIN12
 	SRU (LOW, PBEN12_I); 
	//SRU (SPORT2_CLK_O,DAI_PB12_I); 	// SCLK sport 2 out
	//SRU (DAI_PB12_O, SPORT3_CLK_I); 
	SRU (DAI_PB12_O, SPORT3_CLK_I); 	// SCLK sport 2 out
	SRU (SPORT3_CLK_O, SPORT2_CLK_I); 
			
	//Generating Code for connecting : SPORT2_DA_O to PIN13  
	SRU (HIGH, PBEN13_I); 
	SRU (SPORT2_DA_O,DAI_PB13_I); 	//TX data
	
	//Generating Code for connecting : SPORT2_FS_O  to PIN15
	SRU (LOW, PBEN15_I); 
	//SRU (SPORT2_FS_O,DAI_PB15_I); 	//FSYNCH sport2 out
	//SRU (DAI_PB15_O, SPORT3_FS_I); 
	SRU (DAI_PB15_O, SPORT3_FS_I); 
	SRU (SPORT3_FS_O, SPORT2_FS_I); 	//FSYNCH sport2 out
	
	//Generating Code for connecting : SPORT2_DA_O to PIN13  
	SRU (HIGH, PBEN16_I); 
	SRU (SPORT2_FS_O,DAI_PB16_I); 	//TX data

	//Generating Code for connecting : SPORT2_DA_O to PIN13  
	SRU (HIGH, PBEN20_I); 
	SRU (SPORT2_CLK_O,DAI_PB20_I); 	//TX data

////////////////////////////////////////////////////////////////////	
	}
	

