	.module Self_Programming.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Self_Programming.c
	.dbfunc e VerifyFlashPage _VerifyFlashPage fc
; StartMemoryAdr -> R10,R11
;    AddressHigh -> R12
;      AddressLo -> R10
;       spmcrval -> R20
;       iCounter -> R22,R23
;    pucDataPage -> y+12
;  flashStartAdr -> y+8
	.even
_VerifyFlashPage::
	xcall push_arg4
	xcall push_xgsetF03C
	.dbline -1
	.dbline 18
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "Self_Programming.h"
; 
; unsigned char ReadFlashByte(long int flashAdr);
; unsigned char ReadFlashPage(long int flashStartAdr, unsigned char *pucDataPage);
; unsigned char VerifyFlashPage(long int flashStartAdr, unsigned char *pucDataPage);
; unsigned char WriteFlashByte(long int flashAdr, unsigned char ucData);
; unsigned char WriteFlashPage(long int flashStartAdr, unsigned char *pucDataPage);
; unsigned char FlashRecovery(void);
; void Do_Spm(unsigned char spmcrtemp);
; 
; //#pragma text:bootloader
; /******************************************************/
; // z is the address pointer
; // y is the data pointer
; unsigned char VerifyFlashPage(long int flashStartAdr, unsigned char *pucDataPage)
; {
	.dbline 22
;  
;  int StartMemoryAdr;
;  
;  int iCounter = 0;
	clr R22
	clr R23
	.dbline 23
;  unsigned char spmcrval = 0;
	clr R20
	xjmp L3
L2:
	.dbline 28
;  unsigned char AddressLo, AddressHigh;
;  
;  
;  while ((SPMCSR & RWWSB_BIT) == 0)  // wait for previous SPM complete
;  	WDR();
	wdr
L3:
	.dbline 27
	in R2,0x37
	sbrs R2,6
	rjmp L2
X0:
	.dbline 31
;  
;  //Re-enable the RWW section
;  spmcrval = 0;
	clr R20
	.dbline 32
;  spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
	ori R20,17
	.dbline 33
;  Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	.dbline 36
;  
;  //find starting address
;  StartMemoryAdr = flashStartAdr = 0xFFFF;
	ldi R24,255
	ldi R25,255
	ldi R26,0
	ldi R27,0
	std y+8,R24
	std y+9,R25
	std y+10,R26
	std y+11,R27
	.dbline 37
;  AddressLo = flashStartAdr & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	mov R10,R2
	.dbline 38
;  AddressHigh = (flashStartAdr & 0xFF00) >> 8;
	ldi R24,0
	ldi R25,255
	ldi R26,0
	ldi R27,0
	ldd R16,y+8
	ldd R17,y+9
	ldd R18,y+10
	ldd R19,y+11
	and R16,R24
	and R17,R25
	and R18,R26
	and R19,R27
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall asr32
	mov R12,R16
	.dbline 39
;  RAMPZ = flashStartAdr & BIT8;
	ldi R24,0
	ldi R25,1
	ldi R26,0
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	out 0x3b,R2
	.dbline 41
;    
;  ZREGH = AddressHigh;  //THE PAGE NUMBER
	sts 31,R12
	.dbline 42
;  ZREGL = AddressLo;    //THE BYTE ADDRESS
	sts 30,R10
	xjmp L6
L5:
	.dbline 44
;  
;  while (iCounter < PAGESIZEB){
	.dbline 45
;  	asm("lpm r0, Z+");			//(load program memory R1:R0)
	lpm r0, Z+
	.dbline 46
; 	if ((YREGL != pucDataPage[iCounter]) || (YREGH != pucDataPage[iCounter+1]))
	movw R2,R22
	ldd R0,y+12
	ldd R1,y+13
	add R2,R0
	adc R3,R1
	movw R4,R2
	movw R30,R2
	ldd R2,z+0
	lds R3,28
	cp R3,R2
	brne L10
X1:
	ldd R2,z+1
	lds R3,29
	cp R3,R2
	breq L8
X2:
L10:
	.dbline 47
; 	   return ERROR;
	clr R16
	xjmp L1
L8:
	.dbline 49
; 	
; 	ZREGL = ZREGL + 2; 			//increment flash memory address
	lds R24,30
	subi R24,254    ; addi 2
	sts 30,R24
	.dbline 51
; 	
; 	iCounter = iCounter + 2;    //increment counter
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 52
; 	}
L6:
	.dbline 44
	cpi R22,0
	ldi R30,1
	cpc R23,R30
	brlt L5
X3:
	xjmp L12
L11:
	.dbline 55
;  
;  while ((SPMCSR & RWWSB_BIT) == 0)  // wait for previous SPM complete
;  	WDR();
	wdr
L12:
	.dbline 54
	in R2,0x37
	sbrs R2,6
	rjmp L11
X4:
	.dbline 58
;  
;  //Re-enable the RWW section
;  spmcrval = 0;
	clr R20
	.dbline 59
;  spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
	ori R20,17
	.dbline 60
;  Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	.dbline 62
; 
;  return OK;
	ldi R16,1
	.dbline -2
L1:
	.dbline 0 ; func end
	xcall pop_xgsetF03C
	adiw R28,4
	ret
	.dbsym r StartMemoryAdr 10 I
	.dbsym r AddressHigh 12 c
	.dbsym r AddressLo 10 c
	.dbsym r spmcrval 20 c
	.dbsym r iCounter 22 I
	.dbsym l pucDataPage 12 pc
	.dbsym l flashStartAdr 8 L
	.dbend
	.dbfunc e WriteFlashPage _WriteFlashPage fc
; StartMemoryAdr -> R12,R13
;    AddressHigh -> R14
;      AddressLo -> R12
;       spmcrval -> R20
;       iCounter -> R22,R23
;    pucDataPage -> R10,R11
;  flashStartAdr -> y+12
	.even
_WriteFlashPage::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,2
	ldd R10,y+16
	ldd R11,y+17
	.dbline -1
	.dbline 68
; }
; /******************************************************/
; // z is the address pointer
; // y is the data pointer
; unsigned char WriteFlashPage(long int flashStartAdr, unsigned char *pucDataPage)
; {
	.dbline 72
;  
;  int StartMemoryAdr;
;  
;  int iCounter = 0;
	clr R22
	clr R23
	.dbline 73
;  unsigned char spmcrval = 0;
	.dbline 77
;  unsigned char AddressLo, AddressHigh;
;  
;  // Page Erase
;  spmcrval = 0;
	clr R20
	.dbline 78
;  spmcrval |= ((PGERS_BIT) | (SPMEN_BIT)); 
	ori R20,3
	.dbline 79
;  Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	.dbline 82
;  
;  //Re-enable the RWW section
;  spmcrval = 0;
	clr R20
	.dbline 83
;  spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
	ori R20,17
	.dbline 84
;  Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	.dbline 87
;  
;  //find starting address
;  StartMemoryAdr = flashStartAdr = 0xFFFF;
	ldi R24,255
	ldi R25,255
	ldi R26,0
	ldi R27,0
	std y+12,R24
	std y+13,R25
	std y+14,R26
	std y+15,R27
	.dbline 88
;  AddressLo = flashStartAdr & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+12
	ldd R3,y+13
	ldd R4,y+14
	ldd R5,y+15
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	mov R12,R2
	.dbline 89
;  AddressHigh = (flashStartAdr & 0xFF00) >> 8;
	ldi R24,0
	ldi R25,255
	ldi R26,0
	ldi R27,0
	ldd R16,y+12
	ldd R17,y+13
	ldd R18,y+14
	ldd R19,y+15
	and R16,R24
	and R17,R25
	and R18,R26
	and R19,R27
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall asr32
	mov R14,R16
	.dbline 90
;  RAMPZ = flashStartAdr & BIT8;
	ldi R24,0
	ldi R25,1
	ldi R26,0
	ldi R27,0
	ldd R2,y+12
	ldd R3,y+13
	ldd R4,y+14
	ldd R5,y+15
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	out 0x3b,R2
	.dbline 92
;    
;  ZREGH = AddressHigh;  //THE PAGE NUMBER
	sts 31,R14
	.dbline 93
;  ZREGL = AddressLo;    //THE BYTE ADDRESS
	sts 30,R12
	xjmp L16
L15:
	.dbline 95
;  
;  while (iCounter < PAGESIZEB){
	.dbline 98
;  	
; 	//load data into data pointer
; 	YREGL = pucDataPage[iCounter];
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	sts 28,R2
	.dbline 99
; 	YREGH = pucDataPage[iCounter+1];
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+1
	sts 29,R2
	.dbline 102
; 		
;  	//Store data in temporary buffer
; 	spmcrval = 0;
	clr R20
	.dbline 103
;  	spmcrval |= (SPMEN_BIT);
	ori R20,1
	.dbline 104
;  	Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	.dbline 106
;  
;  	ZREGL = ZREGL + 2; 		//increment flash memory address
	lds R24,30
	subi R24,254    ; addi 2
	sts 30,R24
	.dbline 108
; 	
; 	iCounter = iCounter + 2;  //increment counter
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 109
; 	}
L16:
	.dbline 95
	cpi R22,0
	ldi R30,1
	cpc R23,R30
	brlt L15
X5:
	.dbline 111
; 	
;  ZREGL = 0;  //reset byte address to zero
	clr R2
	sts 30,R2
	.dbline 114
;  
;  //execute page write
;  spmcrval = 0;
	clr R20
	.dbline 115
;  spmcrval |= ((PGWRT_BIT) | (SPMEN_BIT));
	ori R20,5
	.dbline 116
;  Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	xjmp L19
L18:
	.dbline 119
;  
;  while ((SPMCSR & RWWSB_BIT) == 0)  // wait for previous SPM complete
;  	WDR();
	wdr
L19:
	.dbline 118
	in R2,0x37
	sbrs R2,6
	rjmp L18
X6:
	.dbline 122
;  
;  //Re-enable the RWW section
;  spmcrval = 0;
	clr R20
	.dbline 123
;  spmcrval |= ((RWWSRE_BIT) | (SPMEN_BIT));
	ori R20,17
	.dbline 124
;  Do_Spm(spmcrval);
	mov R16,R20
	xcall _Do_Spm
	.dbline 127
;  
;  // verify flash memory
;  VerifyFlashPage(flashStartAdr, pucDataPage);
	std y+1,R11
	std y+0,R10
	ldd R16,y+12
	ldd R17,y+13
	ldd R18,y+14
	ldd R19,y+15
	xcall _VerifyFlashPage
	.dbline 129
; 	
;  return OK;
	ldi R16,1
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r StartMemoryAdr 12 I
	.dbsym r AddressHigh 14 c
	.dbsym r AddressLo 12 c
	.dbsym r spmcrval 20 c
	.dbsym r iCounter 22 I
	.dbsym r pucDataPage 10 pc
	.dbsym l flashStartAdr 12 L
	.dbend
	.dbfunc e Do_Spm _Do_Spm fV
;    status_temp -> R10
;      spmcrtemp -> R16
	.even
_Do_Spm::
	st -y,R10
	.dbline -1
	.dbline 133
; }
; /******************************************************/
; void Do_Spm(unsigned char spmcrtemp)
; {
	xjmp L23
L22:
	.dbline 137
;  unsigned char status_temp;
;  
;  while ((SPMCSR & SPMEN_BIT) != 0)  // wait for previous SPM complete
;  	WDR();
	wdr
L23:
	.dbline 136
	in R2,0x37
	sbrc R2,0
	rjmp L22
X7:
	.dbline 139
; 	
;  status_temp = STATUSREG;  //disable interrupts if enabled, store status
	in R10,0x3f
	.dbline 140
;  CLI();
	cli
	xjmp L26
L25:
	.dbline 143
; 	
;  while ((EECR & EEWE_BIT) != 0) //wait for no EEPROM write access to be present
;     WDR();
	wdr
L26:
	.dbline 142
	sbic 0x1f,1
	rjmp L25
X8:
	.dbline 145
; 	 
;  SPMCSR = spmcrtemp;	//store to SRAM(SPMCR)
	out 0x37,R16
	.dbline 146
;  asm("spm");			//(store program memory R1:R0)
	spm
	.dbline 149
; 	
;  //restore SREG (to enable interrupts if originally enabled)
;  STATUSREG = status_temp;
	out 0x3f,R10
	.dbline 150
;  SEI();
	sei
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r status_temp 10 c
	.dbsym r spmcrtemp 16 c
	.dbend
; }
; 
; /******************************************************/
; //#pragma text:text
