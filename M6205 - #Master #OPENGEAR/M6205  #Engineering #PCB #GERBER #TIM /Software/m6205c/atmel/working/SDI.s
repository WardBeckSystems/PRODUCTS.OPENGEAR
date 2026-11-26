	.module SDI.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\SDI.c
	.dbfunc e clearSDIErrors _clearSDIErrors fV
	.even
_clearSDIErrors::
	.dbline -1
	.dbline 96
; #include "common.h"
; #include "SDI.h"
; 
; /********************************************************************/
; // this structure defines the SDI stream
; //
; // SDI.format has the following attributes:
; //
; // {15=HD 1080p/25,
; //  14=HD 1080p/30,
; //  13=HD 720p/24,
; //  12=HD 720p/23.98,
; //  11=HD 1080p/23.98,
; //  10=HD 1080p/24,
; //  9=HD 1080p/29.97,
; //  8=Locked/Unknown format
; //  7=HD 720p/60,
; //  6=HD 720p/59.94,
; //  5=HD 1080i/60,
; //  4=HD 1080i/59.94,
; //  3=HD 1080i/50,
; //  2=SD 625,
; //  1=SD 525,
; //  0=Unlocked (0)}
; //
; // SDI.embeddedAESstatus has the following attributes:
; //
; // {audio_available (15), N/A (14), N/A (13), N/A (12), N/A (11), N/A (10), N/A (9),
; // N/A (8), AES8 (7), AES7 (6), AES6 (5), AES5 (4), AES4 (3), AES3 (2), AES2 (1), AES1 (0)}
; //
; // SDI.status has the following attributes:
; //
; // {0=UNLOCKED, 1=SD, 2=HD}
; //
; // SDI.errors has the following attributes:
; //
; // {state (7), N/A (6), N/A (5), muxingError (4), groupDetectError (3), sdFifoError (2),
; // formatChange (1), inReset(0)}
; //
; // SDI.embeddedAESformat[8] has the following attributes:
; //
; // {0= NO AUDIO,
; //  1= PCM,
; //  2= DOLBY AC3,
; //  3= DOLBY E,
; //  4= COMPRESSED }
; //
; // SDI.videoFlags has the following attributes
; //
; // {N/A (15), N/A(14), N/A (13), N/A (12), fr24 (11), fr25(10),
; // fr30 (9), fr60 (8), fr50 (7), pd1001(6), lines625(5), lines525(4),
; // lines720(3), lines1080(2), hd (1), sd (0)} 
; 
; 		 
; struct SDI{
; 
; 		unsigned char status;
; 		unsigned char format;			
; 		struct SDIvideoFlags {
; 			unsigned char videoStatusChange;
; 			unsigned char frameRate24 ;
; 			unsigned char frameRate25;
; 			unsigned char frameRate30 ;
; 			unsigned char frameRate60;
; 			unsigned char frameRate50;
; 			unsigned char pulldown1001;
; 			unsigned char lines625;
; 			unsigned char lines525;
; 			unsigned char lines720;
; 			unsigned char lines1080;
; 			unsigned char hd; 
; 			unsigned char sd;
; 		} videoFlags;
; 		struct errors {
; 			   unsigned char errorStatusChange;
; 			   unsigned char sdMuxingError;
; 			   unsigned char groupDetectError;
; 			   unsigned char sdFifoFullError;
; 			   unsigned char formatChange;
; 			   unsigned char ResetEnable;
; 			   unsigned int  ResetCount;
; 			   unsigned char sdResetOnly;
; 			   } errorStatus;
; 		struct EmbeddedAES{ 
; 			   unsigned char embeddedAESStatusChange;
; 			   unsigned char embeddedAESAvailable;
; 			   unsigned char audioStable;
; 			   unsigned int  audioStableCounter;
; 			   unsigned char aes[8];
; 		} embeddedAES;
; 		unsigned char embeddedAESformat[8];
; 		unsigned char embeddedAEScompressed[8];
; 		
; } sdiInput;
; 
; void clearSDIErrors(void){
	.dbline 97
; 	sdiInput.errorStatus.errorStatusChange = 0;
	clr R2
	sts _sdiInput+15,R2
	.dbline 98
; 	sdiInput.errorStatus.sdMuxingError= 0;
	sts _sdiInput+15+1,R2
	.dbline 99
; 	sdiInput.errorStatus.groupDetectError= 0;
	sts _sdiInput+15+2,R2
	.dbline 100
; 	sdiInput.errorStatus.sdFifoFullError= 0;
	sts _sdiInput+15+3,R2
	.dbline 101
; 	sdiInput.errorStatus.formatChange= 0;
	sts _sdiInput+15+4,R2
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAESAvailable _setSDIEmbeddedAESAvailable fV
	.even
_setSDIEmbeddedAESAvailable::
	.dbline -1
	.dbline 103
; }
; void setSDIEmbeddedAESAvailable(void){
	.dbline 104
; 	 sdiInput.embeddedAES.embeddedAESAvailable = 1;
	ldi R24,1
	sts _sdiInput+24+1,R24
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIEmbeddedAESAvailable _clearSDIEmbeddedAESAvailable fV
	.even
_clearSDIEmbeddedAESAvailable::
	.dbline -1
	.dbline 107
; }
; 
; void clearSDIEmbeddedAESAvailable(void){
	.dbline 108
; 	 sdiInput.embeddedAES.embeddedAESAvailable = 0;
	clr R2
	sts _sdiInput+24+1,R2
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAESAvailable _getSDIEmbeddedAESAvailable fc
;              i -> R16
	.even
_getSDIEmbeddedAESAvailable::
	.dbline -1
	.dbline 111
; }
; 
; unsigned char getSDIEmbeddedAESAvailable(void){
	.dbline 112
; 	unsigned char i = 0;
	clr R16
	xjmp L20
L19:
	.dbline 114
; 	
; 	while (i < 8){
	.dbline 115
; 		  if (sdiInput.embeddedAES.aes[i] == 0)
	ldi R24,<_sdiInput+24+5
	ldi R25,>_sdiInput+24+5
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L22
X0:
	.dbline 116
; 	   	  	 i++;
	inc R16
	xjmp L23
L22:
	.dbline 118
; 	   	 else
; 	   	 	 sdiInput.embeddedAES.embeddedAESAvailable = 1;
	ldi R24,1
	sts _sdiInput+24+1,R24
L23:
	.dbline 119
; 	   		 return sdiInput.embeddedAES.embeddedAESAvailable;
	lds R16,_sdiInput+24+1
	xjmp L18
L20:
	.dbline 114
	cpi R16,8
	brlo L19
X1:
	.dbline 122
; 	   	 }
; 
; 	 sdiInput.embeddedAES.embeddedAESAvailable = 0;
	clr R2
	sts _sdiInput+24+1,R2
	.dbline 123
; 	 return sdiInput.embeddedAES.embeddedAESAvailable;
	mov R16,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES1 _getSDIEmbeddedAES1 fc
	.even
_getSDIEmbeddedAES1::
	.dbline -1
	.dbline 126
; }
; 	 	 
; unsigned char getSDIEmbeddedAES1(void){
	.dbline 127
; 		return sdiInput.embeddedAES.aes[0];
	lds R16,_sdiInput+24+5
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES1 _setSDIEmbeddedAES1 fV
;           data -> R16
	.even
_setSDIEmbeddedAES1::
	.dbline -1
	.dbline 130
; }
; 		
; void setSDIEmbeddedAES1(unsigned char data){
	.dbline 131
; 	 if (data != sdiInput.embeddedAES.aes[0])
	lds R2,_sdiInput+24+5
	cp R16,R2
	breq L38
X2:
	.dbline 132
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L38:
	.dbline 134
; 		
; 	 sdiInput.embeddedAES.aes[0] = data;
	sts _sdiInput+24+5,R16
	.dbline -2
L37:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES2 _getSDIEmbeddedAES2 fc
	.even
_getSDIEmbeddedAES2::
	.dbline -1
	.dbline 137
; }	
; 
; unsigned char getSDIEmbeddedAES2(void){
	.dbline 138
; 		return sdiInput.embeddedAES.aes[1];
	lds R16,_sdiInput+24+5+1
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES2 _setSDIEmbeddedAES2 fV
;           data -> R16
	.even
_setSDIEmbeddedAES2::
	.dbline -1
	.dbline 141
; }
; 		
; void setSDIEmbeddedAES2(unsigned char data){
	.dbline 142
; 	 if (data != sdiInput.embeddedAES.aes[1])
	lds R2,_sdiInput+24+5+1
	cp R16,R2
	breq L50
X3:
	.dbline 143
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L50:
	.dbline 145
; 		
; 	 sdiInput.embeddedAES.aes[1] = data;
	sts _sdiInput+24+5+1,R16
	.dbline -2
L49:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES3 _getSDIEmbeddedAES3 fc
	.even
_getSDIEmbeddedAES3::
	.dbline -1
	.dbline 148
; }
; 
; unsigned char getSDIEmbeddedAES3(void){
	.dbline 149
; 		return sdiInput.embeddedAES.aes[2];
	lds R16,_sdiInput+24+5+2
	.dbline -2
L59:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES3 _setSDIEmbeddedAES3 fV
;           data -> R16
	.even
_setSDIEmbeddedAES3::
	.dbline -1
	.dbline 152
; }
; 		
; void setSDIEmbeddedAES3(unsigned char data){
	.dbline 153
; 	 if (data != sdiInput.embeddedAES.aes[2])
	lds R2,_sdiInput+24+5+2
	cp R16,R2
	breq L64
X4:
	.dbline 154
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L64:
	.dbline 156
; 		
; 	 sdiInput.embeddedAES.aes[2] = data;
	sts _sdiInput+24+5+2,R16
	.dbline -2
L63:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES4 _getSDIEmbeddedAES4 fc
	.even
_getSDIEmbeddedAES4::
	.dbline -1
	.dbline 159
; } 
; 
; unsigned char getSDIEmbeddedAES4(void){
	.dbline 160
; 		return sdiInput.embeddedAES.aes[3];
	lds R16,_sdiInput+24+5+3
	.dbline -2
L73:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES4 _setSDIEmbeddedAES4 fV
;           data -> R16
	.even
_setSDIEmbeddedAES4::
	.dbline -1
	.dbline 163
; }
; 		
; void setSDIEmbeddedAES4(unsigned char data){
	.dbline 164
; 	 if (data != sdiInput.embeddedAES.aes[3])
	lds R2,_sdiInput+24+5+3
	cp R16,R2
	breq L78
X5:
	.dbline 165
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L78:
	.dbline 167
; 		
; 	 sdiInput.embeddedAES.aes[3] = data;
	sts _sdiInput+24+5+3,R16
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES5 _getSDIEmbeddedAES5 fc
	.even
_getSDIEmbeddedAES5::
	.dbline -1
	.dbline 170
; }
; 
; unsigned char getSDIEmbeddedAES5(void){
	.dbline 171
; 		return sdiInput.embeddedAES.aes[4];
	lds R16,_sdiInput+24+5+4
	.dbline -2
L87:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES5 _setSDIEmbeddedAES5 fV
;           data -> R16
	.even
_setSDIEmbeddedAES5::
	.dbline -1
	.dbline 174
; }
; 		
; void setSDIEmbeddedAES5(unsigned char data){
	.dbline 175
; 	 if (data != sdiInput.embeddedAES.aes[4])
	lds R2,_sdiInput+24+5+4
	cp R16,R2
	breq L92
X6:
	.dbline 176
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L92:
	.dbline 178
; 		
; 	 sdiInput.embeddedAES.aes[4] = data;
	sts _sdiInput+24+5+4,R16
	.dbline -2
L91:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES6 _getSDIEmbeddedAES6 fc
	.even
_getSDIEmbeddedAES6::
	.dbline -1
	.dbline 181
; }
; 
; unsigned char getSDIEmbeddedAES6(void){
	.dbline 182
; 		return sdiInput.embeddedAES.aes[5];
	lds R16,_sdiInput+24+5+5
	.dbline -2
L101:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES6 _setSDIEmbeddedAES6 fV
;           data -> R16
	.even
_setSDIEmbeddedAES6::
	.dbline -1
	.dbline 185
; }
; 		
; void setSDIEmbeddedAES6(unsigned char data){
	.dbline 186
; 	 if (data != sdiInput.embeddedAES.aes[5])
	lds R2,_sdiInput+24+5+5
	cp R16,R2
	breq L106
X7:
	.dbline 187
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L106:
	.dbline 189
; 		
; 	 sdiInput.embeddedAES.aes[5] = data;
	sts _sdiInput+24+5+5,R16
	.dbline -2
L105:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES7 _getSDIEmbeddedAES7 fc
	.even
_getSDIEmbeddedAES7::
	.dbline -1
	.dbline 192
; }
; 
; unsigned char getSDIEmbeddedAES7(void){
	.dbline 193
; 		return sdiInput.embeddedAES.aes[6];
	lds R16,_sdiInput+24+5+6
	.dbline -2
L115:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES7 _setSDIEmbeddedAES7 fV
;           data -> R16
	.even
_setSDIEmbeddedAES7::
	.dbline -1
	.dbline 196
; }
; 		
; void setSDIEmbeddedAES7(unsigned char data){
	.dbline 197
; 	 if (data != sdiInput.embeddedAES.aes[6])
	lds R2,_sdiInput+24+5+6
	cp R16,R2
	breq L120
X8:
	.dbline 198
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L120:
	.dbline 200
; 		
; 	 sdiInput.embeddedAES.aes[6] = data;
	sts _sdiInput+24+5+6,R16
	.dbline -2
L119:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIEmbeddedAES8 _getSDIEmbeddedAES8 fc
	.even
_getSDIEmbeddedAES8::
	.dbline -1
	.dbline 203
; }
; 
; unsigned char getSDIEmbeddedAES8(void){
	.dbline 204
; 		return sdiInput.embeddedAES.aes[7];
	lds R16,_sdiInput+24+5+7
	.dbline -2
L129:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES8 _setSDIEmbeddedAES8 fV
;           data -> R16
	.even
_setSDIEmbeddedAES8::
	.dbline -1
	.dbline 207
; }
; 		
; void setSDIEmbeddedAES8(unsigned char data){
	.dbline 208
; 	 if (data != sdiInput.embeddedAES.aes[7])
	lds R2,_sdiInput+24+5+7
	cp R16,R2
	breq L134
X9:
	.dbline 209
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
L134:
	.dbline 211
; 		
; 	 sdiInput.embeddedAES.aes[7] = data;
	sts _sdiInput+24+5+7,R16
	.dbline -2
L133:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e clearSDIErrorSDOnlyReset _clearSDIErrorSDOnlyReset fV
	.even
_clearSDIErrorSDOnlyReset::
	.dbline -1
	.dbline 214
; }
; 
; void clearSDIErrorSDOnlyReset(void){
	.dbline 215
; 		sdiInput.errorStatus.sdResetOnly = 0;
	clr R2
	sts _sdiInput+15+8,R2
	.dbline -2
L143:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIErrorSDOnlyReset _setSDIErrorSDOnlyReset fV
	.even
_setSDIErrorSDOnlyReset::
	.dbline -1
	.dbline 218
; }
; 
; void setSDIErrorSDOnlyReset(void){
	.dbline 219
; 		sdiInput.errorStatus.sdResetOnly = 1;
	ldi R24,1
	sts _sdiInput+15+8,R24
	.dbline -2
L146:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAESStable _setSDIEmbeddedAESStable fV
;           data -> R16
	.even
_setSDIEmbeddedAESStable::
	.dbline -1
	.dbline 222
; }
; 
; void setSDIEmbeddedAESStable(unsigned char data){
	.dbline 223
; 	 	sdiInput.embeddedAES.audioStable = data;
	sts _sdiInput+24+2,R16
	.dbline -2
L149:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e resetSDIEmbeddedAESStableCount _resetSDIEmbeddedAESStableCount fV
	.even
_resetSDIEmbeddedAESStableCount::
	.dbline -1
	.dbline 226
; }
; 
; void resetSDIEmbeddedAESStableCount(void){
	.dbline 227
; 	 sdiInput.embeddedAES.audioStableCounter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	ldi R25,0
	sts _sdiInput+24+3+1,R25
	sts _sdiInput+24+3,R24
	.dbline -2
L152:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIEmbeddedAESStableCount _clearSDIEmbeddedAESStableCount fV
	.even
_clearSDIEmbeddedAESStableCount::
	.dbline -1
	.dbline 230
; }
; 
; void clearSDIEmbeddedAESStableCount(void){
	.dbline 231
; 	 sdiInput.embeddedAES.audioStableCounter = 0;
	clr R2
	clr R3
	sts _sdiInput+24+3+1,R3
	sts _sdiInput+24+3,R2
	.dbline -2
L155:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e checkSDIEmbeddedAudioStability _checkSDIEmbeddedAudioStability fV
	.even
_checkSDIEmbeddedAudioStability::
	.dbline -1
	.dbline 234
; }
; 
; void checkSDIEmbeddedAudioStability(void){
	.dbline 235
; 	 if ((getSDIstatus() != NO_LOCK) && (sdiInput.embeddedAES.audioStableCounter == 0))
	xcall _getSDIstatus
	tst R16
	breq L159
X10:
	lds R2,_sdiInput+24+3
	lds R3,_sdiInput+24+3+1
	tst R2
	brne L159
	tst R3
	brne L159
X11:
	.dbline 236
;  	 	sdiInput.embeddedAES.audioStable = YES;
	ldi R24,1
	sts _sdiInput+24+2,R24
	xjmp L160
L159:
	.dbline 237
;  	 else{
	.dbline 238
;  	 	sdiInput.embeddedAES.audioStableCounter--;
	lds R24,_sdiInput+24+3
	lds R25,_sdiInput+24+3+1
	sbiw R24,1
	sts _sdiInput+24+3+1,R25
	sts _sdiInput+24+3,R24
	.dbline 239
; 		sdiInput.embeddedAES.audioStable = NO;
	clr R2
	sts _sdiInput+24+2,R2
	.dbline 240
; 	}
L160:
	.dbline -2
L158:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAESStable _getSDIEmbeddedAESStable fc
	.even
_getSDIEmbeddedAESStable::
	.dbline -1
	.dbline 243
; 
; }
; unsigned char getSDIEmbeddedAESStable(void){
	.dbline 244
; 		return sdiInput.embeddedAES.audioStable;
	lds R16,_sdiInput+24+2
	.dbline -2
L169:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIErrorResetStatus _getSDIErrorResetStatus fc
	.even
_getSDIErrorResetStatus::
	.dbline -1
	.dbline 248
; }
; 
; 
; unsigned char getSDIErrorResetStatus(void){
	.dbline 249
; 		return sdiInput.errorStatus.ResetEnable;
	lds R16,_sdiInput+15+5
	.dbline -2
L172:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIErrorResetStatus _setSDIErrorResetStatus fV
	.even
_setSDIErrorResetStatus::
	.dbline -1
	.dbline 252
; }
; 
; void setSDIErrorResetStatus(void){
	.dbline 253
; 		sdiInput.errorStatus.ResetEnable = 1;
	ldi R24,1
	sts _sdiInput+15+5,R24
	.dbline -2
L175:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIErrorResetStatus _clearSDIErrorResetStatus fV
	.even
_clearSDIErrorResetStatus::
	.dbline -1
	.dbline 256
; }
; 
; void clearSDIErrorResetStatus(void){
	.dbline 257
; 		sdiInput.errorStatus.ResetEnable = 0;
	clr R2
	sts _sdiInput+15+5,R2
	.dbline 258
; 		sdiInput.errorStatus.ResetCount = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _sdiInput+15+6+1,R25
	sts _sdiInput+15+6,R24
	.dbline -2
L178:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIErrorSDOnlyResetStatus _getSDIErrorSDOnlyResetStatus fc
	.even
_getSDIErrorSDOnlyResetStatus::
	.dbline -1
	.dbline 261
; }
; 
; unsigned char getSDIErrorSDOnlyResetStatus(void){
	.dbline 262
; 		return sdiInput.errorStatus.sdResetOnly;
	lds R16,_sdiInput+15+8
	.dbline -2
L183:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIstatus _getSDIstatus fc
	.even
_getSDIstatus::
	.dbline -1
	.dbline 266
; }
; 
; 
; unsigned char getSDIstatus(void){
	.dbline 267
; 		 return sdiInput.status;
	lds R16,_sdiInput
	.dbline -2
L186:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIformat _getSDIformat fc
	.even
_getSDIformat::
	.dbline -1
	.dbline 270
; }
; 
; unsigned char getSDIformat(void){
	.dbline 271
; 		 return sdiInput.format;
	lds R16,_sdiInput+1
	.dbline -2
L187:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlags _getSDIvideoFlags fi
	.even
_getSDIvideoFlags::
	.dbline -1
	.dbline 274
; }
; 
; unsigned int getSDIvideoFlags(void){
	.dbline 275
; 		 return 1;
	ldi R16,1
	ldi R17,0
	.dbline -2
L189:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsFrameRate24 _getSDIvideoFlagsFrameRate24 fc
	.even
_getSDIvideoFlagsFrameRate24::
	.dbline -1
	.dbline 278
; }
; 
; unsigned char getSDIvideoFlagsFrameRate24(void){
	.dbline 279
; 		 return (sdiInput.videoFlags.frameRate24);
	lds R16,_sdiInput+2+1
	.dbline -2
L190:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsFrameRate25 _getSDIvideoFlagsFrameRate25 fc
	.even
_getSDIvideoFlagsFrameRate25::
	.dbline -1
	.dbline 282
; }
; 
; unsigned char getSDIvideoFlagsFrameRate25(void){
	.dbline 283
; 		 return (sdiInput.videoFlags.frameRate25);
	lds R16,_sdiInput+2+2
	.dbline -2
L193:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsFrameRate30 _getSDIvideoFlagsFrameRate30 fc
	.even
_getSDIvideoFlagsFrameRate30::
	.dbline -1
	.dbline 286
; }
; 
; unsigned char getSDIvideoFlagsFrameRate30(void){
	.dbline 287
; 		 return (sdiInput.videoFlags.frameRate30);
	lds R16,_sdiInput+2+3
	.dbline -2
L196:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsFrameRate60 _getSDIvideoFlagsFrameRate60 fc
	.even
_getSDIvideoFlagsFrameRate60::
	.dbline -1
	.dbline 290
; }
; 
; unsigned char getSDIvideoFlagsFrameRate60(void){
	.dbline 291
; 		 return (sdiInput.videoFlags.frameRate60);
	lds R16,_sdiInput+2+4
	.dbline -2
L199:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsFrameRate50 _getSDIvideoFlagsFrameRate50 fc
	.even
_getSDIvideoFlagsFrameRate50::
	.dbline -1
	.dbline 294
; }
; 
; unsigned char getSDIvideoFlagsFrameRate50(void){
	.dbline 295
; 		 return (sdiInput.videoFlags.frameRate50);
	lds R16,_sdiInput+2+5
	.dbline -2
L202:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsPullDown1001 _getSDIvideoFlagsPullDown1001 fc
	.even
_getSDIvideoFlagsPullDown1001::
	.dbline -1
	.dbline 298
; }
; 
; unsigned char getSDIvideoFlagsPullDown1001(void){
	.dbline 299
; 		 return (sdiInput.videoFlags.pulldown1001);
	lds R16,_sdiInput+2+6
	.dbline -2
L205:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsLines625 _getSDIvideoFlagsLines625 fc
	.even
_getSDIvideoFlagsLines625::
	.dbline -1
	.dbline 302
; }
; 
; unsigned char getSDIvideoFlagsLines625(void){
	.dbline 303
; 		 return (sdiInput.videoFlags.lines625);
	lds R16,_sdiInput+2+7
	.dbline -2
L208:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsLines525 _getSDIvideoFlagsLines525 fc
	.even
_getSDIvideoFlagsLines525::
	.dbline -1
	.dbline 306
; }
; 
; unsigned char getSDIvideoFlagsLines525(void){
	.dbline 307
; 		 return (sdiInput.videoFlags.lines525);
	lds R16,_sdiInput+2+8
	.dbline -2
L211:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsLines720 _getSDIvideoFlagsLines720 fc
	.even
_getSDIvideoFlagsLines720::
	.dbline -1
	.dbline 310
; }
; 
; unsigned char getSDIvideoFlagsLines720(void){
	.dbline 311
; 		 return (sdiInput.videoFlags.lines720);
	lds R16,_sdiInput+2+9
	.dbline -2
L214:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsLines1080 _getSDIvideoFlagsLines1080 fc
	.even
_getSDIvideoFlagsLines1080::
	.dbline -1
	.dbline 314
; }
; 
; unsigned char getSDIvideoFlagsLines1080(void){
	.dbline 315
; 		 return (sdiInput.videoFlags.lines1080);
	lds R16,_sdiInput+2+10
	.dbline -2
L217:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsHD _getSDIvideoFlagsHD fc
	.even
_getSDIvideoFlagsHD::
	.dbline -1
	.dbline 318
; }
; 
; unsigned char getSDIvideoFlagsHD(void){
	.dbline 319
; 		 return (sdiInput.videoFlags.hd);
	lds R16,_sdiInput+2+11
	.dbline -2
L220:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIvideoFlagsSD _getSDIvideoFlagsSD fc
	.even
_getSDIvideoFlagsSD::
	.dbline -1
	.dbline 322
; }
; 
; unsigned char getSDIvideoFlagsSD(void){
	.dbline 323
; 		 return (sdiInput.videoFlags.sd);
	lds R16,_sdiInput+2+12
	.dbline -2
L223:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAESStatusChange _getSDIEmbeddedAESStatusChange fc
	.even
_getSDIEmbeddedAESStatusChange::
	.dbline -1
	.dbline 326
; }
; 
; unsigned char getSDIEmbeddedAESStatusChange(void){
	.dbline 327
; 		 return (sdiInput.embeddedAES.embeddedAESStatusChange);
	lds R16,_sdiInput+24
	.dbline -2
L226:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES1format _getSDIEmbeddedAES1format fc
	.even
_getSDIEmbeddedAES1format::
	.dbline -1
	.dbline 330
; }		 	 
; 		 
; unsigned char getSDIEmbeddedAES1format(void){
	.dbline 331
; 		 return (sdiInput.embeddedAESformat[0]);
	lds R16,_sdiInput+37
	.dbline -2
L228:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES1compressed _getSDIEmbeddedAES1compressed fc
	.even
_getSDIEmbeddedAES1compressed::
	.dbline -1
	.dbline 334
; }
; 
; unsigned char getSDIEmbeddedAES1compressed(void){
	.dbline 335
; 		 return (sdiInput.embeddedAEScompressed[0]);
	lds R16,_sdiInput+45
	.dbline -2
L230:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES2format _getSDIEmbeddedAES2format fc
	.even
_getSDIEmbeddedAES2format::
	.dbline -1
	.dbline 338
; }
; 
; unsigned char getSDIEmbeddedAES2format(void){
	.dbline 339
; 		 return (sdiInput.embeddedAESformat[1]);
	lds R16,_sdiInput+37+1
	.dbline -2
L232:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES2compressed _getSDIEmbeddedAES2compressed fc
	.even
_getSDIEmbeddedAES2compressed::
	.dbline -1
	.dbline 342
; }		 		 
; 
; unsigned char getSDIEmbeddedAES2compressed(void){
	.dbline 343
; 		 return (sdiInput.embeddedAEScompressed[1]);
	lds R16,_sdiInput+45+1
	.dbline -2
L235:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES3format _getSDIEmbeddedAES3format fc
	.even
_getSDIEmbeddedAES3format::
	.dbline -1
	.dbline 346
; }
; 
; unsigned char getSDIEmbeddedAES3format(void){
	.dbline 347
; 		 return (sdiInput.embeddedAESformat[2]);
	lds R16,_sdiInput+37+2
	.dbline -2
L238:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES3compressed _getSDIEmbeddedAES3compressed fc
	.even
_getSDIEmbeddedAES3compressed::
	.dbline -1
	.dbline 350
; }		 		 
; 
; unsigned char getSDIEmbeddedAES3compressed(void){
	.dbline 351
; 		 return (sdiInput.embeddedAEScompressed[2]);
	lds R16,_sdiInput+45+2
	.dbline -2
L241:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES4format _getSDIEmbeddedAES4format fc
	.even
_getSDIEmbeddedAES4format::
	.dbline -1
	.dbline 354
; }
; 
; unsigned char getSDIEmbeddedAES4format(void){
	.dbline 355
; 		 return (sdiInput.embeddedAESformat[3]);
	lds R16,_sdiInput+37+3
	.dbline -2
L244:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES4compressed _getSDIEmbeddedAES4compressed fc
	.even
_getSDIEmbeddedAES4compressed::
	.dbline -1
	.dbline 358
; }		 		 
; 
; unsigned char getSDIEmbeddedAES4compressed(void){
	.dbline 359
; 		 return (sdiInput.embeddedAEScompressed[3]);
	lds R16,_sdiInput+45+3
	.dbline -2
L247:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES5format _getSDIEmbeddedAES5format fc
	.even
_getSDIEmbeddedAES5format::
	.dbline -1
	.dbline 362
; }
; 
; unsigned char getSDIEmbeddedAES5format(void){
	.dbline 363
; 		 return (sdiInput.embeddedAESformat[4]);
	lds R16,_sdiInput+37+4
	.dbline -2
L250:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES5compressed _getSDIEmbeddedAES5compressed fc
	.even
_getSDIEmbeddedAES5compressed::
	.dbline -1
	.dbline 366
; }		 		 
; 
; unsigned char getSDIEmbeddedAES5compressed(void){
	.dbline 367
; 		 return (sdiInput.embeddedAEScompressed[4]);
	lds R16,_sdiInput+45+4
	.dbline -2
L253:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES6format _getSDIEmbeddedAES6format fc
	.even
_getSDIEmbeddedAES6format::
	.dbline -1
	.dbline 370
; }
; 
; unsigned char getSDIEmbeddedAES6format(void){
	.dbline 371
; 		 return (sdiInput.embeddedAESformat[5]);
	lds R16,_sdiInput+37+5
	.dbline -2
L256:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES6compressed _getSDIEmbeddedAES6compressed fc
	.even
_getSDIEmbeddedAES6compressed::
	.dbline -1
	.dbline 374
; }		 		 
; 
; unsigned char getSDIEmbeddedAES6compressed(void){
	.dbline 375
; 		 return (sdiInput.embeddedAEScompressed[5]);
	lds R16,_sdiInput+45+5
	.dbline -2
L259:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES7format _getSDIEmbeddedAES7format fc
	.even
_getSDIEmbeddedAES7format::
	.dbline -1
	.dbline 378
; }
; 
; unsigned char getSDIEmbeddedAES7format(void){
	.dbline 379
; 		 return (sdiInput.embeddedAESformat[6]);
	lds R16,_sdiInput+37+6
	.dbline -2
L262:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES7compressed _getSDIEmbeddedAES7compressed fc
	.even
_getSDIEmbeddedAES7compressed::
	.dbline -1
	.dbline 382
; }		 		 
; 
; unsigned char getSDIEmbeddedAES7compressed(void){
	.dbline 383
; 		 return (sdiInput.embeddedAEScompressed[6]);
	lds R16,_sdiInput+45+6
	.dbline -2
L265:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES8format _getSDIEmbeddedAES8format fc
	.even
_getSDIEmbeddedAES8format::
	.dbline -1
	.dbline 386
; }
; 
; unsigned char getSDIEmbeddedAES8format(void){
	.dbline 387
; 		 return (sdiInput.embeddedAESformat[7]);
	lds R16,_sdiInput+37+7
	.dbline -2
L268:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIEmbeddedAES8compressed _getSDIEmbeddedAES8compressed fc
	.even
_getSDIEmbeddedAES8compressed::
	.dbline -1
	.dbline 390
; }		 		 
; 
; unsigned char getSDIEmbeddedAES8compressed(void){
	.dbline 391
; 		 return (sdiInput.embeddedAEScompressed[7]);
	lds R16,_sdiInput+45+7
	.dbline -2
L271:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIformat _setSDIformat fV
;           data -> R16
	.even
_setSDIformat::
	.dbline -1
	.dbline 394
; }
; 
; void setSDIformat(unsigned char data){
	.dbline 395
; 	 sdiInput.format = data;
	sts _sdiInput+1,R16
	.dbline -2
L274:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e setSDIstatus _setSDIstatus fV
;           data -> R16
	.even
_setSDIstatus::
	.dbline -1
	.dbline 398
; }
; 
; void setSDIstatus(unsigned char data){
	.dbline 399
; 	sdiInput.status = data;
	sts _sdiInput,R16
	.dbline -2
L276:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getSDIvideoFlagsVideoStatusChange _getSDIvideoFlagsVideoStatusChange fc
	.even
_getSDIvideoFlagsVideoStatusChange::
	.dbline -1
	.dbline 402
; }
; 
; unsigned char getSDIvideoFlagsVideoStatusChange(void){
	.dbline 403
; 	return sdiInput.videoFlags.videoStatusChange;
	lds R16,_sdiInput+2
	.dbline -2
L277:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIvideoFlagsVideoStatusChange _setSDIvideoFlagsVideoStatusChange fV
	.even
_setSDIvideoFlagsVideoStatusChange::
	.dbline -1
	.dbline 406
; }		
;  
; void setSDIvideoFlagsVideoStatusChange(void){
	.dbline 407
; 	 sdiInput.videoFlags.videoStatusChange = 1;
	ldi R24,1
	sts _sdiInput+2,R24
	.dbline 408
; 	 setSDIerrorsFormatChange();
	xcall _setSDIerrorsFormatChange
	.dbline -2
L279:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIvideoFlagsVideoStatusChange _clearSDIvideoFlagsVideoStatusChange fV
	.even
_clearSDIvideoFlagsVideoStatusChange::
	.dbline -1
	.dbline 411
; }
; 
; void clearSDIvideoFlagsVideoStatusChange(void){
	.dbline 412
; 	 sdiInput.videoFlags.videoStatusChange = 0;
	clr R2
	sts _sdiInput+2,R2
	.dbline -2
L281:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIerrorsStatusChange _getSDIerrorsStatusChange fc
	.even
_getSDIerrorsStatusChange::
	.dbline -1
	.dbline 416
; }
; 
; 
; unsigned char getSDIerrorsStatusChange(void){
	.dbline 417
; 	 return sdiInput.errorStatus.errorStatusChange;
	lds R16,_sdiInput+15
	.dbline -2
L283:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIerrorsStatusChange _setSDIerrorsStatusChange fV
	.even
_setSDIerrorsStatusChange::
	.dbline -1
	.dbline 420
; }	 
; 
; void setSDIerrorsStatusChange(void){
	.dbline 421
; 	 sdiInput.errorStatus.errorStatusChange = 1;
	ldi R24,1
	sts _sdiInput+15,R24
	.dbline -2
L285:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIerrorsStatusChange _clearSDIerrorsStatusChange fV
	.even
_clearSDIerrorsStatusChange::
	.dbline -1
	.dbline 424
; }
; 
; void clearSDIerrorsStatusChange(void){
	.dbline 425
; 	 sdiInput.errorStatus.errorStatusChange = 0;
	clr R2
	sts _sdiInput+15,R2
	.dbline -2
L287:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIerrorsSDFifoFullError _getSDIerrorsSDFifoFullError fc
	.even
_getSDIerrorsSDFifoFullError::
	.dbline -1
	.dbline 428
; }
; 	
; unsigned char getSDIerrorsSDFifoFullError(void){
	.dbline 429
; 	 return sdiInput.errorStatus.sdFifoFullError;
	lds R16,_sdiInput+15+3
	.dbline -2
L289:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIerrorsSDFifoFullError _setSDIerrorsSDFifoFullError fV
;           data -> R10
	.even
_setSDIerrorsSDFifoFullError::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 432
; }	 
; 
; void setSDIerrorsSDFifoFullError(unsigned char data){
	.dbline 433
; 	 sdiInput.errorStatus.sdFifoFullError = data;
	sts _sdiInput+15+3,R10
	.dbline 434
; 	 setSDIerrorsStatusChange();
	xcall _setSDIerrorsStatusChange
	.dbline -2
L292:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e clearSDIerrorsSDFifoFullError _clearSDIerrorsSDFifoFullError fV
	.even
_clearSDIerrorsSDFifoFullError::
	.dbline -1
	.dbline 437
; }
; 
; void clearSDIerrorsSDFifoFullError(void){
	.dbline 438
; 	 sdiInput.errorStatus.sdFifoFullError = 0;
	clr R2
	sts _sdiInput+15+3,R2
	.dbline -2
L295:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIerrorsSDMuxingError _getSDIerrorsSDMuxingError fc
	.even
_getSDIerrorsSDMuxingError::
	.dbline -1
	.dbline 441
; }
; 
; unsigned char getSDIerrorsSDMuxingError(void){
	.dbline 442
; 	 return sdiInput.errorStatus.sdMuxingError;
	lds R16,_sdiInput+15+1
	.dbline -2
L298:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIerrorsSDMuxingError _setSDIerrorsSDMuxingError fV
;           data -> R10
	.even
_setSDIerrorsSDMuxingError::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 445
; }	 
; 
; void setSDIerrorsSDMuxingError(unsigned char data){
	.dbline 446
; 	 sdiInput.errorStatus.sdMuxingError = data;
	sts _sdiInput+15+1,R10
	.dbline 447
; 	 setSDIerrorsStatusChange();
	xcall _setSDIerrorsStatusChange
	.dbline -2
L301:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e clearSDIerrorsSDMuxingError _clearSDIerrorsSDMuxingError fV
	.even
_clearSDIerrorsSDMuxingError::
	.dbline -1
	.dbline 450
; }
; 
; void clearSDIerrorsSDMuxingError(void){
	.dbline 451
; 	 sdiInput.errorStatus.sdMuxingError = 0;
	clr R2
	sts _sdiInput+15+1,R2
	.dbline -2
L304:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSDIerrorsFormatChange _getSDIerrorsFormatChange fc
	.even
_getSDIerrorsFormatChange::
	.dbline -1
	.dbline 454
; }
; 
; unsigned char getSDIerrorsFormatChange(void){
	.dbline 455
; 	 return sdiInput.errorStatus.formatChange;
	lds R16,_sdiInput+15+4
	.dbline -2
L307:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIerrorsFormatChange _setSDIerrorsFormatChange fV
	.even
_setSDIerrorsFormatChange::
	.dbline -1
	.dbline 458
; }	 
; 
; void setSDIerrorsFormatChange(void){
	.dbline 459
; 	 sdiInput.errorStatus.formatChange = 1;
	ldi R24,1
	sts _sdiInput+15+4,R24
	.dbline 460
; 	 setSDIerrorsStatusChange();
	xcall _setSDIerrorsStatusChange
	.dbline -2
L310:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIerrorsFormatChange _clearSDIerrorsFormatChange fV
	.even
_clearSDIerrorsFormatChange::
	.dbline -1
	.dbline 463
; }
; 
; void clearSDIerrorsFormatChange(void){
	.dbline 464
; 	 sdiInput.errorStatus.formatChange = 0;
	clr R2
	sts _sdiInput+15+4,R2
	.dbline -2
L313:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIvideoFlagsFrameRate24 _setSDIvideoFlagsFrameRate24 fV
;           data -> R10
	.even
_setSDIvideoFlagsFrameRate24::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 467
; }
; 	 
; void setSDIvideoFlagsFrameRate24(unsigned char data){
	.dbline 468
; 	if (data != sdiInput.videoFlags.frameRate24)
	lds R2,_sdiInput+2+1
	cp R10,R2
	breq L317
X12:
	.dbline 469
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L317:
	.dbline 471
; 	
; 	if (data)
	tst R10
	breq L321
X13:
	.dbline 472
; 		sdiInput.videoFlags.frameRate24 = 1;
	ldi R24,1
	sts _sdiInput+2+1,R24
	xjmp L322
L321:
	.dbline 474
; 	else
; 		sdiInput.videoFlags.frameRate24 = 0;
	clr R2
	sts _sdiInput+2+1,R2
L322:
	.dbline -2
L316:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsFrameRate25 _setSDIvideoFlagsFrameRate25 fV
;           data -> R10
	.even
_setSDIvideoFlagsFrameRate25::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 477
; }
; 
; void setSDIvideoFlagsFrameRate25(unsigned char data){
	.dbline 478
; 	if (data != sdiInput.videoFlags.frameRate25)
	lds R2,_sdiInput+2+2
	cp R10,R2
	breq L328
X14:
	.dbline 479
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L328:
	.dbline 481
; 	
; 	if (data)
	tst R10
	breq L332
X15:
	.dbline 482
; 		sdiInput.videoFlags.frameRate25 = 1;
	ldi R24,1
	sts _sdiInput+2+2,R24
	xjmp L333
L332:
	.dbline 484
; 	else
; 		sdiInput.videoFlags.frameRate25 = 0;
	clr R2
	sts _sdiInput+2+2,R2
L333:
	.dbline -2
L327:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsFrameRate30 _setSDIvideoFlagsFrameRate30 fV
;           data -> R10
	.even
_setSDIvideoFlagsFrameRate30::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 487
; }
; 
; void setSDIvideoFlagsFrameRate30(unsigned char data){
	.dbline 488
; 	if (data != sdiInput.videoFlags.frameRate30)
	lds R2,_sdiInput+2+3
	cp R10,R2
	breq L339
X16:
	.dbline 489
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L339:
	.dbline 491
; 	
; 	if (data)
	tst R10
	breq L343
X17:
	.dbline 492
; 		sdiInput.videoFlags.frameRate30 = 1;
	ldi R24,1
	sts _sdiInput+2+3,R24
	xjmp L344
L343:
	.dbline 494
; 	else
; 		sdiInput.videoFlags.frameRate30 = 0;
	clr R2
	sts _sdiInput+2+3,R2
L344:
	.dbline -2
L338:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsFrameRate60 _setSDIvideoFlagsFrameRate60 fV
;           data -> R10
	.even
_setSDIvideoFlagsFrameRate60::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 497
; }
; 
; void setSDIvideoFlagsFrameRate60(unsigned char data){
	.dbline 498
; 	if (data != sdiInput.videoFlags.frameRate60)
	lds R2,_sdiInput+2+4
	cp R10,R2
	breq L350
X18:
	.dbline 499
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L350:
	.dbline 501
; 	
; 	if (data)
	tst R10
	breq L354
X19:
	.dbline 502
; 		sdiInput.videoFlags.frameRate60 = 1;
	ldi R24,1
	sts _sdiInput+2+4,R24
	xjmp L355
L354:
	.dbline 504
; 	else
; 		sdiInput.videoFlags.frameRate60 = 0;
	clr R2
	sts _sdiInput+2+4,R2
L355:
	.dbline -2
L349:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsFrameRate50 _setSDIvideoFlagsFrameRate50 fV
;           data -> R10
	.even
_setSDIvideoFlagsFrameRate50::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 507
; }
; 
; void setSDIvideoFlagsFrameRate50(unsigned char data){
	.dbline 508
; 	if (data != sdiInput.videoFlags.frameRate50)
	lds R2,_sdiInput+2+5
	cp R10,R2
	breq L361
X20:
	.dbline 509
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L361:
	.dbline 511
; 	
; 	if (data)
	tst R10
	breq L365
X21:
	.dbline 512
; 		sdiInput.videoFlags.frameRate50 = 1;
	ldi R24,1
	sts _sdiInput+2+5,R24
	xjmp L366
L365:
	.dbline 514
; 	else
; 		sdiInput.videoFlags.frameRate50 = 0;
	clr R2
	sts _sdiInput+2+5,R2
L366:
	.dbline -2
L360:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsPullDown1001 _setSDIvideoFlagsPullDown1001 fV
;           data -> R10
	.even
_setSDIvideoFlagsPullDown1001::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 518
; 		
; }
; 
; void setSDIvideoFlagsPullDown1001(unsigned char data){
	.dbline 519
; 	if (data != sdiInput.videoFlags.pulldown1001)
	lds R2,_sdiInput+2+6
	cp R10,R2
	breq L372
X22:
	.dbline 520
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L372:
	.dbline 522
; 	
; 	if (data)
	tst R10
	breq L376
X23:
	.dbline 523
; 		sdiInput.videoFlags.pulldown1001 = 1;
	ldi R24,1
	sts _sdiInput+2+6,R24
	xjmp L377
L376:
	.dbline 525
; 	else
; 		sdiInput.videoFlags.pulldown1001 = 0;
	clr R2
	sts _sdiInput+2+6,R2
L377:
	.dbline -2
L371:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsLines625 _setSDIvideoFlagsLines625 fV
;           data -> R10
	.even
_setSDIvideoFlagsLines625::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 529
; 		
; }
; 
; void setSDIvideoFlagsLines625(unsigned char data){
	.dbline 530
; 	if (data != sdiInput.videoFlags.lines625)
	lds R2,_sdiInput+2+7
	cp R10,R2
	breq L383
X24:
	.dbline 531
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L383:
	.dbline 533
; 	
; 	if (data)
	tst R10
	breq L387
X25:
	.dbline 534
; 		sdiInput.videoFlags.lines625 = 1;
	ldi R24,1
	sts _sdiInput+2+7,R24
	xjmp L388
L387:
	.dbline 536
; 	else
; 		sdiInput.videoFlags.lines625 = 0;
	clr R2
	sts _sdiInput+2+7,R2
L388:
	.dbline -2
L382:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsLines525 _setSDIvideoFlagsLines525 fV
;           data -> R10
	.even
_setSDIvideoFlagsLines525::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 540
; 		
; }
; 
; void setSDIvideoFlagsLines525(unsigned char data){
	.dbline 541
; 	if (data != sdiInput.videoFlags.lines525)
	lds R2,_sdiInput+2+8
	cp R10,R2
	breq L394
X26:
	.dbline 542
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L394:
	.dbline 544
; 	
; 	if (data)
	tst R10
	breq L398
X27:
	.dbline 545
; 		sdiInput.videoFlags.lines525 = 1;
	ldi R24,1
	sts _sdiInput+2+8,R24
	xjmp L399
L398:
	.dbline 547
; 	else
; 		sdiInput.videoFlags.lines525 = 0;
	clr R2
	sts _sdiInput+2+8,R2
L399:
	.dbline -2
L393:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsLines720 _setSDIvideoFlagsLines720 fV
;           data -> R10
	.even
_setSDIvideoFlagsLines720::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 551
; 		
; }
; 
; void setSDIvideoFlagsLines720(unsigned char data){
	.dbline 552
; 	if (data != sdiInput.videoFlags.lines720)
	lds R2,_sdiInput+2+9
	cp R10,R2
	breq L405
X28:
	.dbline 553
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L405:
	.dbline 555
; 	
; 	if (data)
	tst R10
	breq L409
X29:
	.dbline 556
; 		sdiInput.videoFlags.lines720 = 1;
	ldi R24,1
	sts _sdiInput+2+9,R24
	xjmp L410
L409:
	.dbline 558
; 	else
; 		sdiInput.videoFlags.lines720 = 0;
	clr R2
	sts _sdiInput+2+9,R2
L410:
	.dbline -2
L404:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsLines1080 _setSDIvideoFlagsLines1080 fV
;           data -> R10
	.even
_setSDIvideoFlagsLines1080::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 562
; 		
; }
; 
; void setSDIvideoFlagsLines1080(unsigned char data){
	.dbline 563
; 	if (data != sdiInput.videoFlags.lines1080)
	lds R2,_sdiInput+2+10
	cp R10,R2
	breq L416
X30:
	.dbline 564
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L416:
	.dbline 566
; 	
; 	if (data)
	tst R10
	breq L420
X31:
	.dbline 567
; 		sdiInput.videoFlags.lines1080 = 1;
	ldi R24,1
	sts _sdiInput+2+10,R24
	xjmp L421
L420:
	.dbline 569
; 	else
; 		sdiInput.videoFlags.lines1080 = 0;
	clr R2
	sts _sdiInput+2+10,R2
L421:
	.dbline -2
L415:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsHD _setSDIvideoFlagsHD fV
;           data -> R10
	.even
_setSDIvideoFlagsHD::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 573
; 		
; }
; 
; void setSDIvideoFlagsHD(unsigned char data){
	.dbline 574
; 	if (data != sdiInput.videoFlags.hd)
	lds R2,_sdiInput+2+11
	cp R10,R2
	breq L427
X32:
	.dbline 575
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L427:
	.dbline 577
; 	
; 	if (data)
	tst R10
	breq L431
X33:
	.dbline 578
; 		sdiInput.videoFlags.hd = 1;
	ldi R24,1
	sts _sdiInput+2+11,R24
	xjmp L432
L431:
	.dbline 580
; 	else
; 		sdiInput.videoFlags.hd = 0;
	clr R2
	sts _sdiInput+2+11,R2
L432:
	.dbline -2
L426:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIvideoFlagsSD _setSDIvideoFlagsSD fV
;           data -> R10
	.even
_setSDIvideoFlagsSD::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 584
; 		
; }
; 
; void setSDIvideoFlagsSD(unsigned char data){
	.dbline 585
; 	if (data != sdiInput.videoFlags.sd)
	lds R2,_sdiInput+2+12
	cp R10,R2
	breq L438
X34:
	.dbline 586
; 	   setSDIvideoFlagsVideoStatusChange();
	xcall _setSDIvideoFlagsVideoStatusChange
L438:
	.dbline 588
; 	
; 	if (data)
	tst R10
	breq L442
X35:
	.dbline 589
; 		sdiInput.videoFlags.sd = 1;
	ldi R24,1
	sts _sdiInput+2+12,R24
	xjmp L443
L442:
	.dbline 591
; 	else
; 		sdiInput.videoFlags.sd = 0;
	clr R2
	sts _sdiInput+2+12,R2
L443:
	.dbline -2
L437:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAESStatusChange _setSDIEmbeddedAESStatusChange fV
	.even
_setSDIEmbeddedAESStatusChange::
	.dbline -1
	.dbline 595
; 		
; }
; 
; void setSDIEmbeddedAESStatusChange(void){
	.dbline 596
; 		sdiInput.embeddedAES.embeddedAESStatusChange = 1;
	ldi R24,1
	sts _sdiInput+24,R24
	.dbline -2
L448:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearSDIEmbeddedAESStatusChange _clearSDIEmbeddedAESStatusChange fV
	.even
_clearSDIEmbeddedAESStatusChange::
	.dbline -1
	.dbline 599
; }		 	 
; 
; void clearSDIEmbeddedAESStatusChange(void){
	.dbline 600
; 	 	sdiInput.embeddedAES.embeddedAESStatusChange = 0;
	clr R2
	sts _sdiInput+24,R2
	.dbline -2
L450:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSDIEmbeddedAES1format _setSDIEmbeddedAES1format fV
;           data -> R10
	.even
_setSDIEmbeddedAES1format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 603
; }
; 				 
; void setSDIEmbeddedAES1format(unsigned char data){
	.dbline 604
; 	 if (data != sdiInput.embeddedAESformat[0])
	lds R2,_sdiInput+37
	cp R10,R2
	breq L453
X36:
	.dbline 605
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L453:
	.dbline 607
; 	
; 	sdiInput.embeddedAESformat[0] = data;
	sts _sdiInput+37,R10
	.dbline -2
L452:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES1compressed _setSDIEmbeddedAES1compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES1compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 610
;  }
; 
; void setSDIEmbeddedAES1compressed(unsigned char data){
	.dbline 611
; 	if (data != sdiInput.embeddedAEScompressed[0])
	lds R2,_sdiInput+45
	cp R10,R2
	breq L458
X37:
	.dbline 612
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L458:
	.dbline 614
; 		
; 	sdiInput.embeddedAEScompressed[0] = data;
	sts _sdiInput+45,R10
	.dbline -2
L457:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES2format _setSDIEmbeddedAES2format fV
;           data -> R10
	.even
_setSDIEmbeddedAES2format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 617
; }
;  		 
; void setSDIEmbeddedAES2format(unsigned char data){
	.dbline 618
; 	if (data != sdiInput.embeddedAESformat[1])
	lds R2,_sdiInput+37+1
	cp R10,R2
	breq L463
X38:
	.dbline 619
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L463:
	.dbline 621
; 
; 	sdiInput.embeddedAESformat[1] = data;
	sts _sdiInput+37+1,R10
	.dbline -2
L462:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES2compressed _setSDIEmbeddedAES2compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES2compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 624
; }
; 
; void setSDIEmbeddedAES2compressed(unsigned char data){
	.dbline 625
; 	if (data != sdiInput.embeddedAEScompressed[1])
	lds R2,_sdiInput+45+1
	cp R10,R2
	breq L470
X39:
	.dbline 626
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L470:
	.dbline 628
; 
; 	 sdiInput.embeddedAEScompressed[1] = data;
	sts _sdiInput+45+1,R10
	.dbline -2
L469:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES3format _setSDIEmbeddedAES3format fV
;           data -> R10
	.even
_setSDIEmbeddedAES3format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 631
; }
; 
; void setSDIEmbeddedAES3format(unsigned char data){
	.dbline 632
; 	if (data != sdiInput.embeddedAESformat[2])
	lds R2,_sdiInput+37+2
	cp R10,R2
	breq L477
X40:
	.dbline 633
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L477:
	.dbline 635
; 
; 	sdiInput.embeddedAESformat[2] = data;
	sts _sdiInput+37+2,R10
	.dbline -2
L476:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES3compressed _setSDIEmbeddedAES3compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES3compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 638
; }
; 
; void setSDIEmbeddedAES3compressed(unsigned char data){
	.dbline 639
; 	if (data != sdiInput.embeddedAEScompressed[2])
	lds R2,_sdiInput+45+2
	cp R10,R2
	breq L484
X41:
	.dbline 640
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L484:
	.dbline 642
; 
;     sdiInput.embeddedAEScompressed[2] = data;
	sts _sdiInput+45+2,R10
	.dbline -2
L483:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES4format _setSDIEmbeddedAES4format fV
;           data -> R10
	.even
_setSDIEmbeddedAES4format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 645
; }
; 
; void setSDIEmbeddedAES4format(unsigned char data){
	.dbline 646
; 	if (data != sdiInput.embeddedAESformat[3])
	lds R2,_sdiInput+37+3
	cp R10,R2
	breq L491
X42:
	.dbline 647
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L491:
	.dbline 649
; 
; 	sdiInput.embeddedAESformat[3] = data;
	sts _sdiInput+37+3,R10
	.dbline -2
L490:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES4compressed _setSDIEmbeddedAES4compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES4compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 652
; }
; 
; void setSDIEmbeddedAES4compressed(unsigned char data){
	.dbline 653
; 	if (data != sdiInput.embeddedAEScompressed[3])
	lds R2,_sdiInput+45+3
	cp R10,R2
	breq L498
X43:
	.dbline 654
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L498:
	.dbline 656
; 
; 	sdiInput.embeddedAEScompressed[3] = data;
	sts _sdiInput+45+3,R10
	.dbline -2
L497:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES5format _setSDIEmbeddedAES5format fV
;           data -> R10
	.even
_setSDIEmbeddedAES5format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 659
; }
; 
; void setSDIEmbeddedAES5format(unsigned char data){
	.dbline 660
; 	if (data != sdiInput.embeddedAESformat[4])
	lds R2,_sdiInput+37+4
	cp R10,R2
	breq L505
X44:
	.dbline 661
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L505:
	.dbline 663
; 
; 	sdiInput.embeddedAESformat[4] = data;
	sts _sdiInput+37+4,R10
	.dbline -2
L504:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES5compressed _setSDIEmbeddedAES5compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES5compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 666
; }
; 
; void setSDIEmbeddedAES5compressed(unsigned char data){
	.dbline 667
; 	if (data != sdiInput.embeddedAEScompressed[4])
	lds R2,_sdiInput+45+4
	cp R10,R2
	breq L512
X45:
	.dbline 668
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L512:
	.dbline 670
; 
; 	sdiInput.embeddedAEScompressed[4] = data;
	sts _sdiInput+45+4,R10
	.dbline -2
L511:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES6format _setSDIEmbeddedAES6format fV
;           data -> R10
	.even
_setSDIEmbeddedAES6format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 673
; }
; 
; void setSDIEmbeddedAES6format(unsigned char data){
	.dbline 674
; 	if (data != sdiInput.embeddedAESformat[5])
	lds R2,_sdiInput+37+5
	cp R10,R2
	breq L519
X46:
	.dbline 675
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L519:
	.dbline 677
; 
;     sdiInput.embeddedAESformat[5] = data;
	sts _sdiInput+37+5,R10
	.dbline -2
L518:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES6compressed _setSDIEmbeddedAES6compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES6compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 680
; }
; 
; void setSDIEmbeddedAES6compressed(unsigned char data){
	.dbline 681
; 	if (data != sdiInput.embeddedAEScompressed[5])
	lds R2,_sdiInput+45+5
	cp R10,R2
	breq L526
X47:
	.dbline 682
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L526:
	.dbline 684
; 
; 	sdiInput.embeddedAEScompressed[5] = data;
	sts _sdiInput+45+5,R10
	.dbline -2
L525:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES7format _setSDIEmbeddedAES7format fV
;           data -> R10
	.even
_setSDIEmbeddedAES7format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 687
; }
; 
; void setSDIEmbeddedAES7format(unsigned char data){
	.dbline 688
; 	if (data != sdiInput.embeddedAESformat[6])
	lds R2,_sdiInput+37+6
	cp R10,R2
	breq L533
X48:
	.dbline 689
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L533:
	.dbline 691
; 
; 	sdiInput.embeddedAESformat[6] = data;
	sts _sdiInput+37+6,R10
	.dbline -2
L532:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES7compressed _setSDIEmbeddedAES7compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES7compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 694
; }
; 
; void setSDIEmbeddedAES7compressed(unsigned char data){
	.dbline 695
; 	if (data != sdiInput.embeddedAEScompressed[6])
	lds R2,_sdiInput+45+6
	cp R10,R2
	breq L540
X49:
	.dbline 696
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L540:
	.dbline 698
; 
; 	 sdiInput.embeddedAEScompressed[6] = data;
	sts _sdiInput+45+6,R10
	.dbline -2
L539:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES8format _setSDIEmbeddedAES8format fV
;           data -> R10
	.even
_setSDIEmbeddedAES8format::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 701
; }
; 
; void setSDIEmbeddedAES8format(unsigned char data){
	.dbline 702
; 	if (data != sdiInput.embeddedAESformat[7])
	lds R2,_sdiInput+37+7
	cp R10,R2
	breq L547
X50:
	.dbline 703
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L547:
	.dbline 705
; 
; 	sdiInput.embeddedAESformat[7] = data;
	sts _sdiInput+37+7,R10
	.dbline -2
L546:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e setSDIEmbeddedAES8compressed _setSDIEmbeddedAES8compressed fV
;           data -> R10
	.even
_setSDIEmbeddedAES8compressed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 708
; }
; 
; void setSDIEmbeddedAES8compressed(unsigned char data){
	.dbline 709
; 	if (data != sdiInput.embeddedAEScompressed[7])
	lds R2,_sdiInput+45+7
	cp R10,R2
	breq L554
X51:
	.dbline 710
; 	 	setSDIEmbeddedAESStatusChange();
	xcall _setSDIEmbeddedAESStatusChange
L554:
	.dbline 712
; 
; 	 sdiInput.embeddedAEScompressed[7] = data;
	sts _sdiInput+45+7,R10
	.dbline -2
L553:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e checkSDIInReset _checkSDIInReset fc
	.even
_checkSDIInReset::
	.dbline -1
	.dbline 715
; }
; 
; unsigned char checkSDIInReset(void){
	.dbline 716
; 	 if ((sdiInput.errorStatus.ResetEnable) && (sdiInput.errorStatus.ResetCount != 0)){
	lds R2,_sdiInput+15+5
	tst R2
	breq L561
X52:
	lds R2,_sdiInput+15+6
	lds R3,_sdiInput+15+6+1
	tst R2
	brne X53
	tst R3
	breq L561
X53:
	.dbline 716
	.dbline 717
; 	 	sdiInput.errorStatus.ResetCount--;
	movw R24,R2
	sbiw R24,1
	sts _sdiInput+15+6+1,R25
	sts _sdiInput+15+6,R24
	.dbline 718
; 	 	return YES;
	ldi R16,1
	xjmp L560
L561:
	.dbline 720
; 	} else
; 	 	 return NO;
	clr R16
	.dbline -2
L560:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\SDI.c
_sdiInput::
	.blkb 53
	.dbstruct 0 13 SDIvideoFlags
	.dbfield 0 videoStatusChange c
	.dbfield 1 frameRate24 c
	.dbfield 2 frameRate25 c
	.dbfield 3 frameRate30 c
	.dbfield 4 frameRate60 c
	.dbfield 5 frameRate50 c
	.dbfield 6 pulldown1001 c
	.dbfield 7 lines625 c
	.dbfield 8 lines525 c
	.dbfield 9 lines720 c
	.dbfield 10 lines1080 c
	.dbfield 11 hd c
	.dbfield 12 sd c
	.dbend
	.dbstruct 0 9 errors
	.dbfield 0 errorStatusChange c
	.dbfield 1 sdMuxingError c
	.dbfield 2 groupDetectError c
	.dbfield 3 sdFifoFullError c
	.dbfield 4 formatChange c
	.dbfield 5 ResetEnable c
	.dbfield 6 ResetCount i
	.dbfield 8 sdResetOnly c
	.dbend
	.dbstruct 0 13 EmbeddedAES
	.dbfield 0 embeddedAESStatusChange c
	.dbfield 1 embeddedAESAvailable c
	.dbfield 2 audioStable c
	.dbfield 3 audioStableCounter i
	.dbfield 5 aes A[8:8]c
	.dbend
	.dbstruct 0 53 SDI
	.dbfield 0 status c
	.dbfield 1 format c
	.dbfield 2 videoFlags S[SDIvideoFlags]
	.dbfield 15 errorStatus S[errors]
	.dbfield 24 embeddedAES S[EmbeddedAES]
	.dbfield 37 embeddedAESformat A[8:8]c
	.dbfield 45 embeddedAEScompressed A[8:8]c
	.dbend
	.dbsym e sdiInput _sdiInput S[SDI]
; 	 	 
; }
