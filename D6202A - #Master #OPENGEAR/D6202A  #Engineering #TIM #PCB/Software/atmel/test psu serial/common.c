#include "common.h"

unsigned char ISOLATE_ONES_DIGIT(int raw_data);
unsigned char ISOLATE_TENS_DIGIT(int raw_data);
unsigned char ISOLATE_HUNDREDS_DIGIT(int raw_data);



/*************************************************************/
unsigned char ISOLATE_ONES_DIGIT(int raw_data)
{
 int ones, temp;
 int hund, tens;
 
 //if (raw_data < 0)						 // if negative number
 //	temp = raw_data * (-1);
 
 //raw_data &= ~BIT7;
 
 hund = raw_data/100;
 tens = (raw_data/10) - (hund*10);
 
 ones = raw_data - ((hund*100) + (tens*10));  // isolate for ones digit
	
return ones;
}
/*************************************************************/
unsigned char ISOLATE_TENS_DIGIT(int raw_data)
{
 int tens, temp;
 int temp1, temp2;
 
 //if (raw_data < 0)						 // if negative number
 //	temp = raw_data * (-1);
 
 //raw_data &= ~BIT7;
 
 temp1 = raw_data/10;
 temp2 = raw_data/100;
 
 tens = temp1 - (temp2*10);		   			 // isolate for tens digit

return tens;
}

/*************************************************************/
unsigned char ISOLATE_HUNDREDS_DIGIT(int raw_data)
{
 int hund;
 int temp;
 
 //if (raw_data < 0)						 // if negative number
 //	temp = raw_data * (-1);
	
 //raw_data &= ~BIT7;
 
 hund = raw_data/100;		   			 // isolate for hund digit

return hund;
}
