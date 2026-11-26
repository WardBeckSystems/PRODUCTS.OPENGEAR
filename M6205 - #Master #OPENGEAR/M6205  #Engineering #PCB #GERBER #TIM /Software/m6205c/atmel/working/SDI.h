// SDI.h
#ifndef __SDI_H
#define __SDI_H

#define	HD1080p25 	   15
#define	HD1080p30 	   14
#define	HD720p24	   13
#define	HD720p2398	   12
#define	HD1080p2398	   11
#define	HD1080p24	   10
#define	HD1080p2997	   9
#define	UNKNOWN		   8
#define	HD720p60	   7
#define	HD720p5994	   6
#define	HD1080i60	   5
#define	HD1080i5994   4
#define	HD1080i50	   3
#define	SD625		   2
#define	SD525		   1

void clearSDIErrors(void);

unsigned char getSDIstatus(void);

unsigned char getSDIformat(void);

void clearSDIErrorResetStatus(void);

void setSDIErrorResetStatus(void);

void clearSDIErrorSDOnlyReset(void);

void setSDIErrorSDOnlyReset(void);

unsigned char getSDIErrorResetStatus(void);

unsigned char getSDIErrorSDOnlyResetStatus(void);

void setSDIEmbeddedAESStable(unsigned char data);
	
unsigned char getSDIEmbeddedAESStable(void);
		
unsigned int getSDIvideoFlags(void);

unsigned char getSDIvideoFlagsFrameRate24(void);
	
unsigned char getSDIvideoFlagsFrameRate25(void);

unsigned char getSDIvideoFlagsFrameRate30(void);

unsigned char getSDIvideoFlagsFrameRate60(void);

unsigned char getSDIvideoFlagsFrameRate50(void);

unsigned char getSDIvideoFlagsPullDown1001(void);
	
unsigned char getSDIvideoFlagsLines625(void);
	
unsigned char getSDIvideoFlagsLines525(void);
	
unsigned char getSDIvideoFlagsLines720(void);
	
unsigned char getSDIvideoFlagsLines1080(void);

unsigned char getSDIvideoFlagsHD(void);

unsigned char getSDIvideoFlagsSD(void);
	
unsigned char getSDIEmbeddedAudioAvailable(void);
		 
unsigned char getSDIEmbeddedAES1format(void);

unsigned char getSDIEmbeddedAES2format(void);

unsigned char getSDIEmbeddedAES3format(void);
	
unsigned char getSDIEmbeddedAES4format(void);
	
unsigned char getSDIEmbeddedAES5format(void);
	
unsigned char getSDIEmbeddedAES6format(void);

unsigned char getSDIEmbeddedAES7format(void);

unsigned char getSDIEmbeddedAES8format(void);

unsigned char getSDIEmbeddedAES1compressed(void);

unsigned char getSDIEmbeddedAES2compressed(void);

unsigned char getSDIEmbeddedAES3compressed(void);
	
unsigned char getSDIEmbeddedAES4compressed(void);
	
unsigned char getSDIEmbeddedAES5compressed(void);
	
unsigned char getSDIEmbeddedAES6compressed(void);

unsigned char getSDIEmbeddedAES7compressed(void);

unsigned char getSDIEmbeddedAES8compressed(void);
		
void setSDIformat(unsigned char data);
	
void setSDIstatus(unsigned char data);

void setSDIvideoFlags(unsigned int data);
	
void setSDIvideoFlagsFrameRate24(unsigned char data);


void setSDIvideoFlagsFrameRate25(unsigned char data);
	

void setSDIvideoFlagsFrameRate30(unsigned char data);
	
void setSDIvideoFlagsFrameRate60(unsigned char data);

void setSDIvideoFlagsFrameRate50(unsigned char data);

void setSDIvideoFlagsPullDown1001(unsigned char data);

void setSDIvideoFlagsLines625(unsigned char data);

void setSDIvideoFlagsLines525(unsigned char data);
	
