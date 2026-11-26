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
unsigned char aes1_chact, aes2_chact, aes3_chact, aes4_chact;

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
unsigned char audio_groups_enabled = 1;
unsigned char gpi=0;
unsigned char pgpi;
unsigned char sdi_no_lock_occurred = YES;

extern void wait(int time);
unsigned char board_revision = SPACE;

void SD_RESET(void);
							

/*****************************************************************************/
void SD_RESET(void)
{
 if (smpte){
   if ((reset_enable == YES) && (reset_counter != 0)){
   	  reset_counter--;
	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	  //SHARC_RESET(100);
	  SD_RESET_ACTIVE;
//	  if (sd_reset_only == NO)
//	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	  sd_reset_only = NO;
	  }
   else{
      if (reset_enable == YES){
		#ifdef CAT552_MAP_ERROR_ENABLED
 		dolby_error_check_complete = NO;
		#endif
		//NOP();
  		}
	  
//	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
   	  SD_RESET_INACTIVE;
	  //wait(100);
	  reset_enable = NO;
	  reset_counter = RESET_VECTOR_CONSTANT;
	  }
   }
 else{
   	reset_counter = RESET_VECTOR_CONSTANT;
	}
}					
