// Filename: adv7194.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:59 $                            
//                                                                          
// Description:
//      This file contains the necessary functions to control all aspects of 
//      the adv7194 video encoder asic application


#include "platform/adv7194.h"
#include "platform/twi_lib.h"
#include "platform/s2p_lib.h"
#include "platform/fpga_lib.h"

#include "common/gearos.h"

/*** TYPES DEFINITIONS        ***/
typedef struct
{
    uint8   reg;            // register to access on asic
    uint8   data[4];           // register contents
} adv7194_load;

typedef struct
{
    uint8   reg;
    uint8   value[2];
} s_adv7194config;

typedef struct
{
    videoList   format;             // 525 or 625 video format for composite monitoring port
} monitorParms;

/*** CONSTANT DEFINITIONS     ***/
#define ADV7194_TIMEOUT         250                     //  times 8 microsecs to wait for read or write = 1ms

#define MR0_ADDRESS             0x00                    
#define REGMR0525               0x30
#define REGMR0625               0x31

#define MR1_ADDRESS             0x01  
#define REGMR1525               0x60
#define REGMR1625               0x60
                  
#define MR2_ADDRESS             0x02                    
#define REGMR2525               0x6a
#define REGMR2625               0x6a

#define MR3_ADDRESS             0x03                    
#define REGMR3525               0x00
#define REGMR3625               0x00

#define MR4_ADDRESS             0x04                    
//#define REGMR4525               0x02
#define REGMR4525               0x00
#define REGMR4625               0x02

#define MR5_ADDRESS             0x05                    
#define REGMR5525               0x89
#define REGMR5625               0x89

#define MR6_ADDRESS             0x06                    
#define REGMR6525               0x01
#define REGMR6625               0x01

#define MR7_ADDRESS             0x07                    
#define REGMR7525               0x4f
#define REGMR7625               0x4f

#define MR8_ADDRESS             0x08                    
#define REGMR8525               0x14
#define REGMR8625               0x14

#define MR9_ADDRESS             0x09                    
#define REGMR9525               0x01
#define REGMR9625               0x01

#define TR0_ADDRESS             0x0A                    
#define REGTR0525               0x08
#define REGTR0625               0x08

#define TR1_ADDRESS             0x0B                    
#define REGTR1525               0x00
#define REGTR1625               0x00

#define FSC0_ADDRESS            0x0C                    
#define REGFSC0525              SC_REG0_NTSC
#define REGFSC0625              SC_REG0_PAL

#define FSC1_ADDRESS            0x0D                    
#define REGFSC1525              SC_REG1_NTSC
#define REGFSC1625              SC_REG1_PAL

#define FSC2_ADDRESS            0x0E                    
#define REGFSC2525              SC_REG2_NTSC
#define REGFSC2625              SC_REG2_PAL

#define FSC3_ADDRESS            0x0F                    
#define REGFSC3525              SC_REG3_NTSC
#define REGFSC3625              SC_REG3_PAL

#define FPH_ADDRESS             0x10                    
#define REGFPH525               0x00
#define REGFPH625               0x00

#define CCE0_ADDRESS            0x11                    
#define REGCCE0525              0x00
#define REGCCE0625              0x00

#define CCE1_ADDRESS            0x12                    
#define REGCCE1525              0x00
#define REGCCE1625              0x00

#define CCO0_ADDRESS            0x13                    
#define REGCCO0525              0x00
#define REGCCO0625              0x00

#define CCO1_ADDRESS            0x14                    
#define REGCCO1525              0x00
#define REGCCO1625              0x00

#define PCO0_ADDRESS            0x15                    
#define REGPCO0525              0xff
#define REGPCO0625              0xff

#define PCO1_ADDRESS            0x16                    
#define REGPCO1525              0x03
#define REGPCO1625              0x03

#define PCE0_ADDRESS            0x17                    
#define REGPCE0525              0xff
#define REGPCE0625              0xff

#define PCE1_ADDRESS            0x18                    
#define REGPCE1525              0x03
#define REGPCE1625              0x03

#define CGMS_WSS0_ADDRESS       0x19                    
#define REGCGMSWSS0525          0x00
#define REGCGMSWSS0625          0x00

