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
long segment_5_i;
long segment_6_i;
long segment_7_i;
long segment_8_i;
long segment_9_i;

long	ac_mode;//audio coding mode
long	preferred;//ltrt=0 loro=1
long	ext_bsi;
float	ac3_Cmix;
float	ac3_Smix;
float	ltrt_Cmix;
float	ltrt_Smix;
float	loro_Cmix;
float	loro_Smix;
float	dn_gain;
//long 	dn_mask=0x00ff0000;
long 	dn_value;
//int 	dn_index;

//look up tables
float	ac3_Cmix_lut[4]={0.707,0.595,0.500,0.0};
float	ac3_Smix_lut[4]={0.707,0.500,0.0,0.0};
float	ext_mix_lut[8]={1.414,1.189,1.0,0.841,0.707,0.595,0.5,0.0};




int meta_i=0;
int scratch;
	
ulong meta_bytes[512];
long altera_temp_out[110];
extern long altera_data_out[110];
extern long altera_data_in[110];


float mixdown_gain = 1.0, mixdown_gain_target;
float dv_gain = 1.0, dv_gain_target;
float program_gain = 1.0, program_gain_target;

float speaker_gain = 1.0, speaker_gain_target;
int audio_status, input_selected, channel_monitor, summing_mode;
extern float volume[256];
int interrupt_flag = 1;

extern float RampAudioCalc(float current, float target, int type);
void refresh_data(void);

void refresh_meta_data(void);
void meta_data_bytes(void);//pass altera data in address + 10
void meta_bytes_indexing(void);//calculate data segment address index
void meta_sort(long seg_index,long altera_out_index);//calculate data segment addre
void dial_norm_extract(void);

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

        for (i=0; i<10; i++){
			altera_data_out[i] = altera_data_in[i];
			}
			
			
		//poll for ctl tdm interrupt	
		
		refresh_meta_data();	
		dial_norm_extract(); // TESTING by Peter
		
		//ramp volume gain 	after interrupt	
         	
		if (interrupt_flag == 1){
			
			 refresh_data();
    		}
    		
    		
    }//main while
}//main

////   META DATA  Sorting////////////////////////////


void refresh_meta_data(void)

