#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
//#include "Dashboard.h"

#define DISABLED				   0
#define CAL_20DBFS				   1
#define CAL_18DBFS				   2
#define CAL_12DBFS				   3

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

extern char Receive_Upgrade_Message[40];
extern char Response_Upgrade_Message[40];

extern char Receive_Upgrade_Data_Message[260];
extern char Response_Upgrade_Data_Message[260];

extern unsigned char bootloader_mode;

#endif
