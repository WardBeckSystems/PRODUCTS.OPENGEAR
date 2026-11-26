// D6207A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CAN.h"
#include "Dashboard.h"

/**************************************************************/
//    VARIABLES
/**************************************************************/
unsigned char dip_switch_enabled = NO;

unsigned char group_sel1 = 0, group_sel2 = 0;
unsigned char cascade=0, aes1_output=1, aes2_output=2, aes3_output=1, aes4_output=2;
unsigned char aes5_output=1, aes6_output=2, aes7_output=1, aes8_output=2;
unsigned char active = INPUT1, pactive;
unsigned char external_secondary_audio = NO;

unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = NO;
unsigned char sdi_format=0, aes1_lock=0, aes2_lock=0, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;

unsigned char paes1_lock = 0xFF;
unsigned char paes2_lock = 0xFF;
unsigned char paes3_lock = 0xFF;
unsigned char paes4_lock = 0xFF;
unsigned char paes5_lock = 0xFF;
unsigned char paes6_lock = 0xFF;
unsigned char paes7_lock = 0xFF;
unsigned char paes8_lock = 0xFF;
unsigned char psdi_format = 0xFF;
unsigned char pgroup_sel1 = 0xFF;
unsigned char pgroup_sel2 = 0xFF;
unsigned char audio1, audio2;
unsigned char save_settings;
unsigned char signal_status_change = NO;
unsigned char bypass4 = 0x80, bypass3 = 0x40, bypass2 = 0x20, bypass1 = 0x0;
unsigned char altera_aes4_input = 0x03;
unsigned char altera_aes3_input_MSB = 0x00;
unsigned char altera_aes3_input_LSB = 0x02;
unsigned char altera_aes2_input = 0x01;
unsigned char altera_aes1_input = 0x00;
unsigned char altera_audio_input = CAT2;
unsigned char altera_reference_input = RMCK2;

unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;

unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
unsigned char AUDIO1=0, AUDIO2=0;
unsigned char compressed_set = NO, compressed_set2 = NO;
unsigned char DD_located = NO;
unsigned char E_located = NO;

/***************************************************************/
//    PROTOTYPES
/***************************************************************/
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
void ALTERA_read(void);
void ALTERA_SORT(void);
void ALTERA_TRANSLATE_UART0(void);

extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;
							
