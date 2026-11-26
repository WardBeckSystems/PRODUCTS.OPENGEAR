	.module stackchk.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\stackchk.c
; // Filename: stackchk.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
; //                                                                          
; // Description:
; //      Stack check functions for AVR.
; 
;  
; #include <stdio.h>
; #include "common/stackchk.h"
;  
; #define RAM_FILL    0x5A              // what to fill it with
; #define RAM_SIZE    ((char*) 0x1100)  // ram size including memory mapped IO
; extern char _bss_end;
; 
; /**
;  *  Initialize RAM so we can find the largest stack use.
;  *  This just fills everything between _bss_end and current stack pointer
;  *  with the RAM_FILL character.
;  */
; /*Ai-Rem Start void initStackCheck(void)
; {
;    char *p;
;    for (p = &_bss_end + 1; p < (char*) &p; p++)
;       *p = RAM_FILL;
; } //Ali-Rem End */
; 
; /**
;  *  Scan RAM to determine the maximum stack use so far.
;  *  This just finds the first character which is not RAM_FILL.
;  *  It then reports the max stack size used, and the available margin.
;  */
; /*Ali-Rem Start void runStackCheck(void)
; {
;    char *p;
;    for (p = &_bss_end + 1; p < RAM_SIZE; p++)
;    {
;       if (*p != RAM_FILL)
;          break;
;    }
;    cprintf("stack at %04x, used %d, margin %d\n", 
;            p, RAM_SIZE - p, p - &_bss_end - 1);
; } //Ali-Rem End */
; 
; /**
;  *  Determine the number of bytes of free RAM between stack and bss.
;  *  This works the same as runStackCheck, but returns the value.
;  */
; /*Ali-Rem Start int getStackMargin(void)
; {
;    char *p;
;    for (p = &_bss_end + 1; p < RAM_SIZE; p++)
;    {
;       if (*p != RAM_FILL)
;          break;
;    }
;    return (p - &_bss_end - 1);
; }//Ali-Rem End */
; 
; 
