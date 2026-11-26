#include <ioCAN128v.h>
#include <macros.h>
#include "Self_Programming.h"

unsigned char ReadFlashByte(long int flashAdr);
unsigned char ReadFlashPage(long int flashStartAdr, unsigned char *pucDataPage);
unsigned char VerifyFlashPage(long int flashStartAdr, unsigned char *pucDataPage);
unsigned char WriteFlashByte(long int flashAdr, unsigned char ucData);
unsigned char WriteFlashPage(long int flashStartAdr, unsigned char *pucDataPage);
unsigned char FlashRecovery(void);
void Do_Spm(unsigned char spmcrtemp);

//#pragma text:bootloader
/******************************************************/
// z is the address pointer
// y is the data pointer
unsigned char VerifyFlashPage(long int flashStartAdr, unsigned char *pucDataPage)
{
 
 int StartMemoryAdr;
 
 int iCounter = 0;
 unsigned char spmcrval = 0;
 unsigned char AddressLo, AddressHigh;
 
 
 while ((SPMCSR & RWWSB_BIT) == 0)  // wait for previous SPM complete
 	WDR();
 
 //Re-enable the RWW section
 spmcrval = 0;
 spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
 Do_Spm(spmcrval);
 
 //find starting address
 StartMemoryAdr = flashStartAdr = 0xFFFF;
 AddressLo = flashStartAdr & 0xFF;
 AddressHigh = (flashStartAdr & 0xFF00) >> 8;
 RAMPZ = flashStartAdr & BIT8;
   
 ZREGH = AddressHigh;  //THE PAGE NUMBER
 ZREGL = AddressLo;    //THE BYTE ADDRESS
 
 while (iCounter < PAGESIZEB){
 	asm("lpm r0, Z+");			//(load program memory R1:R0)
	if ((YREGL != pucDataPage[iCounter]) || (YREGH != pucDataPage[iCounter+1]))
	   return ERROR;
	
	ZREGL = ZREGL + 2; 			//increment flash memory address
	
	iCounter = iCounter + 2;    //increment counter
	}
 
 while ((SPMCSR & RWWSB_BIT) == 0)  // wait for previous SPM complete
 	WDR();
 
 //Re-enable the RWW section
 spmcrval = 0;
 spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
 Do_Spm(spmcrval);

 return OK;
}
/******************************************************/
// z is the address pointer
// y is the data pointer
unsigned char WriteFlashPage(long int flashStartAdr, unsigned char *pucDataPage)
{
 
 int StartMemoryAdr;
 
 int iCounter = 0;
 unsigned char spmcrval = 0;
 unsigned char AddressLo, AddressHigh;
 
 // Page Erase
 spmcrval = 0;
 spmcrval |= ((PGERS_BIT) | (SPMEN_BIT)); 
 Do_Spm(spmcrval);
 
 //Re-enable the RWW section
 spmcrval = 0;
 spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
 Do_Spm(spmcrval);
 
 //find starting address
 StartMemoryAdr = flashStartAdr = 0xFFFF;
 AddressLo = flashStartAdr & 0xFF;
 AddressHigh = (flashStartAdr & 0xFF00) >> 8;
 RAMPZ = flashStartAdr & BIT8;
   
 ZREGH = AddressHigh;  //THE PAGE NUMBER
 ZREGL = AddressLo;    //THE BYTE ADDRESS
 
 while (iCounter < PAGESIZEB){
 	
	//load data into data pointer
	YREGL = pucDataPage[iCounter];
	YREGH = pucDataPage[iCounter+1];
		
 	//Store data in temporary buffer
	spmcrval = 0;
 	spmcrval |= (SPMEN_BIT);
 	Do_Spm(spmcrval);
 
 	ZREGL = ZREGL + 2; 		//increment flash memory address
	
	iCounter = iCounter + 2;  //increment counter
	}
	
 ZREGL = 0;  //reset byte address to zero
 
 //execute page write
 spmcrval = 0;
 spmcrval |= ((PGWRT_BIT) | (SPMEN_BIT));
 Do_Spm(spmcrval);
 
 while ((SPMCSR & RWWSB_BIT) == 0)  // wait for previous SPM complete
 	WDR();
 
 //Re-enable the RWW section
 spmcrval = 0;
 spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
 Do_Spm(spmcrval);
 
 // verify flash memory
 VerifyFlashPage(flashStartAdr, pucDataPage);
	
 return OK;
}
/******************************************************/
void Do_Spm(unsigned char spmcrtemp)
{
 unsigned char status_temp;
 
 while ((SPMCSR & SPMEN_BIT) != 0)  // wait for previous SPM complete
 	WDR();
	
 status_temp = STATUSREG;  //disable interrupts if enabled, store status
 CLI();
	
 while ((EECR & EEWE_BIT) != 0) //wait for no EEPROM write access to be present
    WDR();
	 
 SPMCSR = spmcrtemp;	//store to SRAM(SPMCR)
 asm("spm");			//(store program memory R1:R0)
	
 //restore SREG (to enable interrupts if originally enabled)
 STATUSREG = status_temp;
 SEI();
}

/******************************************************/
//#pragma text:text
