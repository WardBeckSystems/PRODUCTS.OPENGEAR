#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define DOLBY_DECODER			  1
#define AES1_LOCK		 		  2
#define DIALNORM				  3
#define DOWNMIX_TYPE			  4
#define MODE					  5
#define REFERENCE_SELECTOR		  6
#define MAIN_AUDIO_SELECTOR		  7
#define AUTO_SWAP				  8
#define AES2_LOCK		 		  9
#define DESCRIPTOR_CHANGE		  10
#define DESCRIPTOR_CHANGE2		  11
#define DESCRIPTOR_CHANGE3		  12
#define MENU_CHANGE				  13
#define PARAMETER_MAX			  AES2_LOCK
#define PARAMETER_MIN			  SIGNAL_STATUS


extern unsigned char mode, pmode;
extern unsigned char reference_sel, preference_sel;
extern unsigned char auto_swap, pauto_swap;
extern unsigned char main_audio_sel, pmain_audio_sel;

extern unsigned char dashboard_enabled;
extern unsigned char ad_result_upper_dashboard;
extern unsigned char ad_result_lower_dashboard;

extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

#endif
