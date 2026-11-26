#include "common.h"
#include "AES.h"

/********************************************************************/
// this structure defines the SDI stream
//
// SDI.format has the following attributes:
//
// {15=HD 1080p/25,
//  14=HD 1080p/30,
//  13=HD 720p/24,
//  12=HD 720p/23.98,
//  11=HD 1080p/23.98,
//  10=HD 1080p/24,
//  9=HD 1080p/29.97,
//  8=Locked/Unknown format
//  7=HD 720p/60,
//  6=HD 720p/59.94,
//  5=HD 1080i/60,
//  4=HD 1080i/59.94,
//  3=HD 1080i/50,
//  2=SD 625,
//  1=SD 525,
//  0=Unlocked (0)}
//
// SDI.embeddedAESstatus has the following attributes:
//
// {audio_available (15), N/A (14), N/A (13), N/A (12), N/A (11), N/A (10), N/A (9),
// N/A (8), AES8 (7), AES7 (6), AES6 (5), AES5 (4), AES4 (3), AES3 (2), AES2 (1), AES1 (0)}
//
// SDI.status has the following attributes:
//
// {0=UNLOCKED, 1=SD, 2=HD}
//
// SDI.errors has the following attributes:
//
// {state (7), N/A (6), N/A (5), muxingError (4), groupDetectError (3), sdFifoError (2),
// formatChange (1), inReset(0)}
//
// SDI.embeddedAESformat[8] has the following attributes:
//
// {0= NO AUDIO,
//  1= PCM,
//  2= DOLBY AC3,
//  3= DOLBY E,
//  4= COMPRESSED }
//
// SDI.videoFlags has the following attributes
//
// {N/A (15), N/A(14), N/A (13), N/A (12), fr24 (11), fr25(10),
// fr30 (9), fr60 (8), fr50 (7), pd1001(6), lines625(5), lines525(4),
// lines720(3), lines1080(2), hd (1), sd (0)} 

		 
struct AES{

		unsigned char status;
		struct signalErrors {
			   unsigned char errorStatusChange;
			   } errorStatus;
		struct signalStatus{ 
			   unsigned char AESStatusChange;
			   unsigned char AESAvailable;
			   unsigned char audioStable;
			   unsigned int  audioStableCounter;
		} AESSignalStatus;
		unsigned char AESformat;
		unsigned char AEScompressed;
		unsigned char src_bypass;
		
} aesInput[8];

unsigned char getAES1Status(void){
		 return aesInput[0].status;
}		 

unsigned char getAES2Status(void){
		 return aesInput[1].status;
}
		 
void setAES1Status(unsigned char data){
	 aesInput[0].status = data;
}

void setAES2Status(unsigned char data){
	 aesInput[1].status = data;
}	 	

unsigned char getAES1SRCBypass(void){
	 return aesInput[0].src_bypass;
}

unsigned char getAES2SRCBypass(void){
	 return aesInput[1].src_bypass;
}

void setAES1SRCBypass(unsigned char data){
	 aesInput[0].src_bypass = data;
}

void setAES2SRCBypass(unsigned char data){
	 aesInput[1].src_bypass = data;
}
	 	 
void checkAES1SRCBypass(void){
	 if ((aesInput[0].src_bypass == 0) && (aesInput[0].status > 0))
	 	aesInput[0].status += 4;
}		 	 

void checkAES2SRCBypass(void){
	 if ((aesInput[1].src_bypass == 0) && (aesInput[1].status > 0))
	 	aesInput[1].status += 4;
}		 	 

