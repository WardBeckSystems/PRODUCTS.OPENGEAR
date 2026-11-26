;The routine writes one page of data from RAM to Flash
;	the first data location in RAM is pointed to by the Y-pointer
;	the first data location in Flash is pointed to by the Z-pointer
;The error handling is not included
;The routine must be placed inside the boot space (atleast the Do_spm subroutine).
;	Only code inside NoReadWhileWrite section can read during self-programming (page erase and page write).
;Registers used: r0, r1, temp1 (r16), temp2 (r17), looplo (r24), loophi (r25), spmcrval (r20).
; 	Storing and restoring of registers is not included in the routine register usage can
;	be optimized at the expense of code size.
;It is assumed that either the intrerrupt table is moved to the Boot Loader section or that
;	the interrupts are disabled.

.include "aiom128.s"  

;PUBLIC Do_Spm		  ; Declare symbols to be exported to C function
;RSEG DODE			  ; This code is relocatable, RSEG

;.equ	PAGESIZEB = PAGESIZE*2		;PAGESIZEB is a page size in BYTES, not words (PAGESIZE=128)
;.org	SMALLBOOTSTART				;SMALLBOOTSTART=$FE00
			;Application Flash Section = $0000 - $FDFF
			;Boot Loader Flash Section = $FE00 - $FFFF
			;End Application Section   = $FDFF
			;Boot Reset Address (start Boot Loader Section) = $FE00

 
;********* SUBROUTINE REGISTERS *********************

.define	temp1  	  r16
.define	temp2  	  r17
.define	spmcrval  r20
.define	addresshi  r21
.define	addresslo  r22
.define	looplo    r24
.define	loophi    r25

.define	XL		   r26		; X pointer low
.define	XH		   r27		; X pointer high
.define	YL		   r28		; Y pointer low
.define	YH		   r29		; Y pointer high
.define	ZL		   r30		; Z pointer low
.define	ZH		   r31		; Z pointer high

PAGESIZEB = 0x0100
low_PAGESIZEB = 0x00
high_PAGESIZEB = 0x10

;********** CODE *************************************
.INCLUDE "aioCAN128.s"	;Include Register/Bit Definitions for CAN128

	.area bootloader

Writepage::
	;page erase

	;NEED TO PUT BEGINNING ADDRESS FOR PAGE ERASE
	
	mov		ZH,temp2
	mov		ZL,temp1
	ldi		spmcrval, (1<<PGERS) | (1<<SPMEN)	;(reading PGERS and SPMEN, mask the rest)
	;ldi		spmcrval, 0x03						;(set PGERS(1) and SPMEN(0))
	call	Do_Spm								;(if PGERS and SPMEN = 1, page erase will begin)
	
	;re-enable the ReadWhileWrite

	ldi		spmcrval, (1<<RWWSRE)|  (1<<SPMEN)	;(reading RWWSRE and SPMEN, mask the rest)
	;ldi		spmcrval, 0x11						;(set RWWSRE(4) and SPMEN(0))
	call	Do_Spm								;(if RWWSRE and SPMEN = 1, re-enable the RWW section)
	
	;transfer data from RAM to FLASH page buffer
	;PAGESIZEB = $0100

	mov		ZH, addresshi
	mov		ZL, addresslo			;(move address to z pointer)
	ldi		looplo, low_PAGESIZEB	;initial loop variable (looplo = $00)
	ldi		loophi, high_PAGESIZEB	;not required for PAGESIZEB<=256 (loophi = $01)
	;ret
	
