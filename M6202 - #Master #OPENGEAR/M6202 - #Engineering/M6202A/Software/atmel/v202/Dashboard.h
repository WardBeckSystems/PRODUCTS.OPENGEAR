#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
#include "Dashboard.h"

// CAN REFRESH PARAMETER CONSTANTS

#define SDI_FORMAT		 		  0
#define DOLBY_ENABLED			  1
#define DOLBY_DECODER			  2
#define DOLBY_INPUT				  3
#define GROUP3_OUTPUT_SELECTOR	  4
#define SECONDARY_AUDIO			  5
#define AES1_OUTPUT		 		  6
#define AES2_OUTPUT		 		  7
#define AES3_OUTPUT		 		  8
#define AES4_OUTPUT		 		  9
#define AES5_OUTPUT		 		  10
#define AES6_OUTPUT		 		  11
#define EMBEDDED_AUDIO			  12
#define SIGNAL_STATUS			  13
#define PARAMETER_MAX			  EMBEDDED_AUDIO
#define PARAMETER_MIN			  SDI_FORMAT

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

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

extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char psdi_format, paes1_lock, paes2_lock, paes3_lock, paes4_lock;
extern unsigned char pod31_mode;
extern unsigned char auto_swap;
extern unsigned char auto_swap, pod31_mode, group_sel1, group_sel2;
extern unsigned char Dolby_card_status, pDolby_card_status;
extern unsigned char group_sel2, group_sel2;

extern unsigned char aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char aes5_lock, aes6_lock, aes7_lock, aes8_lock;
extern unsigned char aes_lock1, aes_lock2;

extern unsigned char sd, hd, frame_rate_50, frame_rate_60, frame_rate_25, lock1080, lock720, lock525, lock625, lock60_5994, vanc_detected, frame_rate_24, frame_rate_30;
extern unsigned char aes1_alarm, paes1_alarm;
extern unsigned char aes2_alarm, paes2_alarm;
extern unsigned char line_number_MSB, line_number_LSB, pline_number_MSB, pline_number_LSB;
extern unsigned char metadata_change;
extern unsigned char parameter_change, parameter_tx_complete, parameter_change_refresh;
extern unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
extern unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
extern unsigned char hd_audio_clock, phd_audio_clock;
extern unsigned char metadata_delay, pmetadata_delay;
extern unsigned char pcm_metadata, ppcm_metadata, pcm_metadata_change;

extern unsigned char audio_group_detect;
extern unsigned char dialnorm_settings, pdialnorm_settings, dialnorm_change, downmix_settings, pdownmix_settings, downmix_change, dolby_card_active;
extern unsigned char raw_dolby_card_active;
extern unsigned char sdi_change;

extern unsigned char dolby_selector, group3_sel, downmix_settings, dolby_swap, dolby_enabled;
extern unsigned char pdolby_selector, pgroup3_sel, pdolby_enabled, pdolby_stereo_output, dolby_stereo_output;
extern unsigned char psd, phd, pframe_rate_50, pframe_rate_60, pframe_rate_25, plock1080, plock720, plock60_5994, plock525, plock625, pframe_rate_24, pframe_rate_30;

#endif
