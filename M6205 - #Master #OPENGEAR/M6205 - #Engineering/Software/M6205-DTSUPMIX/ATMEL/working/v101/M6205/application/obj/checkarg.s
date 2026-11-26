	.module checkarg.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\checkarg.c
	.dbfunc e flagUnusedArguments _flagUnusedArguments fV
;           argv -> R18,R19
;           argc -> R16,R17
	.even
_flagUnusedArguments::
	.dbline -1
	.dbline 58
; // Filename: checkarg.c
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
; 
; /**
;  * \file    checkarg.c
;  * \brief   code to check arguments and eliminate compiler warnings
;  * \author  Glenn Greig - ggreig@rossvideo.com
;  * \date    $Date: 2009/05/08 16:00:47 $
;  * \version $Revision: 1.1 $
;  */
; 
; #include "common/checkarg.h"
; 
; /** \fn     void flagUnusedArguments(int argc, char* argv[])
;  *  \brief  Does nothing, but keeps compiler happy if args are unused
;  *  \return void
;  */
; void flagUnusedArguments(int argc, char* argv[])
; {
	.dbline 59
;     argc = (int) argv;
	movw R16,R18
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r argv 18 ppc
	.dbsym r argc 16 I
	.dbend
	.dbfunc e flagUnusedArgument _flagUnusedArgument fV
;           argc -> R16,R17
	.even
_flagUnusedArgument::
	.dbline -1
	.dbline 67
; }
; 
; /** \fn     void flagUnusedArgument(int arg)
;  *  \brief  Does nothing, but keeps compiler happy if arg is unused
;  *  \return void
;  */
; void flagUnusedArgument(int argc)
; {
	.dbline 68
;     argc = 0;
	clr R16
	clr R17
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r argc 16 I
	.dbend
; }
