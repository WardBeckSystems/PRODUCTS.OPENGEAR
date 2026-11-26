// Filename: gs4911.h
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
//      This file contains the necessary declarations for other modules to 
//      have access to functions defined in gs4911.c

#ifndef __GS4911_H_
#define __GS4911_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"
#include "common/vidtypes.h"

/*** CONSTANT DEFINITIONS           ***/
// clock generator registers.
#define  cg_H_Period                       (0x000a)
#define  cg_H_16_Period                    (0x000b)
#define  cg_V_Lines                        (0x000c)
#define  cg_V_2_Lines                      (0x000d)
#define  cg_F_lines                        (0x000e)
#define  cg_Detected_Input_Standard        (0x000f)
#define  cg_Amb_Std_Sel                    (0x0010)
#define  cg_Reference_Standard_Disable0    (0x0011)
#define  cg_Reference_Standard_Disable1    (0x0012)
#define  cg_Reference_Standard_Disable2    (0x0013)
#define  cg_Reference_Standard_Disable3    (0x0014)
#define  cg_Genlock_Status                 (0x0015)
#define  cg_Genlock_Control                (0x0016)
#define  cg_Output_H_Reset                 (0x0017)
#define  cg_Output_FV_Reset                (0x0018)
#define  cg_Frame_Divider_Reset            (0x0019)
#define  cg_tenFID_AFS_CFID_Reset          (0x001a)
#define  cg_H_Offset                       (0x001b)
#define  cg_V_Offset                       (0x001c)
#define  cg_Clock_Phase_Offset             (0x001d)
#define  cg_Max_Ref_Delta                  (0x001e)
#define  cg_Video_Status                   (0x001f)
#define  cg_Nv0                            (0x0020)
#define  cg_Nv1                            (0x0021)
#define  cg_Dv0                            (0x0022)
#define  cg_Dv1                            (0x0023)
#define  cg_RSVD0                          (0x0024)
#define  cg_RSVD1                          (0x0025)
#define  cg_Video_Cap_Genlock              (0x0026)
#define  cg_Video_Res_Genlock              (0x0027)
#define  cg_H_Feedback_Divide0             (0x0028)
#define  cg_H_Feedback_Divide1             (0x0029)
#define  cg_H_Reference_Divide0            (0x002a)
#define  cg_H_Reference_Divide1            (0x002b)
#define  cg_PCLK1_Phase_Divide             (0x002c)
#define  cg_PCLK2_Phase_Divide             (0x002d)
#define  cg_PCLK3_Phase_Divide             (0x002e)
#define  cg_RSVD3                          (0x002f)
#define  cg_RSVD4                          (0x0030)
#define  cg_Audio_Control                  (0x0031)
#define  cg_ASR_SEL                        (0x0032)
#define  cg_Na0                            (0x0033)
#define  cg_Na1                            (0x0034)
#define  cg_Da0                            (0x0035)
#define  cg_Da1                            (0x0036)
#define  cg_RSVD5                          (0x0037)
#define  cg_RSVD6                          (0x0038)
#define  cg_Audio_Cap_Genlock              (0x0039)
#define  cg_Audio_res_Genlock              (0x003a)
#define  cg_A_Feedback_Divide0             (0x003b)
#define  cg_A_Feedback_Divide1             (0x003c)
#define  cg_A_Reference_Divide0            (0x003d)
#define  cg_A_Reference_Divide1            (0x003e)
#define  cg_ACLK1_fs_Multiple              (0x003f)
#define  cg_ACLK2_fs_Multiple              (0x0040)
#define  cg_ACLK3_fs_Multiple              (0x0041)
#define  cg_RSVD7                          (0x0042)
#define  cg_Output_Select_1                (0x0043)
#define  cg_Output_Select_2                (0x0044)
#define  cg_Output_Select_3                (0x0045)
#define  cg_Output_Select_4                (0x0046)
#define  cg_Output_Select_5                (0x0047)
#define  cg_Output_Select_6                (0x0048)
#define  cg_Output_Select_7                (0x0049)
#define  cg_Output_Select_8                (0x004a)
#define  cg_RSVD8                          (0x004b)
#define  cg_Video_control                  (0x004c)
#define  cg_Video_STD                      (0x004d)
#define  cg_Clocks_Per_Line                (0x004e)
#define  cg_Clocks_Per_Hsync               (0x004f)
#define  cg_Hsync_To_SAV                   (0x0050)
#define  cg_Hsync_To_EAV                   (0x0051)
#define  cg_Lines_Per_Field                (0x0052)
#define  cg_Lines_Per_Vsync                (0x0053)
#define  cg_Vsync_To_First_Active_Line     (0x0054)
#define  cg_Vsync_To_Last_Active_Line      (0x0055)
#define  cg_Polarity                       (0x0056)
#define  cg_H_Start_1                      (0x0057)
#define  cg_H_Stop_1                       (0x0058)
#define  cg_V_Start_1                      (0x0059)
#define  cg_V_Stop_1                       (0x005a)
#define  cg_Operator_Polarity_1            (0x005b)
#define  cg_H_Start_2                      (0x005c)
#define  cg_H_Stop_2                       (0x005d)
#define  cg_V_Start_2                      (0x005e)
#define  cg_V_Stop_2                       (0x005f)
#define  cg_Operator_Polarity_2            (0x0060)
#define  cg_H_Start_3                      (0x0061)
#define  cg_H_Stop_3                       (0x0062)
#define  cg_V_Start_3                      (0x0063)
#define  cg_V_Stop_3                       (0x0064)
#define  cg_Operator_Polarity_3            (0x0065)
#define  cg_H_Start_4                      (0x0066)
#define  cg_H_Stop_4                       (0x0067)
#define  cg_V_Start_4                      (0x0068)
#define  cg_V_Stop_4                       (0x0069)
#define  cg_Operator_Polarity_4            (0x006a)

