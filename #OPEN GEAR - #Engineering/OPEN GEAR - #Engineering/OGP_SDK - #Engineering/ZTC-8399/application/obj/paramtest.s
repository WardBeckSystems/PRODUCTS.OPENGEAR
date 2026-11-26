	.module paramtest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\paramtest.c
	.dbfunc s parseOid _parseOid fi
;          major -> R12
;          minor -> R10
;           arg2 -> R22,R23
;            arg -> R10,R11
	.even
_parseOid:
	xcall push_xgsetF0FC
	movw R10,R16
	.dbline -1
	.dbline 77
; // Filename: paramtest.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Test code for parameter database.
; //      These are command line functions for test only.
; 
;  
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/paramdef.h"
; #include "framework/parman.h"
; #include "framework/osdmenu.h"
; 
; /*****************************************************************************
;  * NAME:
;  *    parseOid
;  *
;  * SYNOPSYS:
;  *    uint16 parseOid(char* arg)
;  *
;  * DESCRIPTION:
;  *    Reads an object ID from string in the form N.M.
;  *
;  * PARAMETERS:
;  *    arg - string containing the object ID
;  *
;  * OUTPUTS:
;  *    Returns the object ID
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (11 July 2005)
;  *       Created.
;  ****************************************************************************/
; static uint16 parseOid(char* arg)
; {
	.dbline 78
;    char *arg2 = strchr(arg, '.');
	ldi R18,46
	ldi R19,0
	movw R16,R10
	xcall _strchr
	movw R22,R16
	.dbline 79
;    uint8 major = atoi(arg);
	movw R16,R10
	xcall _atoi
	mov R12,R16
	.dbline 80
;    uint8 minor = 0;
	clr R10
	.dbline 81
;    if (arg2)
	cpi R22,0
	cpc R22,R23
	breq L2
X0:
	.dbline 82
;       minor = atoi(++arg2);
	movw R20,R22
	subi R20,255  ; offset = 1
	sbci R21,255
	movw R22,R20
	movw R16,R20
	xcall _atoi
	movw R14,R16
	mov R10,R14
L2:
	.dbline 83
;    return (major << 8) | minor;
	mov R17,R12
	mov R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r major 12 c
	.dbsym r minor 10 c
	.dbsym r arg2 22 pc
	.dbsym r arg 10 pc
	.dbend
	.dbfunc e showParam _showParam fV
	.dbstruct 0 20 sParamType
	.dbfield 0 writeDesc pfc
	.dbfield 2 readValue pfc
	.dbfield 4 writeValue pfc
	.dbfield 6 readElement pfc
	.dbfield 8 writeElement pfc
	.dbfield 10 adjustValue pfV
	.dbfield 12 setDefault pfV
	.dbfield 14 toString pfpc
	.dbfield 16 getSize pfc
	.dbfield 18 type I
	.dbend
	.dbstruct 0 14 sParam
	.dbfield 0 name pkc
	.dbfield 2 oid i
	.dbfield 4 tag i
	.dbfield 6 access pfc
	.dbfield 8 precision c
	.dbfield 9 widget c
	.dbfield 10 impl pkS[sParamType]
	.dbfield 12 data pkV
	.dbend
;            oid -> R10,R11
;          param -> R10,R11
;         oidstr -> R12,R13
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_showParam::
	xcall push_xgsetF03C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 90
; }
; 
; /**
;  *  display one or more parameters to the console
;  */
; void showParam(int argc, char* argv[])
; {
	.dbline 91
;    if (argc < 2)
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brge L5
X1:
	.dbline 92
;    {
	.dbline 93
;       cprintf("usage:  %s [oid | all]\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L7
	ldi R17,>L7
	xcall _cprintf
	.dbline 94
;    }
	xjmp L6
L5:
	.dbline 95
;    else if (cstrcmp("all", argv[1]) == 0)
	movw R30,R20
	ldd R18,z+2
	ldd R19,z+3
	ldi R16,<L10
	ldi R17,>L10
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L8
X2:
	.dbline 96
;    {
	.dbline 97
;       displayParams();
	xcall _displayParams
	.dbline 98
;    }
	xjmp L9
L8:
	.dbline 100
;    else
;    {
	.dbline 101
;       char* oidstr = argv[1]; 
	movw R30,R20
	ldd R12,z+2
	ldd R13,z+3
	.dbline 102
;       uint16 oid = parseOid(oidstr);
	movw R16,R12
	xcall _parseOid
	.dbline 103
;       Param* param = getParamByOid(oid);
	xcall _getParamByOid
	movw R10,R16
	.dbline 104
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L11
X3:
	.dbline 105
;          cprintf("object not found: %s\n", oidstr);
	movw R18,R12
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	xjmp L12
L11:
	.dbline 107
;       else
;          displayParam(param);
	movw R16,R10
	xcall _displayParam
L12:
	.dbline 108
;    }
L9:
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r oid 10 i
	.dbsym r param 10 pkS[sParam]
	.dbsym r oidstr 12 pc
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.dbfunc e incParam _incParam fV
;          delta -> R12,R13
;            oid -> R10,R11
;         oidstr -> R14,R15
;          param -> R10,R11
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_incParam::
	xcall push_xgsetF0FC
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 115
; }
; 
; /**
;  *  increment a parameter by the delta specified in argument 2
;  */
; void incParam(int argc, char* argv[])
; {
	.dbline 116
;    if (argc < 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brge L15
X4:
	.dbline 117
;    {
	.dbline 118
;       cprintf("usage:  %s oid delta\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L17
	ldi R17,>L17
	xcall _cprintf
	.dbline 119
;    }
	xjmp L16
L15:
	.dbline 121
;    else
;    {
	.dbline 122
;       char* oidstr = argv[1]; 
	movw R30,R20
	ldd R14,z+2
	ldd R15,z+3
	.dbline 123
;       uint16 oid = parseOid(oidstr);
	movw R16,R14
	xcall _parseOid
	movw R10,R16
	.dbline 124
;       int delta = atoi(argv[2]);
	movw R30,R20
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R12,R16
	.dbline 125
;       Param* param = getParamByOid(oid);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	.dbline 127
; 
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L18
X5:
	.dbline 128
;          cprintf("object not found: %s\n", oidstr);
	movw R18,R14
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	xjmp L19
L18:
	.dbline 130
;       else
;       {
	.dbline 131
;          setParamRelative(param, delta);
	movw R18,R12
	movw R16,R10
	xcall _setParamRelative
	.dbline 132
;          displayParam(param);
	movw R16,R10
	xcall _displayParam
	.dbline 133
;       }
L19:
	.dbline 134
;    }
L16:
	.dbline -2
L14:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r delta 12 I
	.dbsym r oid 10 i
	.dbsym r oidstr 14 pc
	.dbsym r param 10 pkS[sParam]
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.dbfunc e getParam _getParam fV
;         buffer -> y+0
;            len -> R10,R11
;             ix -> R20,R21
;            oid -> R10,R11
;          param -> R10,R11
;         oidstr -> R12,R13
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_getParam::
	xcall push_xgsetF03C
	movw R20,R18
	movw R22,R16
	sbiw R28,63
	sbiw R28,1  ; offset = 64
	.dbline -1
	.dbline 141
; }
; 
; /**
;  *  display the binary content of a parameter
;  */
; void getParam(int argc, char* argv[])
; {
	.dbline 142
;    if (argc < 2)
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brge L21
X6:
	.dbline 143
;    {
	.dbline 144
;       cprintf("usage:  %s oid\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L23
	ldi R17,>L23
	xcall _cprintf
	.dbline 145
;    }
	xjmp L22
L21:
	.dbline 147
;    else
;    {
	.dbline 148
;       char* oidstr = argv[1]; 
	movw R30,R20
	ldd R12,z+2
	ldd R13,z+3
	.dbline 149
;       uint16 oid = parseOid(oidstr);
	movw R16,R12
	xcall _parseOid
	.dbline 150
;       Param* param = getParamByOid(oid);
	xcall _getParamByOid
	movw R10,R16
	.dbline 151
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L24
X7:
	.dbline 152
;          cprintf("object not found: %s\n", oidstr);
	movw R18,R12
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	xjmp L25
L24:
	.dbline 154
;       else
;       {
	.dbline 156
;          char buffer[64];
;          int len = writeParamValue(param, buffer);
	movw R18,R28
	movw R16,R10
	xcall _writeParamValue
	mov R10,R16
	clr R11
	.dbline 159
;          int ix;
;          
;          cprintf("parameter %s contains", oidstr);
	movw R18,R12
	ldi R16,<L26
	ldi R17,>L26
	xcall _cprintf
	.dbline 160
;          for (ix = 0; ix < len; ix++)
	clr R20
	clr R21
	xjmp L30
L27:
	.dbline 161
;          {
	.dbline 162
;             if (ix % 4 == 16)
	ldi R18,4
	ldi R19,0
	movw R16,R20
	xcall mod16s
	cpi R16,16
	ldi R30,0
	cpc R17,R30
	brne L31
X8:
	.dbline 163
;                cprintf("\n");
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
L31:
	.dbline 164
;             if (ix % 4 == 0)
	ldi R18,4
	ldi R19,0
	movw R16,R20
	xcall mod16s
	cpi R16,0
	cpc R16,R17
	brne L34
X9:
	.dbline 165
;                cprintf(" ");
	ldi R16,<L36
	ldi R17,>L36
	xcall _cprintf
L34:
	.dbline 166
;             cprintf("%02x ", buffer[ix] & 0xff);
	movw R24,R28
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	clr R19
	andi R19,0
	ldi R16,<L37
	ldi R17,>L37
	xcall _cprintf
	.dbline 167
;          }
L28:
	.dbline 160
	subi R20,255  ; offset = 1
	sbci R21,255
L30:
	.dbline 160
	cp R20,R10
	cpc R21,R11
	brlt L27
X10:
	.dbline 168
;          cprintf("\n");
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline 169
;       }
L25:
	.dbline 170
;    }
L22:
	.dbline -2
L20:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,1  ; offset = 64
	xjmp pop_xgsetF03C
	.dbsym l buffer 0 A[64:64]c
	.dbsym r len 10 I
	.dbsym r ix 20 I
	.dbsym r oid 10 i
	.dbsym r param 10 pkS[sParam]
	.dbsym r oidstr 12 pc
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.dbfunc e setParam _setParam fV
;         buffer -> y+3
;            val -> R14,R15
;         buffer -> y+3
;            val -> R14,R15
;           type -> R20,R21
;            oid -> R12,R13
;         oidstr -> R14,R15
;          param -> R10,R11
;           argv -> R22,R23
;           argc -> R20,R21
	.even
_setParam::
	xcall push_xgsetF0FC
	movw R22,R18
	movw R20,R16
	sbiw R28,7
	.dbline -1
	.dbline 177
; }
; 
; /**
;  *  set the value of a parameter
;  */
; void setParam(int argc, char* argv[])
; {
	.dbline 178
;    if (argc < 2)
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brge L39
X11:
	.dbline 179
;    {
	.dbline 180
;       cprintf("usage:  %s oid\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L23
	ldi R17,>L23
	xcall _cprintf
	.dbline 181
;    }
	xjmp L40
L39:
	.dbline 183
;    else
;    {
	.dbline 184
;       char* oidstr = argv[1]; 
	movw R30,R22
	ldd R14,z+2
	ldd R15,z+3
	.dbline 185
;       uint16 oid = parseOid(oidstr);
	movw R16,R14
	xcall _parseOid
	movw R12,R16
	.dbline 186
;       Param* param = getParamByOid(oid);
	xcall _getParamByOid
	movw R10,R16
	.dbline 187
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L41
X12:
	.dbline 188
;          cprintf("object not found: %s\n", oidstr);
	movw R18,R14
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	xjmp L42
L41:
	.dbline 190
;       else
;       {
	.dbline 191
;          int type = getParamType(param);
	movw R16,R10
	xcall _getParamType
	mov R14,R16
	mov R20,R14
	clr R21
	.dbline 193
;          
;          if (type == INT_PARAM_TYPE)
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne L43
X13:
	.dbline 194
;          {
	.dbline 196
;             char buffer[2];
;             int val = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R14,R16
	.dbline 197
;             writeUint(val, buffer);
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	xcall _writeUint
	.dbline 198
;             setParamValueAbs(oid, buffer, 2, PARAMSRC_LOCAL);
	ldi R24,2
	std y+2,R24
	std y+0,R24
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	movw R16,R12
	xcall _setParamValueAbs
	.dbline 199
;          }
	xjmp L44
L43:
	.dbline 200
;          else if (type == FLOAT_PARAM_TYPE)
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brne L45
X14:
	.dbline 201
;          {
	.dbline 203
;             char buffer[4];
;             int val = atof(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atof
	xcall fpint
	movw R14,R16
	.dbline 204
;             writeFloat(val, buffer);
	movw R24,R28
	adiw R24,3
	std y+1,R25
	std y+0,R24
	xcall int2fp
	xcall _writeFloat
	.dbline 205
;             setParamValueAbs(oid, buffer, 4, PARAMSRC_LOCAL);
	ldi R24,2
	std y+2,R24
	ldi R24,4
	std y+0,R24
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	movw R16,R12
	xcall _setParamValueAbs
	.dbline 206
;          }
	xjmp L46
L45:
	.dbline 207
;          else if (type == STRING_PARAM_TYPE)
	cpi R20,7
	ldi R30,0
	cpc R21,R30
	brne L47
X15:
	.dbline 208
;          {
	.dbline 209
;             setParamValueAbs(oid, argv[2], strlen(argv[2]) + 1, PARAMSRC_LOCAL);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _strlen
	movw R14,R16
	ldi R24,2
	std y+2,R24
	movw R24,R14
	adiw R24,1
	std y+0,R24
	movw R30,R22
	ldd R18,z+4
	ldd R19,z+5
	movw R16,R12
	xcall _setParamValueAbs
	.dbline 210
;          }
	xjmp L48
L47:
	.dbline 212
;          else
;          {
	.dbline 213
;             cprintf("unknown parameter type %d\n", type);
	movw R18,R20
	ldi R16,<L49
	ldi R17,>L49
	xcall _cprintf
	.dbline 214
;          }
L48:
L46:
L44:
	.dbline 215
;          displayParam(param);
	movw R16,R10
	xcall _displayParam
	.dbline 216
;       }
L42:
	.dbline 217
;    }
L40:
	.dbline -2
L38:
	.dbline 0 ; func end
	adiw R28,7
	xjmp pop_xgsetF0FC
	.dbsym l buffer 3 A[4:4]c
	.dbsym r val 14 I
	.dbsym l buffer 3 A[2:2]c
	.dbsym r val 14 I
	.dbsym r type 20 I
	.dbsym r oid 12 i
	.dbsym r oidstr 14 pc
	.dbsym r param 10 pkS[sParam]
	.dbsym r argv 22 ppc
	.dbsym r argc 20 I
	.dbend
	.dbfunc e showOsdMenu _showOsdMenu fV
;           menu -> R10
;           argv -> R20,R21
;           argc -> R10,R11
	.even
_showOsdMenu::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	.dbline -1
	.dbline 224
; }
; 
; /**
;  *  display the OSD menu
;  */
; void showOsdMenu(int argc, char* argv[])
; {
	.dbline 225
;    if (argc > 1)
	ldi R24,1
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L51
X16:
	.dbline 226
;    {
	.dbline 227
;       uint8 menu = atoi(argv[1]);
	movw R30,R20
	ldd R16,z+2
	ldd R17,z+3
	xcall _atoi
	mov R10,R16
	.dbline 228
;       displayOsdMenu(menu);
	xcall _displayOsdMenu
	.dbline 229
;    }
	xjmp L52
L51:
	.dbline 231
;    else
;    {
	.dbline 232
;       displayOsdMenus();
	xcall _displayOsdMenus
	.dbline 233
;    }
L52:
	.dbline -2
L50:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r menu 10 c
	.dbsym r argv 20 ppc
	.dbsym r argc 10 I
	.dbend
	.area lit(rom, con, rel)
L49:
	.byte 'u,'n,'k,'n,'o,'w,'n,32,'p,'a,'r,'a,'m,'e,'t,'e
	.byte 'r,32,'t,'y,'p,'e,32,37,'d,10,0
L37:
	.byte 37,48,50,'x,32,0
L36:
	.byte 32,0
L33:
	.byte 10,0
L26:
	.byte 'p,'a,'r,'a,'m,'e,'t,'e,'r,32,37,'s,32,'c,'o,'n
	.byte 't,'a,'i,'n,'s,0
L23:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,'o,'i,'d,10,0
L17:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,'o,'i,'d,32,'d
	.byte 'e,'l,'t,'a,10,0
L13:
	.byte 'o,'b,'j,'e,'c,'t,32,'n,'o,'t,32,'f,'o,'u,'n,'d
	.byte 58,32,37,'s,10,0
L10:
	.byte 'a,'l,'l,0
L7:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,91,'o,'i,'d,32
	.byte 124,32,'a,'l,'l,93,10,0
; }