#define CGMS_WSS1_ADDRESS       0x1A                    
#define REGCGMSWSS1525          0x00
#define REGCGMSWSS1625          0x00

#define CGMS_WSS2_ADDRESS       0x1B                    
#define REGCGMSWSS2525          0x00
#define REGCGMSWSS2625          0x00

#define TCR_ADDRESS             0x1C
#define REGTCR525               0x00
#define REGTCR625               0x00

#define CC0_ADDRESS             0x1D                    
#define REGCC0525               0x7f
#define REGCC0625               0x7f

#define CC1_ADDRESS             0x1E                    
#define REGCC1525               0x7f
#define REGCC1625               0x7f

#define CC2_ADDRESS             0x1F                    
#define REGCC2525               0x7f
#define REGCC2625               0x7f

#define HCR_ADDRESS             0x20                    
#define REGHCR525               0x7f
#define REGHCR625               0x7f

#define BCR_ADDRESS             0x21    
#define REGBCR525               0x00
#define REGBCR625               0x00

#define SRR_ADDRESS             0x22    
#define REGSRR525               0x00
#define REGSRR625               0x00

#define DNR0_ADDRESS            0x23    
#define REGDNR0525              0x00
#define REGDNR0625              0x00

#define DNR1_ADDRESS            0x24    
#define REGDNR1525              0x00
#define REGDNR1625              0x00

#define DNR2_ADDRESS            0x25
#define REGDNR2525              0x01
#define REGDNR2625              0x01

#define GCR00_ADDRESS           0x26    
#define REGGCR00525             0x4c
#define REGGCR00625             0x4c

#define GCR01_ADDRESS           0x27    
#define REGGCR01525             0x78
#define REGGCR01625             0x78

#define GCR02_ADDRESS           0x28    
#define REGGCR02525             0x96
#define REGGCR02625             0x96

#define GCR03_ADDRESS           0x29    
#define REGGCR03525             0xae
#define REGGCR03625             0xae

#define GCR04_ADDRESS           0x2A    
#define REGGCR04525             0x4c
#define REGGCR04625             0x4c

#define GCR05_ADDRESS           0x2B    
#define REGGCR05525             0x78
#define REGGCR05625             0x78

#define GCR06_ADDRESS           0x2C    
#define REGGCR06525             0x96
#define REGGCR06625             0x96

#define GCR07_ADDRESS           0x2D    
#define REGGCR07525             0xae
#define REGGCR07625             0xae

#define GCR08_ADDRESS           0x2E    
#define REGGCR08525             0x4c
#define REGGCR08625             0x4c

#define GCR09_ADDRESS           0x2F    
#define REGGCR09525             0x78
#define REGGCR09625             0x78

#define GCR10_ADDRESS           0x30    
#define REGGCR10525             0x96
#define REGGCR10625             0x96

#define GCR11_ADDRESS           0x31    
#define REGGCR11525             0xae
#define REGGCR11625             0xae

#define GCR12_ADDRESS           0x32    
#define REGGCR12525             0x4c
#define REGGCR12625             0x4c

#define GCR13_ADDRESS           0x33
#define REGGCR13525             0x79
#define REGGCR13625             0x78

#define BDR_ADDRESS             0x34
#define REGBDR525               0x00
#define REGBDR625               0x00

#define OCR_ADDRESS             0x35    
#define REGOCR525               0x70
#define REGOCR625               0x70

/*      21F07C20h       found through experimentation   */
#define SC_REG3_NTSC            0x21
#define SC_REG2_NTSC            0xF0
#define SC_REG1_NTSC            0x7C    
#define SC_REG0_NTSC            0x20    
                                
/*      2A098ACBh               from spec sheet */
#define SC_REG3_PAL             0x2A
#define SC_REG2_PAL             0x09
#define SC_REG1_PAL             0x8A
#define SC_REG0_PAL             0xCB
                                
/*      2A098ACBh               from spec sheet */
#define SC_REG3_PALM            0x21
#define SC_REG2_PALM            0xF0
#define SC_REG1_PALM            0xA5
#define SC_REG0_PALM            0x20
        
