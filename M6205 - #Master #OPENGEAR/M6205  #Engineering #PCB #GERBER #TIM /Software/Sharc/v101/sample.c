// ---------------------------------------------------------
// This modules does the real-time audio processing.
// ---------------------------------------------------------

#include    "sample.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
#include    <stdlib.h>
#include   	<signal.h> 
#include 	<sru.h>

#include    "backgnd.h"
#include    "timer.h"
#include    "sample.h"
#include    "stddef.h"
#include    "stdlib.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
incasm("def21262.h");
#include "def2126x.h"

// Input/Output arrays.
// NOTE: Two TDM buffers are used so that the interrupt handler is able to work
//       on one array while the next array is being DMA'd in/out.
long    TDM_audio_in1[NUM_INPUTS];
long    TDM_audio_in2[NUM_INPUTS];    

long    TDM_audio_out1[NUM_OUTPUTS];
long    TDM_audio_out2[NUM_OUTPUTS];

float   audio_in_float[NUM_INPUTS];
float   audio_out_float[NUM_OUTPUTS+2];

float calibrate=1.0;

#define DELAY_COUNTER_CONSTANT	((DELAY_COUNTER_SIZE)-1)
#define DELAY_COUNTER_SIZE		1601

float    delay_ch1[DELAY_COUNTER_SIZE];  //originally 1601
float   delay_ch2[DELAY_COUNTER_SIZE];
float pm  delay_ch3[DELAY_COUNTER_SIZE];
float    delay_ch4[DELAY_COUNTER_SIZE];
long 	delay_cntr=0;
long 	delay_cntr2=0;
// TDM buffer pointers
int         tdm_idx = 0;
long  *TDM_audio_in[2] = {TDM_audio_in1, TDM_audio_in2};
long  *TDM_audio_out[2]= {TDM_audio_out1,TDM_audio_out2};


// -----------------------------------------------------------------
//		ALTERA Control
//
//------------------------------------------------------------------

extern	long altera_data_out[20];
extern	long altera_data_in[20];
extern 	long altera_data[20];
extern float L_gain[NUM_INPUTS];
extern float R_gain[NUM_INPUTS];
extern float output_gain[AES_INPUTS];
extern float voiceover_gain, dim_gain, mode;
extern float voiceover_active;
extern float pcm_mode;
extern float voiceover_mix;
extern float RampAudioCalc(float current, float target, int type);
extern int interrupt_flag;


float 	temp, temp1;
#define YES 1.0
#define NO 0.0

//extern	long display_data_A[4];
//extern	long display_data_B[4];
//extern	long display_data_C[4];

// -----------------------------------------------------------------
// TCB's for DMA controllers.
//
//  ECx: length of destination buffer
//  EMx: destination buffer step size
//  EIx: destination buffer index
//  GPx: general purpose register
//  CPx: chain pointer (points to last address IIx of next TCB)
//  Cx:  length of source buffer
//  IMx: source buffer step size
//  IIx: source buffer index
// -----------------------------------------------------------------

ulong tx0a_tcb1[8] = {0,0,0,0,0,NUM_OUTPUTS,1,(ulong)TDM_audio_out1};
ulong tx0a_tcb2[8] = {0,0,0,1,0,NUM_OUTPUTS,1,(ulong)TDM_audio_out2};

ulong rx1a_tcb1[8] = {0,0,0,0,0,NUM_INPUTS,1,(ulong)TDM_audio_in1};
ulong rx1a_tcb2[8] = {0,0,0,1,0,NUM_INPUTS,1,(ulong)TDM_audio_in2};

ulong tx2a_tcb1[8] = {0,0,0,0,0,20,1,(ulong)altera_data_out};
ulong tx2a_tcb2[8] = {0,0,0,0,0,20,1,(ulong)altera_data_out};