Wrloop:
	;ADD READ UART DATA FROM TO BE STORED IN PROGRAM MEMORY
	ld		r0, Y+				;r0 = Y pointer, then increment Y
	ld		r1,	Y+				;r1 = Y pointer, then increment Y (r1:r0 = Y+1:Y)
	ldi		spmcrval, (1<<SPMEN)	;(reading SPMEN, mask the rest)
	;ldi		spmcrval, 0x01		;(set SPMEN(0) to fill temp register)
	call	Do_Spm				;(enable the SPM, store R1:R0 in temporary page buffer addressed by Z-pointer)
	adiw	ZL, 2			    ;(ZH:ZL = ZH:ZL + 2)
	sbiw	looplo, 2		    ;use subi for PAGESIZEB<=256 (loophi:looplo = loophi:looplo - 2)
	brne	Wrloop				;(branch if not equal to zero)
	
	;execute page write

	subi	ZL,	low_PAGESIZEB	;restore pointer (ZL = ZL - $00)
	sbci	ZH,	high_PAGESIZEB	;not required for PAGESIZEB<<256 (ZH = ZH - $01)
	ldi		spmcrval, (1<<PGWRT)|(1<<SPMEN)	;(reading PGWRT and SPMEN, mask the rest)
	;ldi		spmcrval, 0x05		;(set PGWRT(2) and SPMEN(0) for page write)
	call	Do_Spm				;(page write data stored in he temporary page buffer)
	ret
	
WrLockBits:

	;THE LOCK DATA SHOULD BE LOCK BOOTLOADER SECTION AND READ AND WRITE TO FLASH SECTION

	mov		r0, temp2			;(move lock data to temp2)
	ldi		spmcrval, 0x09		;(set BLBSET(3) and SPMEN(0))
	call	Do_Spm

	;re-enable the ReadWhileWrite section

	ldi		spmcrval, (1<<RWWSRE)|(1<<SPMEN)	;(reading RWWSRE and SPMEN, mask the rest)
	;ldi		spmcrval, 0x11		;(set RWWSRE(4) and SPMEN(0))
	call	Do_Spm				;(if RWWSRE and SPMEN = 1, re-enable the RWW section)
	ret
	
VerifyData::
	;read back and check, optional

	ldi		looplo,	low_PAGESIZEB	;initial loop variable (looplo = $00)
	ldi		loophi,	high_PAGESIZEB	;not required for PAGESIZEB<=256 (loophi = $01)
	subi	YL,	low_PAGESIZEB		;restore pointer (YL = $00)
	sbci	YH,	high_PAGESIZEB 		; (YH = $01)

Rdloop:
	wdr
	lpm		r0,	Z+			;Load Program Memory (r0 = ZH:ZL, increment Z)
	ld		r1,	Y+			;Load Buffer (r1= YH:YL, increment Y)
	cpse	r0,	r1			;Compare skip if equal
	jmp		Error
	sbiw	looplo,1	    ;use subi for PAGESIZEB<=256 (loophi:looplo = loophi:looplo - 1)
	brne	Rdloop			;(branch if not equal to zero)
		
	;return to ReadWhileWrite section
	;Verify that ReadWhileWrite section is safe to read

Return:
	lds		temp1, SPMCSR	;(Load from SRAM <- SPMCSR)
	sbrs	temp1, RWWSB	;if RWWSB is set, the section is not ready yet (skip if bit set)
	ret

	;re-enable the RWW section

	ldi		spmcrval,(1<<RWWSRE)|(1<<SPMEN)	;(reading RWWSRE and SPMEN, mask the rest)
	;ldi		spmcrval, 0x11					;(set RWWSRE(4) and SPMEN(0))
	call	Do_Spm							;(if RWWSRE and SPMEN = 1, re-enable he RWW section)
	rjmp	Return

;****************************************************************************

Do_Spm:
	;check if previous SPM complete
Wait_Spm:
	lds		temp1, SPMCSR	;(Load from SRAM <- SPMCSR)
	sbrc	temp1, SPMEN	;(skip if bit cleared)
	rjmp	Wait_Spm

	;input: spmcrval determines SPM action
	;disable interrupts if enabled, store status

	in		temp2, SREG		;(input SREG(status) -> temp2)
	cli						;(disable global interrupts)
	
	;check that no EEPROM write access is present

Wait_ee:
	sbic	EECR, EEWE		;(skip if bit cleared)
	rjmp	Wait_ee

	;SPM time sequence

	sts		SPMCSR, spmcrval	;(store to SRAM(SPMCR) <- spmcrval)
	spm						;(store program memory R1:R0)
	
	;restore SREG (to enable interrupts if originally enabled)

	out		SREG, temp2		;(output temp2 -> SREG)
	ret						;(return from subroutine)
	
;*******************************************************************

Error:
	;if error occurs in read program memeory then restart software
	ret