// special collection of SC registers that must be written guaranteed sequentially
const uint8 screg[2][4] =
{
    { SC_REG0_NTSC, SC_REG1_NTSC, SC_REG2_NTSC, SC_REG3_NTSC },
    { SC_REG0_PAL , SC_REG1_PAL , SC_REG2_PAL , SC_REG3_PAL  },   
};

const twi_list adv7194xlat[ adv7194max ] = 
{ twive0 };                                             // converts advs asic in twi device selection

const s_adv7194config adv7194config []    =
{
    // MODE REGISTER 0  (Address (SR4-SR0) = 00H)                                                       
    //  Output Video Standard Selection (MR00-MR01) = NTSC                                              
    //  Luminance Filter Select (MR02-MR04) = EXTENDED MODE                                     
    //  Chrominance Filter Select (MR05-MR07) = 2.0 MHz LOW-PASS FILTER         
    {MR0_ADDRESS, { REGMR0525, REGMR0625 }},
    // MODE REGISTER 1  (Address (SR4-SR0) = 01H)                                                       
    //  DAC Control (MR15)  = DAC A DAC CONTROL = NORMAL                                        
    //  DAC Control (MR14)  = DAC B DAC CONTROL = POWER-DOWN                            
    //  DAC Control (MR13)  = DAC C DAC CONTROL = POWER-DOWN                            
    //  DAC Control (MR12)  = DAC D DAC CONTROL = POWER-DOWN                            
    //  DAC Control (MR11)  = DAC E DAC CONTROL = POWER-DOWN                            
    //  DAC Control (MR10)  = DAC F DAC CONTROL = POWER-DOWN                            
    //  4XOversampling Control (MR16) = 4XOVERSAMPLING                                          
    //  Reserved (MR17) = ZERO MUST BE WRITTEN TO THIS BIT                                      
    { MR1_ADDRESS, { REGMR1525, REGMR1625 }},
    //  MODE REGISTER 2 (Address (SR4-SR0) = 02H)                                                       
    //  RGB/YUV Control (MR20) = YUV OUTPUT                                                                             
    //  DAC Output Control (MR21) = COMP/LUMA/CHROMA                                                    
    //  SCART Enable Control (MR22) = ENABLE                                                                            
    //  Pedestal Control (MR23) = PEDESTAL ON                                                                   
    //  Square Pixel Control (MR24) = DISABLE                                                                           
    //  Standard I 2 C Control (MR25) = ENABLE                                                                          
    //  Pixel Data Valid Control (MR26) = ENABLE                                                                        
    //  Sleep Mode Control (MR27) = DISABLE                                                                             
    { MR2_ADDRESS, { REGMR2525, REGMR2625 }},
    //  MODE REGISTER 3 (Address (SR4-SR0) = 03H)                                                       
    //  Revision Code (MR30-MR31) = RESERVED FOR REVISION CODE                  
    //  VBI_Open (MR32) = ENABLE                                                                                                        
    //  Teletext Enable (MR33) = DISABLE                                                                                        
    //  Teletext Bit Request Mode Control (MR34) = DISABLE                                                      
    //  Closed Captioning Field Control (MR35-MR36) = NO DATA OUT                               
    //  Reserved (MR37) = ZERO MUST BE WRITTEN TO THIS BIT                                      
    { MR3_ADDRESS, { REGMR3525, REGMR3625 }}, 
    //  MODE REGISTER 4(Address (SR4-SR0) = 04H)                                                                
    //  Genlock Control (MR41-MR42)      = ENABLE RTC PIN                                                       
    //  Active Video Line Duration Control (MR43) = 710 PIXELS/702 PIXELS                       
    //  Chrominance Control (MR44) = ENABLE COLOR                                                               
    //  Burst Control (MR45) = ENABLE BURST                                                                             
    //  Color Bar Control (MR46) = DISABLE                                                                                      
    //  Interlaced Mode Control (MR47) = INTERLACED                                                     
    { MR4_ADDRESS,  { REGMR4525, REGMR4625 }}, 
    //  MODE REGISTER 5 (Address (SR4-SR0) = 05H)                                                       
    //  Y-Level Control (MR50) = ENABLE                                                                                         
    //  UV-Level Control (MR51-MR52) = DEFAULT LEVELS                                                   
    //  RGB Sync (MR53) = ENABLE                                                                                                        
    //  Clamp Delay (MR54-MR55) = NO DELAY                                                                              
    //  Clamp Delay Direction (MR56) = POSITIVE                                                                 
    //  Clamp Position (MR57) = BACK PORCH                                                                              
    { MR5_ADDRESS,   { REGMR5525, REGMR5625 }}, 
     // MODE REGISTER 6 (ADDRESS (SR4-SR0) = 06H)                                                       
    //  Power-Up Sleep Mode Control (MR60) = DISABLED                                                   
    //  PPL Enable Control (MR61) = ENABLED                                                                             
    //  Reserved (MR62, MR63, MR64) = 0 MUST BE WRITTEN TO THESE BITS           
    //  Field Counter (MR65, MR66, MR67) = READ ONLY                                                    
    { MR6_ADDRESS,   { REGMR6525, REGMR6625 }}, 
    //  MODE REGISTER 7 (Address (SR4-SR0) = 07H)                                                       
    //  Color Control Enable (MR70) = ENABLE                                                                            
    //  Luma Saturation Control (MR71) = ENABLE                                                                 
    //  Hue Adjust Control (MR72) = ENABLE                                                                                      
    //  Brightness Enable Control (MR73) = DISABLE                                                                      
    //  Sharpness Filter Enable (MR74) = DISABLE                                                                        
    //  CSO_HSO Output Control (MR75) = HSO OUT                                                                 
    //  TTX Input / CLAMP-VSO Output Control (MR76) = CLAMP / VSO OUTPUT                
    //  CLAMP/VSO Select Control (MR77) = VSO OUTPUT                                                    
    { MR7_ADDRESS,   { REGMR7525, REGMR7625 }},  
    //  MODE REGISTER 8 (Address (SR4-SR0) = 08H)                                                       
    //  Progressive Scan Control (MR80) = DISABLE                                                                       
    //  Double Buffer Control (MR82) = ENABLE                                                                           
    //  20-, 16-Bit Pixel Port (MR83) = DISABLE                                                                         
    //  10-Bit Pixel Port (MR84) = ENABLE                                                                                       
    //  DNR Enable Control (MR85) = DISABLE                                                                             
    //  Gamma Enable Control (MR86) = DISABLE                                                                   
    //  Gamma Curve Select Control (MR87) = CURVE A                                                             
    { MR8_ADDRESS,   { REGMR8525, REGMR8625 }},  
    //  MODE REGISTER 9 (Address (SR4-SR0) = 09H)                                                       
    //  Undershoot Limiter (MR90-MR91) = -11 IRE                                                                        
    //  Black Burst Y-DAC (MR92) = DISABLE                                                                                      
    //  Black Burst Luma-DAC (MR93) = DISABLE                                                                   
    //  Chroma Delay Control (MR95-MR97) = 0ns DELAY                                                    
    { MR9_ADDRESS,    { REGMR9525, REGMR9625 }}, 
    //  TIMING REGISTER 0 (TR07-TR00)   (Address (SR4-SR0) = 0AH)                       
    //  Master/Slave Control (TR00) = SLAVE TIMING                                                                      
    //  Timing Mode Selection (TR01-TR02) =  MODE 0                                                             
    //  BLANK Input Control (TR03) = DISABLE                                                                            
    //  Luma Delay (TR04-TR05) =  0ns DELAY                                                                             
    //  Min Luminance Value (TR06) = LUMA MIN = SYNC BOTTOM                                     
    //  Timing Register Reset (TR07) = PULSE                                                                            
    { TR0_ADDRESS,     { REGTR0525, REGTR0625 }}, 
    //  TIMING REGISTER 1       (Address (SR4-SR0) = 0BH)                                                       
    //  HSYNC Width (TR10-TR11) = 1 x T PCLK                                                                            
    //  HSYNC to VSYNC Delay Control (TR13-TR12) = 0 x T PCLK                                   
    //  HSYNC to VSYNC Rising Edge Control (TR14-TR15) = DONT CARES             
    //  VSYNC Width (TR14-TR15) = DONT CARES                                                                    
    //  HSYNC to Pixel Data Adjust (TR16-TR17) = 0 x T PCLK                                             
    { TR1_ADDRESS,     { REGTR1525, REGTR1625 }}, 
    //  SC FREQUENCY REGISTERS 3-0      (Address (SR4-SR0) = 0CH-0FH)                   
//    { FSC0_ADDRESS,    { REGFSC0525, REGFSC0625 }}, 
//    { FSC1_ADDRESS,    { REGFSC0525, REGFSC0625 }}, 
//    { FSC2_ADDRESS,    { REGFSC0525, REGFSC0625 }}, 
//    { FSC3_ADDRESS,    { REGFSC0525, REGFSC0625 }}, 
    //  SC PHASE REGISTER (FPH7-FPH0)   (Address (SR4-SR0) = 10H)                       
    { FPH_ADDRESS,    { REGFPH525, REGFPH625 }}, 
    //  CC EVEN FIELD DATA REGISTER 1-0         (Address (SR4-SR0) = 11-12H)    
    { CCE0_ADDRESS,    { REGCCE0525, REGCCE0625 }}, 
    { CCE1_ADDRESS,    { REGCCE1525, REGCCE1625 }}, 
    //  CC ODD FIELD DATA REGISTER 1-0  (Address (SR4-SR0) = 13-14H)            
    { CCO0_ADDRESS,    { REGCCO0525, REGCCO0625 }}, 
    { CCO1_ADDRESS,    { REGCCO1525, REGCCO1625 }}, 
    //  NTSC PEDESTAL/PAL TELETEXT CONTROL REGISTERS 3-0                                
    //  (PCE15-0, PCO15-0)/(TXE15-0, TXO15-0) (Address (SR4-SR0) = 15-18H)      
    //  START OF SETUP IS ON LINE 20 FOR BOTH ODD AND EVEN FIELD                        
    { PCO0_ADDRESS,    { REGPCO0525, REGPCO0625 }}, 
    { PCO1_ADDRESS,    { REGPCO1525, REGPCO1625 }}, 
    { PCE0_ADDRESS,    { REGPCE0525, REGPCE0625 }}, 
    { PCE1_ADDRESS,    { REGPCE1525, REGPCE1625 }}, 
    //  CGMS_WSS REGISTER 0 C/W0 (C/W07-C/W00)(Address (SR4-SR0) = 19H) 
    //  CGMS Data (C/W00-C/W03) = 0                                                                                             
    //  CGMS CRC Check Control (C/W04) = DISABLE                                                                
    //  CGMS Odd Field Control (C/W05) = DISABLE                                                                        
    //  CGMS Even Field Control (C/W06) = DISABLE                                                                       
    //  WSS Control (C/W07) = DISABLE                                                                                           
    { CGMS_WSS0_ADDRESS,    { REGCGMSWSS0525, REGCGMSWSS0625 }}, 
    //  CGMS_WSS REGISTER 1 C/W1 (C/W17-C/W10)(Address (SR4-SR0) = 1AH) 
    //  CGMS/WSS Data (C/W10-C/W15) = 0                                                                                 
    //  CGMS Data (C/W16-C/W17) = 0                                                                                             
    { CGMS_WSS1_ADDRESS,    { REGCGMSWSS1525, REGCGMSWSS1625 }}, 
    //  CGMS_WSS REGISTER 2 C/W1 (C/W27-C/W20) (Address (SR4-SR0) = 1BH)
    //  CGMS/WSS Data (C/W20-C/W27) = 0                                                                                 
    { CGMS_WSS2_ADDRESS,    { REGCGMSWSS2525, REGCGMSWSS2625 }}, 
    //  TELETEXT REQUEST CONTROL REGISTER TC07 (TC07-TC00)                              
    //  (Address (SR4-SR0) = 1CH)                                                                                                       
    //  TTXREQ Falling Edge Control (TC00-TC03) = 0 PCLK                                                        
    //  TTXREQ Rising Edge Control (TC04-TC07) = 0 PCLK                                                 
    { TCR_ADDRESS,    { REGTCR525, REGTCR625 }}, 
    //  CONTRAST CONTROL REGISTER (CC00-CC07)(Address (SR4-SR0)=1DH)    
    //  Y Scale Value (CC00-CC07) = 127                                                                                         
    { CC0_ADDRESS,    { REGCC0525, REGCC0625 }}, 
    //  COLOR CONTROL REGISTERS 1-2 (CC10-CC27)                                                 
    //  (Address (SR4-SR0) = 1EH-1FH)                                                                                           
    //  U Scale Value (CC10-CC17) = 127                                                                                 
    //  V Scale Value (CC20-CC27) = 127                                                                                         
    { CC1_ADDRESS,    { REGCC1525, REGCC1625 }}, 
    { CC2_ADDRESS,    { REGCC2525, REGCC2625 }}, 
    //  HUE ADJUST CONTROL REGISTER (HCR)       (Address (SR5-SR0) = 20H)       
    //  Hue Adjust Value (HCR0-HCR7) = 127                                                                              
    { HCR_ADDRESS,    { REGHCR525, REGHCR625 }}, 
    //  BRIGHTNESS CONTROL REGISTERS (BCR) (Address (SR5-SR0) = 21H)    
    //  Brightness Value (BCR0-BCR6) = 0                                                                                        
    { BCR_ADDRESS,    { REGBCR525, REGBCR625 }}, 
    //  SHARPNESS RESPONSE REGISTER (PR)        (Address (SR5-SR0) = 22H)       
    //  Sharpness Response Select Value (PR3-PR0) = 0                                                   
    //  Reserved (PR4-PR7) = ZERO MUST BE WRITTEN TO THESE BITS                 
    { SRR_ADDRESS,    { REGSRR525, REGSRR625 }}, 
    //  DNR REGISTERS 2-0 (DNR 2-DNR 0)         (Address (SR5-SR0) = 23H-25H)   
    //  Coring Gain Border (DNR00-DNR03) = 0                                                                            
    //  Coring Gain Data (DNR04-DNR07) = 0                                                                              
    { DNR0_ADDRESS,    { REGDNR0525, REGDNR0625 }}, 
    //  DNR1 BIT DESCRIPTION                                                                                                            
    //  DNR Threshold (DNR10-DNR15) = 0                                                                                 
    //  Block Size Control (DNR17) = 8 PIXELS                                                                           
    //  Border Area (DNR16) = 2 PIXELS                                                                                          
    { DNR1_ADDRESS,    { REGDNR1525, REGDNR1625 }}, 
    //  DNR2 BIT DESCRIPTION                                                                                                            
    //  DNR Input Select (DNR20-DNR22) = FILTER A                                                               
    //  DNR Mode Control (DNR23) = DNR MODE                                                                     
    //  Block Offset (DNR24-DNR27) = 0 PIXEL OFFSET                                                             
    { DNR2_ADDRESS,    { REGDNR2525, REGDNR2625 }}, 
    //  GAMMA CORRECTION REGISTERS 0-13 (GAMMA CORRECTION 0-13)         
    //  (Address (SR5-SR0) = 26H-33H)   
    { GCR00_ADDRESS,    { REGGCR00525, REGGCR00625 }}, 
    { GCR01_ADDRESS,    { REGGCR01525, REGGCR01625 }}, 
    { GCR02_ADDRESS,    { REGGCR02525, REGGCR02625 }}, 
    { GCR03_ADDRESS,    { REGGCR03525, REGGCR03625 }}, 
    { GCR04_ADDRESS,    { REGGCR04525, REGGCR04625 }}, 
    { GCR05_ADDRESS,    { REGGCR05525, REGGCR05625 }}, 
    { GCR06_ADDRESS,    { REGGCR06525, REGGCR06625 }}, 
    { GCR07_ADDRESS,    { REGGCR07525, REGGCR07625 }}, 
    { GCR08_ADDRESS,    { REGGCR08525, REGGCR08625 }}, 
    { GCR09_ADDRESS,    { REGGCR09525, REGGCR09625 }}, 
    { GCR10_ADDRESS,    { REGGCR10525, REGGCR10625 }}, 
    { GCR11_ADDRESS,    { REGGCR11525, REGGCR11625 }}, 
    { GCR12_ADDRESS,    { REGGCR12525, REGGCR12625 }}, 
    { GCR13_ADDRESS,    { REGGCR13525, REGGCR13625 }}, 
    //  BRIGHTNESS DETECT register      (Address (SR5-SR0) = 34H)                               
    { BDR_ADDRESS,      { REGBDR525, REGBDR625 }}, 
    //  OUTPUT CLOCK REGISTER (OCR9-0)  (Address (SR4-SR0) = 35H)               
    //  Reserved (OCR00) = ZERO MUST BE WRITTEN TO THIS BIT                                     
    //  CLKOUT Pin Control (OCR01) = 0                                                                                          
    //  Reserved (OCR02-OCR03) = ZERO MUST BE WRITTEN TO THIS BIT               
    //  Reserved (OCR04-OCR06) = ONE MUST BE WRITTEN TO THESE BITS              
    //  Reserved (OCR07) = ZERO MUST BE WRITTEN TO THIS BIT                                     
    { OCR_ADDRESS,      { REGOCR525, REGOCR625 }}, 
};

