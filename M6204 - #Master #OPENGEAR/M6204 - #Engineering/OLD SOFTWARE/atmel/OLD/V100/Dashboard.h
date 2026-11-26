#ifndef __DASHBOARD_H
#define __DASHBOARD_H

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define SDI_FORMAT		 		  1
#define EXTERNAL_AES			  2
#define GROUP_SEL1				  3
#define GROUP_SEL2				  4
#define EMBEDDED_AUDIO			  5
#define AES1_OUTPUT		 		  6
#define AES2_OUTPUT		 		  7
#define AES3_OUTPUT		 		  8
#define AES4_OUTPUT		 		  9
#define AES5_OUTPUT		 		  10
#define AES6_OUTPUT		 		  11
#define AES7_OUTPUT		 		  12
#define AES8_OUTPUT		 		  13
#define PARAMETER_MAX			  EMBEDDED_AUDIO
#define PARAMETER_MIN			  SIGNAL_STATUS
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
#define SOFTWARE_VERSION			  0

extern unsigned char group_sel1, group_sel2;
extern unsigned char cascade, aes1_output, aes2_output, aes3_output, aes4_output;
extern unsigned char aes5_output, aes6_output, aes7_output, aes8_output;

extern unsigned char parameter_change;
extern unsigned char parameter_tx_complete;
extern unsigned char parameter_refresh;
extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char aes5_lock, aes6_lock, aes7_lock, aes8_lock;
extern unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;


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

#endif
