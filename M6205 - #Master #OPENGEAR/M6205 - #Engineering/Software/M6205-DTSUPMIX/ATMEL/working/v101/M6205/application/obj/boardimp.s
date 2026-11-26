	.module boardimp.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\boardimp.c
	.dbfunc e getSupplyVoltage _getSupplyVoltage fI
	.even
_getSupplyVoltage::
	.dbline -1
	.dbline 26
; /*******************************************************************************
;  * FILENAME:
;  *    boardimp.c
;  *
;  * PROJECT:
;  *    M6205 3G
;  *
;  * FILE DESCRIPTION:
;  *    This is the card-specific implementation of functions
;  *    defined in common/board.h.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  ******************************************************************************/
; 
; #include "common/board.h."
; #include "common/adclib.h"
; 
; /**
;  *  Return the supply voltage for the board (mV)
;  *  (prototype in common/board.h)
;  */
; int getSupplyVoltage(void)
; {
	.dbline 27
;    return 12000;
	ldi R16,12000
	ldi R17,46
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCardCurrent _getCardCurrent fI
	.even
_getCardCurrent::
	.dbline -1
	.dbline 35
; }
; 
; /**
;  *  Return the total current used by the card (mA)
;  *  (prototype in common/board.h)
;  */
; int getCardCurrent(void)
; {
	.dbline 36
;    return 0;  // no current sensor on this card
	clr R16
	clr R17
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getRearModuleId _getRearModuleId fI
	.even
_getRearModuleId::
	.dbline -1
	.dbline 44
; }
; 
; /**
;  *  Return the unique rear module id sensed by the card
;  *  (prototype in common/board.h)
;  */
; int getRearModuleId(void)
; {
	.dbline 45
;    return (getOptionCardType() << 8) | (getRearModuleType() & 0xFF);
	xcall _getOptionCardType
	push R16
	push R17
	xcall _getRearModuleType
	pop R3
	pop R2
	movw R24,R16
	andi R25,0
	movw R16,R2
	mov R17,R16
	clr R16
	or R16,R24
	or R17,R25
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
