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
#define AES2_LOCK		 		  7
#define PARAMETER_MAX			  AES2_LOCK
#define PARAMETER_MIN			  SIGNAL_STATUS


extern unsigned char mode, pmode;
extern unsigned char reference_sel, preference_sel;

extern unsigned char dashboard_enabled;

extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

#endif
