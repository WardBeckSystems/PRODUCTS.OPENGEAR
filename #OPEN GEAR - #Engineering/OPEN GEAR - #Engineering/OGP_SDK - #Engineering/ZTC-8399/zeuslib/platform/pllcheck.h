// Filename: pllcheck.h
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
//      This adjusts the CG0 PLL slowly to meet jitter spec.


#ifndef __PLLCHECK_H
#define __PLLCHECK_H

// the trim adjustment interval in seconds
#define PLL_TRIM_INTERVAL   3 // how often to adjust the trim in seconds
#define PLL_TRIM_INT_MAX   10 // maximum allowed trim interval

// the reference trim warning timeout in seconds
#define TRIM_WARN_TIMEOUT  20
#define TRIM_WARN_MAX      60  // maximum permitted value

// trim limits for SD and HD
#define PLL_TRIM_HD         2 // trim only 2 levels in HD
#define PLL_TRIM_SD         3 // trim 3 levels in SD to meet jitter spec
#define PLL_TRIM_MAX        7 // maximum permitted trim level

/** This function initializes the CG0 PLL trim procedure. */
void initCG0Trim(uint8 maxTrim);

/** This function tightens up the CG0 PLL if it is time to do so. */
void trimCG0Pll(boolean refLocked);

/** This function returns True if pll is fully trimmed */
boolean isCG0PllTrimmed(void);

/** This function sets the trim interval in seconds */
void setPllTrimInterval(int selection);

/** This function returns the trim interval in seconds */
int getPllTrimInterval(void);

/** This function sets the reference trim warning timeout in seconds. */
void setTrimWarnTimeout(int timeout);

/** This function returns the reference trim warning timeout in seconds. */
int  getTrimWarnTimeout(void);

#endif