{
	int i=0;
	
	for (i=10; i<109; i++){
			altera_temp_out[i] = 0x0;
			}
	
		
	//is meta data present?
	 
	if ((altera_data_in[6] & 0x00008000)==0)
	{
		//no
		for (i=10;i<109;i++)
		altera_data_out[i]=0;
	}
	else
	{//yes
	 i=0;
	meta_data_bytes();//sort meta data into bytes
		
		//sniff out complete header
		while( i<300)
		{
			if (meta_bytes[i]==0xcf && meta_bytes[i+1]==0xfc)
			{
			meta_i=i+2;//index for first byte after cffc
			i=322;
			}
			else
			{
			i=i+1;
			}
		}
		meta_bytes_indexing();//calculate index pointers 1 through 9 for data segments			
	}
			
	//	if (meta_bytes[segment_1_i]==0x01)
	//	{
	//	meta_sort(segment_1_i,11);
	//	}
	//		meta_sort(segment_2_i,13 );
			
		int k;
//		if (meta_bytes[segment_1_i]|=0x01)
		
		
		k=((meta_bytes[segment_1_i+2]>>3)&0x7)*8;
		meta_sort(segment_1_i,(12+k));
		
		k=((meta_bytes[segment_2_i+2]>>3)&0x7)*8;
		meta_sort(segment_2_i,(12+k));
		
	
		if (meta_bytes[segment_3_i]==0){
			altera_temp_out[20] = 0x8;
			goto refresh_meta_data_lbl1;
			}
		k=((meta_bytes[segment_3_i+2]>>3)&0x7)*8;
		meta_sort(segment_3_i,12+k);
	
		
		
	if (meta_bytes[segment_4_i]==0){
			altera_temp_out[28] = 0x8;
			goto refresh_meta_data_lbl1;
			}		
		k=((meta_bytes[segment_4_i+2]>>3)&0x7)*8;
		meta_sort(segment_4_i,12+k);
	if (meta_bytes[segment_5_i]==0){
			altera_temp_out[36] = 0x8;
			goto refresh_meta_data_lbl1;
			}	
		k=((meta_bytes[segment_5_i+2]>>3)&0x7)*8;
		meta_sort(segment_5_i,12+k);
	if (meta_bytes[segment_6_i]==0){
			altera_temp_out[44] = 0x8;
			goto refresh_meta_data_lbl1;
			}	
		k=((meta_bytes[segment_6_i+2]>>3)&0x7)*8;
		meta_sort(segment_6_i,12+k);
	if (meta_bytes[segment_7_i]==0){
			altera_temp_out[52] = 0x8;
			goto refresh_meta_data_lbl1;
			}	
		k=((meta_bytes[segment_7_i+2]>>3)&0x7)*8;
		meta_sort(segment_7_i,12+k);
	if (meta_bytes[segment_8_i]==0){
			altera_temp_out[60] = 0x8;
			goto refresh_meta_data_lbl1;
			}	
		k=((meta_bytes[segment_8_i+2]>>3)&0x7)*8;
		meta_sort(segment_8_i,12+k);
		
	if (meta_bytes[segment_9_i]==0){
			altera_temp_out[68] = 0x8;
			goto refresh_meta_data_lbl1;
			}	
		k=((meta_bytes[segment_9_i+2]>>3)&0x7)*8;
		meta_sort(segment_9_i,12+k);
		
		altera_temp_out[76] = 0x8;

		refresh_meta_data_lbl1:		
		
		//program 1 only
			ac_mode=(altera_temp_out[12+1]>>24) &0x7;
			preferred=altera_temp_out[12+2]&0x3;
			ext_bsi=(altera_temp_out[12+2]>>8)&0x1;
			
			scratch=(altera_temp_out[12+1]>>16)&0x3;//
			ac3_Cmix=ac3_Cmix_lut[scratch];
			
			scratch=(altera_temp_out[12+1]>>8)&0x3;//
			ac3_Smix=ac3_Smix_lut[scratch];
			
			scratch=(altera_temp_out[12+3]>>24)&0x7;//
			ltrt_Cmix=ext_mix_lut[scratch];
		
			scratch=(altera_temp_out[12+3]>>16)&0x7;//
			ltrt_Smix=ext_mix_lut[scratch];
			
			scratch=(altera_temp_out[12+3]>>8)&0x7;//
			loro_Cmix=ext_mix_lut[scratch];
			
			scratch=(altera_temp_out[12+3])&0x7;//
			loro_Smix=ext_mix_lut[scratch];	
		
			for (i=10; i<109; i++){
			altera_data_out[i] = 	altera_temp_out[i] ;
			}
	
			scratch=0;
			//bit 16 of 1 for dialnorm enable
			//altera_data_in[7] & 0x00800000) dolby detected
	
	
	//output data for j1[31..0] in FPGA
			
		if ((altera_data_in[7] & 0x00800000)==0)//no dolby  
				scratch = (altera_data_in[1] &0x00010000);//0x00010000=dialnorm enable	
		else
			scratch = (altera_data_in[1] &0x00010000)|1;
			
			scratch = (altera_data_in[1] &0x00080000)|scratch;//hd audio clock select
			scratch = (altera_data_in[7] &0x003000000)|scratch;//gpo1=bit 24, gpo2=bit 25
			scratch=((altera_data_in[2] &0x000000004)<<15)|scratch;//dipswitch 3 is dolby decoder in use
			
			altera_data_out[109]=(scratch |	(altera_data_in[1] & 0xc0000000));//0xc0000000=group select
			
			
			
			
			
}//function end,refresh_meta_data
	

//----------------------Meta sort


void meta_sort (long seg_index, long altera_out_index)

//altera out index = 11,13,21,29,37,45,53,61,69 for dolby E, program 1 through 8 respectively.
	
