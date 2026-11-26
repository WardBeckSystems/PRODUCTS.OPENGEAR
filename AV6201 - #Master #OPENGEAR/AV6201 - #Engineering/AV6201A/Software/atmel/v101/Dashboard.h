#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
#include "Dashboard.h"

// CAN REFRESH PARAMETER CONSTANTS

#define VIDEO_DETECTION	 		  1
#define SIGNAL_STATUS			  0
#define PARAMETER_MAX			  VIDEO_DETECTION
#define PARAMETER_MIN			  SIGNAL_STATUS


extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

extern unsigned char dashboard_enabled;
extern unsigned char paes1_lock, paes2_lock;
extern unsigned char peq1_active, peq2_active;
extern unsigned char signal_status_change;
extern unsigned char aes1_lock, aes2_lock;
extern unsigned char eq1_active, eq2_active;
extern unsigned char save_settings;
extern unsigned char tone_generation;
extern unsigned char hsynch_detected;

#endif
