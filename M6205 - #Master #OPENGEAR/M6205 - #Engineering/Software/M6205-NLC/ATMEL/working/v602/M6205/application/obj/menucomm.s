	.module menucomm.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\menucomm.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\menucomm.c
_menuGroups:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\menucomm.c
	.dbstruct 0 9 sParamMenu
	.dbfield 0 name pkc
	.dbfield 2 getState pfc
	.dbfield 4 items pki
	.dbfield 6 numItems kc
	.dbfield 7 uniqueId ki
	.dbend
	.dbstruct 0 5 sMenuGroup
	.dbfield 0 name pkc
	.dbfield 2 menu pkS[sParamMenu]
	.dbfield 4 numMenus kc
	.dbend
	.dbsym s menuGroups _menuGroups pkS[sMenuGroup]
_numGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\menucomm.c
	.dbsym s numGroups _numGroups c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\menucomm.c
	.dbfunc e initMenuComm _initMenuComm fV
;     groupCount -> R18
;         groups -> R16,R17
	.even
_initMenuComm::
	.dbline -1
	.dbline 83
; // Filename: menucomm.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
; //                                                                          
; // Description:
; //      Handles OGP messages relating to menu structure.
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "framework/menucomm.h"
; 
; // defines the structure of the menu messages
; #define MSG_RC_OFFSET     0
; #define MSG_GROUP_OFFSET  1
; #define MSG_MENU_OFFSET   2
; #define MSG_DLEN_OFFSET   3
; #define MSG_DATA_OFFSET   4
; 
; // special offset for menu count and menu state
; #define MSG_COUNT_OFFSET  2
; #define MSG_STATE_OFFSET  3
; 
; // length of messages
; #define MSG_STATE_LENGTH  4
; 
; // required length for each request type
; #define MSN_REQ_LEN       2  // get menuset name
; #define MC_REQ_LEN        2  // get menu count
; #define MN_REQ_LEN        3  // get menu name
; #define MO_REQ_LEN        3  // get menu oids
; 
; // pointer to the available menu groups
; static MenuGroup *menuGroups = NULL;
; 
; // number of menu groups available
; static uint8     numGroups  = 0;
; 
; /**
;  *  install the specified menus
;  *  so they are exposed for remote access
;  */
; void initMenuComm(MenuGroup *groups, uint8 groupCount)
; {
	.dbline 84
;    menuGroups = groups;
	sts _menuGroups+1,R17
	sts _menuGroups,R16
	.dbline 85
;    numGroups  = groupCount;
	sts _numGroups,R18
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r groupCount 18 c
	.dbsym r groups 16 pkS[sMenuGroup]
	.dbend
	.dbfunc e rxGetMenuSetName _rxGetMenuSetName fV
;         buffer -> y+5
;           dlen -> R12,R13
;           name -> R14,R15
;          group -> R10
;           data -> R22,R23
;            len -> y+85
;            msg -> R20
;           dest -> R10
;         source -> y+79
	.even
_rxGetMenuSetName::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,63
	sbiw R28,6  ; offset = 69
	movw R30,R28
	subi R30,173  ; addi 83
	sbci R31,255
	ldd R20,z+0
	movw R30,R28
	subi R30,169  ; addi 87
	sbci R31,255
	ldd R22,z+0
	ldd R23,z+1
	.dbline -1
	.dbline 94
; }
; 
; /**
;  *  handle the OGP_GET_MENUSET_NAME message
;  *  sends a response containing the name of the requested menu group
;  */
; void rxGetMenuSetName(uint8 source, uint8 dest, uint8 msg, uint16 len,
;                       unsigned char *data)
; {
	.dbline 95
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R10
	andi R24,63
	mov R10,R24
	.dbline 98
; 
;    // make sure message is long enough
;    if (len < MSN_REQ_LEN)
	movw R30,R28
	subi R30,171  ; addi 85
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brsh L3
X0:
	.dbline 99
;    {
	.dbline 100
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	mov R18,R20
	ori R18,128
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendErrorMessage
	.dbline 101
;    }
	xjmp L4
L3:
	.dbline 103
;    else
;    {
	.dbline 104
;       uint8 group = data[MSG_GROUP_OFFSET];
	movw R30,R22
	ldd R10,z+1
	.dbline 105
;       if (group < numGroups)
	lds R2,_numGroups
	cp R10,R2
	brsh L5
X1:
	.dbline 106
;       {
	.dbline 108
;          char buffer[64];
;          const char* name = menuGroups[group].name;
	ldi R24,5
	mul R24,R10
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	elpm R14,Z+
	elpm R15,Z
	.dbline 109
;          int dlen = cstrlen(name) + 1;
	movw R16,R14
	xcall _cstrlen
	movw R24,R16
	adiw R24,1
	movw R12,R24
	.dbline 111
; 
;          buffer[MSG_GROUP_OFFSET] = group;
	std y+6,R10
	.dbline 112
;          buffer[MSG_DLEN_OFFSET]  = dlen;
	std y+8,R12
	.dbline 113
;          cstrcpy(&buffer[MSG_DATA_OFFSET], name);
	movw R18,R14
	movw R16,R28
	subi R16,247  ; offset = 9
	sbci R17,255
	xcall _cstrcpy
	.dbline 114
;          ogpSendReply(source, msg, MSG_DATA_OFFSET + dlen, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	movw R24,R12
	adiw R24,4
	std y+1,R25
	std y+0,R24
	mov R18,R20
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 115
;       }
	xjmp L6
L5:
	.dbline 117
;       else
;       {
	.dbline 118
;          ogpSendReply(source, msg, MSN_REQ_LEN, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,2
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 119
;       }
L6:
	.dbline 120
;    }
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,6  ; offset = 69
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l buffer 5 A[64:64]c
	.dbsym r dlen 12 I
	.dbsym r name 14 pkc
	.dbsym r group 10 c
	.dbsym r data 22 pc
	.dbsym l len 85 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbsym l source 79 c
	.dbend
	.dbfunc e rxGetMenuCount _rxGetMenuCount fV
;         buffer -> y+5
;          group -> R12
;           data -> R22,R23
;            len -> y+23
;            msg -> R20
;           dest -> R12
;         source -> R10
	.even
_rxGetMenuCount::
	xcall push_xgsetF03C
	mov R12,R18
	mov R10,R16
	sbiw R28,13
	ldd R20,y+21
	ldd R22,y+25
	ldd R23,y+26
	.dbline -1
	.dbline 129
; }
; 
; /**
;  *  handle the OGP_GET_MENU_COUNT message
;  *  sends a response containing the number of menus in the requested group
;  */
; void rxGetMenuCount(uint8 source, uint8 dest, uint8 msg,
;                     uint16 len, unsigned char *data)
; {
	.dbline 130
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R12
	andi R24,63
	mov R12,R24
	.dbline 133
; 
;    // make sure message is long enough
;    if (len < MC_REQ_LEN)
	ldd R24,y+23
	ldd R25,y+24
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brsh L11
X2:
	.dbline 134
;    {
	.dbline 135
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	mov R18,R20
	ori R18,128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 136
;    }
	xjmp L12
L11:
	.dbline 138
;    else
;    {
	.dbline 139
;       uint8 group = data[MSG_GROUP_OFFSET];
	movw R30,R22
	ldd R12,z+1
	.dbline 140
;       if (group < numGroups)
	lds R2,_numGroups
	cp R12,R2
	brsh L13
X3:
	.dbline 141
;       {
	.dbline 143
;          char buffer[8];
;          buffer[MSG_GROUP_OFFSET] = group;
	std y+6,R12
	.dbline 144
;          buffer[MSG_COUNT_OFFSET] = menuGroups[group].numMenus;
	ldi R24,5
	mul R24,R12
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,4
	elpm R2,Z
	std y+7,R2
	.dbline 145
;          ogpSendReply(source, msg, MSG_COUNT_OFFSET + 1, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _ogpSendReply
	.dbline 146
;       }
	xjmp L14
L13:
	.dbline 148
;       else
;       {
	.dbline 149
;          ogpSendReply(source, msg, MC_REQ_LEN, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,2
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _ogpSendReply
	.dbline 150
;       }
L14:
	.dbline 151
;    }
L12:
	.dbline -2
L10:
	.dbline 0 ; func end
	adiw R28,13
	xjmp pop_xgsetF03C
	.dbsym l buffer 5 A[8:8]c
	.dbsym r group 12 c
	.dbsym r data 22 pc
	.dbsym l len 23 i
	.dbsym r msg 20 c
	.dbsym r dest 12 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rxGetMenuName _rxGetMenuName fV
;            uid -> R22,R23
;           name -> R20,R21
;         buffer -> y+5
;           dlen -> R12,R13
;           menu -> R14
;          group -> R10
;           data -> y+87
;            len -> y+85
;            msg -> y+83
;           dest -> R20
;         source -> y+79
	.even
_rxGetMenuName::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R20,R18
	sbiw R28,63
	sbiw R28,6  ; offset = 69
	.dbline -1
	.dbline 160
; }
; 
; /**
;  *  handle the OGP_GET_MENU_NAME message
;  *  sends a response containing the name of the specified menu
;  */
; void rxGetMenuName(uint8 source, uint8 dest, uint8 msg,
;                    uint16 len, unsigned char *data)
; {
	.dbline 161
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 164
; 
;    // make sure message is long enough
;    if (len < MN_REQ_LEN)
	movw R30,R28
	subi R30,171  ; addi 85
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L18
X4:
	.dbline 165
;    {
	.dbline 166
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	movw R30,R28
	subi R30,173  ; addi 83
	sbci R31,255
	ldd R18,z+0
	ori R18,128
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendErrorMessage
	.dbline 167
;    }
	xjmp L19
L18:
	.dbline 169
;    else
;    {
	.dbline 170
;       uint8 group = data[MSG_GROUP_OFFSET];
	movw R26,R28
	subi R26,169  ; addi 87
	sbci R27,255
	ld R30,x+
	ld R31,x
	ldd R10,z+1
	.dbline 171
;       uint8 menu  = data[MSG_MENU_OFFSET];
	ldd R14,z+2
	.dbline 172
;       if (group < numGroups && menu < menuGroups[group].numMenus)
	lds R2,_numGroups
	cp R10,R2
	brlo X7
	xjmp L20
X7:
X5:
	ldi R24,5
	mul R24,R10
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,4
	elpm R2,Z
	cp R14,R2
	brlo X8
	xjmp L20
X8:
X6:
	.dbline 173
;       {
	.dbline 175
;          char buffer[64];
;          const char* name = menuGroups[group].menu[menu].name;
	mul R24,R10
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	ldi R24,9
	mul R24,R14
	movw R30,R0
	add R30,R2
	adc R31,R3
	elpm R20,Z+
	elpm R21,Z
	.dbline 176
;          int dlen = cstrlen(name) + 1;
	movw R16,R20
	xcall _cstrlen
	movw R24,R16
	adiw R24,1
	movw R12,R24
	.dbline 177
;          int uid = menuGroups[group].menu[menu].uniqueId; //Ali-Add
	ldi R24,5
	mul R24,R10
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	ldi R24,9
	mul R24,R14
	movw R30,R0
	add R30,R2
	adc R31,R3
	adiw R30,7
	elpm R22,Z+
	elpm R23,Z
	.dbline 179
; 		  
;          buffer[MSG_GROUP_OFFSET] = group;
	std y+6,R10
	.dbline 180
;          buffer[MSG_MENU_OFFSET]  = menu;
	std y+7,R14
	.dbline 181
;          buffer[MSG_DLEN_OFFSET]  = dlen;
	std y+8,R12
	.dbline 182
;          cstrcpy(&buffer[MSG_DATA_OFFSET], name);
	movw R18,R20
	movw R16,R28
	subi R16,247  ; offset = 9
	sbci R17,255
	xcall _cstrcpy
	.dbline 184
; 		 //writeUint(uid, &buffer[MSG_DATA_OFFSET + dlen]); //Ali-Add
;  		 buffer[MSG_DATA_OFFSET + dlen] = group; //Ali-Add
	movw R24,R28
	adiw R24,9
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 185
; 		 buffer[MSG_DATA_OFFSET + dlen + 1] = menu;//Ali-Add
	movw R24,R28
	adiw R24,10
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 188
; 		    
; //Ali-Rem         ogpSendReply(source, msg, MSG_DATA_OFFSET + dlen, buffer, OGP_OK);
;          ogpSendReply(source, msg, MSG_DATA_OFFSET + dlen + 2, buffer, OGP_OK); //Ali-Add
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	movw R24,R12
	adiw R24,6
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,173  ; addi 83
	sbci R31,255
	ldd R18,z+0
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 189
;       }
	xjmp L21
L20:
	.dbline 191
;       else
;       {
	.dbline 192
;          ogpSendReply(source, msg, MN_REQ_LEN, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	movw R30,R28
	subi R30,169  ; addi 87
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	std y+3,R1
	std y+2,R0
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,173  ; addi 83
	sbci R31,255
	ldd R18,z+0
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 193
;       }
L21:
	.dbline 194
;    }
L19:
	.dbline -2
L17:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,6  ; offset = 69
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r uid 22 I
	.dbsym r name 20 pkc
	.dbsym l buffer 5 A[64:64]c
	.dbsym r dlen 12 I
	.dbsym r menu 14 c
	.dbsym r group 10 c
	.dbsym l data 87 pc
	.dbsym l len 85 i
	.dbsym l msg 83 c
	.dbsym r dest 20 c
	.dbsym l source 79 c
	.dbend
	.dbfunc e rxGetMenuOids _rxGetMenuOids fV
;         buffer -> y+5
;          pmenu -> R10,R11
;       numItems -> R12
;             ix -> R14,R15
;           menu -> R14
;          group -> R20
;           data -> R22,R23
;            len -> y+281
;            msg -> y+279
;           dest -> R20
;         source -> y+275
	.even
_rxGetMenuOids::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R20,R18
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,13  ; offset = 265
	movw R30,R28
	subi R30,229  ; addi 283
	sbci R31,254
	ldd R22,z+0
	ldd R23,z+1
	.dbline -1
	.dbline 203
; }
; 
; /**
;  *  handle the OGP_GET_MENU_OIDS message
;  *  sends a response containing the OIDS for the specified menu
;  */
; void rxGetMenuOids(uint8 source, uint8 dest, uint8 msg,
;                    uint16 len, unsigned char *data)
; {
	.dbline 204
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 207
; 
;    // make sure message is long enough
;    if (len < MO_REQ_LEN)
	movw R30,R28
	subi R30,231  ; addi 281
	sbci R31,254
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L29
X9:
	.dbline 208
;    {
	.dbline 209
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	movw R30,R28
	subi R30,233  ; addi 279
	sbci R31,254
	ldd R18,z+0
	ori R18,128
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendErrorMessage
	.dbline 210
;    }
	xjmp L30
L29:
	.dbline 212
;    else
;    {
	.dbline 213
;       uint8 group = data[MSG_GROUP_OFFSET];
	movw R30,R22
	ldd R20,z+1
	.dbline 214
;       uint8 menu  = data[MSG_MENU_OFFSET];
	ldd R14,z+2
	.dbline 216
; 
;       if (group < numGroups && menu < menuGroups[group].numMenus)
	lds R2,_numGroups
	cp R20,R2
	brlo X14
	xjmp L31
X14:
X10:
	ldi R24,5
	mul R24,R20
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,4
	elpm R2,Z
	cp R14,R2
	brlo X15
	xjmp L31
X15:
X11:
	.dbline 217
;       {
	.dbline 219
;          char buffer[OGP_MTU];
;          ParamMenu *pmenu = &menuGroups[group].menu[menu];
	mul R24,R20
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	ldi R24,9
	mul R24,R14
	movw R10,R0
	add R10,R2
	adc R11,R3
	.dbline 222
;          int ix;
; 
;          uint8 numItems = pmenu->numItems;
	movw R30,R10
	adiw R30,6
	elpm R12,Z
	.dbline 223
;          if (numItems > MAX_MENU_ITEMS)
	ldi R24,64
	cp R24,R12
	brsh L33
X12:
	.dbline 224
;             numItems = MAX_MENU_ITEMS;
	mov R12,R24
L33:
	.dbline 226
; 
;          buffer[MSG_GROUP_OFFSET] = group;
	std y+6,R20
	.dbline 227
;          buffer[MSG_MENU_OFFSET]  = menu;
	std y+7,R14
	.dbline 228
;          buffer[MSG_DLEN_OFFSET]  = numItems;
	std y+8,R12
	.dbline 230
; 
;          for (ix = 0; ix < numItems; ix++)
	clr R14
	clr R15
	xjmp L41
L38:
	.dbline 231
;          {
	.dbline 232
;             writeUint(pmenu->items[ix], &buffer[MSG_DATA_OFFSET + 2 * ix]);
	movw R2,R14
	lsl R2
	rol R3
	movw R4,R2
	movw R24,R28
	adiw R24,9
	movw R18,R2
	add R18,R24
	adc R19,R25
	movw R30,R10
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	movw R30,R4
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 233
;          }
L39:
	.dbline 230
	movw R24,R14
	adiw R24,1
	movw R14,R24
L41:
	.dbline 230
	mov R2,R12
	clr R3
	cp R14,R2
	cpc R15,R3
	brlt L38
X13:
	.dbline 234
;          ogpSendReply(source, msg, MSG_DATA_OFFSET + 2 * numItems,
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	mov R24,R12
	clr R25
	lsl R24
	rol R25
	adiw R24,4
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,233  ; addi 279
	sbci R31,254
	ldd R18,z+0
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 236
;                       buffer, OGP_OK);
;       }
	xjmp L32
L31:
	.dbline 238
;       else
;       {
	.dbline 239
;          ogpSendReply(source, msg, MO_REQ_LEN, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,233  ; addi 279
	sbci R31,254
	ldd R18,z+0
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 240
;       }
L32:
	.dbline 241
;    }
L30:
	.dbline -2
L28:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,13  ; offset = 265
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l buffer 5 A[260:260]c
	.dbsym r pmenu 10 pkS[sParamMenu]
	.dbsym r numItems 12 c
	.dbsym r ix 14 I
	.dbsym r menu 14 c
	.dbsym r group 20 c
	.dbsym r data 22 pc
	.dbsym l len 281 i
	.dbsym l msg 279 c
	.dbsym r dest 20 c
	.dbsym l source 275 c
	.dbend
	.dbfunc e rxGetMenuState _rxGetMenuState fV
;         buffer -> y+5
;          state -> R12
;          pmenu -> R20,R21
;           menu -> R14
;          group -> R10
;           data -> R22,R23
;            len -> y+25
;            msg -> y+23
;           dest -> R20
;         source -> y+19
	.even
_rxGetMenuState::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R20,R18
	sbiw R28,9
	ldd R22,y+27
	ldd R23,y+28
	.dbline -1
	.dbline 250
; }
; 
; /**
;  *  handle the OGP_GET_MENU_STATE message
;  *  sends a response containing the visibility for the specified menu
;  */
; void rxGetMenuState(uint8 source, uint8 dest, uint8 msg,
;                     uint16 len, unsigned char *data)
; {
	.dbline 251
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 254
; 
;    // make sure message is long enough
;    if (len < MO_REQ_LEN)
	ldd R24,y+25
	ldd R25,y+26
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L44
X16:
	.dbline 255
;    {
	.dbline 256
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	ldd R18,y+23
	ori R18,128
	ldd R16,y+19
	xcall _ogpSendErrorMessage
	.dbline 257
;    }
	xjmp L45
L44:
	.dbline 259
;    else
;    {
	.dbline 260
;       uint8 group = data[MSG_GROUP_OFFSET];
	movw R30,R22
	ldd R10,z+1
	.dbline 261
;       uint8 menu  = data[MSG_MENU_OFFSET];
	ldd R14,z+2
	.dbline 263
; 
;       if (group < numGroups && menu < menuGroups[group].numMenus)
	lds R2,_numGroups
	cp R10,R2
	brlo X20
	xjmp L46
X20:
X17:
	ldi R24,5
	mul R24,R10
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,4
	elpm R2,Z
	cp R14,R2
	brlo X21
	xjmp L46
X21:
X18:
	.dbline 264
;       {
	.dbline 265
;          ParamMenu *pmenu = &menuGroups[group].menu[menu];
	mul R24,R10
	movw R30,R0
	lds R2,_menuGroups
	lds R3,_menuGroups+1
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	ldi R24,9
	mul R24,R14
	movw R20,R0
	add R20,R2
	adc R21,R3
	.dbline 267
;          char buffer[MSG_STATE_LENGTH];
;          uint8 state = OGP_MENU_NORMAL;
	ldi R24,2
	mov R12,R24
	.dbline 269
; 
;          if (pmenu->getState != NULL)
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X19
	tst R3
	breq L48
X19:
	.dbline 270
;             state = pmenu->getState();
	movw R30,R20
	adiw R30,2
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	mov R12,R16
L48:
	.dbline 272
; 
;          buffer[MSG_GROUP_OFFSET] = group;
	std y+6,R10
	.dbline 273
;          buffer[MSG_MENU_OFFSET]  = menu;
	std y+7,R14
	.dbline 274
;          buffer[MSG_STATE_OFFSET] = state;
	std y+8,R12
	.dbline 275
;          ogpSendReply(source, msg, MSG_STATE_LENGTH, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+23
	ldd R16,y+19
	xcall _ogpSendReply
	.dbline 276
;       }
	xjmp L47
L46:
	.dbline 278
;       else
;       {
	.dbline 279
;          ogpSendReply(source, msg, MN_REQ_LEN, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+23
	ldd R16,y+19
	xcall _ogpSendReply
	.dbline 280
;       }
L47:
	.dbline 281
;    }
L45:
	.dbline -2
L43:
	.dbline 0 ; func end
	adiw R28,9
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l buffer 5 A[4:4]c
	.dbsym r state 12 c
	.dbsym r pmenu 20 pkS[sParamMenu]
	.dbsym r menu 14 c
	.dbsym r group 10 c
	.dbsym r data 22 pc
	.dbsym l len 25 i
	.dbsym l msg 23 c
	.dbsym r dest 20 c
	.dbsym l source 19 c
	.dbend
	.dbfunc e sendMenuChangeTrap _sendMenuChangeTrap fV
;         buffer -> y+4
;     changeCode -> y+10
;           menu -> R10
;          group -> R12
	.even
_sendMenuChangeTrap::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	sbiw R28,8
	.dbline -1
	.dbline 288
; }
; 
; /**
;  *  send an OGP_MENU_CHANGED trap indicating that a menu has changed
;  */
; void sendMenuChangeTrap(uint8 group, uint8 menu, uint8 changeCode)
; {
	.dbline 292
;    char buffer[MSG_STATE_LENGTH];
; 
;    // just format the message and send it
;    buffer[0] = OGP_MENU_CHANGED;
	ldi R24,3
	std y+4,R24
	.dbline 293
;    buffer[MSG_GROUP_OFFSET] = group;
	std y+5,R12
	.dbline 294
;    buffer[MSG_MENU_OFFSET]  = menu;
	std y+6,R10
	.dbline 295
;    buffer[MSG_STATE_OFFSET] = changeCode;
	ldd R0,y+10
	std y+7,R0
	.dbline 297
; 
;    ogpSendMessage(OGP_ADDR_TRAP, OGP_TRAP, MSG_STATE_LENGTH, buffer);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,17
	ldi R16,2
	xcall _ogpSendMessage
	.dbline -2
L53:
	.dbline 0 ; func end
	adiw R28,8
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l buffer 4 A[4:4]c
	.dbsym l changeCode 10 c
	.dbsym r menu 10 c
	.dbsym r group 12 c
	.dbend
; }
