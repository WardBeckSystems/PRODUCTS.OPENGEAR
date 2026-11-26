#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define DOLBY_E_MENU_STATUS		  1
#define DOLBY_AC3_MENU_STATUS	  2
#define DOLBY_DECODER			  3
#define AES1_LOCK		 		  4
#define DIALNORM				  5
#define DOWNMIX_TYPE			  6
#define MODE					  7
#define REFERENCE_SELECTOR		  8
#define AES2_LOCK		 		  9
#define PARAMETER_MAX			  AES2_LOCK
#define PARAMETER_MIN			  SIGNAL_STATUS


extern unsigned char mode, pmode;
extern unsigned char reference_sel, preference_sel;

extern unsigned char dashboard_enabled;
extern unsigned char ad_result_upper_dashboard;
extern unsigned char ad_result_lower_dashboard;

extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

#endif
