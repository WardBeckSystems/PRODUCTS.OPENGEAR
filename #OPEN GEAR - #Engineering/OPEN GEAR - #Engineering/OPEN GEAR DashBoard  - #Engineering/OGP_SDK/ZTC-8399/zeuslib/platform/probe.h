// Filename: probe.h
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
//      have access to functions defined in platform.c

#ifdef  __PROBE_INCLUDE_
#ifndef __PROBE_H_
#define __PROBE_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "platform/fpga_lib.h"

/*** CONSTANT DEFINITIONS           ***/


/*** TYPES DEFINITIONS              ***/

/***  EXTERNAL FUNCTION PROTOTYPES     ***/

/* DEBUG only - set/get diagnostic probe points via CAN menu */
void setfpgaprobes(int argc, char* argv[]);
void setdeserialprobe(int argc, char* argv[]);
void setserialprobe(int argc, char* argv[]);
void reportdeserialprobe(int argc, char* argv[]);
void reportserialprobe(int argc, char* argv[]);
void reportfpgaprobes(int argc, char* argv[]);
/* DEBUG only - toggle reset on components */
void do_desreset(int argc, char* argv[]);
void do_serreset(int argc, char* argv[]);
void do_destoggle(int argc, char* argv[]);
void do_sertoggle(int argc, char* argv[]);
void do_cgreset(int argc, char* argv[]);


 /* DEBUG only - sets/gets appropriate fields for various test points so monitoring may take place*/
void setFpgaProbe0 ( int selection );
int  getFpgaProbe0( void );
void setFpgaProbe1 ( int selection );
int  getFpgaProbe1( void );
void setFpgaProbe2 ( int selection );
int  getFpgaProbe2( void );
void setFpgaProbe3 ( int selection );
int  getFpgaProbe3( void );
void setFpgaProbe4 ( int selection );
int  getFpgaProbe4( void );
void setFpgaProbe5 ( int selection );
int  getFpgaProbe5( void );
void notifyFpgaProbeEvent( testname name, s_testpoint reg );

void setGS1560aProbe0 ( int selection );
int  getGS1560aProbe0( void );
void notifyGS1560aLockEvent( void );
void notifyGS1560aErrorsEvent( void );
void notifyCdEqualizeEvent( void );

void setGS1532Probe0 ( int selection );
int  getGS1532Probe0( void );

/* probe task initialization and operation */
void initProbe( uint8 taskid ); 
void probeTask( void );
void enableProbeInterrupts( void );
 
#endif   // #ifndef __PROBE_H_
#endif   // #ifdef  __PROBE_INCLUDE_