{	
		int scratch;

		
		if (meta_bytes[seg_index]==0x01)
		{
			scratch=((meta_bytes[seg_index+2]>>2) | ((meta_bytes[seg_index+2]<<10) & 0xc00)| ((meta_bytes[seg_index+3]<<2) & 0x300));//get program type
			scratch=scratch | 0x01000000;//add segment id
		
			altera_temp_out[10]=scratch;
		}


	if ((meta_bytes[seg_index]==0x03)||(meta_bytes[seg_index]==0x05))
			{
			
		// complete meta data set
		
			//first 32 bit word
			scratch=((meta_bytes[seg_index+2]<<13) & 0x1f0000);//| //pgm id
			scratch=(scratch |(((meta_bytes[seg_index+2]<<10) | (meta_bytes[seg_index+3]<<2)) & 0x1f00)); //data rate
			scratch=(scratch |	((meta_bytes[seg_index+3]>>2) & 0x07)  );//bs mode
			scratch=(scratch | (meta_bytes[seg_index]<<24));///0x03000000;//add segment id
			altera_temp_out[altera_out_index]=scratch;
			
			//second 32 bit word
			scratch=((meta_bytes[seg_index+3]<<24) & 0x07000000); //ac mode
			scratch=((meta_bytes[seg_index+4]<<10) & 0x00070000) | scratch ; //ac3_Cmix
			scratch=((meta_bytes[seg_index+4]<<4) & 0x00000700) | scratch ;  //ac3_Smix
			scratch=((meta_bytes[seg_index+4]>>2) & 0x00000003) | scratch ;  //dolby sur mode
			altera_temp_out[altera_out_index+1]=scratch;
			
			//third 32 bit word
			scratch=((meta_bytes[seg_index+4]<<23) & 0x01000000); //LFE
			scratch=(((meta_bytes[seg_index+4]<<20)|(meta_bytes[seg_index+5]<<12)) & 0x001f0000) | scratch ; //dialnorm
			scratch=((meta_bytes[seg_index+7]<<8) & 0x00000100) | scratch ;  //extended bit stream
			scratch=((meta_bytes[seg_index+8]>>6) & 0x00000003) | scratch ;  //preferred down mix
			altera_temp_out[altera_out_index+2]=scratch;
			
				//forth 32 bit word
			scratch=((meta_bytes[seg_index+8]<<21) & 0x07000000); //lt/rt Cmix
			scratch=((meta_bytes[seg_index+8]<<16) & 0x00070000) | scratch ; //lt/rt Smix
			scratch=((meta_bytes[seg_index+9]<<3) & 0x00000700) | scratch ;  //lo/ro Cmic
			scratch=((meta_bytes[seg_index+9]>>2) & 0x00000007) | scratch ;  //lo/ro Smix
			altera_temp_out[altera_out_index+3]=scratch;
			
		
			}
				
		

			
}	
//---------------------META 

void meta_data_bytes(void)//sort meta data into bytes
{
	int k;
	
	//sort meta data from 32 bit words into bytes
			int i=0 ;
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

}

//-------------META
void meta_bytes_indexing(void)
{
		segment_1_i=meta_i+7;//first segment id
		segment_2_i=segment_1_i+meta_bytes[segment_1_i+1]+3;//add segment size to seg1_i + 3 for 2nd index
		segment_3_i=segment_2_i+meta_bytes[segment_2_i+1] +3;
		segment_4_i=segment_3_i+meta_bytes[segment_3_i+1] +3;
		segment_5_i=segment_4_i+meta_bytes[segment_4_i+1] +3;
		segment_6_i=segment_5_i+meta_bytes[segment_5_i+1] +3;
		segment_7_i=segment_6_i+meta_bytes[segment_6_i+1] +3;
		segment_8_i=segment_7_i+meta_bytes[segment_7_i+1] +3;
		segment_9_i=segment_8_i+meta_bytes[segment_8_i+1] +3;
		//nine would be '0' in 8x1	
}



/*****************************************************/
void refresh_data(void)
{
	//long temp;
	
		interrupt_flag = 0;
			
		//speaker_gain_target = volume[((altera_data_in[1] & 0x00FF0000) >> 16)];
		//speaker_gain = RampAudioCalc(speaker_gain, speaker_gain_target, 1);
	//temp = altera_data_in[3];
	
	if (altera_data_in[0] == 0x53594E43){	
		program_gain_target = volume[((altera_data_in[1] & 0x0000FF00) >> 8)];
		program_gain = RampAudioCalc(program_gain, program_gain_target, 1);
	
		mixdown_gain_target = volume[((altera_data_in[1] & 0x000000FF) )];
		mixdown_gain = RampAudioCalc(mixdown_gain, mixdown_gain_target, 1);
			
		dv_gain_target = volume[((altera_data_in[2] & 0xFF000000) >> 24)];
		dv_gain = RampAudioCalc(dv_gain, dv_gain_target, 1);
	
		
		}
	else
		asm("nop;");
		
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
        

/*************************************************
Function: dial_norm_extract
discription: Takes dial norm value from meta data
			 and stores the gain to variable dn_gain
			 
**************************************************/

void dial_norm_extract(void)
{
		
	dn_value = altera_data_out[14] & 0x001f0000;
//	dn_index = (dn_value >> 16) + 30;
	dn_value = (dn_value >> 16);	

	if (dn_value != 0)
	{
		dn_gain = volume[dn_value+30];

	}

	else
		dn_gain = 1.0;
	
}
	
