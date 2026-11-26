#ifndef __DASHBOARD_H
#define __DASHBOARD_H

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define SDI_FORMAT		 		  1
#define AES1_LOCK_PARAM			  2
#define AES2_LOCK_PARAM			  3
#define AES_LOCK1				  4
#define AES_LOCK2				  5
#define AES1_LOCK		 		  6
#define AES2_LOCK		 		  7
#define AES3_LOCK		 		  8
#define AES4_LOCK		 		  9
#define AES5_LOCK		 		  10
#define AES6_LOCK		 		  11
#define AES7_LOCK		 		  12
#define AES8_LOCK		 		  13
#define AES1_OUTPUT		 		  14
#define AES2_OUTPUT		 		  15
#define AES3_OUTPUT		 		  16
#define AES4_OUTPUT		 		  17
#define AES5_OUTPUT		 		  18
#define AES6_OUTPUT		 		  19
#define AES7_OUTPUT		 		  20
#define AES8_OUTPUT		 		  21
#define PARAMETER_MAX			  AES_LOCK2
#define PARAMETER_MIN			  SIGNAL_STATUS

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  0

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

extern unsigned char dashboard_enabled;
extern unsigned char paes1_lock, paes2_lock;
extern unsigned char peq1_active, peq2_active;
extern unsigned char signal_status_change;
extern unsigned char save_settings;
extern unsigned char dashboard_enabled;

extern unsigned char calibration, tone_generation;
extern unsigned char eq1_active, eq2_active;
extern unsigned char aes1_lock, aes2_lock;

extern unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock50_5994, vanc_detected;

#endif
