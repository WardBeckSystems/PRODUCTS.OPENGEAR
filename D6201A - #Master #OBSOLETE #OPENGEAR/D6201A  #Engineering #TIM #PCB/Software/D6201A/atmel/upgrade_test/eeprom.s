	.module eeprom.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\upgrade_test\eeprom.c
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 15
; //#include <ioCAN128v.h>
; //#include <macros.h>
; //#include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; 
; 
; void EEPROM_initialization(void);
; void SAVE_DATA(unsigned char address1, unsigned char data1);
; unsigned char READ_BOARD_ISSUE(unsigned char address);
; 
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 17
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x20,R2
	.dbline 18
;  EECR = 0;
	out 0x1f,R2
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 22
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L6
L5:
	.dbline 24
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L6:
	.dbline 23
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L5
X0:
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
	.dbfunc e READ_BOARD_ISSUE _READ_BOARD_ISSUE fc
;         result -> R10
;        address -> R12
	.even
_READ_BOARD_ISSUE::
	st -y,R10
	st -y,R12
	mov R12,R16
	.dbline -1
	.dbline 28
; }
; /*************************************************************/
; unsigned char READ_BOARD_ISSUE(unsigned char address)
; {
	.dbline 29
;  unsigned char result = 0;
	clr R10
	.dbline 31
;  
;  if (EEPROMread(0x01) == 0xAA){
	ldi R16,1
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L9
X1:
	.dbline 31
	.dbline 32
;  	result = EEPROMread(address);		// check if valid data has been stored in EEPROM
	mov R16,R12
	clr R17
	xcall _EEPROMread_extIO
	mov R10,R16
	.dbline 33
;     }
L9:
	.dbline 35
;  
;  return result;
	mov R16,R10
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r result 10 c
	.dbsym r address 12 c
	.dbend
; }
;  
