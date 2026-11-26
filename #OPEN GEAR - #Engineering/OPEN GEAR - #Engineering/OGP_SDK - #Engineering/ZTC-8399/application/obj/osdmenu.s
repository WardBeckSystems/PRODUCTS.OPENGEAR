	.module osdmenu.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
_osdMenus:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
	.dbstruct 0 7 sParamMenu
	.dbfield 0 name pkc
	.dbfield 2 getState pfc
	.dbfield 4 items pki
	.dbfield 6 numItems kc
	.dbend
	.dbsym s osdMenus _osdMenus pkS[sParamMenu]
_numMenus:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
	.dbsym s numMenus _numMenus c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
	.dbfunc e initOsdMenu _initOsdMenu fV
;          count -> R18
;          menus -> R16,R17
	.even
_initOsdMenu::
	.dbline -1
	.dbline 62
; // Filename: osdmenu.c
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
; //      Basic interface for Onscreen Display menu.
; //      To be merged with Scot's code from SFS-8221. 
; 
;  
; #include <stdio.h>
; #include <string.h>
; 
; #include "framework/osdmenu.h"
; #include "framework/parman.h"
; 
; // pointer to structure containing the menus
; static ParamMenu *osdMenus = NULL;
; 
; // pointer to structure containing the menus
; static uint8 numMenus = 0;
; 
; /**
;  *  install the specified menus to the onscreen display
;  */
; void initOsdMenu(ParamMenu *menus, uint8 count)
; {
	.dbline 63
;    osdMenus = menus;
	sts _osdMenus+1,R17
	sts _osdMenus,R16
	.dbline 64
;    numMenus = count;
	sts _numMenus,R18
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r count 18 c
	.dbsym r menus 16 pkS[sParamMenu]
	.dbend
	.dbfunc e reportToOsd _reportToOsd fV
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
;         source -> R1
;          param -> R0,R1
	.even
_reportToOsd::
	.dbline -1
	.dbline 71
; }
; 
; /**
;  *  report a parameter change to the onscreen display
;  */
; void reportToOsd(Param* param, uint8 source)
; {
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym l source 2 c
	.dbsym l param 0 pkS[sParam]
	.dbend
	.dbfunc e displayOsdMenu _displayOsdMenu fV
;          param -> R10,R11
;            oid -> R22,R23
;       numItems -> R14
;          pmenu -> R20,R21
;             ix -> R12
;           menu -> y+12
	.even
_displayOsdMenu::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,2
	.dbline -1
	.dbline 79
;    // what to do???
; }
; 
; /**
;  *  display the specified menu to the debug port
;  */
; void displayOsdMenu(uint8 menu)
; {
	.dbline 80
;    if (menu < numMenus)
	lds R2,_numMenus
	ldd R0,y+12
	cp R0,R2
	brlo X3
	xjmp L4
X3:
X0:
	.dbline 81
;    {
	.dbline 82
;       ParamMenu *pmenu = &osdMenus[menu];
	ldi R24,7
	mul R24,R0
	movw R20,R0
	lds R2,_osdMenus
	lds R3,_osdMenus+1
	add R20,R2
	adc R21,R3
	.dbline 83
;       uint8 numItems = pmenu->numItems;
	movw R30,R20
	adiw R30,6
	elpm R14,Z
	.dbline 86
;       uint8 ix;
;       
;       cprintf("OSD menu %d:  %S\n", menu, pmenu->name);
	movw R30,R20
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	ldd R18,y+12
	clr R19
	ldi R16,<L6
	ldi R17,>L6
	xcall _cprintf
	.dbline 87
;       for (ix = 0; ix < numItems; ix++)
	clr R12
	xjmp L10
L7:
	.dbline 88
;       {
	.dbline 89
;          ObjectID oid = pmenu->items[ix];
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	mov R30,R12
	clr R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R22,Z+
	elpm R23,Z
	.dbline 90
;          Param* param = getParamByOid(oid);
	movw R16,R22
	xcall _getParamByOid
	movw R10,R16
	.dbline 91
;          if (param != NULL)
	cpi R16,0
	cpc R16,R17
	breq L11
X1:
	.dbline 92
;          {
	.dbline 93
;             displayParam(param);
	xcall _displayParam
	.dbline 94
;          }
	xjmp L12
L11:
	.dbline 96
;          else
;          {
	.dbline 97
;             cprintf("%2d.%-2d is undefined\n", oid >> 8, oid & 0xff);
	movw R24,R22
	andi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R22
	mov R18,R19
	clr R19
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	.dbline 98
;          }
L12:
	.dbline 99
;       }
L8:
	.dbline 87
	inc R12
L10:
	.dbline 87
	cp R12,R14
	brlo L7
X2:
	.dbline 100
;    }
	xjmp L5
L4:
	.dbline 102
;    else
;    {
	.dbline 103
;       cprintf("invalid menu selection %d\n", menu);
	ldd R18,y+12
	clr R19
	ldi R16,<L14
	ldi R17,>L14
	xcall _cprintf
	.dbline 104
;    }
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r param 10 pkS[sParam]
	.dbsym r oid 22 i
	.dbsym r numItems 14 c
	.dbsym r pmenu 20 pkS[sParamMenu]
	.dbsym r ix 12 c
	.dbsym l menu 12 c
	.dbend
	.dbfunc e displayOsdMenus _displayOsdMenus fV
;             ix -> R10
	.even
_displayOsdMenus::
	st -y,R10
	.dbline -1
	.dbline 109
; }
; 
; /** display all menus to the debug port */
; void displayOsdMenus(void)
; {
	.dbline 112
;    uint8 ix;
;    
;    for (ix = 0; ix < numMenus; ix++)
	clr R10
	xjmp L19
L16:
	.dbline 113
;       displayOsdMenu(ix); 
	mov R16,R10
	xcall _displayOsdMenu
L17:
	.dbline 112
	inc R10
L19:
	.dbline 112
	lds R2,_numMenus
	cp R10,R2
	brlo L16
X4:
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r ix 10 c
	.dbend
	.area lit(rom, con, rel)
L14:
	.byte 'i,'n,'v,'a,'l,'i,'d,32,'m,'e,'n,'u,32,'s,'e,'l
	.byte 'e,'c,'t,'i,'o,'n,32,37,'d,10,0
L13:
	.byte 37,50,'d,46,37,45,50,'d,32,'i,'s,32,'u,'n,'d,'e
	.byte 'f,'i,'n,'e,'d,10,0
L6:
	.byte 'O,'S,'D,32,'m,'e,'n,'u,32,37,'d,58,32,32,37,'S
	.byte 10,0
; }
; 
; 
