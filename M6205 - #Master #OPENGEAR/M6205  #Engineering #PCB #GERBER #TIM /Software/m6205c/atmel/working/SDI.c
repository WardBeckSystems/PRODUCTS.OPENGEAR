#include "common.h"
#include "SDI.h"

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

		 
struct SDI{

		unsigned char status;
		unsigned char format;			
		struct SDIvideoFlags {
			unsigned char videoStatusChange;
			unsigned char frameRate24 ;
			unsigned char frameRate25;
			unsigned char frameRate30 ;
			unsigned char frameRate60;
			unsigned char frameRate50;
			unsigned char pulldown1001;
			unsigned char lines625;
			unsigned char lines525;
			unsigned char lines720;
			unsigned char lines1080;
			unsigned char hd; 
			unsigned char sd;
		} videoFlags;
		struct errors {
			   unsigned char errorStatusChange;
			   unsigned char sdMuxingError;
			   unsigned char groupDetectError;
			   unsigned char sdFifoFullError;
			   unsigned char formatChange;
			   unsigned char ResetEnable;
			   unsigned int  ResetCount;
			   unsigned char sdResetOnly;
			   } errorStatus;
		struct EmbeddedAES{ 
			   unsigned char embeddedAESStatusChange;
			   unsigned char embeddedAESAvailable;
			   unsigned char audioStable;
			   unsigned int  audioStableCounter;
			   unsigned char aes[8];
		} embeddedAES;
		unsigned char embeddedAESformat[8];
		unsigned char embeddedAEScompressed[8];
		
} sdiInput;

void clearSDIErrors(void){
	sdiInput.errorStatus.errorStatusChange = 0;
	sdiInput.errorStatus.sdMuxingError= 0;
	sdiInput.errorStatus.groupDetectError= 0;
	sdiInput.errorStatus.sdFifoFullError= 0;
	sdiInput.errorStatus.formatChange= 0;
}
void setSDIEmbeddedAESAvailable(void){
	 sdiInput.embeddedAES.embeddedAESAvailable = 1;
}

void clearSDIEmbeddedAESAvailable(void){
	 sdiInput.embeddedAES.embeddedAESAvailable = 0;
}

unsigned char getSDIEmbeddedAESAvailable(void){
	unsigned char i = 0;
	
	while (i < 8){
		  if (sdiInput.embeddedAES.aes[i] == 0)
	   	  	 i++;
	   	 else
	   	 	 sdiInput.embeddedAES.embeddedAESAvailable = 1;
	   		 return sdiInput.embeddedAES.embeddedAESAvailable;
	   	 }

	 sdiInput.embeddedAES.embeddedAESAvailable = 0;
	 return sdiInput.embeddedAES.embeddedAESAvailable;
}
	 	 
unsigned char getSDIEmbeddedAES1(void){
		return sdiInput.embeddedAES.aes[0];
}
		
void setSDIEmbeddedAES1(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[0])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[0] = data;
}	

unsigned char getSDIEmbeddedAES2(void){
		return sdiInput.embeddedAES.aes[1];
}
		
void setSDIEmbeddedAES2(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[1])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[1] = data;
}

unsigned char getSDIEmbeddedAES3(void){
		return sdiInput.embeddedAES.aes[2];
}
		
void setSDIEmbeddedAES3(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[2])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[2] = data;
} 

unsigned char getSDIEmbeddedAES4(void){
		return sdiInput.embeddedAES.aes[3];
}
		
void setSDIEmbeddedAES4(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[3])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[3] = data;
}

unsigned char getSDIEmbeddedAES5(void){
		return sdiInput.embeddedAES.aes[4];
}
		
void setSDIEmbeddedAES5(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[4])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[4] = data;
}

unsigned char getSDIEmbeddedAES6(void){
		return sdiInput.embeddedAES.aes[5];
}
		
void setSDIEmbeddedAES6(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[5])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[5] = data;
}

unsigned char getSDIEmbeddedAES7(void){
		return sdiInput.embeddedAES.aes[6];
}
		
void setSDIEmbeddedAES7(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[6])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[6] = data;
}

unsigned char getSDIEmbeddedAES8(void){
		return sdiInput.embeddedAES.aes[7];
}
		
void setSDIEmbeddedAES8(unsigned char data){
	 if (data != sdiInput.embeddedAES.aes[7])
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 1;
		
	 sdiInput.embeddedAES.aes[7] = data;
}

void clearSDIErrorSDOnlyReset(void){
		sdiInput.errorStatus.sdResetOnly = 0;
}

