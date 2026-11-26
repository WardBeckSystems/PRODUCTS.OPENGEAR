#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
#include "Dashboard.h"

// CAN REFRESH PARAMETER CONSTANTS

#define AUDIO1 			  		  0
#define AUDIO2     				  1
#define MODE					  2
#define SIGNAL_STATUS			  3
#define PARAMETER_MAX			  SIGNAL_STATUS
#define PARAMETER_MIN			  AUDIO1


extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);
extern void SAVE_CALIBRATION_EEPROM(void);
extern void RESTORE_CALIBRATION_EEPROM(void);

extern unsigned char calibration_left_upper, calibration_left_lower;
extern unsigned char calibration_right_upper, calibration_right_lower;
extern unsigned char dashboard_enabled;
extern unsigned char signal_status_change;
extern unsigned char save_settings;
extern unsigned char tone_generation;
extern unsigned char audio1;
extern unsigned char paudio1;
extern unsigned char audio2;
extern unsigned char paudio2;
extern unsigned char mode;
extern unsigned char pmode;
extern unsigned char ad_result_upper_dashboard, ad_result_lower_dashboard;
extern unsigned char silence_detection_time_interval;
extern unsigned char psilence_detection_time_interval;
extern unsigned char silence_detection_threshold;
extern unsigned char psilence_detection_threshold;


#endif
