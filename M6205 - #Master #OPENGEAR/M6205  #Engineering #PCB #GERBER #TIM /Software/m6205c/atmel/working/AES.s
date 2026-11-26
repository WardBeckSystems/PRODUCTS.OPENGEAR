	.module AES.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\AES.c
	.dbfunc e getAES1Status _getAES1Status fc
	.even
_getAES1Status::
	.dbline -1
	.dbline 73
; #include "common.h"
; #include "AES.h"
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
; struct AES{
; 
; 		unsigned char status;
; 		struct signalErrors {
; 			   unsigned char errorStatusChange;
; 			   } errorStatus;
; 		struct signalStatus{ 
; 			   unsigned char AESStatusChange;
; 			   unsigned char AESAvailable;
; 			   unsigned char audioStable;
; 			   unsigned int  audioStableCounter;
; 		} AESSignalStatus;
; 		unsigned char AESformat;
; 		unsigned char AEScompressed;
; 		unsigned char src_bypass;
; 		
; } aesInput[8];
; 
; unsigned char getAES1Status(void){
	.dbline 74
; 		 return aesInput[0].status;
	lds R16,_aesInput
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAES2Status _getAES2Status fc
	.even
_getAES2Status::
	.dbline -1
	.dbline 77
; }		 
; 
; unsigned char getAES2Status(void){
	.dbline 78
; 		 return aesInput[1].status;
	lds R16,_aesInput+10
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAES1Status _setAES1Status fV
;           data -> R16
	.even
_setAES1Status::
	.dbline -1
	.dbline 81
; }
; 		 
; void setAES1Status(unsigned char data){
	.dbline 82
; 	 aesInput[0].status = data;
	sts _aesInput,R16
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e setAES2Status _setAES2Status fV
;           data -> R16
	.even
_setAES2Status::
	.dbline -1
	.dbline 85
; }
; 
; void setAES2Status(unsigned char data){
	.dbline 86
; 	 aesInput[1].status = data;
	sts _aesInput+10,R16
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e getAES1SRCBypass _getAES1SRCBypass fc
	.even
_getAES1SRCBypass::
	.dbline -1
	.dbline 89
; }	 	
; 
; unsigned char getAES1SRCBypass(void){
	.dbline 90
; 	 return aesInput[0].src_bypass;
	lds R16,_aesInput+9
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAES2SRCBypass _getAES2SRCBypass fc
	.even
_getAES2SRCBypass::
	.dbline -1
	.dbline 93
; }
; 
; unsigned char getAES2SRCBypass(void){
	.dbline 94
; 	 return aesInput[1].src_bypass;
	lds R16,_aesInput+10+9
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAES1SRCBypass _setAES1SRCBypass fV
;           data -> R16
	.even
_setAES1SRCBypass::
	.dbline -1
	.dbline 97
; }
; 
; void setAES1SRCBypass(unsigned char data){
	.dbline 98
; 	 aesInput[0].src_bypass = data;
	sts _aesInput+9,R16
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e setAES2SRCBypass _setAES2SRCBypass fV
;           data -> R16
	.even
_setAES2SRCBypass::
	.dbline -1
	.dbline 101
; }
; 
; void setAES2SRCBypass(unsigned char data){
	.dbline 102
; 	 aesInput[1].src_bypass = data;
	sts _aesInput+10+9,R16
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e checkAES1SRCBypass _checkAES1SRCBypass fV
	.even
_checkAES1SRCBypass::
	.dbline -1
	.dbline 105
; }
; 	 	 
; void checkAES1SRCBypass(void){
	.dbline 106
; 	 if ((aesInput[0].src_bypass == 0) && (aesInput[0].status > 0))
	lds R2,_aesInput+9
	tst R2
	brne L19
X0:
	ldi R24,0
	lds R2,_aesInput
	cp R24,R2
	brsh L19
X1:
	.dbline 107
; 	 	aesInput[0].status += 4;
	mov R24,R2
	subi R24,252    ; addi 4
	sts _aesInput,R24
L19:
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e checkAES2SRCBypass _checkAES2SRCBypass fV
	.even
_checkAES2SRCBypass::
	.dbline -1
	.dbline 110
; }		 	 
; 
; void checkAES2SRCBypass(void){
	.dbline 111
; 	 if ((aesInput[1].src_bypass == 0) && (aesInput[1].status > 0))
	lds R2,_aesInput+10+9
	tst R2
	brne L23
X2:
	ldi R24,0
	lds R2,_aesInput+10
	cp R24,R2
	brsh L23
X3:
	.dbline 112
; 	 	aesInput[1].status += 4;
	mov R24,R2
	subi R24,252    ; addi 4
	sts _aesInput+10,R24
L23:
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\AES.c
_aesInput::
	.blkb 80
	.dbstruct 0 1 signalErrors
	.dbfield 0 errorStatusChange c
	.dbend
	.dbstruct 0 5 signalStatus
	.dbfield 0 AESStatusChange c
	.dbfield 1 AESAvailable c
	.dbfield 2 audioStable c
	.dbfield 3 audioStableCounter i
	.dbend
	.dbstruct 0 10 AES
	.dbfield 0 status c
	.dbfield 1 errorStatus S[signalErrors]
	.dbfield 2 AESSignalStatus S[signalStatus]
	.dbfield 7 AESformat c
	.dbfield 8 AEScompressed c
	.dbfield 9 src_bypass c
	.dbend
	.dbsym e aesInput _aesInput A[80:8]S[AES]
; }		 	 
; 