// these are the important GS4911 registers
#define GS4911_INPUT_STD     0x0f   // read/write the input standard 
#define GS4911_LOCK_STATUS   0x15   // read only - genlock status
#define GS4911_LOCK_CONTROL  0x16   // software control of genlock
#define GS4911_HDELAY        0x1b   // horizontal delay in clocks
#define GS4911_VDELAY        0x1c   // vertical delay in lines
#define GS4911_LOCK_CONFIG   0x24   // configures genlock PLL
#define GS4911_CAP_GENLOCK   0x26   // genlock PLL capacitor
#define GS4911_RES_GENLOCK   0x27   // genlock PLL resistor
#define GS4911_VSYNC_RESET   0x83   // vsync line count reset

// genlock control parameters
#define GS4911_CAP_DEFAULT   17     // default value - genlock PLL capacitor
#define GS4911_RES_DEFAULT   38     // default value - genlock PLL resistor
// March 15, 2007 - adjusted optimal PLL trim values (previously 13/34)
// trimming below 14/35 sometimes causes the 4911 to lose lock
#define GS4911_CAP_OPTIMAL   14     // optimal value - genlock PLL capacitor
#define GS4911_RES_OPTIMAL   35     // optimal value - genlock PLL resistor

#define GS4911_SD_CAP_OPTIMAL   14     // SD formats optimal value - genlock PLL capacitor
#define GS4911_SD_RES_OPTIMAL   35     // SD formats optimal value - genlock PLL resistor
#define GS4911_HD_CAP_OPTIMAL   15     // SD formats optimal value - genlock PLL capacitor
#define GS4911_HD_RES_OPTIMAL   36     // SD formats optimal value - genlock PLL resistor


#define GS4911_CAP_MIN       10     // minimum value - genlock PLL capacitor
#define GS4911_RES_MIN       32     // minimum value - genlock PLL resistor

// these are the GS4911 input/output formats
#define GS4911_NONE          0x00
#define GS4911_525           0x03
#define GS4911_625           0x04
#define GS4911_720_5994P     0x0c
#define GS4911_1080_5994I    0x1a
#define GS4911_720_50P       0x0d
#define GS4911_1080_50I      0x1b
#define GS4911_1080_24PSF    0x24

// this is the value we write back to GS4911_INPUT_STD to enter freeze mode 
#define GS4911_LOCKTO(fmt)  (0x1000 | (((fmt) & 0x3f) << 6))

/***  EXTERNAL FUNCTION PROTOTYPES     ***/
boolean	gs4911_Write ( videoChan chan, uint16 reg, uint16 data );
boolean	gs4911_Read ( videoChan chan, uint16 reg, uint16 *data );

/** This function reads the input standard register */
uint8    gs4911_ReadInputStandard(videoChan chan);

/** This function resets the line-based counters on the device */
void gs4911_ResetVsync(videoChan chan);

/** This function returns the name of the specified input standard */
const char* getGS4911FormatName(uint8 standard);

/** Determines if the GS4911 can genlock specified output to input */
boolean isGS4911FormatCompatible(uint8 input, uint8 output);

/** this function sets the output format uses the raw register value */
void    setGS4911Format ( videoChan chan, uint8 regval );

/** this configures the CG to relock after a single missed H pulse */
void    clearGS4911RunWindow (videoChan chan);

/** used to calculate voffsets resulting from gennum bug during blank based references **/
uint16   getGS4911HSyncToEavClocks( videoChan chan );

/** temporary for use in 720p applications until fpga fix is made **/
void setGS4911InvertFsyncPolarity( videoChan chan, boolean polarity);     

#endif
