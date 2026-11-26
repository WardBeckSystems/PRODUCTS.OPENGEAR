	.module logtask.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\application\logtask.c
; #ifndef __LOGMAN_H
; #define __LOGMAN_H
; 
; #include "params/logval.h"
; 
; //OID used for Back and forth messages between PC and Card
; #define DATA_LOGGING_OID  	0x0F61  
;          
; //SYNC Value for the messages betwen PC and Card
; #define SYNC_VAL		    0xFEB5CAB4
; 
; //index of the byte containing number of addresses in the message
; #define COUNT_ADDRESS		8
; 
; //index of the starting byte of the first SYNC WORD
; #define SYNC_ADDRESS		4		
; 
; //index of the byte containing the length of the message between PC and Card
; #define LEN_ADDRESS			3
; 
; /** adds an address to the array that holds all the addresses that need to be replied */
; void addAddressToReplyList(uint8 addr);
; 
; /** initialize the logval manager by providing an array of logvals */
; void initLogValManager(LogVal * const *larray, int count);
; 
; /** return a pointer to the logval with the specified address */
; LogVal* getLogValByAddress(uint8 addr);
; 
; /** set the value of the specified logval */
; uint8 setLogValValueAbs(uint8 addr, char* buffer, uint8 len);
; 
; /** Initializes the task to run with gearos */
; void initLogTask(uint8 taskid);
; 
; /** Signals the task to execute */
; void signalLogTask(void);
; 
; /** return the current index on the array of addresses */
; uint8 getCurrentAdd(void);
; 
; /** 
;  * this function looks at the reply list and sends out the information
;  * for all the addresses which are in the reply list
;  * in the end it clears the reply list for next round 
;  */
; void sendLoggingResponse(void);
; 
; #endif
