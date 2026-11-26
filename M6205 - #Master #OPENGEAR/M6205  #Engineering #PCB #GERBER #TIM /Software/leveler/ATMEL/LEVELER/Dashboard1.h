#ifndef __DASHBOARD_H
#define __DASHBOARD_H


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

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);

#endif
