// ------------------------------------------------------------------------
// This is the entry point and background task.
// ------------------------------------------------------------------------
#include <sru.h>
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
void    InitDAI();
void 	refresh(void) ;//pass mux_count

// Externals
/*extern  VUMeter     vumeter_info;
extern  PhaseMeter  phmeter_info;
extern  SSensor     ssensor_info;
extern  int shifter    (ushort ,ushort ,ushort ) ;//count,data1,data2
extern  SS_tallies (void) ;
extern ulong get_parms (void);
extern	SPIProcRX(ulong);

extern float  vumeter_wspace[NUM_INPUTS*VUMETER_WSPACE_SZ+VUMETER_WSPACE_ADDER];     
extern unsigned long pb_ack[6];
unsigned long pb_mask[6];

// Results arrays.
ushort  vu_results[NUM_INPUTS]={255,255};
ushort  pk_results[NUM_INPUTS]={255,255};
ushort  pk_hold[NUM_INPUTS];

ushort  phase_results[NUM_INPUTS];
ushort  ss_results[NUM_INPUTS];

//ushort mux_sel={128};//display mux use for display select
ushort mux_count={0};//display mux counter 0/1 for left right
ulong display_data_A[4]={0,0,0,0};//0,1 for data;3,4 for zero flush
ulong display_data_B[4]={0,0,0,0};//0,1 for data;3,4 for zero flush
ulong display_data_C[4]={0,0,0,0};//0,1 for data;3,4 for zero flush
ulong lock_stat=0;
ulong phase_data=0x202;
	short cal=0;
	short calx=0;
ulong test={1};
ulong test2={1};
ulong test3={0};
ulong test4={0};
long flag_reg;
*/

float L_gain[NUM_INPUTS];
float R_gain[NUM_INPUTS];
int loop_counter = 0;

float output_gain[AES_INPUTS];
float output_gain_target[AES_INPUTS];

float voiceover_gain_target;
float voiceover_gain;

float dim_gain;
float dim_gain_target;

float mode;
float voiceover_active;
float pcm_mode;
float voiceover_mix;
int ramping_type;
int interrupt_flag = 1;
int i;

extern float volume[256];
extern float dim[41];
extern float RampAudioCalc(float current, float target, int type);
extern	long altera_data_out[20];
extern	long altera_data_in[20];
extern 	long altera_data[20];
    
  void refresh(void) ;//proto
  
  float testppm;
  
// ----------------------------------------------------
// This is the entry point for the program. 
// ----------------------------------------------------
void main()