void setSDIErrorSDOnlyReset(void){
		sdiInput.errorStatus.sdResetOnly = 1;
}

void setSDIEmbeddedAESStable(unsigned char data){
	 	sdiInput.embeddedAES.audioStable = data;
}

void resetSDIEmbeddedAESStableCount(void){
	 sdiInput.embeddedAES.audioStableCounter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
}

void clearSDIEmbeddedAESStableCount(void){
	 sdiInput.embeddedAES.audioStableCounter = 0;
}

void checkSDIEmbeddedAudioStability(void){
	 if ((getSDIstatus() != NO_LOCK) && (sdiInput.embeddedAES.audioStableCounter == 0))
 	 	sdiInput.embeddedAES.audioStable = YES;
 	 else{
 	 	sdiInput.embeddedAES.audioStableCounter--;
		sdiInput.embeddedAES.audioStable = NO;
	}

}
unsigned char getSDIEmbeddedAESStable(void){
		return sdiInput.embeddedAES.audioStable;
}


unsigned char getSDIErrorResetStatus(void){
		return sdiInput.errorStatus.ResetEnable;
}

void setSDIErrorResetStatus(void){
		sdiInput.errorStatus.ResetEnable = 1;
}

void clearSDIErrorResetStatus(void){
		sdiInput.errorStatus.ResetEnable = 0;
		sdiInput.errorStatus.ResetCount = RESET_VECTOR_CONSTANT;
}

unsigned char getSDIErrorSDOnlyResetStatus(void){
		return sdiInput.errorStatus.sdResetOnly;
}


unsigned char getSDIstatus(void){
		 return sdiInput.status;
}

unsigned char getSDIformat(void){
		 return sdiInput.format;
}

unsigned int getSDIvideoFlags(void){
		 return 1;
}

unsigned char getSDIvideoFlagsFrameRate24(void){
		 return (sdiInput.videoFlags.frameRate24);
}

unsigned char getSDIvideoFlagsFrameRate25(void){
		 return (sdiInput.videoFlags.frameRate25);
}

unsigned char getSDIvideoFlagsFrameRate30(void){
		 return (sdiInput.videoFlags.frameRate30);
}

unsigned char getSDIvideoFlagsFrameRate60(void){
		 return (sdiInput.videoFlags.frameRate60);
}

unsigned char getSDIvideoFlagsFrameRate50(void){
		 return (sdiInput.videoFlags.frameRate50);
}

unsigned char getSDIvideoFlagsPullDown1001(void){
		 return (sdiInput.videoFlags.pulldown1001);
}

unsigned char getSDIvideoFlagsLines625(void){
		 return (sdiInput.videoFlags.lines625);
}

unsigned char getSDIvideoFlagsLines525(void){
		 return (sdiInput.videoFlags.lines525);
}

unsigned char getSDIvideoFlagsLines720(void){
		 return (sdiInput.videoFlags.lines720);
}

unsigned char getSDIvideoFlagsLines1080(void){
		 return (sdiInput.videoFlags.lines1080);
}

unsigned char getSDIvideoFlagsHD(void){
		 return (sdiInput.videoFlags.hd);
}

unsigned char getSDIvideoFlagsSD(void){
		 return (sdiInput.videoFlags.sd);
}

unsigned char getSDIEmbeddedAESStatusChange(void){
		 return (sdiInput.embeddedAES.embeddedAESStatusChange);
}		 	 
		 
unsigned char getSDIEmbeddedAES1format(void){
		 return (sdiInput.embeddedAESformat[0]);
}

unsigned char getSDIEmbeddedAES1compressed(void){
		 return (sdiInput.embeddedAEScompressed[0]);
}

unsigned char getSDIEmbeddedAES2format(void){
		 return (sdiInput.embeddedAESformat[1]);
}		 		 

unsigned char getSDIEmbeddedAES2compressed(void){
		 return (sdiInput.embeddedAEScompressed[1]);
}

unsigned char getSDIEmbeddedAES3format(void){
		 return (sdiInput.embeddedAESformat[2]);
}		 		 

unsigned char getSDIEmbeddedAES3compressed(void){
		 return (sdiInput.embeddedAEScompressed[2]);
}

unsigned char getSDIEmbeddedAES4format(void){
		 return (sdiInput.embeddedAESformat[3]);
}		 		 

unsigned char getSDIEmbeddedAES4compressed(void){
		 return (sdiInput.embeddedAEScompressed[3]);
}

