#ifndef __DASHBOARD_H
#define __DASHBOARD_H

// CAN REFRESH PARAMETER CONSTANTS
//#define M6205CE
#define M6205C

#ifdef M6205C
#define SDI_FORMAT		 		  0
#define EMBEDDED_AUDIO			  1
#define EXTERNAL_AES1			  2
#define HEARTBEAT				  3

#define SRC1_BYPASS				  6
#define SRC2_BYPASS				  6
#define AES1_OUTPUT				  6
#define AES2_OUTPUT				  6

#define EXTERNAL_AES2			  6

#define VANC_DETECTION			  9
#define DOLBYE_CONFIG			  10
#define FRAMERATE				  11
#define DATARATE				  12
#define ACMOD					  15
#define LFEON					  10
#define CLEV					  11
#define SLEV					  12
#define EXTENDED_BIT			  12
#define PREFERRED_DOWN			  10
#define LTRT_CLEV				  11
#define LTRT_SLEV				  12
#define LORO_CLEV				  13
#define LORO_SLEV				  14

#define GPO1_STATE				  19
#define GPO2_STATE				  20

#define DIALNORM				  49

#endif

#ifdef M6205CE
#define SDI_FORMAT		 		  1
#define EMBEDDED_AUDIO			  2
#define DOLBY_AES1		  		  3
#define DOLBY_AES2		  		  4
#define DOLBY_AES3		  		  5
#define DOLBY_AES4		  		  6
#define DIALNORM				  7
#define PCM_DELAY				  8
#define HEARTBEAT				  9
#endif

#define AES_LOCK1				  111
#define AES_LOCK2				  112

#define SIGNAL_STATUS			  100
#define LINE_NUMBER				  120
#define ORIGINATOR_ID			  120
#define REVISION_ID				  121
#define AES1_LOCK		 		  106
#define AES2_LOCK		 		  107
#define AES3_LOCK		 		  108
#define AES4_LOCK		 		  102
#define AES5_LOCK		 		  110
#define AES6_LOCK		 		  111
#define AES7_LOCK		 		  112
#define AES8_LOCK		 		  113
#define AES8_OUTPUT		 		  123
#define AES1_LOCK_PARAM			  124
#define AES2_LOCK_PARAM			  125
#define PARAMETER_MAX			  HEARTBEAT
#define PARAMETER_MIN			  SDI_FORMAT

#define NO_OF_METADATA_PARAMETERS 16

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1

#define SOFTWARE_BUILD			  	  1
#define SOFTWARE_MAJOR			  	  0
#define SOFTWARE_MINOR				  1 

#define SOFTWARE_VERSION			  0

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index);

extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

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
extern unsigned char parameter_change, parameter_tx_complete, parameter_change_refresh;
extern unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
extern unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
extern unsigned char hd_audio_clock, phd_audio_clock;
extern unsigned char frame_rate_24, pframe_rate_24, frame_rate_30, pframe_rate_30, frame_rate_25, pframe_rate_25;
extern unsigned char ext_aes2_format, ext_aes2_compressed, ext_aes1_format, ext_aes1_compressed;

extern char Response41_Message[128];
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
extern unsigned char aes1_src_bypass, paes1_src_bypass;
extern unsigned char aes2_src_bypass, paes2_src_bypass;

extern unsigned char alteraProgReady;
extern unsigned char alteraEraseComplete;
extern unsigned char alteraProgStart;
extern unsigned char productName[16];
extern unsigned char fpga_firmware_check;

extern unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994, plock525, plock625;

#endif
