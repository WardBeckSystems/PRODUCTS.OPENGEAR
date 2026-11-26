// ---------------------------------------------------------
// SPI.C
// ---------------------------------------------------------
#include "spi.h"
#include "ssensor.h"
#include "sample.h"
#if USE_SPI
#include <def2126x.h>
#include <signal.h>
#endif

extern  SSensor     ssensor_info;
int psu_stat;
int lock_stat;
unsigned short cal;
int parm_map[NUM_OUTPUTS]=	// re-map input audio
{16,17,	//meter1
18,19,	//meter2
20,21,	//meter3
22,23,	//meter4
8,9,	//meter5
12,13,	//meter6
10,11,	//meter7
14,15,	//meter8
0,1,	//meter9
4,5,	//meter10
2,3,	//meter11
6,7,	//meter12
40,41,	//meter13

42,43,	//meter 14
44,45,	//meter15
46,47,	//meter 17
32,33,	//meter 18
36,37,	//meter 19
34,35,	//meter20
38,39,	//meter21
24,25,	//meter 22

28,29,  ///
26,27,	//meter 23
30,31  //meter 24
};  //meter 24
// --------------------------------------------------------------------------
// RX/TX Word Format: [<n8_cmd><n24_data>]
//
// RX commands 
//
//  0: No Operation
//  1: Set SS channel           [<n8_cmd><n8_ch><n8_thres><n8_det_time>] 
//  2: Clear SS Alarms 1-24     [<n8_cmd><n24_alarms_1to24>]
//  3: Clear SS Alarms 25-48    [<n8_cmd><n24_alarms_25to48>]
//	4: PSU Status				[<n8_cmd><n22_spare><n2_alarms>]	
// -------------------------------------------------------------------------- 
enum {SPICMD_NOP,           // No Operation
      SPICMD_SET_SS_CHAN,   // Set SS channel Data: 0xCCTTDD (CC=Chan, TT=Threshold, DD=Detect time)
      SPICMD_ALARMS_1TO24,  // Clear SS Alarms 1-24  Data: Bit-field: 1=Clear alarm sticky bit.
      SPICMD_ALARMS_25TO48,  // Clear SS Alaram 25-48 Data: Bit-field: 1=Clear alarm sticky bit.
	SPICMD_STATUS_PSU,	//PSU Status
	SPICMD_STATUS_LOCK	//AES lock Status
      };

// ----------------------------------------------------------
// TX Status Messages
//
//  0: No Status
//  1: SS Alarm (sticky) 1-24   [<n8_stat>,<n24_alarms_1to24>]
//  2: SS Alarm (sticky) 25-48  [<n8_stat>,<n24_alarms_25to48>]
//  3: SS Alarm (instant) 1-24  [<n8_stat>,<n24_alarms_1to24>]
//  4: SS Alarm (instant) 25-48 [<n8_stat>,<n24_alarms_25to48>]
// ----------------------------------------------------------
enum {SPISTAT_NOP,              // No Status
      SPISTAT_STICKY_1TO24,     // SS Alarms (sticky) 1-24
      SPISTAT_STICKY_25TO48,    // SS Alarms (sticky) 25-48
      SPISTAT_INSTANT_1TO24,    // SS Alarms (instant) 1-24
      SPISTAT_INSTANT_25TO48,   // SS Alarms (instant) 25-48
      NUM_TX_STAT               // Must be last.
};

#if USE_SPI
void SPIInterrupt(int sig);
#endif

// -----------------------------------
// Initialize the SPI
// -----------------------------------
void SPIInit()
{
#if USE_SPI
    
    SetIOP(SPICTL,SENDZ|WL32|SPIEN);   
    interrupts(SIG_SPIL,SPIInterrupt);
    
#endif    
}

// -----------------------------------
// SPI interrupt routine.
// -----------------------------------
#if USE_SPI
static void SPIInterrupt(int sig)
{
    // Get the received word and process.
    SPIProcRX(GetIOP(RXSPI));
          
    // Get the next transmit word and send.
    SetIOP(TXSPI,SPIGetNextTXWord());
}
#endif

// ----------------------------------------
// Process a received command word.
// ----------------------------------------
void SPIProcRX(ulong val)
{
    int k, cmd, chan=0;
  
  
    // Service the appropreate command.
    switch((cmd = val>>24))
    {
        case SPICMD_SET_SS_CHAN:
          
            chan = (val>>16)&0xff;
                     
            if(chan < NUM_INPUTS)
            {
           
     int    *imap;  
  imap = parm_map+chan;  
 
       chan = *imap;
                SSensorEdit(&ssensor_info,chan,SSENSOR_THRESHOLD,(val>>8)&0xff);
                SSensorEdit(&ssensor_info,chan,SSENSOR_DET_TIME,val&0xff);
            }
            break;
            
        case SPICMD_ALARMS_25TO48:
            chan += 24;     // Start with channel 24
            // Fall thru...
        case SPICMD_ALARMS_1TO24:
            // Clears sticky alarms if the bit is set.
            for(k=0;k < 24 && chan<NUM_INPUTS;k++)
            {
                if(val & 0x1)
                    SSensorGet(&ssensor_info,chan++,1);
                    
                val>>1;    
            }
            break;
            extern unsigned short  psu1_stat;
            extern unsigned short  psu2_stat;
         case SPICMD_STATUS_PSU:
                  
            {
            	psu_stat=val;
                if((val & 0x1)==1)
                    psu1_stat=val & 0x1;
                    
                 
                
                if((val & 0x2)==2)
                    psu2_stat=val & 0x1;
                    
                    	cal=((val>>12)&3)*4;
           //   cal=val;
            }
            break;   
             case SPICMD_STATUS_LOCK:
                  
            {
            	lock_stat=val&0xffffff;
            
            }
            break;   
            
            
    }
}

// ----------------------------------
// Gets the next word to transmit.
// ----------------------------------
ulong SPIGetNextTXWord()
{
    static  int     tx_stat = 0;
    static  ulong   sticky[2];
    
    int     k, chan = 0, stky_idx=0;
    ulong   val = 0;
    
    // Goto the next SPISTAT_* word.
    if(++tx_stat >= NUM_TX_STAT)
        tx_stat = 1;
    
    // Get the appropreate status value.    
    switch(tx_stat)
    {
        case SPISTAT_INSTANT_25TO48:
            chan += 24;
            stky_idx = 1;
            // Fall thru...
        case SPISTAT_INSTANT_1TO24:
            // Get the "sticky" and "instant" values for each channel.
            sticky[stky_idx] = 0;
            for(k=0;k < 24 && chan < NUM_INPUTS;k++)
            {
                ushort ssval = SSensorGet(&ssensor_info,chan++,0);
            
                if(ssval&0x1)
                    val |= (0x1<<k);                // Set instant bit
                if(ssval&0x2)    
                    sticky[stky_idx]  |= (0x1<<k);  // Set sticky bit.                   
            }
            break;
        case SPISTAT_STICKY_1TO24:
            val = sticky[0];
            break;
        case SPISTAT_STICKY_25TO48:
            val = sticky[1];
            break;        
    }
    
    // Return the status word.
    return (tx_stat<<24) | val;
}
    

