#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
#include "Dashboard.h"

// CAN REFRESH PARAMETER CONSTANTS

#define SDI_FORMAT		 		  0
#define AES1_LOCK		 		  1
#define AES2_LOCK		 		  2
#define AES3_LOCK		 		  3
#define AES4_LOCK		 		  4
#define POD31_MODE				  5
#define AUTO_SWAP				  6
#define GROUP_SEL1				  7
#define GROUP_SEL2				  8
#define DOLBY_DECODER			  9
#define SIGNAL_STATUS			  10
#define PARAMETER_MAX			  SIGNAL_STATUS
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
extern unsigned char Dolby_card_installed, pDolby_card_installed;
extern unsigned char group_sel2, group_sel2;

#endif
