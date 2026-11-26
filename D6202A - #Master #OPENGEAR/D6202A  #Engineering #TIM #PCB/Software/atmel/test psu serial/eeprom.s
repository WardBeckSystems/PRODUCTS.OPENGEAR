	.module eeprom.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\eeprom.c
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 12
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; void EEPROM_initialization(void);
; void SAVE_DATA(unsigned char address1, unsigned char data1);
; 
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 14
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x20,R2
	.dbline 15
;  EECR = 0;
	out 0x1f,R2
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	xcall push_xgset003C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 19
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L4
L3:
	.dbline 21
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L4:
	.dbline 20
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
; }
; /*************************************************************/
; 
