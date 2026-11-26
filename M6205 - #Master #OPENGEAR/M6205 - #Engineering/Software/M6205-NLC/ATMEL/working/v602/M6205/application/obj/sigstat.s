	.module sigstat.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.area lit(rom, con, rel)
_formatTable::
	.byte 0
	.word L1
	.byte 1
	.word L2
	.byte 2
	.word L3
	.byte 3
	.word L4
	.byte 4
	.word L5
	.byte 5
	.word L6
	.byte 6
	.word L7
	.byte 7
	.word L8
	.byte 8
	.word L9
	.byte 9
	.word L10
	.byte 10
	.word L11
	.byte 11
	.word L12
	.byte 12
	.word L13
	.byte 13
	.word L14
	.byte 14
	.word L15
	.byte 15
	.word L16
	.byte 16
	.word L17
	.byte 17
	.word L18
	.byte 18
	.word L19
	.byte 19
	.word L20
	.byte 20
	.word L21
	.byte 22
	.word L22
	.byte 21
	.word L23
	.byte 23
	.word L24
	.byte 24
	.word L25
	.dbstruct 0 3 _NamedVal
	.dbfield 0 value c
	.dbfield 1 name pkc
	.dbend
	.dbsym e formatTable _formatTable A[75:25]kS[_NamedVal]
_audioTable::
	.byte 0
	.word L26
	.byte 128
	.word L27
	.byte 136
	.word L28
	.byte 138
	.word L29
	.byte 137
	.word L30
	.dbsym e audioTable _audioTable A[15:5]kS[_NamedVal]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
_sdiFormat:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s sdiFormat _sdiFormat I
_sdiStandard:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s sdiStandard _sdiStandard I
_embAudioFormat:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s embAudioFormat _embAudioFormat l
_embAudioGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s embAudioGroups _embAudioGroups c
_extAudioFormat:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s extAudioFormat _extAudioFormat c
_extAudioPairs:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s extAudioPairs _extAudioPairs c
_dtsStatus:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbsym s dtsStatus _dtsStatus I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
	.dbfunc e getSdiStandard _getSdiStandard fI
	.even
_getSdiStandard::
	.dbline -1
	.dbline 158