unsigned char getSDIEmbeddedAES5format(void){
		 return (sdiInput.embeddedAESformat[4]);
}		 		 

unsigned char getSDIEmbeddedAES5compressed(void){
		 return (sdiInput.embeddedAEScompressed[4]);
}

unsigned char getSDIEmbeddedAES6format(void){
		 return (sdiInput.embeddedAESformat[5]);
}		 		 

unsigned char getSDIEmbeddedAES6compressed(void){
		 return (sdiInput.embeddedAEScompressed[5]);
}

unsigned char getSDIEmbeddedAES7format(void){
		 return (sdiInput.embeddedAESformat[6]);
}		 		 

unsigned char getSDIEmbeddedAES7compressed(void){
		 return (sdiInput.embeddedAEScompressed[6]);
}

unsigned char getSDIEmbeddedAES8format(void){
		 return (sdiInput.embeddedAESformat[7]);
}		 		 

unsigned char getSDIEmbeddedAES8compressed(void){
		 return (sdiInput.embeddedAEScompressed[7]);
}

void setSDIformat(unsigned char data){
	 sdiInput.format = data;
}

void setSDIstatus(unsigned char data){
	sdiInput.status = data;
}

unsigned char getSDIvideoFlagsVideoStatusChange(void){
	return sdiInput.videoFlags.videoStatusChange;
}		
 
void setSDIvideoFlagsVideoStatusChange(void){
	 sdiInput.videoFlags.videoStatusChange = 1;
	 setSDIerrorsFormatChange();
}

void clearSDIvideoFlagsVideoStatusChange(void){
	 sdiInput.videoFlags.videoStatusChange = 0;
}


unsigned char getSDIerrorsStatusChange(void){
	 return sdiInput.errorStatus.errorStatusChange;
}	 

void setSDIerrorsStatusChange(void){
	 sdiInput.errorStatus.errorStatusChange = 1;
}

void clearSDIerrorsStatusChange(void){
	 sdiInput.errorStatus.errorStatusChange = 0;
}
	
unsigned char getSDIerrorsSDFifoFullError(void){
	 return sdiInput.errorStatus.sdFifoFullError;
}	 

void setSDIerrorsSDFifoFullError(unsigned char data){
	 sdiInput.errorStatus.sdFifoFullError = data;
	 setSDIerrorsStatusChange();
}

void clearSDIerrorsSDFifoFullError(void){
	 sdiInput.errorStatus.sdFifoFullError = 0;
}

unsigned char getSDIerrorsSDMuxingError(void){
	 return sdiInput.errorStatus.sdMuxingError;
}	 

void setSDIerrorsSDMuxingError(unsigned char data){
	 sdiInput.errorStatus.sdMuxingError = data;
	 setSDIerrorsStatusChange();
}

void clearSDIerrorsSDMuxingError(void){
	 sdiInput.errorStatus.sdMuxingError = 0;
}

unsigned char getSDIerrorsFormatChange(void){
	 return sdiInput.errorStatus.formatChange;
}	 

void setSDIerrorsFormatChange(void){
	 sdiInput.errorStatus.formatChange = 1;
	 setSDIerrorsStatusChange();
}

void clearSDIerrorsFormatChange(void){
	 sdiInput.errorStatus.formatChange = 0;
}
	 
void setSDIvideoFlagsFrameRate24(unsigned char data){
	if (data != sdiInput.videoFlags.frameRate24)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.frameRate24 = 1;
	else
		sdiInput.videoFlags.frameRate24 = 0;
}

void setSDIvideoFlagsFrameRate25(unsigned char data){
	if (data != sdiInput.videoFlags.frameRate25)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.frameRate25 = 1;
	else
		sdiInput.videoFlags.frameRate25 = 0;
}

void setSDIvideoFlagsFrameRate30(unsigned char data){
	if (data != sdiInput.videoFlags.frameRate30)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.frameRate30 = 1;
	else
		sdiInput.videoFlags.frameRate30 = 0;
}

void setSDIvideoFlagsFrameRate60(unsigned char data){
	if (data != sdiInput.videoFlags.frameRate60)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.frameRate60 = 1;
	else
		sdiInput.videoFlags.frameRate60 = 0;
}

void setSDIvideoFlagsFrameRate50(unsigned char data){
	if (data != sdiInput.videoFlags.frameRate50)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.frameRate50 = 1;
	else
		sdiInput.videoFlags.frameRate50 = 0;
		
}

