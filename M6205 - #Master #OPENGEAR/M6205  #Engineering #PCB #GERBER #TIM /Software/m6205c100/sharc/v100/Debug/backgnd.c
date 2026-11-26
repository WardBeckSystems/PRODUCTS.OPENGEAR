// ------------------------------------------------------------------------
// This is the entry point and background task.
// ------------------------------------------------------------------------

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
ushort get_phase_data(void);

// Externals
extern  VUMeter     vumeter_info;
extern  PhaseMeter  phmeter_info;
extern  SSensor     ssensor_info;
extern  int shifter    (ushort ,ushort ,ushort ) ;//count,data1,data2
extern  SS_tallies (void) ;
//.global mux_sel;
// Results arrays.
//ushort  vu_results[NUM_INPUTS];
//ushort  pk_results[NUM_INPUTS];
//ushort  phase_results[NUM_INPUTS/2];
//ushort  ss_results[NUM_INPUTS];
//ushort phase_shift_data;//shifting data
ushort ushort_temp;


ulong test={1};
ulong test2={1};


long segment_1_i;
long segment_2_i;
long segment_3_i;
long segment_4_i;


ulong meta_bytes[512];

extern long altera_data_out[110];
extern long altera_data_in[110];


float output_gain = 1.0, output_gain_target;
float speaker_gain = 1.0, speaker_gain_target;
int audio_status, input_selected, channel_monitor, summing_mode;
extern float volume[256];
int interrupt_flag = 1;

extern float RampAudioCalc(float current, float target, int type);
void refresh_data(void);

void refresh_meta_data(void);

// ----------------------------------------------------
// This is the entry point for the program. 
// ----------------------------------------------------
void main()

{
    short k;

    int val=0;
	int i=0;
	
    //ffffff --------------------------------------------------
    // Initialize processor modes 
    // --------------------------------------------------
    asm("bit set mode1 CBUFEN|NESTM;");   // Enable interrupt nesting.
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
    asm("bit set FLAGS FLG10O|FLG11O|FLG12O|FLG15O;");//flags 10,11,12,15 are outputs
 //FLG13O|FLG14O|
    // ----------------------------
    // Initialize modules
    // ----------------------------
   
      asm("bit clr FLAGS FLG15;");//disable sport fsynch until sportsenabled
    	
    
   InitDAI();
   TimerInit();
   SampleInit();

   // SSensorEdit(&ssensor_info,1,SSENSOR_THRESHOLD,20);
    //SSensorEdit(&ssensor_info,1,SSENSOR_DET_TIME,3);
    
        
 	asm("bit set FLAGS FLG15;");//enable sport fsynch 
    
    // -----------------------------
    // Background loop.
    // -----------------------------
    while(1)
   {
      
    	// -------------------------------------
        // Do background processing of modules
        // -------------------------------------

        for (i=0; i<2; i++){
			altera_data_out[i] = altera_data_in[i];
			}
			
	//	for (i=6; i<110; i++){
	//		altera_data_out[i] = altera_data_in[i];
	//		}

			i=0 ;
	for (k=10; k<110; k++){	
	
			meta_bytes[i] = (altera_data_in[k] >>24) &0xff ;
			i++;
			meta_bytes[i] = (altera_data_in[k] >>16) &0xff ;
			i++;
			
			meta_bytes[i] = (altera_data_in[k] >>8) &0xff ;
			i++;
			meta_bytes[i] = (altera_data_in[k] ) &0xff ;
			i++;
			
			
			}	
			
			
		refresh_meta_data();	
			
    	  		

		//ramp volume gain 	after interrupt	
         	
		if (interrupt_flag == 1){
			
			 refresh_data();
    		}
    		
    		
    }//main while
}//main

////   META DATA  ////////////////////////////


void refresh_meta_data(void)

{
	int i=0;
	int meta_i=0;
	int scratch;
	
	if ((altera_data_in[6] & 0x00008000)==0){
		altera_data_out[2]=0;
		altera_data_out[3]=0;
		altera_data_out[4]=0;
		altera_data_out[5]=0;
		}
	else{
		
	//sniff out complete header
	
			while( i<300){
					if (meta_bytes[i]==0xcf && meta_bytes[i+1]==0xfc){
					meta_i=i+2;//indel for first byte after cffc
					i=322;
					}
					else{
					i=i+1;
					}
			}			
		
		}
			
	//calculate index pointers into meta byte array for data segments
		segment_1_i=meta_i+7;//first segment id
		segment_2_i=segment_1_i+meta_bytes[meta_i+8]+3;//add segment size to seg1_i + 3 for 2nd index
		segment_3_i=segment_2_i+meta_bytes[segment_2_i+1] +3;
		segment_4_i=segment_3_i+meta_bytes[segment_3_i+1] +3;
		
		
		if (meta_bytes[segment_1_i]==0x01){
			scratch=((meta_bytes[meta_i+9]>>2) | ((meta_bytes[meta_i+9]<<10) & 0xc00)| ((meta_bytes[meta_i+10]<<2) & 0x300));//get program type
			scratch=scratch | 0x01000000;//add segment id
			altera_data_out[2]=scratch;
				}

//change to a function passing(segment_x_i,alterdata_out[x])	
		if (meta_bytes[segment_2_i]==0x03){
			
			scratch=( ((meta_bytes[segment_2_i+2]<<13) & 0xff0000) | //pgm id
			
			( ((meta_bytes[segment_2_i+2]<<11) | (meta_bytes[segment_2_i+3]<<3)) & 0xff00)| //data rate
		
			((meta_bytes[segment_2_i+3]>>2) & 0x07)   );//bs mode
			
			scratch=scratch | 0x03000000;//add segment id
			altera_data_out[12]=scratch;
			
	
			
					
		scratch=(meta_bytes[segment_2_i+3]<<25) | (meta_bytes[segment_2_i+4]<<17); //ac mode
		
			
			
			altera_data_out[13]=scratch;
			
			
			}
		else if (meta_bytes[segment_2_i]==0x05){
			
				}
		
}//function end
		
	


/*****************************************************/
void refresh_data(void)
{

		interrupt_flag = 0;
			
		//speaker_gain_target = volume[((altera_data_in[1] & 0x00FF0000) >> 16)];
		//speaker_gain = RampAudioCalc(speaker_gain, speaker_gain_target, 1);
		
		output_gain_target = volume[((altera_data_in[1] & 0x000000FF) )];
		output_gain = RampAudioCalc(output_gain, output_gain_target, 1);
		
		
}
//*************************************************************
 // Get results
        //i=0;
        //for(k=0;k < NUM_INPUTS;k++){
            // VU/Peak 
          //  vu_results[k] =max ( min((VUMeterGet(&vumeter_info,k,VUMETER_PARM_VU)+cal),255),6 );
          //  pk_results[k] =max ( min((VUMeterGet(&vumeter_info,k,VUMETER_PARM_PPMPEAK)+cal),255),2);
			
			
         	// Silence sensor
         	//  ss_results[k] = SSensorGet(&ssensor_info,k,0);
         	// Phase meter
         //	if ((k & 1)==0){
         	//   phase_results[i] = PhaseMeterGet(&phmeter_info,k);
         	 // i=i+1;
         	//}
        //	}