ulong rx3a_tcb1[8] = {0,0,0,0,0,20,1,(ulong)altera_data_in};
ulong rx3a_tcb2[8] = {0,0,0,0,0,20,1,(ulong)altera_data_in};

//ulong tx4a_tcb1[8] = {0,0,0,0,0,4,1,(ulong)display_data_A};
//ulong tx4b_tcb1[8] = {0,0,0,0,0,4,1,(ulong)display_data_B};
//ulong tx5a_tcb1[8] = {0,0,0,0,0,4,1,(ulong)display_data_C};


//ulong rx3a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in2+16};
//ulong rx5a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in1+32};
//ulong rx5a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in2+32};
//ulong tx0a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out1};
//ulong tx0a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out2};
//ulong tx2a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out2+16};
//ulong tx4a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out2+32};

// ---------------------------------------------------------
// Local functions
// ---------------------------------------------------------
static void SampleIRQ(int sig);

// ---------------------------------------------------------
// Initializes the sample module.
//
// This must be called once on power-up.
// ---------------------------------------------------------
void SampleInit()
{
    int k,m;
     
    
    // Multichannel Mode for audio
    SetIOP(SPCTL0,0x008c1172);//was 0x008c1170 DSB Aug12/07
    SetIOP(SPCTL1,0x008c1172);//was 0x008c1170
    
    SetIOP(MR1CS0,0xffff);
    SetIOP(MR1CS1,0);
    SetIOP(MR1CS2,0);
    SetIOP(MR1CS3,0);

    SetIOP(MT0CS0,0xffff);
    SetIOP(MT0CS1,0);
    SetIOP(MT0CS2,0);
    SetIOP(MT0CS3,0);
     
    // Multichannel Mode for control
    SetIOP(SPCTL3,0x008d11f0);//altera in - dsp rx
  	SetIOP(SPCTL2,0x008d11f0);//altera out - dsp tx
   	
  	SetIOP(MR3CS0,0xffff);
    SetIOP(MR3CS1,0);
    SetIOP(MR3CS2,0);
    SetIOP(MR3CS3,0);

    SetIOP(MT2CS0,0xffff);
    SetIOP(MT2CS1,0);
    SetIOP(MT2CS2,0);
    SetIOP(MT2CS3,0);
         
 	// Setup DMA controllers
	//sport2 - Altera control data
    tx2a_tcb1[4] = (((ulong)tx2a_tcb2 + 7)&0x7ffff) ;//+ 0x80000;
    tx2a_tcb2[4] = (((ulong)tx2a_tcb1 + 7)&0x7ffff) ;//+ 0x80000;
    SetIOP(CPSP2A,tx2a_tcb1[4]);

    rx3a_tcb1[4] = (((ulong)rx3a_tcb2 + 7)&0x7ffff) ;//+ 0x80000;
    rx3a_tcb2[4] = (((ulong)rx3a_tcb1 + 7)&0x7ffff) ;//+ 0x80000;
    SetIOP(CPSP3A,rx3a_tcb1[4]);
     
 	//sport0  - audio data
    rx1a_tcb1[4] = (((ulong)rx1a_tcb2 + 7)&0x7ffff) + 0x80000;
    rx1a_tcb2[4] = (((ulong)rx1a_tcb1 + 7)&0x7ffff) + 0x80000;
    SetIOP(CPSP1A,rx1a_tcb1[4]);
  	
    tx0a_tcb1[4] = (((ulong)tx0a_tcb2 + 7)&0x7ffff);// + 0x80000;
    tx0a_tcb2[4] = (((ulong)tx0a_tcb1 + 7)&0x7ffff);// + 0x80000;
    SetIOP(CPSP0A,tx0a_tcb1[4]);
  	
    // Add interrupt handler.
    interrupts(SIG_SP1,SampleIRQ);
   
    // Enable SPORTS multichannel mode to start process.
    
    SetIOP(SPMCTL23, MCEA|NCH1);//altera
    SetIOP(SPMCTL01, MCEA|NCH9);//audio
    
    
}