# define ADV7194CONFIGSIZE  (sizeof(adv7194config)/sizeof(s_adv7194config))                    

/*** VARIABLE DECLARATIONS    ***/
uint8           monitorid;             // monitor task id
monitorParms    monitor =              // default monitor parameters
{
    vid525,
}; 
uint8           monitoridx;             // index to register that is to be loaded into video encoder

adv7194_load    adv7194iw;                      // write instructions on twi bus to asic
twi_load        adv7194lw;                      // write directions for twi
twi_load        adv7194lr;                      // read directions for twi
   
/*** FUNCTION PROTOTYPES      ***/   
boolean adv7194WriteSC ( adv7194_list device, videoList vid );
                      
/*****************************************************************************
 * NAME:       adv7194_Init
 *
 * SYNOPSYS:
 *    void adv7194_Init (void)
 *
 * DESCRIPTION:
 *    This function will initialize registers in the adv7194 video encoder asic
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 22 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void adv7194_Init ( void )
{
    uint16 index;
    for (index=0; index < ADV7194CONFIGSIZE; index++)
        adv7194_Write( adv71940, adv7194config[index].reg, adv7194config[index].value[monitor.format] );    // write config registers
    
    // special non stop write for SC registers (no register/data repetition )
    adv7194WriteSC( adv71940, monitor.format);
    
}

/*****************************************************************************
 * NAME:       adv7194_Write
 *
 * SYNOPSYS:
 *    uint8 adv7194_Write ( adv7194_load *load, os_msg *ptr )
 *
 * DESCRIPTION:
 *    This function will write adv7194 encoder values so twi interface can understand
 *    It will pass through message pointer so that calling task gets notified when write has finished
 *
 * PARAMETERS: load contains info such as size and device as well as pointer to registers and data buffers
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 22 2005, Scot Browne, function created
 *    (NOT INSPECTED)
 ****************************************************************************/  
