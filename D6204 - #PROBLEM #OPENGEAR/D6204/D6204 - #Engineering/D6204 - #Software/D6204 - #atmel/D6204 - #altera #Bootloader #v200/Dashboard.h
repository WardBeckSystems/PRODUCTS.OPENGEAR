#ifndef __DASHBOARD_H
#define __DASHBOARD_H

#include "common.h"
#include "Dashboard.h"

#define DISABLED				   0
#define CAL_20DBFS				   1
#define CAL_18DBFS				   2
#define CAL_12DBFS				   3

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define AES1_LOCK		 		  1
#define TONE_GENERATION			  2
#define CALIBRATION				  3
#define EQ1_ENABLE		 		  4
#define PARAMETER_MAX			  EQ1_ENABLE
#define PARAMETER_MIN			  SIGNAL_STATUS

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

extern unsigned char alteraProgReady;
extern unsigned char alteraEraseComplete;
extern unsigned char alteraProgStart;
extern unsigned char productName[16];
extern unsigned char fpga_firmware_check;

#endif
