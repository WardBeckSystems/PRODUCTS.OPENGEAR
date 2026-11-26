#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  3
// CAN REFRESH PARAMETER CONSTANTS

#define SDI_FORMAT		 		  0
#define EMBEDDED_AUDIO			  1
#define AES_LOCK1				  2
#define AES_LOCK2				  3
#define SIGNAL_STATUS			  10
#define AES1_LOCK		 		  12
#define AES2_LOCK		 		  13
#define AES3_LOCK		 		  14
#define AES4_LOCK		 		  15
#define AES5_LOCK		 		  16
#define AES6_LOCK		 		  17
#define AES7_LOCK		 		  18
#define AES8_LOCK		 		  19
#define AES1_OUTPUT		 		  13
#define AES2_OUTPUT		 		  13
#define AES3_OUTPUT		 		  14
#define AES4_OUTPUT		 		  15
#define AES5_OUTPUT		 		  16
#define AES6_OUTPUT		 		  17
#define AES7_OUTPUT		 		  18
#define AES8_OUTPUT		 		  19
#define PARAMETER_MAX			  AES_LOCK2
#define PARAMETER_MIN			  SDI_FORMAT
#define HEARTBEAT				  18

extern unsigned char dashboard_enabled;
extern unsigned char paes1_lock, paes2_lock;
extern unsigned char peq1_active, peq2_active;
extern unsigned char signal_status_change;
extern unsigned char save_settings;
extern unsigned char dashboard_enabled;
extern unsigned char parameter_refresh;
extern unsigned char sdi_change;

extern unsigned char calibration, tone_generation;
extern unsigned char eq1_active, eq2_active;
extern unsigned char aes1_lock, aes2_lock;

extern unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994, vanc_detected;
extern unsigned char aes1_alarm, paes1_alarm;
extern unsigned char aes2_alarm, paes2_alarm;
extern unsigned char line_number_MSB, line_number_LSB, pline_number_MSB, pline_number_LSB;
extern unsigned char metadata_change;
extern unsigned char parameter_change, parameter_tx_complete;
extern unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
extern unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
extern unsigned char hd_audio_clock, phd_audio_clock;

extern unsigned char aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char aes5_lock, aes6_lock, aes7_lock, aes8_lock;
extern unsigned char aes_lock1, aes_lock2;

extern unsigned char audio_group_detect;
extern unsigned char dialnorm_settings, pdialnorm_settings, dialnorm_change, pcm_delay, ppcm_delay, dolby_card_active;
extern unsigned char raw_dolby_card_active;

//extern char Response41_Message[]; plo
extern char Response42_Message[128];
extern char Response43_Message[128];
extern char Response44_Message[128];
extern char Response45_Message[128];
extern char Response46_Message[128];
extern char Response47_Message[128];

struct Dolby_AC3_Program {
	   unsigned char segment_id;
	   unsigned char program_id;
	   unsigned char datarate;
	   unsigned char acmod;
	   unsigned char bsmod;
	   unsigned char clev;
	   unsigned char slev;
	   unsigned char dsurmod;
	   unsigned char lfeon;
	   unsigned char dialnorm;
	   //unsigned char mixlevel;
	   //unsigned char roomtype;
	   //unsigned char copyrightb;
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
extern unsigned char no_more_programs, max_programs;
extern unsigned char program_count;

extern unsigned char datarate[MAX_PROGRAMS], pdatarate[MAX_PROGRAMS];
extern unsigned char segment_id[MAX_PROGRAMS];
extern   unsigned char program_id[MAX_PROGRAMS];
extern	   unsigned char acmod[MAX_PROGRAMS];
	extern   unsigned char bsmod[MAX_PROGRAMS];
extern	   unsigned char clev[MAX_PROGRAMS];
extern	   unsigned char slev[MAX_PROGRAMS];
extern	   unsigned char dsurmod[MAX_PROGRAMS];
	extern   unsigned char lfeon[MAX_PROGRAMS];
	extern   unsigned char dialnorm[MAX_PROGRAMS];
	   //unsigned char mixlevel;
	   //unsigned char roomtype;
	   //unsigned char copyrightb;
extern	   unsigned char xbsi1e[MAX_PROGRAMS];
extern	   unsigned char dmixmod[MAX_PROGRAMS];
extern	   unsigned char ltrt_clev[MAX_PROGRAMS];
extern	   unsigned char ltrt_slev[MAX_PROGRAMS];
extern	   unsigned char loro_clev[MAX_PROGRAMS];
extern	   unsigned char loro_slev[MAX_PROGRAMS];

extern unsigned char aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char aes5_lock, aes6_lock, aes7_lock, aes8_lock;
extern unsigned char aes_lock1, aes_lock2;

extern unsigned char audio_group_detect;
extern unsigned char dialnorm_settings, pdialnorm_settings, dialnorm_change, pcm_delay, ppcm_delay, dolby_card_active;
extern unsigned char raw_dolby_card_active;

//old

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);



#endif
