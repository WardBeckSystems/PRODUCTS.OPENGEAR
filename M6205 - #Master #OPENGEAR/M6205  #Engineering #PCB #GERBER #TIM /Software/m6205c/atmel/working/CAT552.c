#include "common.h"
#include "CAT552.h"

void cat552wait(int time);

struct CAT552DolbyDecoder {
	   struct card{		//current state of the dolby decoder card
	   		  unsigned char state;
			  unsigned char statusChange;
	   		  } cardStatus;
			  
	   struct mapErrorCheck{	//whether the card is function properly and able decoding a proper input
	   		  unsigned char status;
			  unsigned char errorCheckComplete;
			  unsigned int notErrorCounter;
			  unsigned int errorCounter;
	   		  } mapError;
			  
	   struct audio{	//whether the card is processing a valid audio signal
	   		  unsigned char status;
			  unsigned int errorCounter;
			  } audioStatus;	
} CAT552;

void cat552wait(int time)
{
 while(time){
 	WDR();
	time--;
 }
}	 

void CAT552init(void)
{
 (CAT552_RESET_PORT) |= (cat552_reset_pin);		 // take the CAT552 out of reset
}

void CAT552reset(unsigned int delay)
{
 (CAT552_RESET_PORT) &= ~(cat552_reset_pin);	  // reset the CAT552
 cat552wait(delay);
 (CAT552_RESET_PORT) |= (cat552_reset_pin);		  // take the CAT552 out of reset
}

void setCAT552AudioStatus(unsigned char data){
	if (data == ERROR){ 
       if (CAT552.audioStatus.errorCounter <= (DOLBY_ERROR_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   	  CAT552.audioStatus.errorCounter++;			  // increment counter
	   else{
    		if (CAT552.cardStatus.state != 0) CAT552.cardStatus.statusChange = YES;
			CAT552.cardStatus.state = ERROR;	  	  // decoder error has occurred
			CAT552.audioStatus.errorCounter = 0;
		
			CAT552.audioStatus.status = OK;			  //reset counters and status
			CAT552reset(1000);
			}
		}
 
 	else if (data == OK){ 
 	  if (CAT552.cardStatus.state == 0) CAT552.cardStatus.statusChange = YES;
	  CAT552.cardStatus.state = YES;	  	 //decoder is functioning ok
	  CAT552.audioStatus.errorCounter = 0;
 	  }

   else{ 
  	 if (CAT552.cardStatus.state == 0) CAT552.cardStatus.statusChange = YES;
	 CAT552.cardStatus.state = YES;	  	// decoder is functioning ok
	 CAT552.audioStatus.errorCounter = 0;	  		//restart counter
	 }	
	 
}

void setCAT552MapErrorStatus(unsigned char data){

	 if (CAT552.mapError.errorCheckComplete == NO){
  	 	if ((data) != NO){
	 	   CAT552.mapError.notErrorCounter = 0;
	 	   if (CAT552.mapError.errorCounter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	 	   	  CAT552.mapError.errorCounter++;
	 	   else{
	 	   		CAT552.mapError.status = YES;
		 		CAT552.mapError.errorCounter = 0;
		 		CAT552.mapError.errorCheckComplete = YES;
		 		//cat_error_counter = YES;
		   }
	    } else{
 	 	  CAT552.mapError.errorCounter = 0;
	 	  if (CAT552.mapError.notErrorCounter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	 	  	 CAT552.mapError.notErrorCounter++;
	 	  else{
	 	  	   CAT552.mapError.status = NO;
		 	   CAT552.mapError.notErrorCounter = 0;
		 	   CAT552.mapError.errorCheckComplete = YES;
		   }
	     }
      }
}

unsigned char getCAT552AudioStatus(void){
	 return CAT552.audioStatus.status;
}

unsigned char getCAT552MapErrorStatus(void){
	 return CAT552.audioStatus.status;
}

void ResetCAT552ErrorCheck(void){
	 CAT552.mapError.errorCheckComplete = NO;
}	  

unsigned char getCAT552StatusChange(void){
	 return CAT552.cardStatus.statusChange;
}

void clearCAT552StatusChange(void){
	 CAT552.cardStatus.statusChange = 0;
}

unsigned char getCAT552CardStatus(void){
	 return CAT552.cardStatus.state;
}