#ifndef __ADC_H
#define __ADC_H

// CONSTANTS

#define WAIT					   0
#define READ					   1
#define RESET					   2
#define AD_CONVERTER_CONSTANT	   1000
#define COUNTER_CONSTANT		   100

//from ADC.c

extern unsigned int ad_result;
extern unsigned char ad_flag;
extern unsigned int ad_counter;
extern unsigned char counter;
extern void AD_CONVERTER_RESULT(void);
extern unsigned char ADDRESS_TABLE(unsigned int raw_data);
extern void adc_init(void);
extern void AD_CONVERTER_SETUP(void);
extern unsigned char ad_result_upper, ad_result_lower;
extern unsigned char ad_result_upper, ad_result_lower;
extern unsigned char slot_address;

#endif
