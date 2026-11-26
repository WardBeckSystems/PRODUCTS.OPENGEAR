// M6204A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M6204.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CAN.h"
#include "Dashboard.h"

/**************************************************************/
//    VARIABLES
/**************************************************************/
unsigned char group_sel1 = 0, group_sel2 = 0;
unsigned char cascade=0, aes1_output=1, aes2_output=2, aes3_output=3, aes4_output=4;
unsigned char aes5_output=5, aes6_output=6, aes7_output=7, aes8_output=8;
unsigned char aes1_chact, aes2_chact, aes3_chact, aes4_chact, aes5_chact, aes6_chact, aes7_chact, aes8_chact;

unsigned char Audio_sync_flag, Dolby_Astatus, SD_Astatus_clock_phase;
unsigned char SD_ch1_sample_count=0, SD_ch2_sample_count=0, SD_ch3_sample_count=0, SD_ch4_sample_count=0;
unsigned int Emb_Astatus;

unsigned int audio_sync_error_checker = 0;
unsigned int audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
unsigned char error1 = 0;

unsigned int sd_clock_phase_error_checker = 0;
unsigned int sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
unsigned char error2 = 0;

unsigned char reset_enable = NO;
unsigned int reset_counter;
unsigned char dip_switches;
unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned char error0 = 0;

unsigned char sd_reset_only = NO;
unsigned char dip_switch_enabled= YES;
unsigned char sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
unsigned char sd_audio_stable;
unsigned char audio_groups_enabled = 0, paudio_groups_enabled;
unsigned char gpi=0;
unsigned char pgpi;
unsigned char sdi_no_lock_occurred = YES;

unsigned char hd_audio_counter = RESET_VECTOR_CONSTANT;
unsigned char hd_audio_stable = NO, hd_audio_stable_flag = NO;
unsigned char hd_audio_stable_count, hd_audio_unstable_count;
unsigned char reset_active = NO;

extern void wait(int time);
unsigned char board_revision = SPACE;

void SD_RESET(void);
void PROCESS_DIP_SWITCHES(void);
void READ_DIP_SWITCHES(void);
							

/*****************************************************************************/
void SD_RESET(void)
{
 if (smpte){
   if ((reset_enable == YES) && (reset_counter != 0)){
   	  reset_counter--;
	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	  //SHARC_RESET(100);
	  SD_RESET_ACTIVE;
	  swap = YES;
	  hd_audio_stable = NO;
	  hd_audio_counter = RESET_VECTOR_CONSTANT;
	  hd_audio_stable_count = 0;
	  hd_audio_unstable_count = 0;
//	  if (sd_reset_only == NO)
//	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	  sd_reset_only = NO;
	  reset_active = YES;
	  }
   else{
   	  SD_RESET_INACTIVE;
	  reset_active = NO;
	  }
	  //wait(100);
/*	  if (reset_enable == YES){
	  	 if ((hd_audio_stable == NO) && (hd_audio_counter != 0)){
   	  	 	if (hd_audio_stable_flag == YES){
		 	   if (hd_audio_stable_count <= RESET_VECTOR_CONSTANT)
			   	  hd_audio_stable_count++;
			   else{
			      hd_audio_counter = 0;
				  hd_audio_stable = YES;
				  reset_enable = NO;
				  swap = NO;
				  }
			   }			      
		 	else{
		 	 	 if (hd_audio_unstable_count <= RESET_VECTOR_CONSTANT)
			   	 	hd_audio_unstable_count++;
		 		 else{
				 	  hd_audio_counter = 0;
			 	 	  reset_enable = YES;
					  }
	  		 	 }
		 	 }
	  	 else{
	  	 	  swap = NO;
		 	  hd_audio_counter = RESET_VECTOR_CONSTANT;
		 	  hd_audio_stable = YES;
			  reset_enable = NO;
			  reset_counter = RESET_VECTOR_CONSTANT;
			  hd_audio_stable_count = 0;
			  hd_audio_unstable_count = 0;
		 	  }
		  }
	  	 }*/
	  }
 else{
   	reset_counter = RESET_VECTOR_CONSTANT;
	hd_audio_counter = RESET_VECTOR_CONSTANT;
	swap = NO;
	hd_audio_stable = NO;
	hd_audio_stable_count = 0;
	hd_audio_unstable_count = 0;
	}
}					
/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = MIRROR(DIP_SWITCHES_PIN);
}

/*****************************************************************/
// call this routine to write to the audio reciever
void PROCESS_DIP_SWITCHES(void)
{
 audio_groups_enabled = 0;
 if ((dip_switches & BIT1) == 0)
   	  audio_groups_enabled += 1;
 if ((dip_switches & BIT0) == 0)
   	  audio_groups_enabled += 2;
 if (audio_groups_enabled > 3)
   	  audio_groups_enabled = 3;
   
 if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
   
   
   if ((dip_switches & BIT2) != 0){  //cascade gr1 disable
	  emb_aes1_cha = AES_AUDIO;
	  emb_aes2_cha = AES_AUDIO;
	  }
	else{
	  emb_aes1_cha = EMB_AUDIO;
	  emb_aes2_cha = EMB_AUDIO;
	  }
	  
   	if ((dip_switches & BIT3) != 0){  //cascade gr2 disable
	  emb_aes3_cha = AES_AUDIO;
	  emb_aes4_cha = AES_AUDIO;
	  }
	else{
	  emb_aes3_cha = EMB_AUDIO;
	  emb_aes4_cha = EMB_AUDIO;
	  }
	  
   	if ((dip_switches & BIT4) != 0){  //cascade gr3 disable
	  emb_aes5_cha = AES_AUDIO;
	  emb_aes6_cha = AES_AUDIO;
	  }
	else{
	  emb_aes5_cha = EMB_AUDIO;
	  emb_aes6_cha = EMB_AUDIO;
	  }
	  
   	if ((dip_switches & BIT5) != 0){  //cascade gr4 disable
	  emb_aes7_cha = AES_AUDIO;
	  emb_aes8_cha = AES_AUDIO;
	  }
	else{
	  emb_aes7_cha = EMB_AUDIO;
	  emb_aes8_cha = EMB_AUDIO;
	  }
   	
   auto_src[0] = YES;
   auto_src[1] = YES;
   auto_src[2] = YES;
   auto_src[3] = YES;
   auto_src[4] = YES;
   auto_src[5] = YES;
   auto_src[6] = YES;
   auto_src[7] = YES;
   }
  
}
