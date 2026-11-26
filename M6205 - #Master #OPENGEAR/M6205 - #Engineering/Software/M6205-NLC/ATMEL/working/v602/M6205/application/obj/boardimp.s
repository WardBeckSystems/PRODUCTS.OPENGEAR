	.module boardimp.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\boardimp.c
; // Filename: adclib.h
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
; //                                                                          
; // Description:
; //      Driver for the AVR internal 10-bit ADC.
; 
; 
; #ifndef __ADCLIB_H
; #define __ADCLIB_H
; 
; // standard ADC assignments
; #define ADC_SLOTID      0
; #define ADC_BMTYPE      1
; #define ADC_CURRENT     2
; #define ADC_VOLTAGE     3
; #define ADC_DAUGHTER    4
; #define ADC_BOARDTYPE   5
; #define ADC_BOARDREV    6
; #define ADC_BOARDISSUE  7
; #define ADC_CHANNELS    8  // total number of channels
; 
; #define ASSEMBLYREV_BLANK  0
; #define ASSEMBLYREV_A      1
; #define ASSEMBLYREV_B      2
; #define ASSEMBLYREV_C      3
; #define ASSEMBLYREV_D      4
; #define ASSEMBLYREV_E      5
; #define ASSEMBLYREV_F      6
; 
; 
; /** initialize the ADC module to do some sampling */
; void adcInit(void);
; /** collect a sample from the ADC */
; unsigned int getAdcValue(unsigned char channel);
; /** read a sample from the ADC and convert to a bin (0-31) */
; unsigned int getAdcBin(unsigned char channel);
; /** read a sample from the ADC and convert to a letter (0=@, 1=A, 2=B, ...) */
; unsigned char getAdcLetter(unsigned char channel);
; /** read the slot ID */
; unsigned char getSlotID(void);
; /** read the rear module type from ADC channel 1. */
; int getRearModuleType(void);
; /** read the option card type from ADC channel 4. */
; int getOptionCardType(void);
; 
; /**
;  *  Function: getBoardType
;  *    Read the board type from ADC channel 5.
;  *  
;  *  Return:
;  *    The board type.
;  */
; int getBoardType(void);
; int getBoardIssue(void);
; int getBoardRevision(void);
; 
; #endif