boolean adv7194_Write ( adv7194_list device, uint8 reg, uint8 data )
{
    if ( device >= adv7194max )                     // correct device?
        return( FALSE );
    
    adv7194lw.addr = 0x56;          // tells device we wish to write to a register
    adv7194lw.buf  = (uint8 *) &adv7194iw;  // instructions to write along with twi directions on how to write
    adv7194lw.size = 2;
    adv7194lw.next = NULL;          // no more instructions aftter the write
    adv7194iw.reg  = reg;
    adv7194iw.data[0] = data;
    
    return( twi_Write( adv7194xlat[ device ], &adv7194lw, ADV7194_TIMEOUT ));
}

/*****************************************************************************
 * NAME:       adv7194WriteSC
 *
 * SYNOPSYS:
 *    uint8 adv7194WriteSC ( adv7194_list device, videoList vid )
 *
 * DESCRIPTION:
 *    This function will write special SC adv7194 encoder values so twi interface can understand
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Oct 2 2005, Scot Browne, function created
 *    (NOT INSPECTED)
 ****************************************************************************/  
boolean adv7194WriteSC ( adv7194_list device, videoList vid )
{
    if ( device >= adv7194max )                     // correct device?
        return( FALSE );
    
    adv7194lw.addr = 0x56;          // tells device we wish to write to a register
    adv7194lw.buf  = (uint8 *) &adv7194iw;  // instructions to write along with twi directions on how to write
    adv7194lw.size = 5;
    adv7194lw.next = NULL;          // no more instructions aftter the write
    adv7194iw.reg  = FSC0_ADDRESS;
    adv7194iw.data[0] = screg[vid][0];
    adv7194iw.data[1] = screg[vid][1];
    adv7194iw.data[2] = screg[vid][2];
    adv7194iw.data[3] = screg[vid][3];
       
    return( twi_Write( adv7194xlat[ device ], &adv7194lw, ADV7194_TIMEOUT ));
} // adv7194WriteSC);