void setSDIvideoFlagsPullDown1001(unsigned char data){
	if (data != sdiInput.videoFlags.pulldown1001)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.pulldown1001 = 1;
	else
		sdiInput.videoFlags.pulldown1001 = 0;
		
}

void setSDIvideoFlagsLines625(unsigned char data){
	if (data != sdiInput.videoFlags.lines625)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.lines625 = 1;
	else
		sdiInput.videoFlags.lines625 = 0;
		
}

void setSDIvideoFlagsLines525(unsigned char data){
	if (data != sdiInput.videoFlags.lines525)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.lines525 = 1;
	else
		sdiInput.videoFlags.lines525 = 0;
		
}

void setSDIvideoFlagsLines720(unsigned char data){
	if (data != sdiInput.videoFlags.lines720)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.lines720 = 1;
	else
		sdiInput.videoFlags.lines720 = 0;
		
}

void setSDIvideoFlagsLines1080(unsigned char data){
	if (data != sdiInput.videoFlags.lines1080)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.lines1080 = 1;
	else
		sdiInput.videoFlags.lines1080 = 0;
		
}

void setSDIvideoFlagsHD(unsigned char data){
	if (data != sdiInput.videoFlags.hd)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.hd = 1;
	else
		sdiInput.videoFlags.hd = 0;
		
}

void setSDIvideoFlagsSD(unsigned char data){
	if (data != sdiInput.videoFlags.sd)
	   setSDIvideoFlagsVideoStatusChange();
	
	if (data)
		sdiInput.videoFlags.sd = 1;
	else
		sdiInput.videoFlags.sd = 0;
		
}

void setSDIEmbeddedAESStatusChange(void){
		sdiInput.embeddedAES.embeddedAESStatusChange = 1;
}		 	 

void clearSDIEmbeddedAESStatusChange(void){
	 	sdiInput.embeddedAES.embeddedAESStatusChange = 0;
}
				 
void setSDIEmbeddedAES1format(unsigned char data){
	 if (data != sdiInput.embeddedAESformat[0])
	 	setSDIEmbeddedAESStatusChange();
	
	sdiInput.embeddedAESformat[0] = data;
 }

void setSDIEmbeddedAES1compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[0])
	 	setSDIEmbeddedAESStatusChange();
		
	sdiInput.embeddedAEScompressed[0] = data;
}
 		 
void setSDIEmbeddedAES2format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[1])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAESformat[1] = data;
}

void setSDIEmbeddedAES2compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[1])
	 	setSDIEmbeddedAESStatusChange();

	 sdiInput.embeddedAEScompressed[1] = data;
}

void setSDIEmbeddedAES3format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[2])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAESformat[2] = data;
}

void setSDIEmbeddedAES3compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[2])
	 	setSDIEmbeddedAESStatusChange();

    sdiInput.embeddedAEScompressed[2] = data;
}

void setSDIEmbeddedAES4format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[3])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAESformat[3] = data;
}

void setSDIEmbeddedAES4compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[3])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAEScompressed[3] = data;
}

void setSDIEmbeddedAES5format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[4])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAESformat[4] = data;
}

void setSDIEmbeddedAES5compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[4])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAEScompressed[4] = data;
}

void setSDIEmbeddedAES6format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[5])
	 	setSDIEmbeddedAESStatusChange();

    sdiInput.embeddedAESformat[5] = data;
}

void setSDIEmbeddedAES6compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[5])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAEScompressed[5] = data;
}

void setSDIEmbeddedAES7format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[6])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAESformat[6] = data;
}

void setSDIEmbeddedAES7compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[6])
	 	setSDIEmbeddedAESStatusChange();

	 sdiInput.embeddedAEScompressed[6] = data;
}

void setSDIEmbeddedAES8format(unsigned char data){
	if (data != sdiInput.embeddedAESformat[7])
	 	setSDIEmbeddedAESStatusChange();

	sdiInput.embeddedAESformat[7] = data;
}

void setSDIEmbeddedAES8compressed(unsigned char data){
	if (data != sdiInput.embeddedAEScompressed[7])
	 	setSDIEmbeddedAESStatusChange();

	 sdiInput.embeddedAEScompressed[7] = data;
}

unsigned char checkSDIInReset(void){
	 if ((sdiInput.errorStatus.ResetEnable) && (sdiInput.errorStatus.ResetCount != 0)){
	 	sdiInput.errorStatus.ResetCount--;
	 	return YES;
	} else
	 	 return NO;
	 	 
}