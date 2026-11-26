#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "dolby.h"

unsigned char reset_552 = 0xFF;
unsigned char Dolby_card_installed = YES;
unsigned char Dolby_card_status = NO;
unsigned char dolby_counter = 0;
unsigned char pDolby_card_installed = 0xFF;

unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
unsigned char dialnorm_settings = 0xFF;
unsigned char prologic_disable = YES;

void RESET_DOLBY(void);
void DOLBY_DECODER_STATUS(void);

/******************************************/
void RESET_DOLBY(void)
{
 if (Dolby_card_status == ERROR){ 
    if (dolby_counter <= (LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   dolby_counter++;			  // increment counter
	else{
    	Dolby_card_installed = NO;	  	  // system is not locked
		dolby_counter = 0;
		}
	}
 
 else if (Dolby_card_status == OK){ 
	Dolby_card_installed = YES;	  	 //system is locked
 	}

 else{ 
  	Dolby_card_installed = YES;	  	// system is locked
	dolby_counter = 0;	  		//restart counter
	}	
}
/*******************************************/
void DOLBY_DECODER_STATUS(void)
{
 Dolby_card_status = ERROR;
 if ((DOLBY_INSTALLED) != NO)
   Dolby_card_status = OK;
   
 RESET_DOLBY();
}