{
    short k;
    int val=0;

    // --------------------------------------------------
    // Initialize processor modes 
    // --------------------------------------------------
    asm("bit clr mode1 CBUFEN|NESTM;");   // Enable interrupt nesting.
 /////////////increase core speed by incresing PLLM and enable clockout
  	asm("ustat1=dm(PMCTL);");
  	asm("bit set ustat1 CLKOUTEN|PLLM16|PLLBP;");
  	asm("bit clr ustat1 PLLM8|PLLM4|PLLM2;");
    asm("dm(PMCTL)=ustat1;");
	asm("r0=0xffffff;lcntr=r0,do pllwait until lce; pllwait:nop;");
  	asm("ustat1=dm(PMCTL);");
  	asm("bit clr ustat1 PLLBP;");
    asm("dm(PMCTL)=ustat1;");
 ////////////////
    //asm("bit set mode1 RND32|ALUSAT|SSE;"); //ROUND32,SATURATE ALU OPERATIONS
	asm("bit set mode1 RND32|ALUSAT;"); //ROUND32,SATURATE ALU OPERATIONS
	
    // ----------------------------
    // Initialize modules
    // ----------------------------
    //ClrIOPBits(SPICTL,SPIEN); 
   
    
  InitDAI();
  TimerInit();
  SampleInit();//initialize sports and audio algorithms
  
    // -----------------------------
    // Background loop.
    // -----------------------------
    while(1)
    {
    	for (i=0; i<20; i++){
			altera_data[i] = altera_data_in[i];
			altera_data_out[i]=altera_data_in[i];
		}

    	if (interrupt_flag == 1){
    		//interrupt_flag = 0;
    		refresh();
    		}
    }
}
/////    DISPLAY  REFRESH ROUTINE ////////////////
void refresh()
{
	int i=0,j;
	int temp;
	//float temp_float;
	
	j = 0;
  		while (j<20){
  			if (altera_data_in[j] == 0x56323031)
  				temp = j;
			j++;
    		}
    	
    	i=0;
    	for (j=temp; j< 20; j++){
    		altera_data[i] = altera_data_in[j];
    		i++;
    		}
  		
    	i=20-temp;
  		for (j=0; j< temp; j++){
    		altera_data[i] = altera_data_in[j];
    		i++;
    		}
  	/*
	if (altera_data[0] == 0x56323031){
		for (i=0; i<20; i++){
			altera_data_out[i]=altera_data[i];
		}
	}
	i=0;
	
*/
		if (altera_data[0] == 0x56323031){
			interrupt_flag = 0;
			
			voiceover_mix    = ((altera_data[1] & 0xFF000000) >> 24);
			pcm_mode  		 = ((altera_data[1] & 0x00FF0000) >> 16);
			voiceover_active = ((altera_data[1] & 0x0000FF00) >> 8);
			mode 			 = ((altera_data[1] & 0x000000FF) >> 0);
			
			ramping_type = ((altera_data[2] & 0x000000FF) >> 0);
			
			output_gain_target[0] = volume[((altera_data[10] & 0xFF000000) >> 24)];
			output_gain[0] = RampAudioCalc(output_gain[0], output_gain_target[0], ramping_type);
			
			output_gain_target[1] = volume[((altera_data[10] & 0x00FF0000) >> 16)];
			output_gain[1] = RampAudioCalc(output_gain[1], output_gain_target[1], ramping_type);
			
			output_gain_target[2] = volume[((altera_data[10] & 0x0000FF00) >> 8)];
			output_gain[2] = RampAudioCalc(output_gain[2], output_gain_target[2], ramping_type);
			
			output_gain_target[3] = volume[((altera_data[10] & 0x000000FF) >> 0)];
			output_gain[3] = RampAudioCalc(output_gain[3], output_gain_target[3], ramping_type);
			
			L_gain[0] = volume[((altera_data[11] & 0xFF000000) >> 24)];
			L_gain[1] = volume[((altera_data[11] & 0x00FF0000) >> 16)];
			L_gain[2] = volume[((altera_data[11] & 0x0000FF00) >> 8)];
			L_gain[3] = volume[((altera_data[11] & 0x000000FF) >> 0)];
			
			L_gain[4] = volume[((altera_data[12] & 0xFF000000) >> 24)];
			L_gain[5] = volume[((altera_data[12] & 0x00FF0000) >> 16)];
			L_gain[6] = volume[((altera_data[12] & 0x0000FF00) >> 8)];
			L_gain[7] = volume[((altera_data[12] & 0x000000FF) >> 0)];
			
			L_gain[8] = volume[((altera_data[13] & 0xFF000000) >> 24)];
			L_gain[9] = volume[((altera_data[13] & 0x00FF0000) >> 16)];
			
			voiceover_gain_target = volume[((altera_data[13] & 0x0000FF00) >> 8)];
			voiceover_gain = RampAudioCalc(voiceover_gain, voiceover_gain_target, ramping_type);
				
			dim_gain_target = dim[((altera_data[13] & 0x000000FF) >> 0)];
			dim_gain = RampAudioCalc(dim_gain, dim_gain_target, ramping_type);
						
			R_gain[0] = volume[((altera_data[14] & 0xFF000000) >> 24)];
			R_gain[1] = volume[((altera_data[14] & 0x00FF0000) >> 16)];
			R_gain[2] = volume[((altera_data[14] & 0x0000FF00) >> 8)];
			R_gain[3] = volume[((altera_data[14] & 0x000000FF) >> 0)];
			
			R_gain[4] = volume[((altera_data[15] & 0xFF000000) >> 24)];
			R_gain[5] = volume[((altera_data[15] & 0x00FF0000) >> 16)];
			R_gain[6] = volume[((altera_data[15] & 0x0000FF00) >> 8)];
			R_gain[7] = volume[((altera_data[15] & 0x000000FF) >> 0)];
			
			R_gain[8] = volume[((altera_data[16] & 0xFF000000) >> 24)];
			R_gain[9] = volume[((altera_data[16] & 0x00FF0000) >> 16)];
			//voiceover_gain = ((altera_data[16] & 0x0000FF00) >> 8);
			//dim_gain = ((altera_data[16] & 0x000000FF) >> 0);
			}

		//for (i=0; i<20; i++){
		//	altera_data_out[i]=altera_data_in[i];
		//}
	
}


