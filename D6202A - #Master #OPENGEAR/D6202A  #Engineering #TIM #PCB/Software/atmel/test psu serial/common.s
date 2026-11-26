	.module common.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.c
	.dbfunc e ISOLATE_ONES_DIGIT _ISOLATE_ONES_DIGIT fc
;           temp -> <dead>
;           tens -> R14,R15
;           ones -> R10,R11
;           hund -> R12,R13
;       raw_data -> R10,R11
	.even
_ISOLATE_ONES_DIGIT::
	xcall push_xgset00FC
	movw R10,R16
	.dbline -1
	.dbline 11
; #include "common.h"
; 
; unsigned char ISOLATE_ONES_DIGIT(int raw_data);
; unsigned char ISOLATE_TENS_DIGIT(int raw_data);
; unsigned char ISOLATE_HUNDREDS_DIGIT(int raw_data);
; 
; 
; 
; /*************************************************************/
; unsigned char ISOLATE_ONES_DIGIT(int raw_data)
; {
	.dbline 20
;  int ones, temp;
;  int hund, tens;
;  
;  //if (raw_data < 0)						 // if negative number
;  //	temp = raw_data * (-1);
;  
;  //raw_data &= ~BIT7;
;  
;  hund = raw_data/100;
	ldi R18,100
	ldi R19,0
	movw R16,R10
	xcall div16s
	movw R12,R16
	.dbline 21
;  tens = (raw_data/10) - (hund*10);
	ldi R16,10
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R2,R16
	ldi R18,10
	ldi R19,0
	movw R16,R10
	xcall div16s
	movw R14,R16
	sub R14,R2
	sbc R15,R3
	.dbline 23
;  
;  ones = raw_data - ((hund*100) + (tens*10));  // isolate for ones digit
	ldi R16,10
	ldi R17,0
	movw R18,R14
	xcall empy16s
	movw R2,R16
	ldi R16,100
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R4,R16
	add R4,R2
	adc R5,R3
	sub R10,R4
	sbc R11,R5
	.dbline 25
; 	
; return ones;
	mov R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym l temp 1 I
	.dbsym r tens 14 I
	.dbsym r ones 10 I
	.dbsym r hund 12 I
	.dbsym r raw_data 10 I
	.dbend
	.dbfunc e ISOLATE_TENS_DIGIT _ISOLATE_TENS_DIGIT fc
;           temp -> <dead>
;          temp2 -> R12,R13
;          temp1 -> R10,R11
;           tens -> R10,R11
;       raw_data -> R12,R13
	.even
_ISOLATE_TENS_DIGIT::
	xcall push_xgset003C
	movw R12,R16
	.dbline -1
	.dbline 29
; }
; /*************************************************************/
; unsigned char ISOLATE_TENS_DIGIT(int raw_data)
; {
	.dbline 38
;  int tens, temp;
;  int temp1, temp2;
;  
;  //if (raw_data < 0)						 // if negative number
;  //	temp = raw_data * (-1);
;  
;  //raw_data &= ~BIT7;
;  
;  temp1 = raw_data/10;
	ldi R18,10
	ldi R19,0
	movw R16,R12
	xcall div16s
	movw R10,R16
	.dbline 39
;  temp2 = raw_data/100;
	ldi R18,100
	ldi R19,0
	movw R16,R12
	xcall div16s
	movw R12,R16
	.dbline 41
;  
;  tens = temp1 - (temp2*10);		   			 // isolate for tens digit
	ldi R16,10
	ldi R17,0
	movw R18,R12
	xcall empy16s
	sub R10,R16
	sbc R11,R17
	.dbline 43
; 
; return tens;
	mov R16,R10
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym l temp 1 I
	.dbsym r temp2 12 I
	.dbsym r temp1 10 I
	.dbsym r tens 10 I
	.dbsym r raw_data 12 I
	.dbend
	.dbfunc e ISOLATE_HUNDREDS_DIGIT _ISOLATE_HUNDREDS_DIGIT fc
;           temp -> <dead>
;           hund -> R10,R11
;       raw_data -> R10,R11
	.even
_ISOLATE_HUNDREDS_DIGIT::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 48
; }
; 
; /*************************************************************/
; unsigned char ISOLATE_HUNDREDS_DIGIT(int raw_data)
; {
	.dbline 57
;  int hund;
;  int temp;
;  
;  //if (raw_data < 0)						 // if negative number
;  //	temp = raw_data * (-1);
; 	
;  //raw_data &= ~BIT7;
;  
;  hund = raw_data/100;		   			 // isolate for hund digit
	ldi R18,100
	ldi R19,0
	movw R16,R10
	xcall div16s
	movw R10,R16
	.dbline 59
; 
; return hund;
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l temp 1 I
	.dbsym r hund 10 I
	.dbsym r raw_data 10 I
	.dbend
; }