; /*******************************************************************************
;  * FILENAME:
;  *    sigstat.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Signal status processing for the M6205.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "sigstat.h"
; #include "dboids.h"
; #include "bits.h"
; #include "vidinfo.h"
; #include "dtsserial.h"
; #include "boardtype.h"
; 
; #include "framework/parman.h"
; #include "framework/logman.h"
; #include "common/types.h"
; #include "common/candrv.h"
; 
; #define UNLOCKED      0
; 
; #define SD_525        1
; #define SD_625        2
; #define SD_UNKNOWN    3
; 
; #define HD_720P_60    4
; #define HD_720P_59    5
; #define HD_720P_50    6
; #define HD_720P_30    7
; #define HD_720P_29    8
; #define HD_720P_25    9
; #define HD_720P_24   10
; #define HD_720P_23   11
; 
; #define HD_1080I_60  12
; #define HD_1080I_59  13
; #define HD_1080I_50  14
; #define HD_1080P_30  15
; #define HD_1080P_29  16
; #define HD_1080P_25  17
; #define HD_1080P_24  18
; #define HD_1080P_23  19
; #define HD_UNKNOWN   20
; 
; #define G3_1080P_59  21
; #define G3_1080P_60  22
; #define G3_1080P_50  23
; #define G3_UNKNOWN   24
; 
; #define AUDIO_FORMAT_NONE     0x00
; #define AUDIO_FORMAT_PCM      0x80
; #define AUDIO_FORMAT_COMP     0x88
; #define AUDIO_FORMAT_DOLBY_E  0x8A
; #define AUDIO_FORMAT_DOLBY_D  0x89
; 
; // structure for indexing format names 
; typedef struct _NamedVal
; {
;    uint8 value;
;    const char* name;
; } NamedVal;
; 
; // the list of format names 
; const NamedVal formatTable[] =
; {
;    { UNLOCKED,    "Unlocked" },
;    { SD_525,      "SD 525" },
;    { SD_625,      "SD 625" },
;    { SD_UNKNOWN,  "Unknown SD" },
; 
;    { HD_720P_60,  "HD 720p/60" },
;    { HD_720P_59,  "HD 720p/59.94" },
;    { HD_720P_50,  "HD 720p/50" },
;    { HD_720P_30,  "HD 720p/30" },
;    { HD_720P_29,  "HD 720p/29.97" },
;    { HD_720P_25,  "HD 720p/25" },
;    { HD_720P_24,  "HD 720p/24" },
;    { HD_720P_23,  "HD 720p/23.98" },
; 
;    { HD_1080I_60, "HD 1080i/60" },
;    { HD_1080I_59, "HD 1080i/59.94" },
;    { HD_1080I_50, "HD 1080i/50" },
; 
;    { HD_1080P_30, "HD 1080p/30" },
;    { HD_1080P_29, "HD 1080p/29.97" },
;    { HD_1080P_25, "HD 1080p/25" },
;    { HD_1080P_24, "HD 1080p/24" },
;    { HD_1080P_23, "HD 1080p/23.98" },
;    { HD_UNKNOWN, "Unknown HD" },
; 
;    { G3_1080P_60, "3G 1080p/60" },
;    { G3_1080P_59, "3G 1080p/59.94" },
;    { G3_1080P_50, "3G 1080p/50" },
;    { G3_UNKNOWN,  "Unknown 3G" },
; };
; #define NUM_FMT (sizeof(formatTable)/sizeof(NamedVal))
; 
; // the list of format names 
; const NamedVal audioTable[] =
; {
;    { AUDIO_FORMAT_NONE,     "--" },
;    { AUDIO_FORMAT_PCM,      "PP" },
;    { AUDIO_FORMAT_COMP,     "CC" },
;    { AUDIO_FORMAT_DOLBY_E,  "EE" },
;    { AUDIO_FORMAT_DOLBY_D,  "DD" },
; };
; #define NUM_AUDIO (sizeof(audioTable)/sizeof(NamedVal))
; 
; // local storage of most recent signal status
; static int sdiFormat = UNLOCKED;
; static int sdiStandard = LOCK_NONE;
; 
; static uint32 embAudioFormat = 0;
; static uint8  embAudioGroups = 0;
; static uint8  extAudioFormat = 0;
; static uint8  extAudioPairs = 0;
; 
; #ifdef DOLBY_DECODER
; static int dolbyStatus = 1;
; #else
; static int dtsStatus = 1;
; static int dtsModelNo;
; static int32 dtsSerialNo;
; static uint8 dtsHardRevMaj;
; static uint8 dtsHardRevMin;
; static uint8 dtsFirmRevMaj;
; static uint8 dtsFirmRevMin;
; static uint8 dtsFirmRevRel;
; static uint8 dtsAlgRevMaj;
; static uint8 dtsAlgRevMin;
; static uint8 dtsAlgRevRel;
; #endif
; 
; /*******************************************************************************
;  * External get functions (used by Dashboard params)
;  ******************************************************************************/
; 
; /**
;  * return the SDI input standard
;  */
; int getSdiStandard(void)
; {
	.dbline 159
;    return sdiStandard;
	lds R16,_sdiStandard
	lds R17,_sdiStandard+1
	.dbline -2
L31:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSdiStandard _setSdiStandard fV
;    newStandard -> R10,R11
	.even
_setSdiStandard::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 166
; }
; 
; /**
;  * set the SDI input standard
;  */
; void setSdiStandard(int newStandard)
; {
	.dbline 167
;    if (newStandard != sdiStandard)
	lds R2,_sdiStandard
	lds R3,_sdiStandard+1
	cp R10,R2
	cpc R11,R3
	breq L33
X0:
	.dbline 168
;    {
	.dbline 169
;       sdiStandard = newStandard;
	sts _sdiStandard+1,R11
	sts _sdiStandard,R10
	.dbline 170
;       reportParamValue(OID_SDI_STANDARD);
	ldi R16,3073
	ldi R17,12
	xcall _reportParamValue
	.dbline 171
;    }
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r newStandard 10 I
	.dbend
	.dbfunc e getSdiFormat _getSdiFormat fI
	.even
_getSdiFormat::
	.dbline -1
	.dbline 178
; }
; 
; /**
;  * return the SDI input format
;  */
; int getSdiFormat(void)
; {
	.dbline 179
;    return sdiFormat;
	lds R16,_sdiFormat
	lds R17,_sdiFormat+1
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e parseSdiFormat _parseSdiFormat fc
	.dbstruct 0 12 _VidInfo
	.dbfield 0 standard c
	.dbfield 1 format c
	.dbfield 2 mValue c
	.dbfield 3 interlaced c
	.dbfield 4 activeWords i
	.dbfield 6 totalWords i
	.dbfield 8 activeLines i
	.dbfield 10 totalLines i
	.dbend
;          m1001 -> R10
;           info -> R16,R17
	.even
_parseSdiFormat::
	xcall push_xgset300C
	.dbline -1
	.dbline 186
; }
; 
; /**
;  * return the SDI input format
;  */
; uint8 parseSdiFormat(VidInfo *info)
; {
	.dbline 187
;    uint8 m1001 = (info->mValue == M_1001);
	movw R30,R16
	ldd R24,z+2
	cpi R24,1
	brne L37
X1:
	ldi R20,1
	ldi R21,0
	xjmp L38
L37:
	clr R20
	clr R21
L38:
	mov R10,R20
	.dbline 190
; 
;    // SD cases
;    if (info->standard == LOCK_SD)
	movw R30,R16
	ldd R24,z+0
	cpi R24,1
	brne L39
X2:
	.dbline 191
;    {
	.dbline 192
;       if (info->totalLines == 525)
	ldd R24,z+10
	ldd R25,z+11
	cpi R24,13
	ldi R30,2
	cpc R25,R30
	brne L41
X3:
	.dbline 193
;          return SD_525;
	ldi R16,1
	xjmp L36
L41:
	.dbline 194
;       else if (info->totalLines == 625)
	movw R30,R16
	ldd R24,z+10
	ldd R25,z+11
	cpi R24,113
	ldi R30,2
	cpc R25,R30
	brne L43
X4:
	.dbline 195
;          return SD_625;
	ldi R16,2
	xjmp L36
L43:
	.dbline 197
;       else
;          return SD_UNKNOWN;
	ldi R16,3
	xjmp L36
L39:
	.dbline 200
;    }
;    // HD cases
;    else if (info->standard == LOCK_HD)
	movw R30,R16
	ldd R24,z+0
	cpi R24,2
	breq X27
	xjmp L45
X27:
X5:
	.dbline 201
;    {
	.dbline 202
;       switch (info->format)
	ldd R20,z+1
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X28
	xjmp L50
X28:
X6:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X29
	xjmp L53
X29:
X7:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X30
	xjmp L56
X30:
X8:
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brne X31
	xjmp L57
X31:
X9:
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brne X32
	xjmp L58
X32:
X10:
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brne X33
	xjmp L61
X33:
X11:
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X34
	xjmp L64
X34:
X12:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X35
	xjmp L67
X35:
X13:
	cpi R20,13
	ldi R30,0
	cpc R21,R30
	brne X36
	xjmp L68
X36:
X14:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brne X37
	xjmp L69
X37:
X15:
	xjmp L47
L50:
	.dbline 205
;       {
;          case 0x00:
;             return (m1001 ? HD_720P_59 : HD_720P_60);
	tst R10
	breq L51
X16:
	ldi R20,5
	ldi R21,0
	xjmp L52
L51:
	ldi R20,4
	ldi R21,0
L52:
	mov R16,R20
	xjmp L36
L53:
	.dbline 207
;          case 0x02:
;             return (m1001 ? HD_720P_29 : HD_720P_30);
	tst R10
	breq L54
X17:
	ldi R20,8
	ldi R21,0
	xjmp L55
L54:
	ldi R20,7
	ldi R21,0
L55:
	mov R16,R20
	xjmp L36
L56:
	.dbline 209
;          case 0x04:
;             return HD_720P_50;
	ldi R16,6
	xjmp L36
L57:
	.dbline 211
;          case 0x06:
;             return HD_720P_25;
	ldi R16,9
	xjmp L36
L58:
	.dbline 213
;          case 0x08:
;             return (m1001 ? HD_720P_23 : HD_720P_24);
	tst R10
	breq L59
X18:
	ldi R20,11
	ldi R21,0
	xjmp L60
L59:
	ldi R20,10
	ldi R21,0
L60:
	mov R16,R20
	xjmp L36
L61:
	.dbline 215
;          case 0x0A:
;             return (m1001 ? HD_1080I_59 : HD_1080I_60);
	tst R10
	breq L62
X19:
	ldi R20,13
	ldi R21,0
	xjmp L63
L62:
	ldi R20,12
	ldi R21,0
L63:
	mov R16,R20
	xjmp L36
L64:
	.dbline 217
;          case 0x0B:
;             return (m1001 ? HD_1080P_29 : HD_1080P_30);
	tst R10
	breq L65
X20:
	ldi R20,16
	ldi R21,0
	xjmp L66
L65:
	ldi R20,15
	ldi R21,0
L66:
	mov R16,R20
	xjmp L36
L67:
	.dbline 219
;          case 0x0C:
;             return HD_1080I_50;
	ldi R16,14
	xjmp L36
L68:
	.dbline 221
;          case 0x0D:
;             return HD_1080P_25;
	ldi R16,17
	xjmp L36
L69:
	.dbline 223
;          case 0x10:
;             return (m1001 ? HD_1080P_23 : HD_1080P_24);
	tst R10
	breq L70
X21:
	ldi R20,19
	ldi R21,0
	xjmp L71
L70:
	ldi R20,18
	ldi R21,0
L71:
	mov R16,R20
	xjmp L36
L47:
	.dbline 225
;       }
;       return HD_UNKNOWN;
	ldi R16,20
	xjmp L36
L45:
	.dbline 228
;    }
;    // 3G cases
;    else if (info->standard == LOCK_3GA ||
	movw R30,R16
	ldd R2,z+0
	clr R3
	mov R24,R2
	cpi R24,3
	breq L74
X22:
	cpi R24,4
	brne L72
X23:
L74:
	.dbline 230
;             info->standard == LOCK_3GB)
;    {
	.dbline 231
;       if (info->format == 0x2B)
	movw R30,R16
	ldd R24,z+1
	cpi R24,43
	brne L75
X24:
	.dbline 232
;          return (m1001 ? G3_1080P_59 : G3_1080P_60);
	tst R10
	breq L77
X25:
	ldi R20,21
	ldi R21,0
	xjmp L78
L77:
	ldi R20,22
	ldi R21,0
L78:
	mov R16,R20
	xjmp L36
L75:
	.dbline 233
;       else if (info->format == 0x2D)
	movw R30,R16
	ldd R24,z+1
	cpi R24,45
	brne L79
X26:
	.dbline 234
;          return G3_1080P_50;
	ldi R16,23
	xjmp L36
L79:
	.dbline 236
;       else
;          return G3_UNKNOWN;
	ldi R16,24
	xjmp L36
L72:
	.dbline 239
;    }
;    else
;       return UNLOCKED;
	clr R16
	.dbline -2
L36:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r m1001 10 c
	.dbsym r info 16 pS[_VidInfo]
	.dbend
	.dbfunc e setSdiFormat _setSdiFormat fV
;      newFormat -> R10
;           info -> R10,R11
	.even
_setSdiFormat::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 246
; }
; 
; /**
;  * return the SDI input format
;  */
; void setSdiFormat(VidInfo *info)
; {
	.dbline 247
;    uint8 newFormat = parseSdiFormat(info);
	movw R16,R10
	xcall _parseSdiFormat
	mov R10,R16
	.dbline 248
;    if (newFormat != sdiFormat)
	lds R2,_sdiFormat
	lds R3,_sdiFormat+1
	mov R4,R10
	clr R5
	cp R4,R2
	cpc R5,R3
	breq L82
X38:
	.dbline 249
;    {
	.dbline 250
;       sdiFormat = newFormat;
	mov R2,R4
	clr R3
	sts _sdiFormat+1,R3
	sts _sdiFormat,R2
	.dbline 251
;       reportParamValue(OID_SDI_FORMAT);
	ldi R16,3074
	ldi R17,12
	xcall _reportParamValue
	.dbline 252
;    }
L82:
	.dbline -2
L81:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r newFormat 10 c
	.dbsym r info 10 pS[_VidInfo]
	.dbend
	.dbfunc e getSdiFormatName _getSdiFormatName fpc
;             ix -> R20
;         buffer -> R10,R11
	.even
_getSdiFormatName::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 259
; }
; 
; /**
;  * return the SDI input format name
;  */
; char* getSdiFormatName(char* buffer)
; {
	.dbline 261
;    uint8 ix;
;    for (ix = 0; ix < NUM_FMT; ix++)
	clr R20
	xjmp L88
L85:
	.dbline 262
;    {
	.dbline 263
;       if (sdiFormat == formatTable[ix].value)
	ldi R24,3
	mul R24,R20
	movw R30,R0
	ldi R24,<_formatTable
	ldi R25,>_formatTable
	add R30,R24
	adc R31,R25
	elpm R2,Z
	clr R3
	lds R4,_sdiFormat
	lds R5,_sdiFormat+1
	cp R4,R2
	cpc R5,R3
	brne L89
X39:
	.dbline 264
;          break;
	xjmp L87
L89:
	.dbline 265
;    }
L86:
	.dbline 261
	inc R20
L88:
	.dbline 261
	cpi R20,25
	brlo L85
X40:
L87:
	.dbline 266
;    if (ix >= NUM_FMT)
	cpi R20,25
	brlo L91
X41:
	.dbline 267
;       ix = 0;
	clr R20
L91:
	.dbline 269
;    
;    cstrcpy(buffer, formatTable[ix].name);
	ldi R24,3
	mul R24,R20
	movw R30,R0
	ldi R24,<_formatTable+1
	ldi R25,>_formatTable+1
	add R30,R24
	adc R31,R25
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _cstrcpy
	.dbline 270
;    if (sdiStandard == LOCK_3GB)
	lds R24,_sdiStandard
	lds R25,_sdiStandard+1
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brne L94
X42:
	.dbline 271
;        cstrcpy(buffer, "3GB Not Supported");
	ldi R18,<L96
	ldi R19,>L96
	movw R16,R10
	xcall _cstrcpy
L94:
	.dbline 272
;    return buffer;
	movw R16,R10
	.dbline -2
L84:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r ix 20 c
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getAudioStatusString _getAudioStatusString fpc
;           temp -> y+0
;         dolbye -> y+12
;            cmp -> y+10
;         dolbyd -> y+8
;          space -> R10,R11
;            pcm -> y+6
;           none -> y+4
;          group -> R12
;           pair -> R14
;         buffer -> y+24
	.even
_getAudioStatusString::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,14
	.dbline -1
	.dbline 289
; }
; 
; /**
;  * return the status of the Dolby decoder
;  */
; #ifdef DOLBY_DECODER
; int getDolbyStatus(void)
; {
;    return dolbyStatus;
; }
; #endif
; 
; /**
;  * return the embedded audio status
;  */
; char* getAudioStatusString(char* buffer)
; {
	.dbline 290
;    const char* pcm = "PP";
	ldi R24,<L27
	ldi R25,>L27
	std y+7,R25
	std y+6,R24
	.dbline 291
;    const char* cmp = "CC";
	ldi R24,<L28
	ldi R25,>L28
	std y+11,R25
	std y+10,R24
	.dbline 292
;    const char* none = "--";
	ldi R24,<L26
	ldi R25,>L26
	std y+5,R25
	std y+4,R24
	.dbline 293
;    const char* dolbyd = "DD"; 
	ldi R24,<L30
	ldi R25,>L30
	std y+9,R25
	std y+8,R24
	.dbline 294
;    const char* dolbye = "EE"; 
	ldi R24,<L29
	ldi R25,>L29
	std y+13,R25
	std y+12,R24
	.dbline 295
;    const char* space = "  ";
	ldi R24,<L98
	ldi R25,>L98
	movw R10,R24
	.dbline 299
;    uint8 group;
;    uint8 pair;
; 
;    cstrcpy(buffer, "");
	ldi R18,<L99
	ldi R19,>L99
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcpy
	.dbline 301
;    
;    for (group = 0; group < 4; group++)
	clr R12
	xjmp L103
L100:
	.dbline 302
;    {
	.dbline 305
;       uint32 temp;
; 	  
; 	  pair = 2 * group;
	mov R14,R12
	lsl R14
	.dbline 306
; 	  temp = 0x0F;
	ldi R20,15
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 307
; 	  temp <<= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 308
; 	  temp &= embAudioFormat;
	lds R4,_embAudioFormat+2
	lds R5,_embAudioFormat+2+1
	lds R2,_embAudioFormat
	lds R3,_embAudioFormat+1
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	and R6,R2
	and R7,R3
	and R8,R4
	and R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 309
; 	  temp >>= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsr32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 312
; //	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
; 	       
;       if (pair > 0)
	ldi R24,0
	cp R24,R14
	brsh L104
X43:
	.dbline 313
;          cstrcat(buffer, space);
	movw R18,R10
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
L104:
	.dbline 315
; 
;       if (embAudioGroups & (1 << group))
	ldi R16,1
	mov R17,R12
	xcall lsl8
	lds R2,_embAudioGroups
	and R2,R16
	brne X53
	xjmp L106
X53:
X44:
	.dbline 316
; 	  {
	.dbline 317
; 	     if (temp & BIT3)
	ldi R20,8
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	breq L108
X45:
	.dbline 318
; 		 {
	.dbline 319
; 		    if (temp == 9)
	ldi R20,9
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L110
X46:
	.dbline 320
; 			   cstrcat(buffer, dolbyd);
	ldd R18,y+8
	ldd R19,y+9
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L107
L110:
	.dbline 321
; 			else if (temp == 10)
	ldi R20,10
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L112
X47:
	.dbline 322
; 			   cstrcat(buffer, dolbye);
	ldd R18,y+12
	ldd R19,y+13
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L107
L112:
	.dbline 324
; 			else
; 			   cstrcat(buffer, cmp);
	ldd R18,y+10
	ldd R19,y+11
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 325
; 		 }	               
	xjmp L107
L108:
	.dbline 327
;          else
; 		 {   
	.dbline 328
; 		    cstrcat(buffer, pcm);
	ldd R18,y+6
	ldd R19,y+7
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 329
; 		 }
	.dbline 330
; 	  }     
	xjmp L107
L106:
	.dbline 332
; 	  else
; 	  {
	.dbline 333
; 	     cstrcat(buffer, none);
	ldd R18,y+4
	ldd R19,y+5
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 334
; 	  }
L107:
	.dbline 335
; 	  pair++;
	inc R14
	.dbline 336
; 	  temp = 0x0F;
	ldi R20,15
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 337
; 	  temp <<= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 338
; 	  temp &= embAudioFormat;
	lds R4,_embAudioFormat+2
	lds R5,_embAudioFormat+2+1
	lds R2,_embAudioFormat
	lds R3,_embAudioFormat+1
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	and R6,R2
	and R7,R3
	and R8,R4
	and R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 339
; 	  temp >>= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsr32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 342
; //	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
; 	       
;       if (embAudioGroups & (1 << group))
	ldi R16,1
	mov R17,R12
	xcall lsl8
	lds R2,_embAudioGroups
	and R2,R16
	brne X54
	xjmp L114
X54:
X48:
	.dbline 343
; 	  {
	.dbline 344
; 	     if (temp & BIT3)
	ldi R20,8
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	breq L116
X49:
	.dbline 345
; 		 {
	.dbline 346
; 		    if (temp == 9)
	ldi R20,9
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L118
X50:
	.dbline 347
; 			   cstrcat(buffer, dolbyd);
	ldd R18,y+8
	ldd R19,y+9
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L115
L118:
	.dbline 348
; 			else if (temp == 10)
	ldi R20,10
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L120
X51:
	.dbline 349
; 			   cstrcat(buffer, dolbye);
	ldd R18,y+12
	ldd R19,y+13
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L115
L120:
	.dbline 351
; 			else
; 			   cstrcat(buffer, cmp);
	ldd R18,y+10
	ldd R19,y+11
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 352
; 		 }	               
	xjmp L115
L116:
	.dbline 354
;          else
; 		 {   
	.dbline 355
; 		    cstrcat(buffer, pcm);
	ldd R18,y+6
	ldd R19,y+7
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 356
; 		 }
	.dbline 357
; 	  }     
	xjmp L115
L114:
	.dbline 359
; 	  else
; 	  {
	.dbline 360
; 	     cstrcat(buffer, none);
	ldd R18,y+4
	ldd R19,y+5
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 361
; 	  }
L115:
	.dbline 362
;    }
L101:
	.dbline 301
	inc R12
L103:
	.dbline 301
	mov R24,R12
	cpi R24,4
	brsh X55
	xjmp L100
X55:
X52:
	.dbline 364
; 
;    return buffer;
	ldd R16,y+24
	ldd R17,y+25
	.dbline -2
L97:
	.dbline 0 ; func end
	adiw R28,14
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym l temp 0 l
	.dbsym l dolbye 12 pkc
	.dbsym l cmp 10 pkc
	.dbsym l dolbyd 8 pkc
	.dbsym r space 10 pkc
	.dbsym l pcm 6 pkc
	.dbsym l none 4 pkc
	.dbsym r group 12 c
	.dbsym r pair 14 c
	.dbsym l buffer 24 pc
	.dbend
	.dbfunc e getXAudioStatusString _getXAudioStatusString fpc
;           temp -> y+0
;         dolbye -> y+12
;            cmp -> y+10
;         dolbyd -> y+8
;          space -> R10,R11
;            pcm -> y+6
;           none -> y+4
;          group -> R12
;           pair -> R14
;         buffer -> y+24
	.even
_getXAudioStatusString::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,14
	.dbline -1
	.dbline 371
; }
; 
; /**
;  * return the external audio status
;  */
; char* getXAudioStatusString(char* buffer)
; {
	.dbline 372
;    const char* pcm = "PP";
	ldi R24,<L27
	ldi R25,>L27
	std y+7,R25
	std y+6,R24
	.dbline 373
;    const char* cmp = "CC";
	ldi R24,<L28
	ldi R25,>L28
	std y+11,R25
	std y+10,R24
	.dbline 374
;    const char* none = "--";
	ldi R24,<L26
	ldi R25,>L26
	std y+5,R25
	std y+4,R24
	.dbline 375
;    const char* dolbyd = "DD"; 
	ldi R24,<L30
	ldi R25,>L30
	std y+9,R25
	std y+8,R24
	.dbline 376
;    const char* dolbye = "EE"; 
	ldi R24,<L29
	ldi R25,>L29
	std y+13,R25
	std y+12,R24
	.dbline 377
;    const char* space = "  ";
	ldi R24,<L98
	ldi R25,>L98
	movw R10,R24
	.dbline 381
;    uint8 group;
;    uint8 pair;
; 
;    cstrcpy(buffer, "");
	ldi R18,<L99
	ldi R19,>L99
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcpy
	.dbline 383
;    
;    for (group = 0; group < 1; group++)
	clr R12
	xjmp L126
L123:
	.dbline 384
;    {
	.dbline 387
;       uint32 temp;
; 	  
; 	  pair = 2 * group;
	mov R14,R12
	lsl R14
	.dbline 388
; 	  temp = 0x0F;
	ldi R20,15
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 389
; 	  temp <<= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 390
; 	  temp &= extAudioFormat;
	lds R2,_extAudioFormat
	clr R3
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	and R6,R2
	and R7,R3
	and R8,R4
	and R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 391
; 	  temp >>= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsr32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 394
; //	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
; 	       
;       if (pair > 0)
	ldi R24,0
	cp R24,R14
	brsh L127
X56:
	.dbline 395
;          cstrcat(buffer, space);
	movw R18,R10
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
L127:
	.dbline 397
; 
;       if (extAudioPairs & (1 << pair))
	ldi R16,1
	mov R17,R14
	xcall lsl8
	lds R2,_extAudioPairs
	and R2,R16
	brne X66
	xjmp L129
X66:
X57:
	.dbline 398
; 	  {
	.dbline 399
; 	     if (temp & BIT3)
	ldi R20,8
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	breq L131
X58:
	.dbline 400
; 		 {
	.dbline 401
; 		    if (temp == 9)
	ldi R20,9
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L133
X59:
	.dbline 402
; 			   cstrcat(buffer, dolbyd);
	ldd R18,y+8
	ldd R19,y+9
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L130
L133:
	.dbline 403
; 			else if (temp == 10)
	ldi R20,10
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L135
X60:
	.dbline 404
; 			   cstrcat(buffer, dolbye);
	ldd R18,y+12
	ldd R19,y+13
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L130
L135:
	.dbline 406
; 			else
; 			   cstrcat(buffer, cmp);
	ldd R18,y+10
	ldd R19,y+11
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 407
; 		 }	               
	xjmp L130
L131:
	.dbline 409
;          else
; 		 {   
	.dbline 410
; 		    cstrcat(buffer, pcm);
	ldd R18,y+6
	ldd R19,y+7
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 411
; 		 }
	.dbline 412
; 	  }     
	xjmp L130
L129:
	.dbline 414
; 	  else
; 	  {
	.dbline 415
; 	     cstrcat(buffer, none);
	ldd R18,y+4
	ldd R19,y+5
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 416
; 	  }
L130:
	.dbline 417
; 	  pair++;
	inc R14
	.dbline 418
; 	  temp = 0x0F;
	ldi R20,15
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 419
; 	  temp <<= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 420
; 	  temp &= extAudioFormat;
	lds R2,_extAudioFormat
	clr R3
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	and R6,R2
	and R7,R3
	and R8,R4
	and R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 421
; 	  temp >>= (4 * pair);
	mov R2,R14
	clr R3
	lsl R2
	rol R3
	lsl R2
	rol R3
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R2
	xcall lsr32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 424
; //	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
; 	       
;       if (extAudioPairs & (1 << pair))
	ldi R16,1
	mov R17,R14
	xcall lsl8
	lds R2,_extAudioPairs
	and R2,R16
	brne X67
	xjmp L137
X67:
X61:
	.dbline 425
; 	  {
	.dbline 426
; 	     if (temp & BIT3)
	ldi R20,8
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R20
	and R3,R21
	and R4,R22
	and R5,R23
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	breq L139
X62:
	.dbline 427
; 		 {
	.dbline 428
; 		    if (temp == 9)
	ldi R20,9
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L141
X63:
	.dbline 429
; 			   cstrcat(buffer, dolbyd);
	ldd R18,y+8
	ldd R19,y+9
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L138
L141:
	.dbline 430
; 			else if (temp == 10)
	ldi R20,10
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L143
X64:
	.dbline 431
; 			   cstrcat(buffer, dolbye);
	ldd R18,y+12
	ldd R19,y+13
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L138
L143:
	.dbline 433
; 			else
; 			   cstrcat(buffer, cmp);
	ldd R18,y+10
	ldd R19,y+11
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 434
; 		 }	               
	xjmp L138
L139:
	.dbline 436
;          else
; 		 {   
	.dbline 437
; 		    cstrcat(buffer, pcm);
	ldd R18,y+6
	ldd R19,y+7
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 438
; 		 }
	.dbline 439
; 	  }     
	xjmp L138
L137:
	.dbline 441
; 	  else
; 	  {
	.dbline 442
; 	     cstrcat(buffer, none);
	ldd R18,y+4
	ldd R19,y+5
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 443
; 	  }
L138:
	.dbline 444
;    }
L124:
	.dbline 383
	inc R12
L126:
	.dbline 383
	mov R24,R12
	cpi R24,1
	brsh X68
	xjmp L123
X68:
X65:
	.dbline 446
; 
;    return buffer;
	ldd R16,y+24
	ldd R17,y+25
	.dbline -2
L122:
	.dbline 0 ; func end
	adiw R28,14
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym l temp 0 l
	.dbsym l dolbye 12 pkc
	.dbsym l cmp 10 pkc
	.dbsym l dolbyd 8 pkc
	.dbsym r space 10 pkc
	.dbsym l pcm 6 pkc
	.dbsym l none 4 pkc
	.dbsym r group 12 c
	.dbsym r pair 14 c
	.dbsym l buffer 24 pc
	.dbend
	.dbfunc e setEmbFormat _setEmbFormat fV
;         groups -> R10
;          value -> y+1
	.even
_setEmbFormat::
	xcall push_arg4
	st -y,R10
	ldd R10,y+5
	.dbline -1
	.dbline 470
; }
; 
; /**
;  * DEBUG:  set the status of the Dolby decoder
;  */
; #ifdef DOLBY_DECODER
; void setDolbyStatus(int value)
; {
;    // low bit is 1 for OK, 0 for error
;    uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
;    
;    if (dolbyStatus != status)
;    {
;       dolbyStatus = status;
;       reportParamValue(OID_DOLBY_STATUS);
;    }
; }
; #endif
; 
; /**
;  * set embedded audio format
;  */
; void setEmbFormat(uint32 value, uint8 groups)
; {
	.dbline 471
;    if ((embAudioFormat != value)||(embAudioGroups != groups))
	ldd R2,y+1
	ldd R3,y+2
	ldd R4,y+3
	ldd R5,y+4
	lds R8,_embAudioFormat+2
	lds R9,_embAudioFormat+2+1
	lds R6,_embAudioFormat
	lds R7,_embAudioFormat+1
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brne L148
X69:
	lds R2,_embAudioGroups
	cp R2,R10
	breq L146
X70:
L148:
	.dbline 472
;    {
	.dbline 473
;       embAudioGroups = groups;
	sts _embAudioGroups,R10
	.dbline 474
; 	  embAudioFormat = value;
	ldd R2,y+1
	ldd R3,y+2
	ldd R4,y+3
	ldd R5,y+4
	sts _embAudioFormat+1,R3
	sts _embAudioFormat,R2
	sts _embAudioFormat+2+1,R5
	sts _embAudioFormat+2,R4
	.dbline 476
; 
;       reportParamValue(OID_EAUDIO_STATUS);
	ldi R16,3328
	ldi R17,13
	xcall _reportParamValue
	.dbline 477
;    }
L146:
	.dbline -2
L145:
	.dbline 0 ; func end
	ld R10,y+
	adiw R28,4
	ret
	.dbsym r groups 10 c
	.dbsym l value 1 l
	.dbend
	.dbfunc e setExtFormat _setExtFormat fV
;         groups -> R12
;          value -> R10
	.even
_setExtFormat::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	.dbline -1
	.dbline 484
; }
; 
; /**
;  * set external audio format
;  */
; void setExtFormat(uint8 value, uint8 groups)
; {
	.dbline 485
;    if ((extAudioFormat != value)||(extAudioPairs != groups))
	lds R2,_extAudioFormat
	cp R2,R10
	brne L152
X71:
	lds R2,_extAudioPairs
	cp R2,R12
	breq L150
X72:
L152:
	.dbline 486
;    {
	.dbline 487
;       extAudioPairs = groups;
	sts _extAudioPairs,R12
	.dbline 488
; 	  extAudioFormat = value;
	sts _extAudioFormat,R10
	.dbline 490
; 
;       reportParamValue(OID_XAUDIO_STATUS);
	ldi R16,3329
	ldi R17,13
	xcall _reportParamValue
	.dbline 491
;    }
L150:
	.dbline -2
L149:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r groups 12 c
	.dbsym r value 10 c
	.dbend
	.dbfunc e getDtsStatus _getDtsStatus fI
	.even
_getDtsStatus::
	.dbline -1
	.dbline 499
; }
; 
; /**
;  * return the status of the DTS Card
;  */
; #ifndef DOLBY_DECODER
; int getDtsStatus(void)
; {
	.dbline 500
;    return dtsStatus;
	lds R16,_dtsStatus
	lds R17,_dtsStatus+1
	.dbline -2
L153:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsModelNo _getDtsModelNo fpc
;         buffer -> R10,R11
	.even
_getDtsModelNo::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 509
; }
; #endif
; 
; /**
;  * return the DTS card model number
;  */
; #ifndef DOLBY_DECODER
; char* getDtsModelNo(char* buffer)
; {
	.dbline 510
;    if (buffer != NULL)
	tst R10
	brne X73
	tst R11
	breq L155
X73:
	.dbline 511
;       csprintf(buffer, "%04X%S", dtsModelNo, "");
	ldi R24,<L99
	ldi R25,>L99
	std y+3,R25
	std y+2,R24
	lds R2,_dtsModelNo
	lds R3,_dtsModelNo+1
	std y+1,R3
	std y+0,R2
	ldi R18,<L157
	ldi R19,>L157
	movw R16,R10
	xcall _csprintf
L155:
	.dbline 513
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L154:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readDtsModelNo _readDtsModelNo fc
;            mod -> y+0
	.even
_readDtsModelNo::
	sbiw R28,2
	.dbline -1
	.dbline 522
; }   
; #endif
; 
; /**
;  * reads the Model Number from Daughter board
;  */
; #ifndef DOLBY_DECODER
; uint8 readDtsModelNo(void)
; {
	.dbline 523
;    unsigned short mod = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 525
; 
;    if (Get_ModelNumber(0x00, &mod))
	movw R18,R28
	clr R16
	xcall _Get_ModelNumber
	cpi R16,0
	cpc R16,R17
	breq L159
X74:
	.dbline 526
;    {
	.dbline 527
;       dtsModelNo = mod;
	ldd R2,y+0
	ldd R3,y+1
	sts _dtsModelNo+1,R3
	sts _dtsModelNo,R2
	.dbline 528
; 	  return 1;
	ldi R16,1
	xjmp L158
L159:
	.dbline 531
;    }	  
;    else
;    {
	.dbline 532
;       dtsModelNo = 0;
	clr R2
	clr R3
	sts _dtsModelNo+1,R3
	sts _dtsModelNo,R2
	.dbline 533
;       return 0;
	clr R16
	.dbline -2
L158:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbsym l mod 0 s
	.dbend
	.dbfunc e getDtsSerialNo _getDtsSerialNo fL
	.even
_getDtsSerialNo::
	.dbline -1
	.dbline 543
;    }
; }   
; #endif
; 
; /**
;  * return the DTS card serial number
;  */
; #ifndef DOLBY_DECODER
; int32 getDtsSerialNo(void)
; {
	.dbline 544
;    return dtsSerialNo;
	lds R18,_dtsSerialNo+2
	lds R19,_dtsSerialNo+2+1
	lds R16,_dtsSerialNo
	lds R17,_dtsSerialNo+1
	.dbline -2
L161:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e readDtsSerialNo _readDtsSerialNo fc
;            ser -> y+0
	.even
_readDtsSerialNo::
	sbiw R28,4
	.dbline -1
	.dbline 553
; }   
; #endif
; 
; /**
;  * read the DTS serial number from daughter board
;  */
; #ifndef DOLBY_DECODER
; uint8 readDtsSerialNo(void)
; {
	.dbline 554
;    unsigned long ser = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+0,R24
	std y+1,R25
	std y+2,R26
	std y+3,R27
	.dbline 556
; 
;    if (Get_SerialNumber (0x00, &ser))
	movw R18,R28
	clr R16
	xcall _Get_SerialNumber
	cpi R16,0
	cpc R16,R17
	breq L163
X75:
	.dbline 557
;    {
	.dbline 558
;       dtsSerialNo = ser; 
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _dtsSerialNo+1,R3
	sts _dtsSerialNo,R2
	sts _dtsSerialNo+2+1,R5
	sts _dtsSerialNo+2,R4
	.dbline 559
;    	  return 1;
	ldi R16,1
	xjmp L162
L163:
	.dbline 562
;    }
;    else
;    {
	.dbline 563
;       dtsSerialNo = 0; 
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _dtsSerialNo+1,R25
	sts _dtsSerialNo,R24
	sts _dtsSerialNo+2+1,R27
	sts _dtsSerialNo+2,R26
	.dbline 564
;       return 0;
	clr R16
	.dbline -2
L162:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l ser 0 l
	.dbend
	.dbfunc e getDtsHardwareRevString _getDtsHardwareRevString fpc
;         buffer -> R10,R11
	.even
_getDtsHardwareRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 574
;    }	  
; }   
; #endif
; 
; /**
;  * return the DTS card hardware revision
;  */
; #ifndef DOLBY_DECODER
; char* getDtsHardwareRevString(char* buffer)
; {
	.dbline 575
;    if (buffer != NULL)
	tst R10
	brne X76
	tst R11
	breq L166
X76:
	.dbline 576
;       csprintf(buffer, "%d.%02d%S", dtsHardRevMaj, dtsHardRevMin, "");
	ldi R24,<L99
	ldi R25,>L99
	std y+5,R25
	std y+4,R24
	lds R2,_dtsHardRevMin
	clr R3
	std y+3,R3
	std y+2,R2
	lds R2,_dtsHardRevMaj
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L168
	ldi R19,>L168
	movw R16,R10
	xcall _csprintf
L166:
	.dbline 578
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L165:
	.dbline 0 ; func end
	adiw R28,6
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readDtsHardwareRev _readDtsHardwareRev fc
;           hard -> y+0
	.even
_readDtsHardwareRev::
	sbiw R28,2
	.dbline -1
	.dbline 587
; }   
; #endif
; 
; /**
;  * read the DTS hardware revision from daughter board
;  */
; #ifndef DOLBY_DECODER
; uint8 readDtsHardwareRev(void)
; {
	.dbline 588
;    unsigned int hard = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 590
; 
;    if (Get_HardwareREV (0x00, &hard))
	movw R18,R28
	clr R16
	xcall _Get_HardwareREV
	cpi R16,0
	cpc R16,R17
	breq L170
X77:
	.dbline 591
;    {
	.dbline 592
;       dtsHardRevMaj = (hard & 0x00FF);
	ldd R24,y+0
	ldd R25,y+1
	andi R25,0
	sts _dtsHardRevMaj,R24
	.dbline 593
; 	  dtsHardRevMin = (hard & 0xFF00) >> 8;
	ldd R24,y+0
	ldd R25,y+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _dtsHardRevMin,R2
	.dbline 594
;    	  return 1;
	ldi R16,1
	xjmp L169
L170:
	.dbline 597
;    }
;    else
;    {
	.dbline 598
;       dtsHardRevMaj = 0;
	clr R2
	sts _dtsHardRevMaj,R2
	.dbline 599
; 	  dtsHardRevMin = 0;
	sts _dtsHardRevMin,R2
	.dbline 600
;    	  return 0;
	clr R16
	.dbline -2
L169:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbsym l hard 0 i
	.dbend
	.dbfunc e getDtsFirmwareRevString _getDtsFirmwareRevString fpc
;         buffer -> R10,R11
	.even
_getDtsFirmwareRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 610
;    }
; }   
; #endif
; 
; /**
;  * return the DTS card firmware revision
;  */
; #ifndef DOLBY_DECODER
; char* getDtsFirmwareRevString(char* buffer)
; {
	.dbline 611
;    if (buffer != NULL)
	tst R10
	brne X78
	tst R11
	breq L173
X78:
	.dbline 612
;       csprintf(buffer, "%d.%02d.%02d%S", dtsFirmRevMaj, dtsFirmRevMin, dtsFirmRevRel,"");
	ldi R24,<L99
	ldi R25,>L99
	std y+7,R25
	std y+6,R24
	lds R2,_dtsFirmRevRel
	clr R3
	std y+5,R3
	std y+4,R2
	lds R2,_dtsFirmRevMin
	clr R3
	std y+3,R3
	std y+2,R2
	lds R2,_dtsFirmRevMaj
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L175
	ldi R19,>L175
	movw R16,R10
	xcall _csprintf
L173:
	.dbline 614
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L172:
	.dbline 0 ; func end
	adiw R28,8
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readDtsFirmwareRev _readDtsFirmwareRev fc
;           firm -> y+0
	.even
_readDtsFirmwareRev::
	sbiw R28,4
	.dbline -1
	.dbline 623
; }
; #endif
; 
; /**
;  * read the DTS firmware revision from daughter board
;  */
; #ifndef DOLBY_DECODER
; uint8 readDtsFirmwareRev(void)
; {
	.dbline 624
;    unsigned long firm = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+0,R24
	std y+1,R25
	std y+2,R26
	std y+3,R27
	.dbline 626
; 
;    if (Get_FirmwareREV (0x00, &firm))
	movw R18,R28
	clr R16
	xcall _Get_FirmwareREV
	cpi R16,0
	cpc R16,R17
	breq L177
X79:
	.dbline 627
;    {
	.dbline 628
;       dtsFirmRevMaj = (firm & 0x000000FF);
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	sts _dtsFirmRevMaj,R2
	.dbline 629
;       dtsFirmRevMin = (firm & 0x0000FF00) >> 8;
	ldi R24,0
	ldi R25,255
	ldi R26,0
	ldi R27,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	and R16,R24
	and R17,R25
	and R18,R26
	and R19,R27
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall lsr32
	sts _dtsFirmRevMin,R16
	.dbline 630
;       dtsFirmRevRel = (firm & 0x00FF0000) >> 16; 
	ldi R24,0
	ldi R25,0
	ldi R26,255
	ldi R27,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	movw R2,R4
	clr R4
	clr R5
	sts _dtsFirmRevRel,R2
	.dbline 631
;    	  return 1;
	ldi R16,1
	xjmp L176
L177:
	.dbline 634
;    }
;    else
;    {
	.dbline 635
;       dtsFirmRevMaj = 0;
	clr R2
	sts _dtsFirmRevMaj,R2
	.dbline 636
;       dtsFirmRevMin = 0;
	sts _dtsFirmRevMin,R2
	.dbline 637
;       dtsFirmRevRel = 0;
	sts _dtsFirmRevRel,R2
	.dbline 638
; 	  return 0; 
	clr R16
	.dbline -2
L176:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l firm 0 l
	.dbend
	.dbfunc e getDtsAlgorithmRevString _getDtsAlgorithmRevString fpc
;         buffer -> R10,R11
	.even
_getDtsAlgorithmRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 648
;    }
; }
; #endif
; 
; /**
;  * return the DTS card algorithm revision
;  */
; #ifndef DOLBY_DECODER
; char* getDtsAlgorithmRevString(char* buffer)
; {
	.dbline 649
;    if (buffer != NULL)
	tst R10
	brne X80
	tst R11
	breq L180
X80:
	.dbline 650
;       csprintf(buffer, "%d.%02d.%02d%S", dtsAlgRevMaj, dtsAlgRevMin, dtsAlgRevRel,"");
	ldi R24,<L99
	ldi R25,>L99
	std y+7,R25
	std y+6,R24
	lds R2,_dtsAlgRevRel
	clr R3
	std y+5,R3
	std y+4,R2
	lds R2,_dtsAlgRevMin
	clr R3
	std y+3,R3
	std y+2,R2
	lds R2,_dtsAlgRevMaj
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L175
	ldi R19,>L175
	movw R16,R10
	xcall _csprintf
L180:
	.dbline 652
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L179:
	.dbline 0 ; func end
	adiw R28,8
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readDtsAlgorithmRev _readDtsAlgorithmRev fc
;            alg -> y+0
	.even
_readDtsAlgorithmRev::
	sbiw R28,4
	.dbline -1
	.dbline 661
; }
; #endif
; 
; /**
;  * read the DTS algorithm revision from daughter board
;  */
; #ifndef DOLBY_DECODER
; uint8 readDtsAlgorithmRev(void)
; {
	.dbline 662
;    unsigned long alg = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+0,R24
	std y+1,R25
	std y+2,R26
	std y+3,R27
	.dbline 664
; 
;    if (Get_DTSAlgorithmREV (0x00, &alg))
	movw R18,R28
	clr R16
	xcall _Get_DTSAlgorithmREV
	cpi R16,0
	cpc R16,R17
	breq L183
X81:
	.dbline 665
;    {
	.dbline 666
;       dtsAlgRevMaj = (alg & 0x00000FF);
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	sts _dtsAlgRevMaj,R2
	.dbline 667
;       dtsAlgRevMin = (alg & 0x0000FF00) >> 8;
	ldi R24,0
	ldi R25,255
	ldi R26,0
	ldi R27,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	and R16,R24
	and R17,R25
	and R18,R26
	and R19,R27
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall lsr32
	sts _dtsAlgRevMin,R16
	.dbline 668
;       dtsAlgRevRel = (alg & 0x00FF0000) >> 16;
	ldi R24,0
	ldi R25,0
	ldi R26,255
	ldi R27,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	movw R2,R4
	clr R4
	clr R5
	sts _dtsAlgRevRel,R2
	.dbline 669
; 	  return 1;
	ldi R16,1
	xjmp L182
L183:
	.dbline 672
;    }
;    else
;    {
	.dbline 673
;       dtsAlgRevMaj = 0;
	clr R2
	sts _dtsAlgRevMaj,R2
	.dbline 674
;       dtsAlgRevMin = 0;
	sts _dtsAlgRevMin,R2
	.dbline 675
;       dtsAlgRevRel = 0;
	sts _dtsAlgRevRel,R2
	.dbline 676
; 	  return 0;
	clr R16
	.dbline -2
L182:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l alg 0 l
	.dbend
	.dbfunc e setDtsStatus _setDtsStatus fV
;         status -> R20
;          value -> R10,R11
	.even
_setDtsStatus::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 686
;    }
; }
; #endif
; 
; /**
;  * updates the status of dts card
;  */
; #ifndef DOLBY_DECODER
; void setDtsStatus(int value)
; {
	.dbline 690
;    // low bit is 1 for OK, 0 for error
; //   uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
;    uint8 status;
;    if (value & BIT5)
	sbrs R10,5
	rjmp L186
X82:
	.dbline 691
;    {
	.dbline 692
;       status = BIT5;
	ldi R20,32
	.dbline 693
;    }
	xjmp L187
L186:
	.dbline 694
;    else if (value & BIT0)
	sbrs R10,0
	rjmp L188
X83:
	.dbline 695
;    {
	.dbline 696
; 	     status = BIT4;
	ldi R20,16
	.dbline 697
;    }
	xjmp L189
L188:
	.dbline 699
;    else
;    {
	.dbline 700
;       status = BIT0; 
	ldi R20,1
	.dbline 701
;    }
L189:
L187:
	.dbline 703
;    
;    if (dtsStatus != status)
	mov R2,R20
	clr R3
	lds R4,_dtsStatus
	lds R5,_dtsStatus+1
	cp R4,R2
	cpc R5,R3
	breq L190
X84:
	.dbline 704
;    {
	.dbline 705
;       dtsStatus = status;
	clr R3
	sts _dtsStatus+1,R3
	sts _dtsStatus,R2
	.dbline 706
;       reportParamValue(OID_DTS_STATUS);
	ldi R16,3840
	ldi R17,15
	xcall _reportParamValue
	.dbline 707
;    }
L190:
	.dbline -2
L185:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r status 20 c
	.dbsym r value 10 I
	.dbend
	.dbfunc e getNlcLogLive _getNlcLogLive fpc
;         buffer -> R16,R17
	.even
_getNlcLogLive::
	.dbline -1
	.dbline 715
; }
; #endif
; 
; /**
;  * returns the sring for live pulse parameter
;  */
; char* getNlcLogLive(char* buffer)
; {
	.dbline 756
; /*   unsigned char dummytest[25];
; 
;    dummytest[0] = 0x00;
;    dummytest[1] = 0x0F;
;    dummytest[2] = 0x61;
; 
;    dummytest[3] = 19;
; 
;    dummytest[4] = 0xFE;
;    dummytest[5] = 0xB5;
;    dummytest[6] = 0xCA;
;    dummytest[7] = 0xB4;
; 
;    dummytest[8] = 1;
; 
;    dummytest[9] = 0x01;
;    dummytest[10] = 8;
;    dummytest[11] = 0x00;
;    dummytest[12] = 0x00;
;    dummytest[13] = 0x10;
;    dummytest[14] = 0x31;
;    dummytest[15] = 0x9A;
;    dummytest[16] = 0x52;
;    dummytest[17] = 0x9E;
;    dummytest[18] = 0xF3;
; 		 
;    dummytest[19] = 0xFE;
;    dummytest[20] = 0xB5;
;    dummytest[21] = 0xCA;
;    dummytest[22] = 0xB4;
; 	  
;    // send a message via the CAN bus
;    canSend(
;              0x1E,         // source address
;              0x00,         // destination address
;              0xC9,         // message type
;              23,           // message length
;              dummytest     // message body
; 	      );  //*/
; 
;    buffer[ 0] = 0xFE;
	ldi R24,254
	movw R30,R16
	std z+0,R24
	.dbline 757
;    buffer[ 1] = 0xB5;
	ldi R24,181
	std z+1,R24
	.dbline 758
;    buffer[ 2] = 0xCA;
	ldi R24,202
	std z+2,R24
	.dbline 759
;    buffer[ 3] = 0xB4;
	ldi R24,180
	std z+3,R24
	.dbline 761
; 
;    buffer[ 4] = 0x01;
	ldi R24,1
	std z+4,R24
	.dbline 763
; 
;    buffer[ 5] = 0xE5;
	ldi R24,229
	std z+5,R24
	.dbline 764
;    buffer[ 6] = 0x01;
	ldi R24,1
	std z+6,R24
	.dbline 765
;    buffer[ 7] = 0x01;
	std z+7,R24
	.dbline 767
; 
;    buffer[ 8] = 0xFE;
	ldi R24,254
	std z+8,R24
	.dbline 768
;    buffer[ 9] = 0xB5;
	ldi R24,181
	std z+9,R24
	.dbline 769
;    buffer[10] = 0xCA;
	ldi R24,202
	std z+10,R24
	.dbline 770
;    buffer[11] = 0xB4;
	ldi R24,180
	std z+11,R24
	.dbline 772
; 
;    buffer[12] = 0x00; 
	clr R2
	std z+12,R2
	.dbline 774
;       
;    return buffer;
	.dbline -2
L192:
	.dbline 0 ; func end
	ret
	.dbsym r buffer 16 pc
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\sigstat.c
_dtsAlgRevRel:
	.blkb 1
	.dbsym s dtsAlgRevRel _dtsAlgRevRel c
_dtsAlgRevMin:
	.blkb 1
	.dbsym s dtsAlgRevMin _dtsAlgRevMin c
_dtsAlgRevMaj:
	.blkb 1
	.dbsym s dtsAlgRevMaj _dtsAlgRevMaj c
_dtsFirmRevRel:
	.blkb 1
	.dbsym s dtsFirmRevRel _dtsFirmRevRel c
_dtsFirmRevMin:
	.blkb 1
	.dbsym s dtsFirmRevMin _dtsFirmRevMin c
_dtsFirmRevMaj:
	.blkb 1
	.dbsym s dtsFirmRevMaj _dtsFirmRevMaj c
_dtsHardRevMin:
	.blkb 1
	.dbsym s dtsHardRevMin _dtsHardRevMin c
_dtsHardRevMaj:
	.blkb 1
	.dbsym s dtsHardRevMaj _dtsHardRevMaj c
_dtsSerialNo:
	.blkb 4
	.dbsym s dtsSerialNo _dtsSerialNo L
_dtsModelNo:
	.blkb 2
	.dbsym s dtsModelNo _dtsModelNo I
	.area lit(rom, con, rel)
L175:
	.byte 37,'d,46,37,48,50,'d,46,37,48,50,'d,37,'S,0
L168:
	.byte 37,'d,46,37,48,50,'d,37,'S,0
L157:
	.byte 37,48,52,'X,37,'S,0
L99:
	.byte 0
L98:
	.byte 32,32,0
L96:
	.byte 51,'G,'B,32,'N,'o,'t,32,'S,'u,'p,'p,'o,'r,'t,'e
	.byte 'd,0
L30:
	.byte 'D,'D,0
L29:
	.byte 'E,'E,0
L28:
	.byte 'C,'C,0
L27:
	.byte 'P,'P,0
L26:
	.byte 45,45,0
L25:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,51,'G,0
L24:
	.byte 51,'G,32,49,48,56,48,'p,47,53,48,0
L23:
	.byte 51,'G,32,49,48,56,48,'p,47,53,57,46,57,52,0
L22:
	.byte 51,'G,32,49,48,56,48,'p,47,54,48,0
L21:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,'H,'D,0
L20:
	.byte 'H,'D,32,49,48,56,48,'p,47,50,51,46,57,56,0
L19:
	.byte 'H,'D,32,49,48,56,48,'p,47,50,52,0
L18:
	.byte 'H,'D,32,49,48,56,48,'p,47,50,53,0
L17:
	.byte 'H,'D,32,49,48,56,48,'p,47,50,57,46,57,55,0
L16:
	.byte 'H,'D,32,49,48,56,48,'p,47,51,48,0
L15:
	.byte 'H,'D,32,49,48,56,48,'i,47,53,48,0
L14:
	.byte 'H,'D,32,49,48,56,48,'i,47,53,57,46,57,52,0
L13:
	.byte 'H,'D,32,49,48,56,48,'i,47,54,48,0
L12:
	.byte 'H,'D,32,55,50,48,'p,47,50,51,46,57,56,0
L11:
	.byte 'H,'D,32,55,50,48,'p,47,50,52,0
L10:
	.byte 'H,'D,32,55,50,48,'p,47,50,53,0
L9:
	.byte 'H,'D,32,55,50,48,'p,47,50,57,46,57,55,0
L8:
	.byte 'H,'D,32,55,50,48,'p,47,51,48,0
L7:
	.byte 'H,'D,32,55,50,48,'p,47,53,48,0
L6:
	.byte 'H,'D,32,55,50,48,'p,47,53,57,46,57,52,0
L5:
	.byte 'H,'D,32,55,50,48,'p,47,54,48,0
L4:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,'S,'D,0
L3:
	.byte 'S,'D,32,54,50,53,0
L2:
	.byte 'S,'D,32,53,50,53,0
L1:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
; }
