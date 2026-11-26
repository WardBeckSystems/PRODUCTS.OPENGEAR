#include "common.h"
#include "LMH1981.h"

unsigned long hsynch_detect_counter = 0;
unsigned int  video_detect_counter = 0;
unsigned int  video_format = 0;
unsigned int  pvideo_format = 0; //Ali-Add
unsigned char detected_vsynch = NO;
unsigned char format = NO_LOCK;
unsigned int hsynch_video_detect_counter = 0;
 
unsigned char LMH1981_VIDEO_DETECT(unsigned char status);
unsigned char LMH1981_SYNCH_DETECT(unsigned char status);

/****************************************************/
unsigned char LMH1981_VIDEO_DETECT(unsigned char status)
{
   unsigned char video_detected = NO;
   unsigned char hsynch_count = 0;
   unsigned char three_hsynchs_received = NO;
   unsigned char hsynch_state = HIGH;
   unsigned char detect = NO;
 
 
   while ((VSOUT_PIN) == 0)
   {
      WDR();
	  detected_vsynch = YES;
	  video_format = 0;
	  video_detected = YES;
	  if ((HSOUT_PIN) != 0)
	  {
	     hsynch_state = HIGH;
	  }
	  else if (((HSOUT_PIN) == 0) && (hsynch_state == HIGH))
	  {
	     hsynch_count++;
	   	 hsynch_state = LOW;
	  }
	  if (hsynch_count == 3)
	  {
	     break;
	  }
   }
 
   //if (detected_vsynch == YES)
   //	NOP();
   hsynch_count = 0;
   hsynch_state = LOW;
 
   while (detected_vsynch == YES)
   {
      WDR();
	  if (((HSOUT_PIN) != 0) && (hsynch_state == LOW))
	  {
	     video_format = video_format << 1;	 // left shift 1 place
		 if ((FSOUT_PIN) == 0)
		    video_format &= ~BIT0;
		 else
		    video_format |= BIT0;
		 	
		 hsynch_video_detect_counter = 0;
		 hsynch_state = HIGH;
		 hsynch_count++;
		 if (hsynch_count == 11)
		 {
		    three_hsynchs_received = NO;
			detected_vsynch = NO;
		 }
	  }
	  else if ((HSOUT_PIN) == 0)
	  {
   	     hsynch_state = LOW;
	  }
	  else
	  {
	     if (hsynch_video_detect_counter == NO_HSYNCH_CONSTANT)
		 {
       	    hsynch_video_detect_counter = 0;
		    status = NO;
			detected_vsynch = NO;
			break;
	   	 }
     	 else
 	   	    hsynch_video_detect_counter++;
	  }
   }
	
   if (video_detected)
   {
      //if (pformat == NO_LOCK) //Ali-Add
	  //{ //Ali-Add
	  
         if (video_format == 260)
	     {
	        detect = YES; //--NTSC 480i Field 1
	   	 	//if (format == NO_LOCK) //Ali-Add
			   format = NTSC480;
	     }
	     else if (video_format == 259)
	  	 {
	        detect = YES; //--NTSC 480i Field 2
	   	 	//if (format == NO_LOCK) //Ali-Add
	   	 	format = NTSC480;
	   	 	//format = NTSC480_2; //Ali-Add
	     }
      	 else if (video_format == 310)
	     {
	        detect = YES; //--PAL 576i Field 1
	   	 	//if (format == NO_LOCK) //Ali-Add
	     	format = PAL576;
	     }
      	 else if (video_format == 309)
	  	 {
	        detect = YES; //--PAL 576i Field 2
	   	 	//if (format == NO_LOCK) //Ali-Add
	   	 	format = PAL576;
	   	 	//format = PAL576_2; //Ali-Add
	     }
      	 else if (video_format == 522)
	  	 {
	        detect = YES; //--480p
	   	 	//if (format == NO_LOCK) //Ali-Add
	     	format = PRO480;
	     }
      	 else if (video_format == 622)
	 	 {
	        detect = YES; //--576p
	   	 	//if (format == NO_LOCK) //Ali-Add
	   	 	format = PRO576;
	     }
      	 else if (video_format == 747)
	  	 {
	        detect = YES; //--720p
	   	 	//if (format == NO_LOCK) //Ali-Add
	     	format = PRO720;
	     }
      	 else if (video_format == 560)
	     {
	        detect = YES; //--1080i Field 1
	   	 	//if (format == NO_LOCK) //Ali-Add
	     	format = INT1080;
	     }
      	 else if (video_format == 559)
	  	 {
	        detect = YES; //--1080i Field 2
	   	 	//if (format == NO_LOCK) //Ali-Add
	     	format = INT1080;
	     	//format = INT1080_2; //Ali-Add
	     }
      	 else if (video_format == 1122)
	  	 {
	        detect = YES; //--1080p
	   	 	//if (format == NO_LOCK) //Ali-Add
	     	format = PRO1080;
	     }
      	 else
	  	 { 
	        //detect = NO;
	   	 	//format = NO_LOCK; //Ali-Add
	     	detect = YES;
	     }
	     //pformat = format; //Ali-Add
      //} //Ali-Add
   }	  

   if (detect != YES)
   {
      if (video_detect_counter == NO_VIDEO_CONSTANT)
      {
         status = NO;
	     format = NO_LOCK;
		 //pformat = format; //Ali-Add
  	     video_detect_counter = 0;
	  }
      else
 	     video_detect_counter++;
   }
   else
   {
      status = detect;
	  video_detect_counter = 0;
   }
	 
   return status;
}
/****************************************************/
unsigned char LMH1981_SYNCH_DETECT(unsigned char status)
{
 unsigned char video_detected = NO;
 unsigned char hsynch_count = 0;
 unsigned char three_hsynchs_received = NO;
 unsigned char hsynch_state = HIGH;
 unsigned char detect = NO;
 
 if ((HSOUT_PIN) != 0){
 	hsynch_state = HIGH;
	}
 else{
	hsynch_state = LOW;
	}
		  
 while (hsynch_state == HIGH){
	WDR();
	if ((HSOUT_PIN) == 0){
	   hsynch_count++;
	   hsynch_state = LOW;
	   hsynch_detect_counter = 0;
   	   status = YES;
	   break;
	   }
			
	else if (hsynch_detect_counter == NO_VIDEO_CONSTANT){
       status = NO;
	   hsynch_detect_counter = 0;
	   break;
  	   }
	 else
 	   hsynch_detect_counter++;
  	   }

	 return status;
}



		
	   		
	 
 