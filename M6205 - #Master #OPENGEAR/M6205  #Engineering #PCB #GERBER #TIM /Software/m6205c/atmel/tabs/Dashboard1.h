#ifndef __DASHBOARD_H
#define __DASHBOARD_H

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define SDI_FORMAT		 		  1
#define VANC_DETECTION			  2
#define LINE_NUMBER				  3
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
#define AES1_OUTPUT		 		  16
#define AES2_OUTPUT		 		  17
#define AES3_OUTPUT		 		  18
#define AES4_OUTPUT		 		  19
#define AES5_OUTPUT		 		  20
#define AES6_OUTPUT		 		  21
#define AES7_OUTPUT		 		  22
#define AES8_OUTPUT		 		  23
#define AES1_LOCK_PARAM			  24
#define AES2_LOCK_PARAM			  25
#define PARAMETER_MAX			  AES_LOCK2
#define PARAMETER_MIN			  SDI_FORMAT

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

extern unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994, vanc_detected;
extern unsigned char aes1_alarm, paes1_alarm;
extern unsigned char aes2_alarm, paes2_alarm;
extern unsigned char line_number_MSB, line_number_LSB, pline_number_MSB, pline_number_LSB;

extern char Response41_Message[128];
extern char Response42_Message[128];
extern char Response43_Message[128];
extern char Response44_Message[128];
extern char Response45_Message[128];
extern char Response46_Message[128];
extern char Response47_Message[128];

struct Dolby_AC3_Program {
	   unsigned char program_id;
	   unsigned char datarate;
	   unsigned char acmod;
	   unsigned char clev;
	   unsigned char slev;
	   unsigned char dsurmod;
	   unsigned char lfeon;
	   unsigned char dialnorm;
	   unsigned char mixlevel;
	   unsigned char roomtype;
	   unsigned char copyrightb;
	   unsigned char xbsi1e;
	   unsigned char dmixmod;
	   unsigned char ltrt_clev;
	   unsigned char ltrt_slev;
	   unsigned char loro_clev;
	   unsigned char loro_slev;
	   };
#endif
