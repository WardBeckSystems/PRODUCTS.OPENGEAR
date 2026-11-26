#ifndef __LMH1981_H
#define __LMH1981_H

#define HSOUT_PIN  			  PINA & BIT2
#define VSOUT_PIN  			  PINA & BIT3
#define FSOUT_PIN  			  PINA & BIT4

#define NO_HSYNCH_CONSTANT 	  12500
#define NO_VIDEO_CONSTANT	  1000

#define NTSC480				  1
#define PAL576				  2
#define PRO480				  3
#define	PRO576				  4
#define PRO720				  5
#define INT1080				  6
#define PRO1080				  7
//Ali-Add Start
#define NTSC480_2			  8
#define PAL576_2			  9
#define INT1080_2			  10
//Ali-Add End

extern unsigned int video_detect_counter;
extern unsigned long hsynch_detect_counter;
extern unsigned int  video_format;
extern unsigned char detected_vsynch;
extern unsigned char format;
 
extern unsigned char LMH1981_VIDEO_DETECT(unsigned char status);
extern unsigned char LMH1981_SYNCH_DETECT(unsigned char status);

#endif
