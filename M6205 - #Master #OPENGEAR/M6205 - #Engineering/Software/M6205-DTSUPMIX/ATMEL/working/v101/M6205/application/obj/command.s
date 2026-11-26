	.module command.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\command.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\command.c
_menu:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\command.c
	.dbstruct 0 6 sMenuItem
	.dbfield 0 handler pfV
	.dbfield 2 name pkc
	.dbfield 4 description pkc
	.dbend
	.dbsym s menu _menu pkS[sMenuItem]
_menuSize:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\command.c
	.dbsym s menuSize _menuSize c
_uploadHandler:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\command.c
	.dbsym s uploadHandler _uploadHandler pfV
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\command.c
	.dbfunc e initCliMenu _initCliMenu fV
;       numItems -> R18
;      menuItems -> R16,R17
	.even
_initCliMenu::
	.dbline -1
	.dbline 68
; // Filename: command.c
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
; //      Implements command interface menu.
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/types.h"
; #include "common/command.h"
; #include "common/strutil.h"
; 
; // maximum number of command-line tokens
; #define MAXTOK 16
; 
; // structure for holding menu info
; static const MenuItem *menu = NULL;
; 
; // number of items in the menu
; static char menuSize = 0;
; 
; // function to process code upload (hex files)
; static UploadHandler uploadHandler = NULL;
; 
; /**
;  * initialize the command line menu
;  */
; void initCliMenu(const MenuItem *menuItems, char numItems)
; {
	.dbline 69
;    if (menuItems != NULL)
	cpi R16,0
	cpc R16,R17
	breq L2
X0:
	.dbline 70
;    {
	.dbline 71
;       menu = menuItems;
	sts _menu+1,R17
	sts _menu,R16
	.dbline 72
;       menuSize = numItems;
	sts _menuSize,R18
	.dbline 73
;    }
	xjmp L3
L2:
	.dbline 75
;    else
;    {
	.dbline 76
;       menuSize = 0;
	clr R2
	sts _menuSize,R2
	.dbline 77
;    }
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r numItems 18 c
	.dbsym r menuItems 16 pkS[sMenuItem]
	.dbend
	.dbfunc e setUploadHandler _setUploadHandler fV
;        handler -> R16,R17
	.even
_setUploadHandler::
	.dbline -1
	.dbline 84
; }
; 
; /**
;  * set the function to handle hex upload
;  */
; void setUploadHandler(UploadHandler handler)
; {
	.dbline 85
;    uploadHandler = handler;
	sts _uploadHandler+1,R17
	sts _uploadHandler,R16
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbfunc e showCliMenu _showCliMenu fV
;       menuName -> y+0
;             ix -> R10
	.even
_showCliMenu::
	st -y,R10
	sbiw R28,16
	.dbline -1
	.dbline 92
; }
; 
; /**
;  *  display the menu
;  */
; void showCliMenu(void)
; {
	.dbline 96
;    char menuName[16];  // data space copy of menu name
;    char ix;            // loop counter
; 
;    cprintf("Options:\n");
	ldi R16,<L6
	ldi R17,>L6
	xcall _cprintf
	.dbline 98
; 
;    for (ix = 0; ix < menuSize; ix++)
	clr R10
	xjmp L10
L7:
	.dbline 99
;    {
	.dbline 100
;       cstrcpy(menuName, menu[ix].name);
	ldi R24,6
	mul R24,R10
	movw R30,R0
	lds R2,_menu
	lds R3,_menu+1
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R18,Z+
	elpm R19,Z
	movw R16,R28
	xcall _cstrcpy
	.dbline 101
;       cprintf("  %6s - ", menuName);
	movw R18,R28
	ldi R16,<L11
	ldi R17,>L11
	xcall _cprintf
	.dbline 102
;       cprintf(menu[ix].description);
	ldi R24,6
	mul R24,R10
	movw R30,R0
	lds R2,_menu
	lds R3,_menu+1
	add R30,R2
	adc R31,R3
	adiw R30,4
	elpm R16,Z+
	elpm R17,Z
	xcall _cprintf
	.dbline 103
;       cprintf("\n");
	ldi R16,<L12
	ldi R17,>L12
	xcall _cprintf
	.dbline 104
;    }
L8:
	.dbline 98
	inc R10
L10:
	.dbline 98
	lds R2,_menuSize
	cp R10,R2
	brsh X2
	xjmp L7
X2:
X1:
	.dbline -2
L5:
	.dbline 0 ; func end
	adiw R28,16
	ld R10,y+
	ret
	.dbsym l menuName 0 A[16:16]c
	.dbsym r ix 10 c
	.dbend
	.dbfunc s showError _showError fV
;           line -> R10,R11
	.even
_showError:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 111
; }
; 
; /**
;  *  display an error message
;  */
; static void showError(char* line)
; {
	.dbline 112
;    cprintf("Unrecognized input: %s\n", line);
	movw R18,R10
	ldi R16,<L14
	ldi R17,>L14
	xcall _cprintf
	.dbline 113
;    cprintf("type <help> for help\n");
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r line 10 pc
	.dbend
	.dbfunc e showPrompt _showPrompt fV
	.even
_showPrompt::
	.dbline -1
	.dbline 120
; }
; 
; /**
;  *  display a prompt symbol to show we are ready for input
;  */
; void showPrompt(void)
; {
	.dbline 121
;   putchar('>');
	ldi R16,62
	xcall _putchar$device_specific$
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e processLine _processLine fV
;            cmd -> R10,R11
;             ix -> R12
;           argv -> y+2
;           argc -> R14,R15
;           line -> R10,R11
	.even
_processLine::
	xcall push_xgset00FC
	movw R10,R16
	sbiw R28,34
	.dbline -1
	.dbline 128
; }
; 
; /**
;  *  process a line of input
;  */
; void processLine(char* line)
; {
	.dbline 132
;    int argc;
;    char* argv[MAXTOK];
; 
;    argc = strparse(line, argv, MAXTOK);
	ldi R24,16
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R10
	xcall _strparse
	movw R14,R16
	.dbline 135
;    
;    // process line if it is not blank
;    if (argc > 0)
	clr R2
	clr R3
	cp R2,R16
	cpc R3,R17
	brlt X11
	xjmp L18
X11:
X3:
	.dbline 136
;    {
	.dbline 138
;       char ix;
;       char* cmd = argv[0];
	ldd R10,y+2
	ldd R11,y+3
	.dbline 141
;    
;       // pass hex file on to upload handler
;       if (*cmd == ':' && uploadHandler != NULL)
	movw R30,R10
	ldd R24,z+0
	cpi R24,58
	brne L20
X4:
	lds R2,_uploadHandler
	lds R3,_uploadHandler+1
	tst R2
	brne X5
	tst R3
	breq L20
X5:
	.dbline 142
;       {
	.dbline 143
;          uploadHandler(cmd);
	movw R16,R30
	movw R30,R2
	xcall xicallx
	.dbline 144
;          return;
	xjmp L17
L20:
	.dbline 147
;       }
; 
;       for (ix = 0; ix < menuSize; ix++)
	clr R12
	xjmp L25
L22:
	.dbline 148
;       {
	.dbline 149
;          if (cstrcmp(menu[ix].name, cmd) == 0)
	movw R18,R10
	ldi R24,6
	mul R24,R12
	movw R30,R0
	lds R2,_menu
	lds R3,_menu+1
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L26
X6:
	.dbline 150
;          break;
	xjmp L24
L26:
	.dbline 151
;       }
L23:
	.dbline 147
	inc R12
L25:
	.dbline 147
	lds R2,_menuSize
	cp R12,R2
	brlo L22
X7:
L24:
	.dbline 152
;       if (ix < menuSize)
	lds R2,_menuSize
	cp R12,R2
	brsh L28
X8:
	.dbline 153
;          menu[ix].handler(argc, argv);
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R14
	ldi R24,6
	mul R24,R12
	movw R30,R0
	lds R2,_menu
	lds R3,_menu+1
	add R30,R2
	adc R31,R3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L29
L28:
	.dbline 154
;       else if (cstrcmp("help", cmd) == 0)
	movw R18,R10
	ldi R16,<L32
	ldi R17,>L32
	xcall _cstrcmp
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L30
X9:
	.dbline 155
;          showCliMenu();
	xcall _showCliMenu
	xjmp L31
L30:
	.dbline 156
;       else if (*cmd != ':')
	movw R30,R10
	ldd R24,z+0
	cpi R24,58
	breq L33
X10:
	.dbline 157
;          showError(cmd);
	movw R16,R30
	xcall _showError
L33:
L31:
L29:
	.dbline 158
;    }
L18:
	.dbline 160
; 
;    showPrompt();
	xcall _showPrompt
	.dbline -2
L17:
	.dbline 0 ; func end
	adiw R28,34
	xjmp pop_xgset00FC
	.dbsym r cmd 10 pc
	.dbsym r ix 12 c
	.dbsym l argv 2 A[32:16]pc
	.dbsym r argc 14 I
	.dbsym r line 10 pc
	.dbend
	.area lit(rom, con, rel)
L32:
	.byte 'h,'e,'l,'p,0
L15:
	.byte 't,'y,'p,'e,32,60,'h,'e,'l,'p,62,32,'f,'o,'r,32
	.byte 'h,'e,'l,'p,10,0
L14:
	.byte 'U,'n,'r,'e,'c,'o,'g,'n,'i,'z,'e,'d,32,'i,'n,'p
	.byte 'u,'t,58,32,37,'s,10,0
L12:
	.byte 10,0
L11:
	.byte 32,32,37,54,'s,32,45,32,0
L6:
	.byte 'O,'p,'t,'i,'o,'n,'s,58,10,0
; }
