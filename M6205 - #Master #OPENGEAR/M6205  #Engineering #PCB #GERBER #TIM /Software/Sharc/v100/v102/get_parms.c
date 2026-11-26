

#include "def2126x.h"
#include <sru.h>
/////////////////////////////////////////
unsigned int FLAG_REG;
unsigned int  get_parms (void) ;

unsigned int  get_parms (void)
{
static 	unsigned int atmel_data_in;

	int     k;
	long *pSRU_PIN2= (long*)SRU_PIN2;
//latch_enable;
/*	
	FLAG_REG=(*(pSRU_PIN2));
	FLAG_REG=FLAG_REG	|0x40;//set LE
	*(pSRU_PIN2)=FLAG_REG;
	
	FLAG_REG=(*(pSRU_PIN2))&(~0x40);//clr LE
	*(pSRU_PIN2)=FLAG_REG;
	
//	atmel_data_in=0;

	for(k=0;k < 31;k++) 
		{
				asm("r0=FLAGS;dm(_FLAG_REG)=r0;");
				FLAG_REG=FLAG_REG&FLG15;
			if (FLAG_REG!=0)//0x400=pin11
				{
				atmel_data_in=atmel_data_in|1;
				}
	
			
				
	FLAG_REG=(*(pSRU_PIN2));
	FLAG_REG=FLAG_REG|0x1000;//set clk
	*(pSRU_PIN2)=FLAG_REG;
	
	FLAG_REG=(*(pSRU_PIN2))&(~0x1000);//clr clk
	*(pSRU_PIN2)=FLAG_REG;	
	atmel_data_in=atmel_data_in<<1;
		}
	
		if (atmel_data_in!=0x0100280a)
		FLAG_REG=0;
		*/
return(atmel_data_in);
}

 
 