/*****************************************************************/
void ALTERA_SORT(void)
{
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = 0;
 ALTERA_BUFFER_out[1] = 0;
 ALTERA_BUFFER_out[2] = 0;
 ALTERA_BUFFER_out[3] = 0;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = 0;
 ALTERA_BUFFER_out[7] = 0;
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = 0;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = 0;
 ALTERA_BUFFER_out[13] = 0;
 ALTERA_BUFFER_out[14] = 0;
 ALTERA_BUFFER_out[15] = 0;
 
 // 32 BITS (REG 5)	  		RESERVED
 ALTERA_BUFFER_out[16] = 0;
 ALTERA_BUFFER_out[17] = 0;
 ALTERA_BUFFER_out[18] = 0;
 ALTERA_BUFFER_out[19] = 0;
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = 0;
 ALTERA_BUFFER_out[21] = 0;
 ALTERA_BUFFER_out[22] = 0;
 ALTERA_BUFFER_out[23] = 0;
 
 // 32 BITS (REG 7)	  		RESERVED
 ALTERA_BUFFER_out[24] = 0;
 ALTERA_BUFFER_out[25] = 0;
 ALTERA_BUFFER_out[26] = 0;
 ALTERA_BUFFER_out[27] = 0;
 
 // 32 BITS (REG 8)	  	  	RESERVED
 ALTERA_BUFFER_out[28] = 0;
 ALTERA_BUFFER_out[29] = 0;
 ALTERA_BUFFER_out[30] = 0;
 ALTERA_BUFFER_out[31] = 0;
 
 // 32 BITS (REG 9)	  		RESERVED
 ALTERA_BUFFER_out[32] = 0;
 ALTERA_BUFFER_out[33] = 0;
 ALTERA_BUFFER_out[34] = 0;
 ALTERA_BUFFER_out[35] = 0;
 
 // 32 BITS (REG 10)	  	RESERVED
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = 0;
 
 // 32 BITS (REG 11)	  	RESERVED
 ALTERA_BUFFER_out[40] = 0;	
 ALTERA_BUFFER_out[41] = 0;	
 ALTERA_BUFFER_out[42] = 0;	
 ALTERA_BUFFER_out[43] = 0;	
 
 // 32 BITS (REG 12)	   	RESERVED
 ALTERA_BUFFER_out[44] = 0;	
 ALTERA_BUFFER_out[45] = 0; 
 ALTERA_BUFFER_out[46] = 0; 
 ALTERA_BUFFER_out[47] = 0;  
 
 // 32 BITS (REG 13)	   	RESERVED
 ALTERA_BUFFER_out[48] = 0;	
 ALTERA_BUFFER_out[49] = 0; 
 ALTERA_BUFFER_out[50] = 0; 
 ALTERA_BUFFER_out[51] = 0; 
 
 // 32 BITS (REG 14)	   	RESERVED
 ALTERA_BUFFER_out[52] = 0;	
 ALTERA_BUFFER_out[53] = 0; 
 ALTERA_BUFFER_out[54] = 0; 
 ALTERA_BUFFER_out[55] = 0; 
 
 // 32 BITS (REG 15)	   	RESERVED
 ALTERA_BUFFER_out[56] = 0; 
 ALTERA_BUFFER_out[57] = 0;	
 ALTERA_BUFFER_out[58] = 0; 
 ALTERA_BUFFER_out[59] = 0; 
 
 // 32 BITS (REG 16)	   	RESERVED
 ALTERA_BUFFER_out[60] = 0;  
 ALTERA_BUFFER_out[61] = 0;  
 ALTERA_BUFFER_out[62] = 0;  
 ALTERA_BUFFER_out[63] = 0;  
  
 // 32 BITS (REG 17)	   	RESERVED
 ALTERA_BUFFER_out[64] = 0; 
 ALTERA_BUFFER_out[65] = 0; 
 ALTERA_BUFFER_out[66] = 0; 
 ALTERA_BUFFER_out[67] = 0; 
 
 // 32 BITS (REG 18)   	 	RESERVED
 ALTERA_BUFFER_out[68] = 0;	
 ALTERA_BUFFER_out[69] = 0;	
 ALTERA_BUFFER_out[70] = 0; 
 ALTERA_BUFFER_out[71] = 0; 
 
 // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
 ALTERA_BUFFER_out[72] = 0; 
 ALTERA_BUFFER_out[73] = 0;
 ALTERA_BUFFER_out[74] = 0;
 ALTERA_BUFFER_out[75] = 0; 
 
  // 32 BITS (REG 20)   	ROUTING CONTROL 1
 // [76] bit 31-29 dialnorm_settings (111 disable, 001 enable), bit 28 reset_552 (0=reset), bit 27 prologic disable, bits 26 external secondary audio,bit 25 reserved, bit 24 Reference
 // [77] bits 23 type of downmix, 22-20 reserved, bits 19-17 reserved, bit 16 CAT552 input
 // [78] bit 15-8 reserved
 // [79] bits 7-6 reserved, 5-3 AES2, 2-0 AES1
 ALTERA_BUFFER_out[76] = (dialnorm_settings & 0xE0) | (reset_552 & 0x10) | (prologic_disable << 3) | (external_secondary_audio << 2) | altera_reference_input;		
 ALTERA_BUFFER_out[77] = (INVERT_DATA(downmix_type) << 7) | altera_audio_input;		
 ALTERA_BUFFER_out[78] = 0;		
 ALTERA_BUFFER_out[79] = (altera_aes2_input << 3) | altera_aes1_input; 		

}
/*****************************************************************/
void ALTERA_TRANSLATE_UART0(void)
{
 altera_reference_input = RMCK1;
 altera_aes4_input = 0;
 altera_aes3_input_MSB = 0;
 altera_aes3_input_LSB = 0;
 altera_aes2_input = 1;
 altera_aes1_input = 0;
 prologic_disable = YES;
 external_secondary_audio = NO;
	 
 if (mode == MODE2){    // Dual AES inputs w/ auto swap
   auto_swap = ENABLED;
   if (reference_sel == REF1){
  	altera_aes2_input = 2;
 	}
   else if (reference_sel == REF2){
    altera_aes2_input = 3;
 	}
   else if (reference_sel == AES2){
   	altera_aes2_input = 1;
 	}
  if (Dolby_card_installed == YES){
   if (compressed_set == YES){
   	  if ((aes1_led != PCM) && (AUDIO1 == YES)){
   	  	 altera_audio_input = CAT1;
	  	 altera_reference_input = RMCK1;
		 active = INPUT1;
	  	 }
   	  else if ((aes2_led != PCM) && (AUDIO2 == YES)){
   	  	 altera_audio_input = CAT2;
	  	 altera_reference_input = RMCK2;
		 active = INPUT2;
	  	 }
	   }
   else if (aes1_lock != NO_LOCK){
  	   //altera_audio_input = NO_CAT;
	   altera_audio_input = CAT1;
	   altera_reference_input = RMCK1;
	   active = INPUT1;
 	   }
   else if (aes2_lock != NO_LOCK){
  	   //altera_audio_input = NO_CAT;
	   altera_audio_input = CAT2;
	   altera_reference_input = RMCK2;
	   active = INPUT2;
 	   }
   else{
  	   //altera_audio_input = NO_CAT;
	   altera_audio_input = CAT1;
	   altera_reference_input = RMCK1;
	   active = INPUT1;
 	   }
   
   }

  else if (aes1_lock != NO_LOCK){
  	altera_audio_input = NO_CAT;
 	altera_reference_input = RMCK1;
	active = INPUT1;
 	}
  else if (aes2_lock != NO_LOCK){
  	altera_audio_input = NO_CAT;
 	altera_reference_input = RMCK2;
	active = INPUT2;
    }
  else{
    altera_audio_input = NO_CAT;
 	altera_reference_input = RMCK1;
	active = INPUT1;
    }
  }
 else if (mode == MODE3){  // Single AES input no src
 	 auto_swap = DISABLED;
  	 altera_audio_input = CAT1;  // AES1 is main input to CAT
  	 //altera_reference_input = RMCK2;
  	 //reference_sel = AES1;
	 altera_aes2_input = 0;
 	 altera_reference_input = RMCK1;
	 active = INPUT1;
  	 }
 else if (mode == MODE4){
 	 auto_swap = DISABLED;
  	 altera_audio_input = CAT1;  // AES1 is main input to CAT
  	 //altera_reference_input = RMCK2;
  	 //reference_sel = AES1;
	 altera_aes2_input = 0;
 	 altera_reference_input = RMCK1;
  	 external_secondary_audio = YES;
	 active = INPUT1;
	 if (reference_sel == REF1){
  	 	altera_aes2_input = 2;
 	 	}
  	 else if (reference_sel == REF2){
  	    altera_aes2_input = 3;
 	 	}
  	 else if (reference_sel == AES2){
  	 	altera_aes2_input = 1;
 	 	}
  	 else{
  	    reference_sel = AES1;
	 	altera_aes2_input = 0;
 	 	}
	 } 
 else{
  mode = MODE1; 
  auto_swap = DISABLED;
  altera_audio_input = CAT1;  // AES1 is main input to CAT
  altera_reference_input = RMCK2;
  active = INPUT1;
  if (reference_sel == REF1){
  	 altera_aes2_input = 2;
 	 if (aes2_lock == NO_LOCK)
	 	altera_reference_input = RMCK1;
  	 }
  else if (reference_sel == REF2){
  	 altera_aes2_input = 3;
 	 if (aes2_lock == NO_LOCK)
	 	altera_reference_input = RMCK1;
  	 }
  else if (reference_sel == AES2){
  	 altera_aes2_input = 1;
 	 if (aes2_lock == NO_LOCK)
	 	altera_reference_input = RMCK1;
  	 }
  else{
  	 reference_sel = AES1;
	 altera_aes2_input = 0;
 	 altera_reference_input = RMCK1;
  	 }
  }
  
		  
 if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
//     if ((dip_switches & BIT0) == 0)
	 	mode = MODE1;
//	 else
//	 	mode = MODE2;
	 
	 
	 if ((dip_switches & BIT1) == 0)
	 	dialnorm_enable = YES;
	 else
	 	dialnorm_enable = NO;
	
	 if ((dip_switches & BIT2) == 0)
	 	downmix_type = LTRT;
	 else
	 	downmix_type = LORO;
	 
/*	 if ((dip_switches & BIT3) == 0)
	 	reference_sel = AES2;
	 else{
     	if ((dip_switches & BIT4) == 0)
	 	   reference_sel = REF1;
	 	else
	 	   reference_sel = REF2;
		}*/
	 //reference_sel = (INVERT_DATA(dip_switches) & (BIT4|BIT3)) >> 3;
	 //reference_sel = reference_sel ^ (BIT1|BIT0);
	 reference_sel = 0;
	 if ((dip_switches & BIT3) == 0)
	   reference_sel += 2;
	 if ((dip_switches & BIT4) == 0)
	   reference_sel += 1;
	 if (reference_sel == 0)
	   reference_sel = AES2;
	
/*	 auto_swap = DISABLED;
	 if ((dip_switches & BIT5) == 0)
	 	auto_swap = ENABLED;*/
	 }

  if (reset_enable == NO){
   if ((dialnorm_enable != pdialnorm_enable) || (downmix_type != pdownmix_type)){
 	 pdialnorm_enable = dialnorm_enable;
	 pdownmix_type = downmix_type;
	 reset_552 = 0x00;
	 //NOP();
	 if (dialnorm_enable == YES){
 	    dialnorm_settings = 0;
	    }
 	 else{
	 	dialnorm_enable = NO;
		dialnorm_settings = (BIT7|BIT6|BIT5);
		}
     }
   else{
 	 reset_552 = 0xFF;
	 //NOP();
	 }
   }
}
/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
/***********************************************************************/
void PROCESS_AUDIO_FORMAT(void)
{
	unsigned char data, data1;
	//unsigned char compressed_set = NO;
	
	aes1_led = PCM;
	aes2_led = PCM;
	aes3_led = PCM;
	aes4_led = PCM;
	
	
	compressed_set = NO;
	compressed_set2 = NO;
	
	data = (ALTERA2 & (BIT5));  // if bit is set compressed audio is received
	if (data != 0){
	   aes1_led = COMPRESSED;
	   compressed_set = YES;
	   //cat_input1 = NO1-NO1;
	   data1 = (ALTERA2 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes1_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E) // looking for Dolby E Pc header SMPTE 337/8
	   	  aes1_led = DOLBY_E;
	   }
/*	 
	data = (ALTERA3 & (BIT7));	 // if bit is set compressed audio is received
	if (data != 0){
	   aes2_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes2 to broken into discrete channels
	   if (!(compressed_set)){	  
	   	  //cat_input1 = NO2-NO1;		  
		  compressed_set = YES;
		  }
	   else{
	   	  //cat_input2 = NO2-NO1;	   //if NO1 is dolby then option 2 is NO2
		  compressed_set2 = YES;
		  }
		  
	   data1 = (ALTERA3 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_E;
	   }  
	   */
	data = (ALTERA4 & (BIT7));
	if (data != 0){
	   aes2_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes3 to broken into discrete channels
	   if (!(compressed_set)){
	   	  //cat_input1 = NO3-NO1;
		  compressed_set = YES;
		  }
	   data1 = (ALTERA4 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_E;
	   }
	/*
	data = (ALTERA5 & (BIT7));
	if (data != 0){
	   aes4_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes4 to broken into discrete channels
	   if (!(compressed_set)){
	   	  //cat_input1 = NO4-NO1;
		  compressed_set = YES;
		  }
	   else{
	   	  //cat_input2 = NO4-NO1;	   //if NO3 is dolby then option 2 is NO4
		  compressed_set2 = YES;
		  }
		
	   data1 = (ALTERA5 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes4_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes4_led = DOLBY_E;
	   }*/
}	

 
 