void setSDIvideoFlagsLines720(unsigned char data);

void setSDIvideoFlagsLines1080(unsigned char data);
	
void setSDIvideoFlagsHD(unsigned char data);

void setSDIvideoFlagsSD(unsigned char data);

void setSDIEmbeddedAudioAvailable(unsigned char data);
			 
void setSDIEmbeddedAES1format(unsigned char data);
	 		 
void setSDIEmbeddedAES2format(unsigned char data);
	
void setSDIEmbeddedAES3format(unsigned char data);
	
void setSDIEmbeddedAES4format(unsigned char data);

void setSDIEmbeddedAES5format(unsigned char data);
	
void setSDIEmbeddedAES6format(unsigned char data);
	
void setSDIEmbeddedAES7format(unsigned char data);
	
void setSDIEmbeddedAES8format(unsigned char data);
	
void setSDIEmbeddedAES1compressed(unsigned char data);
	 		 
void setSDIEmbeddedAES2compressed(unsigned char data);
	
void setSDIEmbeddedAES3compressed(unsigned char data);
	
void setSDIEmbeddedAES4compressed(unsigned char data);

void setSDIEmbeddedAES5compressed(unsigned char data);
	
void setSDIEmbeddedAES6compressed(unsigned char data);
	
void setSDIEmbeddedAES7compressed(unsigned char data);
	
void setSDIEmbeddedAES8compressed(unsigned char data);

void setSDIvideoFlagsVideoStatusChange(void);

void clearSDIvideoFlagsVideoStatusChange(void);

void setSDIEmbeddedAESStatusChange(void);

void clearSDIEmbeddedAESStatusChange(void);

void setSDIerrorsFormatChange(void);
	
void clearSDIerrorsFormatChange(void);

unsigned char getSDIvideoFlagsVideoStatusChange(void);

unsigned char getSDIerrorsFormatChange(void);

unsigned char getSDIerrorsStatusChange(void);

void setSDIerrorsStatusChange(void);

void clearSDIerrorsStatusChange(void);

unsigned char getSDIerrorsSDFifoFullError(void);

void setSDIerrorsSDFifoFullError(unsigned char data);
	
void clearSDIerrorsSDFifoFullError(void);

unsigned char getSDIerrorsSDMuxingError(void);

void setSDIerrorsSDMuxingError(unsigned char data);
	
void clearSDIerrorsSDMuxingError(void);

unsigned char getSDIEmbeddedAES1(void);
		
void setSDIEmbeddedAES1(unsigned char data);

unsigned char getSDIEmbeddedAES2(void);
		
void setSDIEmbeddedAES2(unsigned char data);

unsigned char getSDIEmbeddedAES3(void);
		
void setSDIEmbeddedAES3(unsigned char data);
	
unsigned char getSDIEmbeddedAES4(void);
		
void setSDIEmbeddedAES4(unsigned char data);
	
unsigned char getSDIEmbeddedAES5(void);
		
void setSDIEmbeddedAES5(unsigned char data);
	
unsigned char getSDIEmbeddedAES6(void);
		
void setSDIEmbeddedAES6(unsigned char data);

unsigned char getSDIEmbeddedAES7(void);
			
void setSDIEmbeddedAES7(unsigned char data);

unsigned char getSDIEmbeddedAES8(void);
		
void setSDIEmbeddedAES8(unsigned char data);

unsigned char getSDIEmbeddedAESStatusChange(void);

void setSDIEmbeddedAESStatusChange(void);

void clearSDIEmbeddedAESStatusChange(void);

void setSDIEmbeddedAESAvailable(void);

void clearSDIEmbeddedAESAvailable(void);

unsigned char getSDIEmbeddedAESAvailable(void);

void resetSDIEmbeddedAESStableCount(void);

void clearSDIEmbeddedAESStableCount(void);

void checkSDIEmbeddedAudioStability(void);

unsigned char checkSDIInReset(void);
	
#endif
	