/*****************************************************************************
 * NAME:       adv7194_Read
 *
 * SYNOPSYS:
 *    uint8 adv7194_Read (  )
 *
 * DESCRIPTION:
 *    This function will write adv7194 encoder values so twi interface can understand
 *    It will pass through message pointer so that calling task gets notified when read has finished
 *
 * PARAMETERS: load contains info such as size and device as well as pointer to registers and data buffers
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 22 2005, Scot Browne, function created
 *    (NOT INSPECTED)
 ****************************************************************************/  
boolean adv7194_Read ( adv7194_list device, uint8 reg, uint8 *data )
{
    if ( data == NULL )                     // no place to put read value
        return( FALSE );
    if ( device >= adv7194max )             // correct device?
        return( FALSE );
    
    adv7194lw.addr = 0x56;          // tells device we wish to write to a register
    adv7194lw.buf  = &reg;          // instructions to write along with twi directions on how to write
    adv7194lw.size = 1;
    adv7194lw.next = &adv7194lr;    // now include read directions
    
    adv7194lr.addr = 0x57;          // tells device we wish to write to a register
    adv7194lr.buf  = data;          // instructions to write along with twi directions on how to write
    adv7194lr.size = 1;
    adv7194lr.next = NULL;          // no more data to read
    
    return( twi_Read( adv7194xlat[ device ], &adv7194lw, ADV7194_TIMEOUT ) );
}



