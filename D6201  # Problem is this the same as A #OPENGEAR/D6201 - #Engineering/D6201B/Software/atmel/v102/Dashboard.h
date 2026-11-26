#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
#include "Dashboard.h"

// CAN REFRESH PARAMETER CONSTANTS

#define AES1_LOCK		 		  0
#define AES2_LOCK		 		  1
#define EQ1_ENABLE		 		  2
#define EQ2_ENABLE		 		  3
#define MODE					  4
//#define AES2_OUTPUT		 		  5
#define TONE_GENERATION1		  5
#define TONE_GENERATION2		  6
//#define SRC_SELECT				  7
#define SIGNAL_STATUS			  7
#define PARAMETER_MAX			  SIGNAL_STATUS
#define PARAMETER_MIN			  AES1_LOCK

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

extern unsigned char dashboard_enabled;
extern unsigned char paes1_lock, paes2_lock;
extern unsigned char peq1_active, peq2_active;
extern unsigned char signal_status_change;
extern unsigned char eq1_active, eq2_active;
extern unsigned char aes1_lock, aes2_lock;
extern unsigned char select1, select2;
extern unsigned char pselect1, pselect2;
extern unsigned char save_settings;
extern unsigned char tone_generation1;
extern unsigned char tone_generation2;
extern unsigned char src_select, psrc_select;
extern unsigned char mode, pmode;

#endif
