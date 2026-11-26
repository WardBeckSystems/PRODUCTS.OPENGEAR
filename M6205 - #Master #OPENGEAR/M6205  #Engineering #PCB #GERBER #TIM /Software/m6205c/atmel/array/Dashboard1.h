#ifndef __DASHBOARD_H
#define __DASHBOARD_H

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define SDI_FORMAT		 		  1
#define VANC_DETECTION			  2
#define LINE_NUMBER				  3
#define AES_LOCK1				  4
#define AES_LOCK2				  5
#define ACMOD					  6
#define LFEON					  7
#define DATARATE				  8
#define CLEV					  9
#define SLEV					  10
#define DIALNORM				  11
#define EXTENDED_BIT			  12
#define PREFERRED_DOWN			  13
#define LTRT_CLEV				  14
#define LTRT_SLEV				  15
#define LORO_CLEV				  16
#define LORO_SLEV				  17
#define DOLBYE_CONFIG			  18
#define FRAMERATE				  19

#define ORIGINATOR_ID			  20
#define REVISION_ID				  21
#define AES1_LOCK		 		  106
#define AES2_LOCK		 		  107
#define AES3_LOCK		 		  108
#define AES4_LOCK		 		  109
#define AES5_LOCK		 		  110
#define AES6_LOCK		 		  111
#define AES7_LOCK		 		  112
#define AES8_LOCK		 		  113
#define AES1_OUTPUT		 		  116
#define AES2_OUTPUT		 		  117
#define AES3_OUTPUT		 		  118
#define AES4_OUTPUT		 		  119
#define AES5_OUTPUT		 		  120
#define AES6_OUTPUT		 		  121
#define AES7_OUTPUT		 		  122
#define AES8_OUTPUT		 		  123
#define AES1_LOCK_PARAM			  124
#define AES2_LOCK_PARAM			  125
#define PARAMETER_MAX			  FRAMERATE
#define PARAMETER_MIN			  SDI_FORMAT

#define NO_OF_METADATA_PARAMETERS 16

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
extern unsigned char metadata_change;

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
	   unsigned char bsmod;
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

#define MAX_PROGRAMS  8
	   
extern unsigned char volume_upper, volume_lower;
extern unsigned char aes_volume_upper, aes_volume_lower;
extern unsigned char dolbye_config, originator_id, revision_id, framerate;
extern struct Dolby_AC3_Program AC3_Program[MAX_PROGRAMS], pAC3_Program[MAX_PROGRAMS];

#endif
