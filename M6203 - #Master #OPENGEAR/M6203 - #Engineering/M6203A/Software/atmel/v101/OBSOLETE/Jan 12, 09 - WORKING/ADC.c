// ADC.C

//#include <iom128v.h>
//#include <ioCAN128v.h>
//#include <macros.h>
#include "common.h"
//#include "paramdef.h"
//#include "OpenGear.h"
//#include "CANmsg.h"
//#include "ADC.h"


unsigned int ad_result = 0;
unsigned char ad_flag = READ;
unsigned int ad_counter = AD_CONVERTER_CONSTANT;
unsigned char counter = COUNTER_CONSTANT;
unsigned char ad_result_upper, ad_result_lower;

/* AD CONVERTER */

void AD_CONVERTER_RESULT(void);
unsigned char ADDRESS_TABLE(unsigned int raw_data);
void adc_init(void);
void AD_CONVERTER_SETUP(void);


/**************************************************************/
//ADC initialize
// Conversion time: 104uS
void adc_init(void)
{
 ADCSRA = 0x00; //disable adc
 ADMUX = 0x00; //select adc input 0
 ACSR  = 0x80;
 ADCSRA = 0xC6;
}
/*//ADC initialize
// Conversion time: 52uS
void adc_init(void)
{
 ADCSRA = 0x00; //disable adc
 ADMUX = 0x00; //select adc input 0
 ACSR  = 0x80;
 ADCSRA = 0xE5;
}*/

/*****************************************************/
//   A-to-D CONVERTER SUBROUTINES
/*****************************************************/
void AD_CONVERTER_RESULT(void)
{
 //unsigned char ad_result_upper, ad_result_lower;
 
 if ((ADCSRA & BIT6) == 0){	   // IS CONVERSION IS COMPLETE
 	ad_result_lower = ADCL;
	ad_result_upper = ADCH;
	
	ad_result = ad_result_upper;
	ad_result = ad_result << 8;
	ad_result = ad_result | ad_result_lower;
	ad_flag = WAIT;
	counter--;
	}
 else
 	NOP();
	
}
/*****************************************************/
void AD_CONVERTER_SETUP(void)
{
 if (ad_flag == READ){
 	AD_CONVERTER_RESULT();
	}
 else if (ad_flag == WAIT){
// 	if (ad_counter != 0){
//	   ad_counter--;
//	   }
//	else{
	wait(3000);
	wait(3000);
	   ad_flag = RESET;
	   ad_counter = AD_CONVERTER_CONSTANT;
//	   }
	}
 else if (ad_flag == RESET){
 	//ADCSRA = 0x00; 	 //disable adc
 	//ADMUX = 0x00; 	 //select adc input 0
 	//ACSR  = 0x80;
 	//ADCSRA = 0xC6;
	ADCSRA |= BIT6;
	ad_flag = READ;
	}
 else{
 	  ad_flag = WAIT;
	  }
}
/*****************************************************/
// COMMON SUBROUTINES
/*****************************************************/
#ifndef MF6220
unsigned char ADDRESS_TABLE(unsigned int raw_data)
{
 unsigned char result = 0;
 
 if ((raw_data > 1011) && (raw_data <= 1023)){
 	result = 1;
	}
 else if ((raw_data > 980) && (raw_data <= 1011)){
 	result = 2;
	}
 else if ((raw_data > 948) && (raw_data <= 980)){
 	result = 3;
	}
 else if ((raw_data > 915) && (raw_data <= 948)){
 	result = 4;
	}
 else if ((raw_data > 883) && (raw_data <= 915)){
 	result = 5;
	}
 else if ((raw_data > 851) && (raw_data <= 883)){
 	result = 6;
	}
 else if ((raw_data > 820) && (raw_data <= 851)){
 	result = 7;
	}
 else if ((raw_data > 788) && (raw_data <= 820)){
 	result = 8;
	}
 else if ((raw_data > 755) && (raw_data <= 788)){
 	result = 9;
	}
 else if ((raw_data > 725) && (raw_data <= 755)){
 	result = 10;
	}
 else if ((raw_data > 692) && (raw_data <= 725)){
 	result = 11;
	}
 else if ((raw_data > 658) && (raw_data <= 692)){
 	result = 12;
	}
 else if ((raw_data > 629) && (raw_data <= 658)){
 	result = 13;
	}
 else if ((raw_data > 593) && (raw_data <= 629)){
 	result = 14;
	}
 else if ((raw_data > 563) && (raw_data <= 593)){
 	result = 15;
	}
 else if ((raw_data > 532) && (raw_data <= 563)){
 	result = 16;
	}
 else if ((raw_data > 502) && (raw_data <= 532)){
 	result = 17;
	}
 else if ((raw_data > 471) && (raw_data <= 502)){
 	result = 18;
	}
 else if ((raw_data > 435) && (raw_data <= 471)){
 	result = 19;
	}
 else if ((raw_data > 406) && (raw_data <= 435)){
 	result = 20;
	}
 else
 	 result = 21;
	 
 return result;
}
#endif
#ifdef MF6220
unsigned char ADDRESS_TABLE(unsigned int raw_data)
{
 unsigned char result = 0;
 
 if ((raw_data > 672) && (raw_data <= 705)){
 	result = 1;
	}
 else if ((raw_data > 992) && (raw_data <= 1024)){
 	result = 2;
	}
 else if ((raw_data > 637) && (raw_data <= 672)){
 	result = 3;
	}
 else if ((raw_data > 960) && (raw_data <= 992)){
 	result = 4;
	}
 else if ((raw_data > 609) && (raw_data <= 637)){
 	result = 5;
	}
 else if ((raw_data > 928) && (raw_data <= 960)){
 	result = 6;
	}
 else if ((raw_data > 572) && (raw_data <= 609)){
 	result = 7;
	}
 else if ((raw_data > 896) && (raw_data <= 928)){
 	result = 8;
	}
 else if ((raw_data > 543) && (raw_data <= 572)){
 	result = 9;
	}
 else if ((raw_data > 862) && (raw_data <= 896)){
 	result = 10;
	}
 else if ((raw_data > 512) && (raw_data <= 543)){
 	result = 11;
	}
 else if ((raw_data > 831) && (raw_data <= 862)){
 	result = 12;
	}
 else if ((raw_data > 481) && (raw_data <= 512)){
 	result = 13;
	}
 else if ((raw_data > 799) && (raw_data <= 831)){
 	result = 14;
	}
 else if ((raw_data > 450) && (raw_data <= 481)){
 	result = 15;
	}
 else if ((raw_data > 768) && (raw_data <= 799)){
 	result = 16;
	}
 else if ((raw_data > 414) && (raw_data <= 450)){
 	result = 17;
	}
 else if ((raw_data > 735) && (raw_data <= 768)){
 	result = 18;
	}
 else if ((raw_data > 705) && (raw_data <= 735)){
 	result = 19;
	}
 else if ((raw_data > 385) && (raw_data <= 414)){
 	result = 20;
	}
 else
 	 //result = 0;
	 result = 21;

 return result;
}
#endif