/*****************************************************************************
 * NAME:       monitorInit
 *
 * SYNOPSYS:
 *    void monitorInit( uint8 id )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the adv7194 video encoder asic
 *    for the selected format for the composite monitor
 *    As each write is slow ~1ms, this runs as a state machine one register at a time
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 22 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void monitorInit ( uint8 taskid )
{
    monitorid = taskid;    
} // monitorInit
/*****************************************************************************
 * NAME:       monitorTask
 *
 * SYNOPSYS:
 *    void monitorTask( void )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the adv7194 video encoder asic
 *    for the selected format for the composite monitor
 *    As each write is slow ~1ms, this runs as a state machine one register at a time
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 22 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void monitorTask ( void )
{

    if ( monitoridx > ADV7194CONFIGSIZE )            // must have finished before so now reset
    {
        monitoridx = 0;          
    }   
    
    if ( monitoridx == ADV7194CONFIGSIZE )           // special case load of SC registers after all other registers done
    {                                               // registers must all be written guaranteed sequentially
        adv7194WriteSC( adv71940, monitor.format);
        monitoridx = 0;                                 // all done, reset for next run

        // kick the monitor path DCM to ensure it does not lock up
        toggleFpgaResetPin(C1_DCM_RESET);
        _NOP();
        toggleFpgaResetPin(MONITOR_RESET);
        return;
    }
   
    adv7194_Write( adv71940, adv7194config[monitoridx].reg, adv7194config[monitoridx].value[monitor.format] );
    
    monitoridx++;                                // next register for next time in task as it is not finished loading
    osSignal( monitorid );                 // run task again
}

/*****************************************************************************
 * NAME:       setMonitorFormat
 *
 * SYNOPSYS:
 *    void setMonitorFormat ( int vid )
 *
 * DESCRIPTION:
 *    This function will notify change the current requested video format on
 *    the composite monitor port
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 14, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 *
 ****************************************************************************/ 
void setMonitorFormat( int vid )
{
    if ((vid != vid525) && (vid != vid625))   // only 525 or 625 allowed
        return;
    
    monitor.format = vid;
    monitoridx = 0;
    osSignal( monitorid );       
}

/*****************************************************************************
 * NAME:       getMonitorFormat
 *
 * SYNOPSYS:
 *    videoList getMonitorFormat (void)
 *
 * DESCRIPTION:
 *    This function returns the current setting of the video format for channel
 *    for the composite monitor
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 14, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
int getMonitorFormat( void )
{
    return( monitor.format);       
}
