	.module board.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\board.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\board.c
_m_rearMoudleId:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\board.c
	.dbstruct 0 4 sNamedOid
	.dbfield 0 oid i
	.dbfield 2 name pkc
	.dbend
	.dbsym s m_rearMoudleId _m_rearMoudleId pkS[sNamedOid]
_m_rmLength_i:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\board.c
	.dbsym s m_rmLength_i _m_rmLength_i I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\board.c
	.dbfunc e initRearModule _initRearModule fV
;         length -> R18,R19
;         goodRm -> R16,R17
	.even
_initRearModule::
	.dbline -1
	.dbline 67
; // Filename: board.c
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
;  * File:    board.c
;  *       Board-specific functions
;  */
; 
; #include "common/board.h"
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/types.h"
; #include "framework/parmenu.h"
; 
; /* Integer:  g_rearMoudleId
;  *    The read module ID
;  */
; static NamedOid* m_rearMoudleId = NULL;
; static int       m_rmLength_i = 0;
; 
; /* Section: Local Function */
; /**
;  *    Set the supported rear module array
;  */
; void initRearModule(NamedOid* goodRm, int length)
; {
	.dbline 68
;    m_rearMoudleId = goodRm;
	sts _m_rearMoudleId+1,R17
	sts _m_rearMoudleId,R16
	.dbline 69
;    m_rmLength_i = length;
	sts _m_rmLength_i+1,R19
	sts _m_rmLength_i,R18
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r length 18 I
	.dbsym r goodRm 16 pkS[sNamedOid]
	.dbend
	.dbfunc e getRearModuleName _getRearModuleName fpc
;          r1_ui -> R14
;          r2_ui -> R12
;         rmId_i -> R22,R23
;              i -> R20,R21
;         buffer -> R10,R11
	.even
_getRearModuleName::
	xcall push_xgsetF0FC
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 76
; }
; 
; /**
;  *      Return the name of the rear module
;  */
; char* getRearModuleName(char* buffer)
; {
	.dbline 77
;    int rmId_i = getRearModuleId();
	xcall _getRearModuleId
	movw R22,R16
	.dbline 79
;    int i;
;    uint8 r2_ui = (rmId_i >> 8) & 0x0F;
	movw R24,R22
	mov R24,R25
	clr R25
	sbrc R24,7
	com R25
	andi R24,15
	andi R25,0
	mov R12,R24
	.dbline 80
;    uint8 r1_ui =  rmId_i       & 0x0F;
	movw R24,R22
	andi R24,15
	andi R25,0
	mov R14,R24
	.dbline 82
;    
;    csprintf(buffer, "%d.%d ", r2_ui, r1_ui);
	mov R2,R24
	clr R3
	std y+3,R3
	std y+2,R2
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L3
	ldi R19,>L3
	movw R16,R10
	xcall _csprintf
	.dbline 83
;    if (NULL != m_rearMoudleId)
	lds R2,_m_rearMoudleId
	lds R3,_m_rearMoudleId+1
	tst R2
	brne X0
	tst R3
	brne X4
	xjmp L4
X4:
X0:
	.dbline 84
;    {
	.dbline 85
;       for (i = 0; i < m_rmLength_i; i++)
	clr R20
	clr R21
	xjmp L9
L6:
	.dbline 86
;       {
	.dbline 87
;          if (m_rearMoudleId[i].oid == rmId_i)
	lds R2,_m_rearMoudleId
	lds R3,_m_rearMoudleId+1
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R2,Z+
	elpm R3,Z
	cp R2,R22
	cpc R3,R23
	brne L10
X1:
	.dbline 88
;          {         
	.dbline 89
;             cstrcpy(&buffer[strlen(buffer)], m_rearMoudleId[i].name);
	movw R16,R10
	xcall _strlen
	lds R2,_m_rearMoudleId
	lds R3,_m_rearMoudleId+1
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R18,Z+
	elpm R19,Z
	add R16,R10
	adc R17,R11
	xcall _cstrcpy
	.dbline 90
;             break;
	xjmp L8
L10:
	.dbline 92
;          }
;       }
L7:
	.dbline 85
	subi R20,255  ; offset = 1
	sbci R21,255
L9:
	.dbline 85
	lds R2,_m_rmLength_i
	lds R3,_m_rmLength_i+1
	cp R20,R2
	cpc R21,R3
	brlt L6
X2:
L8:
	.dbline 94
;       
;       if (i == m_rmLength_i)
	lds R2,_m_rmLength_i
	lds R3,_m_rmLength_i+1
	cp R20,R2
	cpc R21,R3
	brne L12
X3:
	.dbline 95
;       {
	.dbline 96
;          cstrcpy(&buffer[strlen(buffer)], "Unsupported");
	movw R16,R10
	xcall _strlen
	movw R12,R16
	ldi R18,<L14
	ldi R19,>L14
	add R16,R10
	adc R17,R11
	xcall _cstrcpy
	.dbline 97
;       }
L12:
	.dbline 98
;    }
L4:
	.dbline 100
;    
;    return buffer;
	movw R16,R10
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF0FC
	.dbsym r r1_ui 14 c
	.dbsym r r2_ui 12 c
	.dbsym r rmId_i 22 I
	.dbsym r i 20 I
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
L14:
	.byte 'U,'n,'s,'u,'p,'p,'o,'r,'t,'e,'d,0
L3:
	.byte 37,'d,46,37,'d,32,0
; } // getRearModuleName()
; 
