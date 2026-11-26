	.module wbsutils.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\application\wbsutils.c
; // Filename: upgrade.h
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
; //      Functions to handle the software upgrade process via OGP.
; 
; 
; #ifndef __UPGRADE_H
; #define __UPGRADE_H
; 
; #include "common/types.h"
; 
; //Ali-Add Start
; #define NO	   0
; #define YES    1
; 
; //extern unsigned char alteraProgReady;
; //extern unsigned char alteraProgStart;
; //extern unsigned char alteraEraseComplete;
; //extern unsigned char alteraEraseStart;
; uint8 hasAlteraProgStart(void);
; 
; //Ali-Add End
; 
; 
; /**
;  *  start a software upgrade
;  */
; void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                   unsigned int len, unsigned char *data);
; 
; /**
;  *  upgrade a page of software
;  */
; void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
;                  unsigned int len, unsigned char *data);
; 
; /**
;  *  verify software upgrade
;  */
; void verifyUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                    unsigned int len, unsigned char *data);
; 
; /**
;  *  reboot the application
;  */
; void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
;                unsigned int len, unsigned char *data);
; 
; #endif
; 
