	.module helptext.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
_helpAudioGroups::
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.dbsym e helpAudioGroups _helpAudioGroups A[4:2]pkc
_helpAudioSave::
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.blkw 1
	.area idata
	.word L4
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.blkw 1
	.area idata
	.word L5
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.dbsym e helpAudioSave _helpAudioSave A[6:3]pkc
_helpDashDisabled::
	.blkw 1
	.area idata
	.word L6
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.blkw 1
	.area idata
	.word L7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.dbsym e helpDashDisabled _helpDashDisabled A[4:2]pkc
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\helptext.c
	.dbfunc e getHelpAudioGroups _getHelpAudioGroups fpc
;              i -> R20
;         buffer -> R10,R11
	.even
_getHelpAudioGroups::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 323
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "helptext.h"
; #include "boardtype.h" 
; 
; typedef const char* HelpText;
; 
; #ifdef DTS_UPMIX
; /***** Help Texts for Upmix Menu */
; /***** Start	  	  			 */
; 
; /** Help Text for DtsSelector Parameter */
; HelpText helpDtsSelector[] = 
; {
;    "<p><b>Upmix Input Selector</b></p>",
;    "<p>Selects the embedded audio pair to be upmixed</p>",
; };
; #define HELP_DTS_SELECTOR_ENTRIES    (sizeof(helpDtsSelector) / sizeof(HelpText))
; 
; /** Help Text for Output Mode Parameter - Part I */
; HelpText helpOutputMode[] = 
; {
;    "<b>Output Mode:</b><br>",  //23
;    "Selects the output mode:", //23
; };   
; #define HELP_OUTPUT_MODE_ENTRIES    (sizeof(helpOutputMode) / sizeof(HelpText))
; 
; /** Help Text for Output Mode Parameter - Part II */
; HelpText helpOutputMode2[] =
; {
;    "<li>BYPASS : No processing", //26
;    "<li>STEREO : Copy selected input", //32
;    "<li>2.1 : (L/R)(-/LFE)", //22
;    "<li>3.1 : (L/R)(C/LFE)", //22
;    "<li>4.1 : (L/R)(-/LFE)(LS/RS)", //29
;    "<li>5.1 : (L/R)(C/LFE)(LS/RS)", //29
;    "<li>6.1 : (L/R)(C/LFE)(LS/RS)(-/RC)", //35
;    "<li>7.1 : (L/R)(C/LFE)(LS/RS)(LR/RR)",//36
; };
; #define HELP_OUTPUT_MODE_ENTRIES_2    (sizeof(helpOutputMode2) / sizeof(HelpText))
; 
; /* Help Text for LFE Parameter */
; HelpText helpLfeMode[] = 
; {
;    "<p><b>LFE Mode:</b></p>",
;    "<p>Selects the low frequency channel mode:",
;    "<ul><li>Normal : LFE is Present</li>",
;    "<li>Mute : LFE is Mute</li></ul></p>",
; };
; #define HELP_LFE_MODE_ENTRIES    (sizeof(helpLfeMode) / sizeof(HelpText))
; 
; /** Help Text for Upmix Save Button */
; HelpText helpDtsSave[] = 
; {
;    "<p><b>Save Upmix Settings:</b></p>",
;    "<p>Saves the Following Parameters:",
;    "<ul><li>Upmix Input Selector</li>",
;    "<li>Output Mode</li>",
;    "<li>LFE Mode</li></ul></p>",
; };
; #define HELP_DTS_SAVE_ENTRIES    (sizeof(helpDtsSave) / sizeof(HelpText))
; 
; /***** Help Texts for Upmix Menu */
; /***** End	  	  			     */
; #endif
; 
; 
; /***** Help Texts for Audio Routing Menu */
; /***** Start  	  			 	   		 */
; 
; /** Help Text for Audio Groups Enabled Parameter */
; HelpText helpAudioGroups[] = 
; {
;    "<p><b>Audio Groups Enabled</b></p>",
;    "<p>Determines the number of audio groups embedded in the output stream</p>",
; };
; #define HELP_AUDIO_GROUPS_ENTRIES    (sizeof(helpAudioGroups) / sizeof(HelpText))
; 
; /** Help Text for Save Button */
; HelpText helpAudioSave[] = 
; {
;    "<p><b>Save Audio Routing Settings:</b></p>",
;    "<p>Saves the Following Parameters:",
;    "<ul><li>Audio Groups Enabled</li></ul><p>",
; };
; #define HELP_AUDIO_SAVE_ENTRIES    (sizeof(helpAudioSave) / sizeof(HelpText))
; 
; /***** Help Texts for Audio Routing Menu */
; /***** End  	  			 	   		 */
; 
; /** Help Text for Dashboard Disabled Mode */
; HelpText helpDashDisabled[] = 
; {
;    "<p>Dashboard is DISABLED!</p>",
;    "<p>to enable the dashboard set dip-switch 8 to OFF and reboot the card</p>",
; };
; #define HELP_DASH_DESABLED_ENTRIES     (sizeof(helpDashDisabled) / sizeof(HelpText))
; 
; #ifdef DTS_MULTIMERGE
; /***** Help Texts for Multimerge Menu */
; /***** Start	  	  			      */
; 
; /* HElp Text for Input Source Parameter*/
; HelpText helpMmInSource[] =
; {
;    "<p><b>Input Source (Mode):</b></p>", //34
;    "<p>Selects Which AES Pair is Fed into the Card:", //47
;    "<ul><li>AES1~AES3 (Auto) : Source is AES1(Upmix) or AES1,AES2,AES3(Downmix)</li>", //80
;    "<li>AES4 (Upmix) : Source is AES4(Upmix)</li></ul></p>", //54
; };
; #define HELP_MM_IN_SOURCE_ENTRIES   (sizeof(helpMmInSource) / sizeof(HelpText))
; 
; /* Help Text for Output Mode Parameter */
; HelpText helpMmOutputMode[] = 
; {
;    "<p><b>Output Mode:</b></p>",
;    "<p>Selects If Multi-Merge Card Is Active or Not:",
;    "<ul><li>In-Line : Multi-Merge Is Active</li>",
;    "<li>Bypass : Multi-Merge Is Not Active</li></ul></p>",
; };
; #define HELP_MM_OUT_MODE_ENTRIES    (sizeof(helpMmOutputMode) / sizeof(HelpText))
; 
; /** Help Text for Upmix LFE Cutoff */
; HelpText helpMmUmLfeCut[] = 
; {
;    "<p><b>Upmix LFE Cutoff (Hz):</b></p>",
;    "<p>Controls the Cutoff Frequency of the Lowpass Filter for LFE Channel in Upmix</p>",
; };
; #define HELP_MM_UM_LFE_CUT 			 (sizeof(helpMmUmLfeCut) / sizeof(HelpText))
; 
; /** Help Text for Downmix LFE Cutoff */
; HelpText helpMmDmLfeCut[] = 
; {
;    "<p><b>Downmix LFE Cutoff (Hz):</b></p>",
;    "<p>Controls the Cutoff Frequency of the Lowpass Filter for LFE Channel in Downmix</p>",
; };
; #define HELP_MM_DM_LFE_CUT 			 (sizeof(helpMmDmLfeCut) / sizeof(HelpText))
; 
; /** Help Text for Multimerge Save Button */
; HelpText helpDtsMmSave[] = 
; {
;    "<p><b>Save Multi-Merge Settings:</b></p>",
;    "<p>Saves the Following Parameters:",
;    "<ul><li>Input Source</li>",
;    "<li>Output Mode</li>",
;    "<li>Upmix LFE Cutoff</li>",
;    "<li>Downmix LFE Cutoff</li></ul></p>",
; };
; #define HELP_DTS_MM_SAVE_ENTRIES    (sizeof(helpDtsMmSave) / sizeof(HelpText))
; /***** Help Texts for Multimerge Menu */
; /***** End	  	  			     	  */
; #endif
; 
; /** returns the string for multimerge input source help */
; #ifdef DTS_MULTIMERGE
; char* getHelpMmInSource(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_MM_IN_SOURCE_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpMmInSource[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for multimerge output mode help */
; #ifdef DTS_MULTIMERGE
; char* getHelpMmOutputMode(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_MM_OUT_MODE_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpMmOutputMode[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for multimerge upmix lfe cutoff help */
; #ifdef DTS_MULTIMERGE
; char* getHelpMmUmLfeCut(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_MM_UM_LFE_CUT; i++)
;    {
;       cstrcat(buffer, helpMmUmLfeCut[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for multimerge downmix lfe cutoff help */
; #ifdef DTS_MULTIMERGE
; char* getHelpMmDmLfeCut(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_MM_DM_LFE_CUT; i++)
;    {
;       cstrcat(buffer, helpMmDmLfeCut[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for multimerge save button help */
; #ifdef DTS_MULTIMERGE
; char* getHelpDtsMmSave(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_DTS_MM_SAVE_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpDtsMmSave[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for dts selector help */
; #ifdef DTS_UPMIX
; char* getHelpDtsSelector(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_DTS_SELECTOR_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpDtsSelector[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; 
; /** returns the string for dts output mode help - part I */
; #ifdef DTS_UPMIX
; char* getHelpOutputMode(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_OUTPUT_MODE_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpOutputMode[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for dts output mode help - part II */
; #ifdef DTS_UPMIX
; char* getHelpOutputMode2(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_OUTPUT_MODE_ENTRIES_2; i++)
;    {
;       cstrcat(buffer, helpOutputMode2[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for dts lfe mode help */
; #ifdef DTS_UPMIX
; char* getHelpLfeMode(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_LFE_MODE_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpLfeMode[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for dts save button help */
; #ifdef DTS_UPMIX
; char* getHelpDtsSave(char* buffer)
; {
;    unsigned char i;
;    cstrcpy(buffer, "");
;    
;    for (i = 0; i < HELP_DTS_SAVE_ENTRIES; i++)
;    {
;       cstrcat(buffer, helpDtsSave[i]);
;    }
;    
;    return buffer;
; }
; #endif
; 
; /** returns the string for audio groups enabled help */
; char* getHelpAudioGroups(char* buffer)
; {
	.dbline 325
;    unsigned char i;
;    cstrcpy(buffer, "");
	ldi R18,<L9
	ldi R19,>L9
	movw R16,R10
	xcall _cstrcpy
	.dbline 327
;    
;    for (i = 0; i < HELP_AUDIO_GROUPS_ENTRIES; i++)
	clr R20
	xjmp L13
L10:
	.dbline 328
;    {
	.dbline 329
;       cstrcat(buffer, helpAudioGroups[i]);
	ldi R24,<_helpAudioGroups
	ldi R25,>_helpAudioGroups
	mov R30,R20
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldd R19,z+1
	movw R16,R10
	xcall _cstrcat
	.dbline 330
;    }
L11:
	.dbline 327
	inc R20
L13:
	.dbline 327
	cpi R20,2
	brlo L10
X0:
	.dbline 332
;    
;    return buffer;
	movw R16,R10
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r i 20 c
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getHelpAudioSave _getHelpAudioSave fpc
;              i -> R20
;         buffer -> R10,R11
	.even
_getHelpAudioSave::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 337
; }
; 
; /** returns the string for audio routing save button */
; char* getHelpAudioSave(char* buffer)
; {
	.dbline 339
;    unsigned char i;
;    cstrcpy(buffer, "");
	ldi R18,<L9
	ldi R19,>L9
	movw R16,R10
	xcall _cstrcpy
	.dbline 341
;    
;    for (i = 0; i < HELP_AUDIO_SAVE_ENTRIES; i++)
	clr R20
	xjmp L18
L15:
	.dbline 342
;    {
	.dbline 343
;       cstrcat(buffer, helpAudioSave[i]);
	ldi R24,<_helpAudioSave
	ldi R25,>_helpAudioSave
	mov R30,R20
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldd R19,z+1
	movw R16,R10
	xcall _cstrcat
	.dbline 344
;    }
L16:
	.dbline 341
	inc R20
L18:
	.dbline 341
	cpi R20,3
	brlo L15
X1:
	.dbline 346
;    
;    return buffer;
	movw R16,R10
	.dbline -2
L14:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r i 20 c
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getHelpDashDisabled _getHelpDashDisabled fpc
;              i -> R20
;         buffer -> R10,R11
	.even
_getHelpDashDisabled::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 351
; }
; 
; /** returns the string for dasboard disabled mode */
; char* getHelpDashDisabled(char* buffer)
; {
	.dbline 353
;    unsigned char i;
;    cstrcpy(buffer, "");
	ldi R18,<L9
	ldi R19,>L9
	movw R16,R10
	xcall _cstrcpy
	.dbline 355
;    
;    for (i = 0; i < HELP_DASH_DESABLED_ENTRIES; i++)
	clr R20
	xjmp L23
L20:
	.dbline 356
;    {
	.dbline 357
;       cstrcat(buffer, helpDashDisabled[i]);
	ldi R24,<_helpDashDisabled
	ldi R25,>_helpDashDisabled
	mov R30,R20
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldd R19,z+1
	movw R16,R10
	xcall _cstrcat
	.dbline 358
;    }
L21:
	.dbline 355
	inc R20
L23:
	.dbline 355
	cpi R20,2
	brlo L20
X2:
	.dbline 360
;    
;    return buffer;
	movw R16,R10
	.dbline -2
L19:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r i 20 c
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
L9:
	.byte 0
L7:
	.byte 60,'p,62,'t,'o,32,'e,'n,'a,'b,'l,'e,32,'t,'h,'e
	.byte 32,'d,'a,'s,'h,'b,'o,'a,'r,'d,32,'s,'e,'t,32,'d
	.byte 'i,'p,45,'s,'w,'i,'t,'c,'h,32,56,32,'t,'o,32,'O
	.byte 'F,'F,32,'a,'n,'d,32,'r,'e,'b,'o,'o,'t,32,'t,'h
	.byte 'e,32,'c,'a,'r,'d,60,47,'p,62,0
L6:
	.byte 60,'p,62,'D,'a,'s,'h,'b,'o,'a,'r,'d,32,'i,'s,32
	.byte 'D,'I,'S,'A,'B,'L,'E,'D,33,60,47,'p,62,0
L5:
	.byte 60,'u,'l,62,60,'l,'i,62,'A,'u,'d,'i,'o,32,'G,'r
	.byte 'o,'u,'p,'s,32,'E,'n,'a,'b,'l,'e,'d,60,47,'l,'i
	.byte 62,60,47,'u,'l,62,60,'p,62,0
L4:
	.byte 60,'p,62,'S,'a,'v,'e,'s,32,'t,'h,'e,32,'F,'o,'l
	.byte 'l,'o,'w,'i,'n,'g,32,'P,'a,'r,'a,'m,'e,'t,'e,'r
	.byte 's,58,0
L3:
	.byte 60,'p,62,60,'b,62,'S,'a,'v,'e,32,'A,'u,'d,'i,'o
	.byte 32,'R,'o,'u,'t,'i,'n,'g,32,'S,'e,'t,'t,'i,'n,'g
	.byte 's,58,60,47,'b,62,60,47,'p,62,0
L2:
	.byte 60,'p,62,'D,'e,'t,'e,'r,'m,'i,'n,'e,'s,32,'t,'h
	.byte 'e,32,'n,'u,'m,'b,'e,'r,32,'o,'f,32,'a,'u,'d,'i
	.byte 'o,32,'g,'r,'o,'u,'p,'s,32,'e,'m,'b,'e,'d,'d,'e
	.byte 'd,32,'i,'n,32,'t,'h,'e,32,'o,'u,'t,'p,'u,'t,32
	.byte 's,'t,'r,'e,'a,'m,60,47,'p,62,0
L1:
	.byte 60,'p,62,60,'b,62,'A,'u,'d,'i,'o,32,'G,'r,'o,'u
	.byte 'p,'s,32,'E,'n,'a,'b,'l,'e,'d,60,47,'b,62,60,47
	.byte 'p,62,0
; }
; 
