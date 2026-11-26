	.module LMH1981.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
_hsynch_detect_counter::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e hsynch_detect_counter _hsynch_detect_counter l
_video_detect_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e video_detect_counter _video_detect_counter i
_video_format::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e video_format _video_format i
_pvideo_format::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e pvideo_format _pvideo_format i
_detected_vsynch::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e detected_vsynch _detected_vsynch c
_format::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e format _format c
_hsynch_video_detect_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbsym e hsynch_video_detect_counter _hsynch_video_detect_counter i
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\LMH1981.c
	.dbfunc e LMH1981_VIDEO_DETECT _LMH1981_VIDEO_DETECT fc
;         detect -> R20
; three_hsynchs_received -> R14
; video_detected -> R22
;   hsynch_count -> R12
;   hsynch_state -> R10
;         status -> R16
	.even
_LMH1981_VIDEO_DETECT::
	xcall push_xgsetF0FC
	.dbline -1
	.dbline 17
; #include "common.h"
; #include "LMH1981.h"
; 
; unsigned long hsynch_detect_counter = 0;
; unsigned int  video_detect_counter = 0;
; unsigned int  video_format = 0;
; unsigned int  pvideo_format = 0; //Ali-Add
; unsigned char detected_vsynch = NO;
; unsigned char format = NO_LOCK;
; unsigned int hsynch_video_detect_counter = 0;
;  
; unsigned char LMH1981_VIDEO_DETECT(unsigned char status);
; unsigned char LMH1981_SYNCH_DETECT(unsigned char status);
; 
; /****************************************************/
; unsigned char LMH1981_VIDEO_DETECT(unsigned char status)
; {
	.dbline 18
;    unsigned char video_detected = NO;
	clr R22
	.dbline 19
;    unsigned char hsynch_count = 0;
	clr R12
	.dbline 20
;    unsigned char three_hsynchs_received = NO;
	clr R14
	.dbline 21
;    unsigned char hsynch_state = HIGH;
	clr R10
	inc R10
	.dbline 22
;    unsigned char detect = NO;
	clr R20
	xjmp L5
L4:
	.dbline 26
;  
;  
;    while ((VSOUT_PIN) == 0)
;    {
	.dbline 27
;       WDR();
	wdr
	.dbline 28
; 	  detected_vsynch = YES;
	ldi R24,1
	sts _detected_vsynch,R24
	.dbline 29
; 	  video_format = 0;
	clr R2
	clr R3
	sts _video_format+1,R3
	sts _video_format,R2
	.dbline 30
; 	  video_detected = YES;
	ldi R22,1
	.dbline 31
; 	  if ((HSOUT_PIN) != 0)
	sbis 0x0,2
	rjmp L7
X0:
	.dbline 32
; 	  {
	.dbline 33
; 	     hsynch_state = HIGH;
	clr R10
	inc R10
	.dbline 34
; 	  }
	xjmp L8
L7:
	.dbline 35
; 	  else if (((HSOUT_PIN) == 0) && (hsynch_state == HIGH))
	sbic 0x0,2
	rjmp L9
X1:
	mov R24,R10
	cpi R24,1
	brne L9
X2:
	.dbline 36
; 	  {
	.dbline 37
; 	     hsynch_count++;
	inc R12
	.dbline 38
; 	   	 hsynch_state = LOW;
	clr R10
	.dbline 39
; 	  }
L9:
L8:
	.dbline 40
; 	  if (hsynch_count == 3)
	mov R24,R12
	cpi R24,3
	brne L11
X3:
	.dbline 41
; 	  {
	.dbline 42
; 	     break;
	xjmp L6
L11:
	.dbline 44
; 	  }
;    }
L5:
	.dbline 25
	sbis 0x0,3
	rjmp L4
X4:
L6:
	.dbline 48
;  
;    //if (detected_vsynch == YES)
;    //	NOP();
;    hsynch_count = 0;
	clr R12
	.dbline 49
;    hsynch_state = LOW;
	clr R10
	xjmp L14
L13:
	.dbline 52
;  
;    while (detected_vsynch == YES)
;    {
	.dbline 53
;       WDR();
	wdr
	.dbline 54
; 	  if (((HSOUT_PIN) != 0) && (hsynch_state == LOW))
	sbis 0x0,2
	rjmp L16
X5:
	tst R10
	brne L16
X6:
	.dbline 55
; 	  {
	.dbline 56
; 	     video_format = video_format << 1;	 // left shift 1 place
	lds R2,_video_format
	lds R3,_video_format+1
	lsl R2
	rol R3
	sts _video_format+1,R3
	sts _video_format,R2
	.dbline 57
; 		 if ((FSOUT_PIN) == 0)
	sbic 0x0,4
	rjmp L18
X7:
	.dbline 58
; 		    video_format &= ~BIT0;
	movw R24,R2
	andi R24,254
	sts _video_format+1,R25
	sts _video_format,R24
	xjmp L19
L18:
	.dbline 60
; 		 else
; 		    video_format |= BIT0;
	lds R24,_video_format
	lds R25,_video_format+1
	ori R24,1
	sts _video_format+1,R25
	sts _video_format,R24
L19:
	.dbline 62
; 		 	
; 		 hsynch_video_detect_counter = 0;
	clr R2
	clr R3
	sts _hsynch_video_detect_counter+1,R3
	sts _hsynch_video_detect_counter,R2
	.dbline 63
; 		 hsynch_state = HIGH;
	clr R10
	inc R10
	.dbline 64
; 		 hsynch_count++;
	inc R12
	.dbline 65
; 		 if (hsynch_count == 11)
	mov R24,R12
	cpi R24,11
	brne L17
X8:
	.dbline 66
; 		 {
	.dbline 67
; 		    three_hsynchs_received = NO;
	clr R14
	.dbline 68
; 			detected_vsynch = NO;
	sts _detected_vsynch,R2
	.dbline 69
; 		 }
	.dbline 70
; 	  }
	xjmp L17
L16:
	.dbline 71
; 	  else if ((HSOUT_PIN) == 0)
	sbic 0x0,2
	rjmp L22
X9:
	.dbline 72
; 	  {
	.dbline 73
;    	     hsynch_state = LOW;
	clr R10
	.dbline 74
; 	  }
	xjmp L23
L22:
	.dbline 76
; 	  else
; 	  {
	.dbline 77
; 	     if (hsynch_video_detect_counter == NO_HSYNCH_CONSTANT)
	lds R24,_hsynch_video_detect_counter
	lds R25,_hsynch_video_detect_counter+1
	cpi R24,212
	ldi R30,48
	cpc R25,R30
	brne L24
X10:
	.dbline 78
; 		 {
	.dbline 79
;        	    hsynch_video_detect_counter = 0;
	clr R2
	clr R3
	sts _hsynch_video_detect_counter+1,R3
	sts _hsynch_video_detect_counter,R2
	.dbline 80
; 		    status = NO;
	clr R16
	.dbline 81
; 			detected_vsynch = NO;
	sts _detected_vsynch,R2
	.dbline 82
; 			break;
	xjmp L15
L24:
	.dbline 85
; 	   	 }
;      	 else
;  	   	    hsynch_video_detect_counter++;
	lds R24,_hsynch_video_detect_counter
	lds R25,_hsynch_video_detect_counter+1
	adiw R24,1
	sts _hsynch_video_detect_counter+1,R25
	sts _hsynch_video_detect_counter,R24
	.dbline 86
; 	  }
L23:
L17:
	.dbline 87
;    }
L14:
	.dbline 51
	lds R24,_detected_vsynch
	cpi R24,1
	brne X25
	xjmp L13
X25:
X11:
L15:
	.dbline 89
; 	
;    if (video_detected)
	tst R22
	brne X26
	xjmp L26
X26:
X12:
	.dbline 90
;    {
	.dbline 94
;       //if (pformat == NO_LOCK) //Ali-Add
; 	  //{ //Ali-Add
; 	  
;          if (video_format == 260)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,4
	ldi R30,1
	cpc R25,R30
	brne L28
X13:
	.dbline 95
; 	     {
	.dbline 96
; 	        detect = YES; //--NTSC 480i Field 1
	ldi R20,1
	.dbline 98
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 			   format = NTSC480;
	ldi R24,1
	sts _format,R24
	.dbline 99
; 	     }
	xjmp L29
L28:
	.dbline 100
; 	     else if (video_format == 259)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,3
	ldi R30,1
	cpc R25,R30
	brne L30
X14:
	.dbline 101
; 	  	 {
	.dbline 102
; 	        detect = YES; //--NTSC 480i Field 2
	ldi R20,1
	.dbline 104
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	   	 	format = NTSC480;
	ldi R24,1
	sts _format,R24
	.dbline 106
; 	   	 	//format = NTSC480_2; //Ali-Add
; 	     }
	xjmp L31
L30:
	.dbline 107
;       	 else if (video_format == 310)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,54
	ldi R30,1
	cpc R25,R30
	brne L32
X15:
	.dbline 108
; 	     {
	.dbline 109
; 	        detect = YES; //--PAL 576i Field 1
	ldi R20,1
	.dbline 111
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	     	format = PAL576;
	ldi R24,2
	sts _format,R24
	.dbline 112
; 	     }
	xjmp L33
L32:
	.dbline 113
;       	 else if (video_format == 309)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,53
	ldi R30,1
	cpc R25,R30
	brne L34
X16:
	.dbline 114
; 	  	 {
	.dbline 115
; 	        detect = YES; //--PAL 576i Field 2
	ldi R20,1
	.dbline 117
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	   	 	format = PAL576;
	ldi R24,2
	sts _format,R24
	.dbline 119
; 	   	 	//format = PAL576_2; //Ali-Add
; 	     }
	xjmp L35
L34:
	.dbline 120
;       	 else if (video_format == 522)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,10
	ldi R30,2
	cpc R25,R30
	brne L36
X17:
	.dbline 121
; 	  	 {
	.dbline 122
; 	        detect = YES; //--480p
	ldi R20,1
	.dbline 124
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	     	format = PRO480;
	ldi R24,3
	sts _format,R24
	.dbline 125
; 	     }
	xjmp L37
L36:
	.dbline 126
;       	 else if (video_format == 622)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,110
	ldi R30,2
	cpc R25,R30
	brne L38
X18:
	.dbline 127
; 	 	 {
	.dbline 128
; 	        detect = YES; //--576p
	ldi R20,1
	.dbline 130
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	   	 	format = PRO576;
	ldi R24,4
	sts _format,R24
	.dbline 131
; 	     }
	xjmp L39
L38:
	.dbline 132
;       	 else if (video_format == 747)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,235
	ldi R30,2
	cpc R25,R30
	brne L40
X19:
	.dbline 133
; 	  	 {
	.dbline 134
; 	        detect = YES; //--720p
	ldi R20,1
	.dbline 136
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	     	format = PRO720;
	ldi R24,5
	sts _format,R24
	.dbline 137
; 	     }
	xjmp L41
L40:
	.dbline 138
;       	 else if (video_format == 560)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,48
	ldi R30,2
	cpc R25,R30
	brne L42
X20:
	.dbline 139
; 	     {
	.dbline 140
; 	        detect = YES; //--1080i Field 1
	ldi R20,1
	.dbline 142
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	     	format = INT1080;
	ldi R24,6
	sts _format,R24
	.dbline 143
; 	     }
	xjmp L43
L42:
	.dbline 144
;       	 else if (video_format == 559)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,47
	ldi R30,2
	cpc R25,R30
	brne L44
X21:
	.dbline 145
; 	  	 {
	.dbline 146
; 	        detect = YES; //--1080i Field 2
	ldi R20,1
	.dbline 148
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	     	format = INT1080;
	ldi R24,6
	sts _format,R24
	.dbline 150
; 	     	//format = INT1080_2; //Ali-Add
; 	     }
	xjmp L45
L44:
	.dbline 151
;       	 else if (video_format == 1122)
	lds R24,_video_format
	lds R25,_video_format+1
	cpi R24,98
	ldi R30,4
	cpc R25,R30
	brne L46
X22:
	.dbline 152
; 	  	 {
	.dbline 153
; 	        detect = YES; //--1080p
	ldi R20,1
	.dbline 155
; 	   	 	//if (format == NO_LOCK) //Ali-Add
; 	     	format = PRO1080;
	ldi R24,7
	sts _format,R24
	.dbline 156
; 	     }
	xjmp L47
L46:
	.dbline 158
;       	 else
; 	  	 { 
	.dbline 161
; 	        //detect = NO;
; 	   	 	//format = NO_LOCK; //Ali-Add
; 	     	detect = YES;
	ldi R20,1
	.dbline 162
; 	     }
L47:
L45:
L43:
L41:
L39:
L37:
L35:
L33:
L31:
L29:
	.dbline 165
; 	     //pformat = format; //Ali-Add
;       //} //Ali-Add
;    }	  
L26:
	.dbline 167
; 
;    if (detect != YES)
	cpi R20,1
	breq L48
X23:
	.dbline 168
;    {
	.dbline 169
;       if (video_detect_counter == NO_VIDEO_CONSTANT)
	lds R24,_video_detect_counter
	lds R25,_video_detect_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	brne L50
X24:
	.dbline 170
;       {
	.dbline 171
;          status = NO;
	clr R16
	.dbline 172
; 	     format = NO_LOCK;
	clr R2
	sts _format,R2
	.dbline 174
; 		 //pformat = format; //Ali-Add
;   	     video_detect_counter = 0;
	clr R3
	sts _video_detect_counter+1,R3
	sts _video_detect_counter,R2
	.dbline 175
; 	  }
	xjmp L49
L50:
	.dbline 177
;       else
;  	     video_detect_counter++;
	lds R24,_video_detect_counter
	lds R25,_video_detect_counter+1
	adiw R24,1
	sts _video_detect_counter+1,R25
	sts _video_detect_counter,R24
	.dbline 178
;    }
	xjmp L49
L48:
	.dbline 180
;    else
;    {
	.dbline 181
;       status = detect;
	mov R16,R20
	.dbline 182
; 	  video_detect_counter = 0;
	clr R2
	clr R3
	sts _video_detect_counter+1,R3
	sts _video_detect_counter,R2
	.dbline 183
;    }
L49:
	.dbline 185
; 	 
;    return status;
	.dbline -2
L3:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r detect 20 c
	.dbsym r three_hsynchs_received 14 c
	.dbsym r video_detected 22 c
	.dbsym r hsynch_count 12 c
	.dbsym r hsynch_state 10 c
	.dbsym r status 16 c
	.dbend
	.dbfunc e LMH1981_SYNCH_DETECT _LMH1981_SYNCH_DETECT fc
;         detect -> R12
; three_hsynchs_received -> R12
; video_detected -> R10
;   hsynch_count -> R10
;   hsynch_state -> R20
;         status -> R16
	.even
_LMH1981_SYNCH_DETECT::
	xcall push_xgset303C
	.dbline -1
	.dbline 189
; }
; /****************************************************/
; unsigned char LMH1981_SYNCH_DETECT(unsigned char status)
; {
	.dbline 190
;  unsigned char video_detected = NO;
	.dbline 191
;  unsigned char hsynch_count = 0;
	clr R10
	.dbline 192
;  unsigned char three_hsynchs_received = NO;
	.dbline 193
;  unsigned char hsynch_state = HIGH;
	ldi R20,1
	.dbline 194
;  unsigned char detect = NO;
	clr R12
	.dbline 196
;  
;  if ((HSOUT_PIN) != 0){
	sbis 0x0,2
	rjmp L53
X27:
	.dbline 196
	.dbline 197
;  	hsynch_state = HIGH;
	.dbline 198
; 	}
	xjmp L56
L53:
	.dbline 199
;  else{
	.dbline 200
; 	hsynch_state = LOW;
	clr R20
	.dbline 201
; 	}
	xjmp L56
L55:
	.dbline 203
; 		  
;  while (hsynch_state == HIGH){
	.dbline 204
; 	WDR();
	wdr
	.dbline 205
; 	if ((HSOUT_PIN) == 0){
	sbic 0x0,2
	rjmp L58
X28:
	.dbline 205
	.dbline 206
; 	   hsynch_count++;
	inc R10
	.dbline 207
; 	   hsynch_state = LOW;
	clr R20
	.dbline 208
; 	   hsynch_detect_counter = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _hsynch_detect_counter+1,R25
	sts _hsynch_detect_counter,R24
	sts _hsynch_detect_counter+2+1,R27
	sts _hsynch_detect_counter+2,R26
	.dbline 209
;    	   status = YES;
	ldi R16,1
	.dbline 210
; 	   break;
	xjmp L57
L58:
	.dbline 213
; 	   }
; 			
; 	else if (hsynch_detect_counter == NO_VIDEO_CONSTANT){
	ldi R24,232
	ldi R25,3
	ldi R26,0
	ldi R27,0
	lds R4,_hsynch_detect_counter+2
	lds R5,_hsynch_detect_counter+2+1
	lds R2,_hsynch_detect_counter
	lds R3,_hsynch_detect_counter+1
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L60
X29:
	.dbline 213
	.dbline 214
;        status = NO;
	clr R16
	.dbline 215
; 	   hsynch_detect_counter = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _hsynch_detect_counter+1,R25
	sts _hsynch_detect_counter,R24
	sts _hsynch_detect_counter+2+1,R27
	sts _hsynch_detect_counter+2,R26
	.dbline 216
; 	   break;
	xjmp L57
L60:
	.dbline 219
;   	   }
; 	 else
;  	   hsynch_detect_counter++;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	lds R4,_hsynch_detect_counter+2
	lds R5,_hsynch_detect_counter+2+1
	lds R2,_hsynch_detect_counter
	lds R3,_hsynch_detect_counter+1
	add R2,R24
	adc R3,R25
	adc R4,R26
	adc R5,R27
	sts _hsynch_detect_counter+1,R3
	sts _hsynch_detect_counter,R2
	sts _hsynch_detect_counter+2+1,R5
	sts _hsynch_detect_counter+2,R4
	.dbline 220
;   	   }
L56:
	.dbline 203
	cpi R20,1
	brne X31
	xjmp L55
X31:
X30:
L57:
	.dbline 222
; 
; 	 return status;
	.dbline -2
L52:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r detect 12 c
	.dbsym r three_hsynchs_received 12 c
	.dbsym r video_detected 10 c
	.dbsym r hsynch_count 10 c
	.dbsym r hsynch_state 20 c
	.dbsym r status 16 c
	.dbend
; }
; 
; 
; 
; 		
; 	   		
; 	 
;  