// --------------------------------------------------------
// Sample Interrupt. 
// This is called at the system sample rate.
// --------------------------------------------------------
static void SampleIRQ(int sig)
{
 	#if TEST_SAMPLE_TIME==1
	asm  ("bit set FLAGS FLG0;");
	#endif
   	int     k,i;
    long    *TDM_in = TDM_audio_in[tdm_idx];        // Get current TDM buffers.
    long    *TDM_out= TDM_audio_out[tdm_idx];
   	long 	audio_temp;
   	long 	temp2;
   	
    //Swap buffers for next time.
    tdm_idx = tdm_idx ? 0:1;
    interrupt_flag = 1;
    
    // Convert TDM inputs to floating-point.
    for(k=0;k < min(NUM_INPUTS,NUM_OUTPUTS);k++){
    //	TDM_in[k] = TDM_in[k] << 8;
    	asm("%0 = float %1 by %2;" : "=F" (audio_in_float[k]) : "d" (TDM_in[k]), "d" (-23));
      	}
  
    // delay voice over audio
   	delay_ch1[delay_cntr]=audio_in_float[8];
   	delay_ch2[delay_cntr]=audio_in_float[9];
   
  
	
	//if (delay_cntr < min((sizeof(delay_ch1)-1),(sizeof(delay_ch2)-1)))
	if (delay_cntr < (DELAY_COUNTER_SIZE-1))
		delay_cntr++;
	else
		delay_cntr = 0;
		
   	audio_in_float[8] = delay_ch1[delay_cntr];
   	audio_in_float[9] = delay_ch2[delay_cntr];
   	//end of delay voice over
     	
   i=0;
   k=0;
  //for(k=0;k<AUDIO_INPUTS;k=k+2){
   	while(k<AUDIO_INPUTS){
//   		if (voiceover_active == YES){
   			audio_out_float[k] = (audio_in_float[k] * dim_gain * output_gain[i]);
   			audio_out_float[k+1] = (audio_in_float[k+1] * dim_gain * output_gain[i]);
//   			}
//   		else{
//   			audio_out_float[k] = (audio_in_float[k] * output_gain[i]);
//   			audio_out_float[k+1] = (audio_in_float[k+1] * output_gain[i]);
//   		    }
    	i++;
    	k=k+2;
    	}
 
    	
 	//if ((mode == 3) && (voiceover_active == YES)){ // mono the voiceover input 
 	if (mode == 3){ // mono the voiceover input
 		temp = audio_in_float[8] * 0.5;
    	temp1 = audio_in_float[9] * 0.5;
    	temp = temp + temp1;
    	temp = temp * voiceover_gain;
    	
    	if (voiceover_mix == 1){  // mix into L, C and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp + audio_out_float[1];
    		audio_out_float[2] = temp + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	else if (voiceover_mix == 2){  // mix into C channel
    		audio_out_float[2] = temp + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	else{		// mix into L and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp + audio_out_float[1];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	}
    
    //else if ((mode == 0) && (voiceover_active == YES)){ //leave voiceover in stereo 
    else if (mode == 0){ //leave voiceover in stereo
    	temp2 = audio_in_float[8] * 0.5;
    	temp1 = audio_in_float[9] * 0.5;
    	temp2 = temp2 + temp1;
    	temp2 = temp2 * voiceover_gain;
    	temp = audio_in_float[8] * voiceover_gain;
    	temp1 = audio_in_float[9] * voiceover_gain;
    	
    	if (voiceover_mix == 1){  
    		// mix into respective L and R channels and mono voiceover input and mix into C channel
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp1 + audio_out_float[1];
    		audio_out_float[2] = temp2 + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp1 + audio_out_float[7];
    		}
    	else if (voiceover_mix == 2){  
    		// mono voiceover input and mix into C channel
    		audio_out_float[2] = temp2 + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp1 + audio_out_float[7];
    		}
    	
    	else{  // mix into the respective L and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp1 + audio_out_float[1];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp1 + audio_out_float[7];
    		}
    	}
    
    //else if ((mode == 1) && (voiceover_active == YES)){ //voiceover L only 
    else if (mode == 1){  // voiceover L only
    	temp = audio_in_float[8] * voiceover_gain;
    	
    	if (voiceover_mix == 1){  // mix into the L, C and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp + audio_out_float[1];
    		audio_out_float[2] = temp + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	else if (voiceover_mix == 2){  // mix C channels
    		audio_out_float[2] = temp + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	
    	else{  // mix into the L and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp + audio_out_float[1];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	}
    //else if ((mode == 2) && (voiceover_active == YES)){ //voiceover R only 
    else if (mode == 2){ // voiceover R only
    	temp = audio_in_float[9] * voiceover_gain;
    	
    	if (voiceover_mix == 1){  // mix into the L, C and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp + audio_out_float[1];
    		audio_out_float[2] = temp + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	else if (voiceover_mix == 2){  // mix into the C channels
    		audio_out_float[2] = temp + audio_out_float[2];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    
    	else{  // mix into the L and R channels
    		audio_out_float[0] = temp + audio_out_float[0];
    		audio_out_float[1] = temp + audio_out_float[1];
    		audio_out_float[6] = temp + audio_out_float[6];
    		audio_out_float[7] = temp + audio_out_float[7];
    		}
    	}
  
    
    // delay stereo program audio
   	delay_ch3[delay_cntr2] = audio_out_float[6];
   	delay_ch4[delay_cntr2] = audio_out_float[7];
   


	//if (delay_cntr2 < min((sizeof(delay_ch3)-1),sizeof((delay_ch4)-1)))
	if (delay_cntr2 < (DELAY_COUNTER_SIZE-1))
		delay_cntr2++;
	else
		delay_cntr2 = 0;
		
	
   	audio_out_float[10]=delay_ch3[delay_cntr2];
   	audio_out_float[11]=delay_ch4[delay_cntr2];
   	//end of delay 
    
    if (pcm_mode == YES){	// if no dolby
    	audio_out_float[0] = audio_out_float[10];// delayed stereo out when no dolby 
    	audio_out_float[1] = audio_out_float[11];//
    	audio_out_float[2] = 0.0;//
    	audio_out_float[3] = 0.0;//
    	audio_out_float[4] = 0.0;//
    	audio_out_float[5] = 0.0;//
       	//audio_out_float[6] = audio_out_float[10];// delayed stereo out when no dolby 
    	//audio_out_float[7] = audio_out_float[11];//
    	}
    
    
    //for(k=0;k < min(NUM_INPUTS,NUM_OUTPUTS);k++){
    for(k=0; k < AUDIO_INPUTS; k++){
      
    	if (audio_out_float[k]>.9999990)
    	audio_out_float[k]=.9999999;
    	if (audio_out_float[k]<=-1.0)
    	audio_out_float[k]=-1.0;
    	asm("%0 = fix %1 by %2;":"=d" (TDM_out[k]):"F"(audio_out_float[k]),"d" (23));
   		
    //	TDM_out[k] = TDM_out[k] >> 8;
    	}
 	if (TDM_in[8]==0x00000000 && TDM_in[9]==0xffffffff )
 	{
 	TDM_out[8] = 0x00AAAAAA;
    TDM_out[9] = 0x00bbbbbb;
 		
 	}
 	else
 	{
    TDM_out[8] = 0x00000000;
    TDM_out[9] = 0x00ffffff;
 	}
 	//for (i=0; i<20; i++){
	//	altera_data[i] = altera_data_in[i];
	//	}

 	#if TEST_SAMPLE_TIME==1
	asm ("bit clr FLAGS FLG0;");//testing
	#endif
 
}





