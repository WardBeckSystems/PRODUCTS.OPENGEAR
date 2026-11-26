	.module CAT552.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\CAT552.c
	.dbfunc e cat552wait _cat552wait fV
;           time -> R16,R17
	.even
_cat552wait::
	.dbline -1
	.dbline 26
; #include "common.h"
; #include "CAT552.h"
; 
; void cat552wait(int time);
; 
; struct CAT552DolbyDecoder {
; 	   struct card{		//current state of the dolby decoder card
; 	   		  unsigned char state;
; 			  unsigned char statusChange;
; 	   		  } cardStatus;
; 			  
; 	   struct mapErrorCheck{	//whether the card is function properly and able decoding a proper input
; 	   		  unsigned char status;
; 			  unsigned char errorCheckComplete;
; 			  unsigned int notErrorCounter;
; 			  unsigned int errorCounter;
; 	   		  } mapError;
; 			  
; 	   struct audio{	//whether the card is processing a valid audio signal
; 	   		  unsigned char status;
; 			  unsigned int errorCounter;
; 			  } audioStatus;	
; } CAT552;
; 
; void cat552wait(int time)
; {
	xjmp L4
L3:
	.dbline 27
;  while(time){
	.dbline 28
;  	WDR();
	wdr
	.dbline 29
; 	time--;
	subi R16,1
	sbci R17,0
	.dbline 30
;  }
L4:
	.dbline 27
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e CAT552init _CAT552init fV
	.even
_CAT552init::
	.dbline -1
	.dbline 34
; }	 
; 
; void CAT552init(void)
; {
	.dbline 35
;  (CAT552_RESET_PORT) |= (cat552_reset_pin);		 // take the CAT552 out of reset
	sbi 0x8,1
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CAT552reset _CAT552reset fV
;          delay -> R10,R11
	.even
_CAT552reset::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 39
; }
; 
; void CAT552reset(unsigned int delay)
; {
	.dbline 40
;  (CAT552_RESET_PORT) &= ~(cat552_reset_pin);	  // reset the CAT552
	cbi 0x8,1
	.dbline 41
;  cat552wait(delay);
	movw R16,R10
	xcall _cat552wait
	.dbline 42
;  (CAT552_RESET_PORT) |= (cat552_reset_pin);		  // take the CAT552 out of reset
	sbi 0x8,1
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r delay 10 i
	.dbend
	.dbfunc e setCAT552AudioStatus _setCAT552AudioStatus fV
;           data -> R20
	.even
_setCAT552AudioStatus::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 45
; }
; 
; void setCAT552AudioStatus(unsigned char data){
	.dbline 46
; 	if (data == ERROR){ 
	tst R20
	brne L9
X1:
	.dbline 46
	.dbline 47
;        if (CAT552.audioStatus.errorCounter <= (DOLBY_ERROR_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,2000
	ldi R25,7
	lds R2,_CAT552+8+1
	lds R3,_CAT552+8+1+1
	cp R24,R2
	cpc R25,R3
	brlo L11
X2:
	.dbline 48
; 	   	  CAT552.audioStatus.errorCounter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _CAT552+8+1+1,R25
	sts _CAT552+8+1,R24
	xjmp L10
L11:
	.dbline 49
; 	   else{
	.dbline 50
;     		if (CAT552.cardStatus.state != 0) CAT552.cardStatus.statusChange = YES;
	lds R2,_CAT552
	tst R2
	breq L17
X3:
	.dbline 50
	ldi R24,1
	sts _CAT552+1,R24
L17:
	.dbline 51
; 			CAT552.cardStatus.state = ERROR;	  	  // decoder error has occurred
	clr R2
	sts _CAT552,R2
	.dbline 52
; 			CAT552.audioStatus.errorCounter = 0;
	clr R3
	sts _CAT552+8+1+1,R3
	sts _CAT552+8+1,R2
	.dbline 54
; 		
; 			CAT552.audioStatus.status = OK;			  //reset counters and status
	ldi R24,1
	sts _CAT552+8,R24
	.dbline 55
; 			CAT552reset(1000);
	ldi R16,1000
	ldi R17,3
	xcall _CAT552reset
	.dbline 56
; 			}
	.dbline 57
; 		}
	xjmp L10
L9:
	.dbline 59
;  
;  	else if (data == OK){ 
	cpi R20,1
	brne L23
X4:
	.dbline 59
	.dbline 60
;  	  if (CAT552.cardStatus.state == 0) CAT552.cardStatus.statusChange = YES;
	lds R2,_CAT552
	tst R2
	brne L25
X5:
	.dbline 60
	ldi R24,1
	sts _CAT552+1,R24
L25:
	.dbline 61
; 	  CAT552.cardStatus.state = YES;	  	 //decoder is functioning ok
	ldi R24,1
	sts _CAT552,R24
	.dbline 62
; 	  CAT552.audioStatus.errorCounter = 0;
	clr R2
	clr R3
	sts _CAT552+8+1+1,R3
	sts _CAT552+8+1,R2
	.dbline 63
;  	  }
	xjmp L24
L23:
	.dbline 65
; 
;    else{ 
	.dbline 66
;   	 if (CAT552.cardStatus.state == 0) CAT552.cardStatus.statusChange = YES;
	lds R2,_CAT552
	tst R2
	brne L30
X6:
	.dbline 66
	ldi R24,1
	sts _CAT552+1,R24
L30:
	.dbline 67
; 	 CAT552.cardStatus.state = YES;	  	// decoder is functioning ok
	ldi R24,1
	sts _CAT552,R24
	.dbline 68
; 	 CAT552.audioStatus.errorCounter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _CAT552+8+1+1,R3
	sts _CAT552+8+1,R2
	.dbline 69
; 	 }	
L24:
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e setCAT552MapErrorStatus _setCAT552MapErrorStatus fV
;           data -> R16
	.even
_setCAT552MapErrorStatus::
	.dbline -1
	.dbline 73
; 	 
; }
; 
; void setCAT552MapErrorStatus(unsigned char data){
	.dbline 75
; 
; 	 if (CAT552.mapError.errorCheckComplete == NO){
	lds R2,_CAT552+2+1
	tst R2
	breq X11
	xjmp L36
X11:
X7:
	.dbline 75
	.dbline 76
;   	 	if ((data) != NO){
	tst R16
	breq L40
X8:
	.dbline 76
	.dbline 77
; 	 	   CAT552.mapError.notErrorCounter = 0;
	clr R2
	clr R3
	sts _CAT552+2+2+1,R3
	sts _CAT552+2+2,R2
	.dbline 78
; 	 	   if (CAT552.mapError.errorCounter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,10000
	ldi R25,39
	lds R2,_CAT552+2+4
	lds R3,_CAT552+2+4+1
	cp R24,R2
	cpc R25,R3
	brlo L44
X9:
	.dbline 79
; 	 	   	  CAT552.mapError.errorCounter++;
	movw R24,R2
	adiw R24,1
	sts _CAT552+2+4+1,R25
	sts _CAT552+2+4,R24
	xjmp L41
L44:
	.dbline 80
; 	 	   else{
	.dbline 81
; 	 	   		CAT552.mapError.status = YES;
	ldi R24,1
	sts _CAT552+2,R24
	.dbline 82
; 		 		CAT552.mapError.errorCounter = 0;
	clr R2
	clr R3
	sts _CAT552+2+4+1,R3
	sts _CAT552+2+4,R2
	.dbline 83
; 		 		CAT552.mapError.errorCheckComplete = YES;
	sts _CAT552+2+1,R24
	.dbline 85
; 		 		//cat_error_counter = YES;
; 		   }
	.dbline 86
; 	    } else{
	xjmp L41
L40:
	.dbline 86
	.dbline 87
;  	 	  CAT552.mapError.errorCounter = 0;
	clr R2
	clr R3
	sts _CAT552+2+4+1,R3
	sts _CAT552+2+4,R2
	.dbline 88
; 	 	  if (CAT552.mapError.notErrorCounter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,10000
	ldi R25,39
	lds R2,_CAT552+2+2
	lds R3,_CAT552+2+2+1
	cp R24,R2
	cpc R25,R3
	brlo L57
X10:
	.dbline 89
; 	 	  	 CAT552.mapError.notErrorCounter++;
	movw R24,R2
	adiw R24,1
	sts _CAT552+2+2+1,R25
	sts _CAT552+2+2,R24
	xjmp L58
L57:
	.dbline 90
; 	 	  else{
	.dbline 91
; 	 	  	   CAT552.mapError.status = NO;
	clr R2
	sts _CAT552+2,R2
	.dbline 92
; 		 	   CAT552.mapError.notErrorCounter = 0;
	clr R3
	sts _CAT552+2+2+1,R3
	sts _CAT552+2+2,R2
	.dbline 93
; 		 	   CAT552.mapError.errorCheckComplete = YES;
	ldi R24,1
	sts _CAT552+2+1,R24
	.dbline 94
; 		   }
L58:
	.dbline 95
; 	     }
L41:
	.dbline 96
;       }
L36:
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getCAT552AudioStatus _getCAT552AudioStatus fc
	.even
_getCAT552AudioStatus::
	.dbline -1
	.dbline 99
; }
; 
; unsigned char getCAT552AudioStatus(void){
	.dbline 100
; 	 return CAT552.audioStatus.status;
	lds R16,_CAT552+8
	.dbline -2
L68:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCAT552MapErrorStatus _getCAT552MapErrorStatus fc
	.even
_getCAT552MapErrorStatus::
	.dbline -1
	.dbline 103
; }
; 
; unsigned char getCAT552MapErrorStatus(void){
	.dbline 104
; 	 return CAT552.audioStatus.status;
	lds R16,_CAT552+8
	.dbline -2
L70:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ResetCAT552ErrorCheck _ResetCAT552ErrorCheck fV
	.even
_ResetCAT552ErrorCheck::
	.dbline -1
	.dbline 107
; }
; 
; void ResetCAT552ErrorCheck(void){
	.dbline 108
; 	 CAT552.mapError.errorCheckComplete = NO;
	clr R2
	sts _CAT552+2+1,R2
	.dbline -2
L72:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCAT552StatusChange _getCAT552StatusChange fc
	.even
_getCAT552StatusChange::
	.dbline -1
	.dbline 111
; }	  
; 
; unsigned char getCAT552StatusChange(void){
	.dbline 112
; 	 return CAT552.cardStatus.statusChange;
	lds R16,_CAT552+1
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearCAT552StatusChange _clearCAT552StatusChange fV
	.even
_clearCAT552StatusChange::
	.dbline -1
	.dbline 115
; }
; 
; void clearCAT552StatusChange(void){
	.dbline 116
; 	 CAT552.cardStatus.statusChange = 0;
	clr R2
	sts _CAT552+1,R2
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCAT552CardStatus _getCAT552CardStatus fc
	.even
_getCAT552CardStatus::
	.dbline -1
	.dbline 119
; }
; 
; unsigned char getCAT552CardStatus(void){
	.dbline 120
; 	 return CAT552.cardStatus.state;
	lds R16,_CAT552
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\CAT552.c
_CAT552::
	.blkb 11
	.dbstruct 0 2 card
	.dbfield 0 state c
	.dbfield 1 statusChange c
	.dbend
	.dbstruct 0 6 mapErrorCheck
	.dbfield 0 status c
	.dbfield 1 errorCheckComplete c
	.dbfield 2 notErrorCounter i
	.dbfield 4 errorCounter i
	.dbend
	.dbstruct 0 3 audio
	.dbfield 0 status c
	.dbfield 1 errorCounter i
	.dbend
	.dbstruct 0 11 CAT552DolbyDecoder
	.dbfield 0 cardStatus S[card]
	.dbfield 2 mapError S[mapErrorCheck]
	.dbfield 8 audioStatus S[audio]
	.dbend
	.dbsym e CAT552 _CAT552 S[CAT552DolbyDecoder]
; }
