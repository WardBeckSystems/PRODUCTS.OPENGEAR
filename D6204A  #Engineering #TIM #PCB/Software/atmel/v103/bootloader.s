	.module Bootloader.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader.c
	.dbfunc e Bootloader_main _Bootloader_main fV
	.even
_Bootloader_main::
	.dbline -1
	.dbline 44
; #include "common.h"
; #include "D6204A.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; 
; //#define DEBUG
; 
; #define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
; #define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
; #define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
; #define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
; #define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
; #define MODE6				 6	// INVALID ERROR
; 
; #define COM_ACTIVITY_LED_ON	   PORTE |= BIT4
; #define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT4
; #define COM_ERROR_LED_ON	   PORTE |= BIT5
; #define COM_ERROR_LED_OFF  	   PORTE &= ~BIT5
; #define LOCK_LED_ON	   	   	   PORTE |= BIT0
; #define LOCK_LED_OFF   	   	   PORTE &= ~BIT0
; #define NO_LOCK_LED_ON	   	   PORTE |= BIT1
; #define NO_LOCK_LED_OFF    	   PORTE &= ~BIT1
; #define EQ_LED_ON			   PORTE |= BIT3
; #define EQ_LED_OFF   	   	   PORTE &= ~BIT3
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; extern void BOOTLOADER_CAN_FUNCTIONS(void);
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; //#pragma text:bootloader
; 
; void Bootloader_main(void)
; {
	.dbline 45
;  SEI();
	sei
	.dbline 46
;  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 47
;  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 48
;  EQ_LED_OFF;
	cbi 0xe,3
	.dbline 49
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 50
;  COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 52
; 
;   WDR();
	wdr
	xjmp L6
L5:
	.dbline 53
;   while(1){
	.dbline 55
; 		
; 		LOCK_LED_ON;
	sbi 0xe,0
	.dbline 57
; 		
; 		WDR();
	wdr
	.dbline 59
; 		
; 		BOOTLOADER_CAN_FUNCTIONS();
	xcall _BOOTLOADER_CAN_FUNCTIONS
	.dbline 61
; 		
; 		}
L6:
	.dbline 53
	xjmp L5
X0:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
; }
; //#pragma text:text
; 
