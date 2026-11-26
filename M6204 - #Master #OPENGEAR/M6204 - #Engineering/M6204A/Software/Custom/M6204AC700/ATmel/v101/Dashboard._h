#ifndef __DASHBOARD_H
#define __DASHBOARD_H

// CAN REFRESH PARAMETER CONSTANTS

#define AUDIO_GROUPS_ENABLED	  0
#define SDI_FORMAT		 		  1
#define EXTERNAL_AES			  2
#define EMBEDDED_AUDIO			  3
#define GROUP_SEL1				  4
#define GROUP_SEL2				  5
#define AES1_OUTPUT		 		  6
#define AES2_OUTPUT		 		  7
#define AES3_OUTPUT		 		  8
#define AES4_OUTPUT		 		  9
#define AES5_OUTPUT		 		  10
#define AES6_OUTPUT		 		  11
#define AES7_OUTPUT		 		  12
#define AES8_OUTPUT		 		  13
#define PARAMETER_MAX			  EMBEDDED_AUDIO
#define PARAMETER_MIN			  AUDIO_GROUPS_ENABLED
#define AES1_LOCK		 		  112
#define AES2_LOCK		 		  113
#define AES3_LOCK		 		  114
#define AES4_LOCK		 		  115
#define AES5_LOCK		 		  116
#define AES6_LOCK		 		  117
#define AES7_LOCK		 		  118
#define AES8_LOCK		 		  119

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  1

extern unsigned char group_sel1, group_sel2;
extern unsigned char cascade, aes1_output, aes2_output, aes3_output, aes4_output;
extern unsigned char aes5_output, aes6_output, aes7_output, aes8_output;

extern unsigned char parameter_change;
extern unsigned char parameter_tx_complete;
extern unsigned char parameter_refresh;
extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char aes5_lock, aes6_lock, aes7_lock, aes8_lock;
extern unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;

extern unsigned char aes_lock1, aes_lock2, aes_lock3, aes_lock4;
extern unsigned char aes_lock5, aes_lock6, aes_lock7, aes_lock8;

extern unsigned char paes1_lock;
extern unsigned char paes2_lock;
extern unsigned char paes3_lock;
extern unsigned char paes4_lock;
extern unsigned char paes5_lock;
extern unsigned char paes6_lock;
extern unsigned char paes7_lock;
extern unsigned char paes8_lock;
extern unsigned char psdi_format;
extern unsigned char pgroup_sel1;
extern unsigned char pgroup_sel2;
extern unsigned char audio1, audio2;
extern unsigned char save_settings;
extern unsigned char signal_status_change;
extern unsigned char swap;

extern unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
extern unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;

extern unsigned char emb_aes1_format, emb_aes2_format, emb_aes3_format, emb_aes4_format, emb_aes5_format, emb_aes6_format, emb_aes7_format, emb_aes8_format;
extern unsigned char emb_aes1_compressed, emb_aes2_compressed, emb_aes3_compressed, emb_aes4_compressed, emb_aes5_compressed, emb_aes6_compressed, emb_aes7_compressed, emb_aes8_compressed;

extern unsigned char emb_aes1_cha, emb_aes2_cha, emb_aes3_cha, emb_aes4_cha, emb_aes5_cha, emb_aes6_cha, emb_aes7_cha, emb_aes8_cha;
extern unsigned char emb_aes1_chb, emb_aes2_chb, emb_aes3_chb, emb_aes4_chb, emb_aes5_chb, emb_aes6_chb, emb_aes7_chb, emb_aes8_chb;

extern unsigned char number_of_groups, psmpte;

// VANC LINE NUMBER
extern unsigned char line_number_MSB, line_number_LSB, pline_number_MSB, pline_number_LSB;
extern unsigned char audio_group_detect;
extern unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;

extern unsigned char vanc_detected, pvanc_detected;//, metadata_removal;
extern unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994, plock525, plock625;
extern unsigned char dolbye_config, framerate;
extern unsigned char pdolbye_config, pframerate;

extern unsigned char sdi_change;
extern unsigned char dashboard_enabled;
extern unsigned char auto_src[8];

extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

#endif
