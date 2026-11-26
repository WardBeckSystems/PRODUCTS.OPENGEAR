	.module sigstat.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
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
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
_sdiFormat:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s sdiFormat _sdiFormat I
_sdiStandard:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s sdiStandard _sdiStandard I
_sdiStatus:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s sdiStatus _sdiStatus I
_dolbyStatus:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dolbyStatus _dolbyStatus I
_embFormat:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s embFormat _embFormat I
_dspAudio:
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dspAudio _dspAudio A[8:8]c
_dtsStatus:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsStatus _dtsStatus I
_dtsModelNo:
	.blkb 2
	.area idata
	.word 32767
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsModelNo _dtsModelNo I
_dtsSerialNo:
	.blkb 4
	.area idata
	.word 57599,1525
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsSerialNo _dtsSerialNo L
_dtsHardRevMaj:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsHardRevMaj _dtsHardRevMaj c
_dtsHardRevMin:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsHardRevMin _dtsHardRevMin c
_dtsFirmRevMaj:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsFirmRevMaj _dtsFirmRevMaj c
_dtsFirmRevMin:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsFirmRevMin _dtsFirmRevMin c
_dtsFirmRevRel:
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsFirmRevRel _dtsFirmRevRel c
_dtsAlgRevMaj:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsAlgRevMaj _dtsAlgRevMaj c
_dtsAlgRevMin:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsAlgRevMin _dtsAlgRevMin c
_dtsAlgRevRel:
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s dtsAlgRevRel _dtsAlgRevRel c
_embAudioFormat:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s embAudioFormat _embAudioFormat l
_embAudioGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s embAudioGroups _embAudioGroups c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbfunc e getSdiStandard _getSdiStandard fI
	.even
_getSdiStandard::
	.dbline -1
	.dbline 154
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
; 
; #include "framework/parman.h"
; #include "common/types.h"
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
; static int sdiStatus = 1;
; static int dolbyStatus = 1;
; static int embFormat = 0;
; static uint8 dspAudio[8] = { 0, 0, 0, 0, 0, 0, 0, 0 };
; 
; //Ali-Add Start
; static int dtsStatus = 1;
; static int dtsModelNo = 32767 ;
; static int32 dtsSerialNo = 99999999;
; static uint8 dtsHardRevMaj = 1;
; static uint8 dtsHardRevMin = 2;
; static uint8 dtsFirmRevMaj = 1;
; static uint8 dtsFirmRevMin = 2;
; static uint8 dtsFirmRevRel = 3;
; static uint8 dtsAlgRevMaj = 1;
; static uint8 dtsAlgRevMin = 2;
; static uint8 dtsAlgRevRel = 3;
; 
; static uint32 embAudioFormat = 0; //Ali-Add;
; static uint8  embAudioGroups = 0;
; //Ali-Add End
; /*******************************************************************************
;  * External get functions (used by Dashboard params)
;  ******************************************************************************/
; 
; /**
;  * return the SDI input standard
;  */
; int getSdiStandard(void)
; {
	.dbline 155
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
	.dbline 162
; }
; 
; /**
;  * set the SDI input standard
;  */
; void setSdiStandard(int newStandard)
; {
	.dbline 163
;    if (newStandard != sdiStandard)
	lds R2,_sdiStandard
	lds R3,_sdiStandard+1
	cp R10,R2
	cpc R11,R3
	breq L33
X0:
	.dbline 164
;    {
	.dbline 165
;       sdiStandard = newStandard;
	sts _sdiStandard+1,R11
	sts _sdiStandard,R10
	.dbline 166
;       reportParamValue(OID_SDI_STANDARD);
	ldi R16,3073
	ldi R17,12
	xcall _reportParamValue
	.dbline 167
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
	.dbline 174
; }
; 
; /**
;  * return the SDI input format
;  */
; int getSdiFormat(void)
; {
	.dbline 175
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
	.dbline 182
; }
; 
; /**
;  * return the SDI input format
;  */
; uint8 parseSdiFormat(VidInfo *info)
; {
	.dbline 183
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
	.dbline 186
; 
;    // SD cases
;    if (info->standard == LOCK_SD)
	movw R30,R16
	ldd R24,z+0
	cpi R24,1
	brne L39
X2:
	.dbline 187
;    {
	.dbline 188
;       if (info->totalLines == 525)
	ldd R24,z+10
	ldd R25,z+11
	cpi R24,13
	ldi R30,2
	cpc R25,R30
	brne L41
X3:
	.dbline 189
;          return SD_525;
	ldi R16,1
	xjmp L36
L41:
	.dbline 190
;       else if (info->totalLines == 625)
	movw R30,R16
	ldd R24,z+10
	ldd R25,z+11
	cpi R24,113
	ldi R30,2
	cpc R25,R30
	brne L43
X4:
	.dbline 191
;          return SD_625;
	ldi R16,2
	xjmp L36
L43:
	.dbline 193
;       else
;          return SD_UNKNOWN;
	ldi R16,3
	xjmp L36
L39:
	.dbline 196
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
	.dbline 197
;    {
	.dbline 198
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
	.dbline 201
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
	.dbline 203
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
	.dbline 205
;          case 0x04:
;             return HD_720P_50;
	ldi R16,6
	xjmp L36
L57:
	.dbline 207
;          case 0x06:
;             return HD_720P_25;
	ldi R16,9
	xjmp L36
L58:
	.dbline 209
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
	.dbline 211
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
	.dbline 213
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
	.dbline 215
;          case 0x0C:
;             return HD_1080I_50;
	ldi R16,14
	xjmp L36
L68:
	.dbline 217
;          case 0x0D:
;             return HD_1080P_25;
	ldi R16,17
	xjmp L36
L69:
	.dbline 219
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
	.dbline 221
;       }
;       return HD_UNKNOWN;
	ldi R16,20
	xjmp L36
L45:
	.dbline 224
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
	.dbline 226
;             info->standard == LOCK_3GB)
;    {
	.dbline 227
;       if (info->format == 0x2B)
	movw R30,R16
	ldd R24,z+1
	cpi R24,43
	brne L75
X24:
	.dbline 228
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
	.dbline 229
;       else if (info->format == 0x2D)
	movw R30,R16
	ldd R24,z+1
	cpi R24,45
	brne L79
X26:
	.dbline 230
;          return G3_1080P_50;
	ldi R16,23
	xjmp L36
L79:
	.dbline 232
;       else
;          return G3_UNKNOWN;
	ldi R16,24
	xjmp L36
L72:
	.dbline 235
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
	.dbline 242
; }
; 
; /**
;  * return the SDI input format
;  */
; void setSdiFormat(VidInfo *info)
; {
	.dbline 243
;    uint8 newFormat = parseSdiFormat(info);
	movw R16,R10
	xcall _parseSdiFormat
	mov R10,R16
	.dbline 244
;    if (newFormat != sdiFormat)
	lds R2,_sdiFormat
	lds R3,_sdiFormat+1
	mov R4,R10
	clr R5
	cp R4,R2
	cpc R5,R3
	breq L82
X38:
	.dbline 245
;    {
	.dbline 246
;       sdiFormat = newFormat;
	mov R2,R4
	clr R3
	sts _sdiFormat+1,R3
	sts _sdiFormat,R2
	.dbline 247
;       reportParamValue(OID_SDI_FORMAT);
	ldi R16,3074
	ldi R17,12
	xcall _reportParamValue
	.dbline 248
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
	.dbline 255
; }
; 
; /**
;  * return the SDI input format name
;  */
; char* getSdiFormatName(char* buffer)
; {
	.dbline 257
;    uint8 ix;
;    for (ix = 0; ix < NUM_FMT; ix++)
	clr R20
	xjmp L88
L85:
	.dbline 258
;    {
	.dbline 259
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
	.dbline 260
;          break;
	xjmp L87
L89:
	.dbline 261
;    }
L86:
	.dbline 257
	inc R20
L88:
	.dbline 257
	cpi R20,25
	brlo L85
X40:
L87:
	.dbline 262
;    if (ix >= NUM_FMT)
	cpi R20,25
	brlo L91
X41:
	.dbline 263
;       ix = 0;
	clr R20
L91:
	.dbline 265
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
	.dbline 266
;    if (sdiStandard == LOCK_3GB)
	lds R24,_sdiStandard
	lds R25,_sdiStandard+1
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brne L94
X42:
	.dbline 267
;        cstrcpy(buffer, "3GB Not Supported");
	ldi R18,<L96
	ldi R19,>L96
	movw R16,R10
	xcall _cstrcpy
L94:
	.dbline 268
;    return buffer;
	movw R16,R10
	.dbline -2
L84:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r ix 20 c
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getDolbyStatus _getDolbyStatus fI
	.even
_getDolbyStatus::
	.dbline -1
	.dbline 275
; }
; 
; /**
;  * return the status of the Dolby decoder
;  */
; int getDolbyStatus(void)
; {
	.dbline 276
;    return dolbyStatus;
	lds R16,_dolbyStatus
	lds R17,_dolbyStatus+1
	.dbline -2
L97:
	.dbline 0 ; func end
	ret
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
	.dbline 283
; }
; 
; /**
;  * return the embedded audio status
;  */
; char* getAudioStatusString(char* buffer)
; {
	.dbline 284
;    const char* pcm = "PP";
	ldi R24,<L27
	ldi R25,>L27
	std y+7,R25
	std y+6,R24
	.dbline 285
;    const char* cmp = "CC";
	ldi R24,<L28
	ldi R25,>L28
	std y+11,R25
	std y+10,R24
	.dbline 286
;    const char* none = "--";
	ldi R24,<L26
	ldi R25,>L26
	std y+5,R25
	std y+4,R24
	.dbline 287
;    const char* dolbyd = "DD"; //Ali-Add
	ldi R24,<L30
	ldi R25,>L30
	std y+9,R25
	std y+8,R24
	.dbline 288
;    const char* dolbye = "EE"; //Ali-Add
	ldi R24,<L29
	ldi R25,>L29
	std y+13,R25
	std y+12,R24
	.dbline 289
;    const char* space = "  ";
	ldi R24,<L99
	ldi R25,>L99
	movw R10,R24
	.dbline 293
;    uint8 group;
;    uint8 pair;
; 
;    cstrcpy(buffer, "");
	ldi R18,<L100
	ldi R19,>L100
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcpy
	.dbline 318
;    
; /*Ali-Rem Start   for (group = 0; group < 4; group++)
;    {
;       uint16 mask = BIT0 << (2 * group);
;       
;       if (group > 0)
;          cstrcat(buffer, space);
; 
;       // first pair of group
;       if (embFormat & mask)
;          cstrcat(buffer, pcm);
;       else
;          cstrcat(buffer, none);
;       
;       mask <<= 1;
;       
;       // second pair of group
;       if (embFormat & mask)
;          cstrcat(buffer, pcm);
;       else
;          cstrcat(buffer, none);
;    } //Ali-Rem End */
; 
; //Ali-Add Start
;    for (group = 0; group < 4; group++)
	clr R12
	xjmp L104
L101:
	.dbline 319
;    {
	.dbline 322
;       uint32 temp;
; 	  
; 	  pair = 2 * group;
	mov R14,R12
	lsl R14
	.dbline 323
; 	  temp = 0x0F;
	ldi R20,15
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 324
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
	.dbline 325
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
	.dbline 326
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
	.dbline 329
; //	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
; 	       
;       if (pair > 0)
	ldi R24,0
	cp R24,R14
	brsh L105
X43:
	.dbline 330
;          cstrcat(buffer, space);
	movw R18,R10
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
L105:
	.dbline 332
; 
;       if (embAudioGroups & (1 << group))
	ldi R16,1
	mov R17,R12
	xcall lsl8
	lds R2,_embAudioGroups
	and R2,R16
	brne X53
	xjmp L107
X53:
X44:
	.dbline 333
; 	  {
	.dbline 334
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
	breq L109
X45:
	.dbline 335
; 		 {
	.dbline 336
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
	brne L111
X46:
	.dbline 337
; 			   cstrcat(buffer, dolbyd);
	ldd R18,y+8
	ldd R19,y+9
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L108
L111:
	.dbline 338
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
	brne L113
X47:
	.dbline 339
; 			   cstrcat(buffer, dolbye);
	ldd R18,y+12
	ldd R19,y+13
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L108
L113:
	.dbline 341
; 			else
; 			   cstrcat(buffer, cmp);
	ldd R18,y+10
	ldd R19,y+11
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 342
; 		 }	               
	xjmp L108
L109:
	.dbline 344
;          else
; 		 {   
	.dbline 345
; 		    cstrcat(buffer, pcm);
	ldd R18,y+6
	ldd R19,y+7
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 346
; 		 }
	.dbline 347
; 	  }     
	xjmp L108
L107:
	.dbline 349
; 	  else
; 	  {
	.dbline 350
; 	     cstrcat(buffer, none);
	ldd R18,y+4
	ldd R19,y+5
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 351
; 	  }
L108:
	.dbline 352
; 	  pair++;
	inc R14
	.dbline 353
; 	  temp = 0x0F;
	ldi R20,15
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 354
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
	.dbline 355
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
	.dbline 356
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
	.dbline 359
; //	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
; 	       
;       if (embAudioGroups & (1 << group))
	ldi R16,1
	mov R17,R12
	xcall lsl8
	lds R2,_embAudioGroups
	and R2,R16
	brne X54
	xjmp L115
X54:
X48:
	.dbline 360
; 	  {
	.dbline 361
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
	breq L117
X49:
	.dbline 362
; 		 {
	.dbline 363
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
	brne L119
X50:
	.dbline 364
; 			   cstrcat(buffer, dolbyd);
	ldd R18,y+8
	ldd R19,y+9
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L116
L119:
	.dbline 365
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
	brne L121
X51:
	.dbline 366
; 			   cstrcat(buffer, dolbye);
	ldd R18,y+12
	ldd R19,y+13
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	xjmp L116
L121:
	.dbline 368
; 			else
; 			   cstrcat(buffer, cmp);
	ldd R18,y+10
	ldd R19,y+11
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 369
; 		 }	               
	xjmp L116
L117:
	.dbline 371
;          else
; 		 {   
	.dbline 372
; 		    cstrcat(buffer, pcm);
	ldd R18,y+6
	ldd R19,y+7
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 373
; 		 }
	.dbline 374
; 	  }     
	xjmp L116
L115:
	.dbline 376
; 	  else
; 	  {
	.dbline 377
; 	     cstrcat(buffer, none);
	ldd R18,y+4
	ldd R19,y+5
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrcat
	.dbline 378
; 	  }
L116:
	.dbline 379
;    }
L102:
	.dbline 318
	inc R12
L104:
	.dbline 318
	mov R24,R12
	cpi R24,4
	brsh X55
	xjmp L101
X55:
X52:
	.dbline 382
; //Ali-Add End
; 
;    return buffer;
	ldd R16,y+24
	ldd R17,y+25
	.dbline -2
L98:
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
	.dbfunc e getDspAudioStatus _getDspAudioStatus fpc
;           temp -> y+2
;           pair -> R20
;             ix -> R22
;         buffer -> R10,R11
	.even
_getDspAudioStatus::
	xcall push_xgsetF00C
	movw R10,R16
	sbiw R28,18
	.dbline -1
	.dbline 387
; }
; 
; /** return the embedded audio status based on results from DSP */
; char* getDspAudioStatus(char* buffer)
; {
	.dbline 390
;    uint8 pair;
;    uint8 ix;
;    *buffer = 0;
	clr R2
	movw R30,R10
	std z+0,R2
	.dbline 392
;    
;    for (pair = 0; pair < 8; pair++)
	clr R20
	xjmp L127
L124:
	.dbline 393
;    {
	.dbline 394
;       if (pair % 2 == 0 && pair != 0)
	ldi R17,2
	mov R16,R20
	xcall mod8u
	tst R16
	brne L128
X56:
	tst R20
	breq L128
X57:
	.dbline 395
;          cstrcat(buffer, "  ");
	ldi R18,<L99
	ldi R19,>L99
	movw R16,R10
	xcall _cstrcat
L128:
	.dbline 397
;          
;       for (ix = 0; ix < NUM_AUDIO; ix++)
	clr R22
	xjmp L133
L130:
	.dbline 398
;       {
	.dbline 399
;          if (dspAudio[pair] == audioTable[ix].value)
	ldi R24,3
	mul R24,R22
	movw R30,R0
	ldi R24,<_audioTable
	ldi R25,>_audioTable
	add R30,R24
	adc R31,R25
	elpm R2,Z
	ldi R24,<_dspAudio
	ldi R25,>_dspAudio
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	brne L134
X58:
	.dbline 400
;             break;
	xjmp L132
L134:
	.dbline 401
;       }
L131:
	.dbline 397
	inc R22
L133:
	.dbline 397
	cpi R22,5
	brlo L130
X59:
L132:
	.dbline 402
;       if (ix < NUM_AUDIO)
	cpi R22,5
	brsh L136
X60:
	.dbline 403
;       {
	.dbline 404
;          cstrcat(buffer, audioTable[ix].name);
	ldi R24,3
	mul R24,R22
	movw R30,R0
	ldi R24,<_audioTable+1
	ldi R25,>_audioTable+1
	add R30,R24
	adc R31,R25
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _cstrcat
	.dbline 405
;       }
	xjmp L137
L136:
	.dbline 407
;       else 
;       {
	.dbline 409
;          char temp[16];
;          csprintf(temp, "%02x", dspAudio[pair]);
	ldi R24,<_dspAudio
	ldi R25,>_dspAudio
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L139
	ldi R19,>L139
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _csprintf
	.dbline 410
;          strcat(buffer, temp);
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R10
	xcall _strcat
	.dbline 411
;       }
L137:
	.dbline 412
;    }
L125:
	.dbline 392
	inc R20
L127:
	.dbline 392
	cpi R20,8
	brsh X62
	xjmp L124
X62:
X61:
	.dbline 413
;    return buffer;
	movw R16,R10
	.dbline -2
L123:
	.dbline 0 ; func end
	adiw R28,18
	xjmp pop_xgsetF00C
	.dbsym l temp 2 A[16:16]c
	.dbsym r pair 20 c
	.dbsym r ix 22 c
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e setDolbyStatus _setDolbyStatus fV
;         status -> R10
;          value -> R10,R11
	.even
_setDolbyStatus::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 452
; }
; 
; /** set the embedded audio status based on results from DSP */
; /* Ali-Rem Start void setDspAudioStatus(char detect, char* groupFormat)
; {
;    uint8 change = 0;
;    uint8 ix;
;    
;    // process each pair
;    for (ix = 0; ix < 8; ix++)
;    {
;       uint8 format = 0;
;       uint8 group = ix / 2;
;       uint8 pair  = ix - 2 * group;
;       uint8 pairFormat = (groupFormat[3 - group] >> (4 * pair)) & 0x0f;
;       
;       if (((detect >> ix) & BIT0) != 0)
;       {
;          format = pairFormat | BIT7;
;       }
;       
;       if (dspAudio[ix] != format)
;       {
;          dspAudio[ix] = format;
;          change = 1;
;       }
;    }
; 
;    if (change)
;    {
;       reportParamValue(OID_DSP_AUDIO);
;    }
; } //Ali-Rem End */
; 
; /**
;  * DEBUG:  set the status of the Dolby decoder
;  */
; void setDolbyStatus(int value)
; {
	.dbline 454
;    // low bit is 1 for OK, 0 for error
;    uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
	sbrc R10,0
	rjmp L141
X63:
	ldi R20,1
	ldi R21,0
	xjmp L142
L141:
	ldi R20,32
	ldi R21,0
L142:
	mov R10,R20
	.dbline 456
;    
;    if (dolbyStatus != status)
	mov R2,R10
	clr R3
	lds R4,_dolbyStatus
	lds R5,_dolbyStatus+1
	cp R4,R2
	cpc R5,R3
	breq L143
X64:
	.dbline 457
;    {
	.dbline 458
;       dolbyStatus = status;
	clr R3
	sts _dolbyStatus+1,R3
	sts _dolbyStatus,R2
	.dbline 459
;       reportParamValue(OID_DOLBY_STATUS);
	ldi R16,3585
	ldi R17,14
	xcall _reportParamValue
	.dbline 460
;    }
L143:
	.dbline -2
L140:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r status 10 c
	.dbsym r value 10 I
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
	.dbline 475
; }
; 
; /**
;  * DEBUG:  set the status of the embedded audio
;  */
; /*void setEmbFormat(int value)
; {
;    if (embFormat != value)
;    {
;       embFormat = value;
;       reportParamValue(OID_EAUDIO_STATUS);
;    }
; }*/
; void setEmbFormat(uint32 value, uint8 groups)//, uint8 val1, uint8 val2, uint8 val3, uint8 val4)
; {
	.dbline 476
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
X65:
	lds R2,_embAudioGroups
	cp R2,R10
	breq L146
X66:
L148:
	.dbline 477
;    {
	.dbline 478
;       embAudioGroups = groups;
	sts _embAudioGroups,R10
	.dbline 479
; 	  embAudioFormat = value;
	ldd R2,y+1
	ldd R3,y+2
	ldd R4,y+3
	ldd R5,y+4
	sts _embAudioFormat+1,R3
	sts _embAudioFormat,R2
	sts _embAudioFormat+2+1,R5
	sts _embAudioFormat+2,R4
	.dbline 486
; //	  cprintf("REG30 = %02X\n", value & 0xFF);
; //	  cprintf("REG31 = %02X\n", ((value & 0xFF00)>>8));
; //	  cprintf("REG32 = %02X\n", ((value & 0xFF0000)>>16));
; //	  cprintf("REG33 = %02X\n", ((value & 0xFF000000)>>24));
; 	  
; 
;       reportParamValue(OID_EAUDIO_STATUS);
	ldi R16,3329
	ldi R17,13
	xcall _reportParamValue
	.dbline 487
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
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
_runStatus:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s runStatus _runStatus c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbfunc e getRunStatus _getRunStatus fI
	.even
_getRunStatus::
	.dbline -1
	.dbline 495
; }
; 
; /**
;  * return the run status 
;  */
; static uint8 runStatus = 2;
; int getRunStatus(void)
; {
	.dbline 496
;    return runStatus;
	lds R16,_runStatus
	clr R17
	.dbline -2
L149:
	.dbline 0 ; func end
	ret
	.dbend
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
_sdoFormat:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbsym s sdoFormat _sdoFormat i
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\sigstat.c
	.dbfunc e getSdoFormat _getSdoFormat fI
	.even
_getSdoFormat::
	.dbline -1
	.dbline 519
; }
; 
; /** set the run status */
; /* Ali-Rem Start void setRunStatus(int value)
; {
;    if (value < 2)
;       value = 0;
;    else
;       value = 2;
;       
;    if (value != runStatus)
;    {
;       runStatus = value;
;       reportParamValue(OID_RUN_STATUS);
;    }
; } //Ali-Rem End */
; 
; /**
;  * return the SDO format 
;  */
; static uint16 sdoFormat = 0;
; int getSdoFormat(void)
; {
	.dbline 520
;    return sdoFormat;
	lds R16,_sdoFormat
	lds R17,_sdoFormat+1
	.dbline -2
L150:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsStatus _getDtsStatus fI
	.even
_getDtsStatus::
	.dbline -1
	.dbline 540
; }
; 
; /** 
;  * set the SDO format 
;  */
; /* Ali-Rem Start void setSdoFormat(int value)
; {
;    if (value != sdoFormat)
;    {
;       sdoFormat = value;
;       reportParamValue(OID_SDO_FORMAT);
;    }
; } //Ali-Rem End */
; 
; //Ali-Add Start
; /**
;  * return the status of the DTS Card
;  */
; int getDtsStatus(void)
; {
	.dbline 541
;    return dtsStatus;
	lds R16,_dtsStatus
	lds R17,_dtsStatus+1
	.dbline -2
L151:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsModelNo _getDtsModelNo fI
;            mod -> y+0
	.even
_getDtsModelNo::
	sbiw R28,2
	.dbline -1
	.dbline 548
; }
; 
; /**
;  * return the DTS card model number
;  */
; int getDtsModelNo(void)
; {
	.dbline 549
;    unsigned short mod = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 551
; 
;    if (Get_ModelNumber(0x00, &mod))
	movw R18,R28
	clr R16
	xcall _Get_ModelNumber
	cpi R16,0
	cpc R16,R17
	breq L153
X67:
	.dbline 552
;       dtsModelNo = mod;
	ldd R2,y+0
	ldd R3,y+1
	sts _dtsModelNo+1,R3
	sts _dtsModelNo,R2
	xjmp L154
L153:
	.dbline 554
;    else
;       dtsModelNo = 0;
	clr R2
	clr R3
	sts _dtsModelNo+1,R3
	sts _dtsModelNo,R2
L154:
	.dbline 556
; 
;    return dtsModelNo;
	lds R16,_dtsModelNo
	lds R17,_dtsModelNo+1
	.dbline -2
L152:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbsym l mod 0 s
	.dbend
	.dbfunc e getDtsSerialNo _getDtsSerialNo fL
;            ser -> y+0
	.even
_getDtsSerialNo::
	st -y,R10
	st -y,R11
	sbiw R28,4
	.dbline -1
	.dbline 563
; }   
; 
; /**
;  * return the DTS card serial number
;  */
; int32 getDtsSerialNo(void)
; {
	.dbline 564
;    unsigned long ser = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+0,R24
	std y+1,R25
	std y+2,R26
	std y+3,R27
	.dbline 566
; 
;    if (Get_SerialNumber (0x00, &ser))
	movw R18,R28
	clr R16
	xcall _Get_SerialNumber
	cpi R16,0
	cpc R16,R17
	breq L156
X68:
	.dbline 567
;       dtsSerialNo = ser; 
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _dtsSerialNo+1,R3
	sts _dtsSerialNo,R2
	sts _dtsSerialNo+2+1,R5
	sts _dtsSerialNo+2,R4
	xjmp L157
L156:
	.dbline 569
;    else
;       dtsSerialNo = 0; 
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _dtsSerialNo+1,R25
	sts _dtsSerialNo,R24
	sts _dtsSerialNo+2+1,R27
	sts _dtsSerialNo+2,R26
L157:
	.dbline 571
; 
;    return dtsSerialNo;
	lds R18,_dtsSerialNo+2
	lds R19,_dtsSerialNo+2+1
	lds R16,_dtsSerialNo
	lds R17,_dtsSerialNo+1
	.dbline -2
L155:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l ser 0 l
	.dbend
	.dbfunc e getDtsHardwareRevString _getDtsHardwareRevString fpc
;           hard -> y+6
;         buffer -> R10,R11
	.even
_getDtsHardwareRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 578
; }   
; 
; /**
;  * return the DTS card hardware revision
;  */
; char* getDtsHardwareRevString(char* buffer)
; {
	.dbline 579
;    unsigned int hard = 0;
	clr R2
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 581
; 
;    if (Get_HardwareREV (0x00, &hard))
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	clr R16
	xcall _Get_HardwareREV
	cpi R16,0
	cpc R16,R17
	breq L159
X69:
	.dbline 582
;    {
	.dbline 583
;       dtsHardRevMaj = (hard & 0x00FF);
	ldd R24,y+6
	ldd R25,y+7
	andi R25,0
	sts _dtsHardRevMaj,R24
	.dbline 584
; 	  dtsHardRevMin = (hard & 0xFF00) >> 8;
	ldd R24,y+6
	ldd R25,y+7
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _dtsHardRevMin,R2
	.dbline 585
;    }
	xjmp L160
L159:
	.dbline 587
;    else
;    {
	.dbline 588
;       dtsHardRevMaj = 0;
	clr R2
	sts _dtsHardRevMaj,R2
	.dbline 589
; 	  dtsHardRevMin = 0;
	sts _dtsHardRevMin,R2
	.dbline 590
;    }
L160:
	.dbline 592
;    
;    if (buffer != NULL)
	tst R10
	brne X70
	tst R11
	breq L161
X70:
	.dbline 593
;       csprintf(buffer, "%d.%02d%S", dtsHardRevMaj, dtsHardRevMin, "");
	ldi R24,<L100
	ldi R25,>L100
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
	ldi R18,<L163
	ldi R19,>L163
	movw R16,R10
	xcall _csprintf
L161:
	.dbline 595
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L158:
	.dbline 0 ; func end
	adiw R28,8
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l hard 6 i
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getDtsFirmwareRevString _getDtsFirmwareRevString fpc
;           firm -> y+8
;         buffer -> R10,R11
	.even
_getDtsFirmwareRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,12
	.dbline -1
	.dbline 602
; }   
; 
; /**
;  * return the DTS card firmware revision
;  */
; char* getDtsFirmwareRevString(char* buffer)
; {
	.dbline 603
;    unsigned long firm = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+8,R24
	std y+9,R25
	std y+10,R26
	std y+11,R27
	.dbline 605
; 
;    if (Get_FirmwareREV (0x00, &firm))
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	clr R16
	xcall _Get_FirmwareREV
	cpi R16,0
	cpc R16,R17
	breq L165
X71:
	.dbline 606
;    {
	.dbline 607
;       dtsFirmRevMaj = (firm & 0x000000FF);
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	sts _dtsFirmRevMaj,R2
	.dbline 608
;       dtsFirmRevMin = (firm & 0x0000FF00) >> 8;
	ldi R24,0
	ldi R25,255
	ldi R26,0
	ldi R27,0
	ldd R16,y+8
	ldd R17,y+9
	ldd R18,y+10
	ldd R19,y+11
	and R16,R24
	and R17,R25
	and R18,R26
	and R19,R27
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall lsr32
	sts _dtsFirmRevMin,R16
	.dbline 609
;       dtsFirmRevRel = (firm & 0x00FF0000) >> 16; 
	ldi R24,0
	ldi R25,0
	ldi R26,255
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	movw R2,R4
	clr R4
	clr R5
	sts _dtsFirmRevRel,R2
	.dbline 610
;    }
	xjmp L166
L165:
	.dbline 612
;    else
;    {
	.dbline 613
;       dtsFirmRevMaj = 0;
	clr R2
	sts _dtsFirmRevMaj,R2
	.dbline 614
;       dtsFirmRevMin = 0;
	sts _dtsFirmRevMin,R2
	.dbline 615
;       dtsFirmRevRel = 0; 
	sts _dtsFirmRevRel,R2
	.dbline 616
;    }
L166:
	.dbline 618
; 
;    if (buffer != NULL)
	tst R10
	brne X72
	tst R11
	breq L167
X72:
	.dbline 619
;       csprintf(buffer, "%d.%02d.%02d%S", dtsFirmRevMaj, dtsFirmRevMin, dtsFirmRevRel,"");
	ldi R24,<L100
	ldi R25,>L100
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
	ldi R18,<L169
	ldi R19,>L169
	movw R16,R10
	xcall _csprintf
L167:
	.dbline 621
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L164:
	.dbline 0 ; func end
	adiw R28,12
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l firm 8 l
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getDtsAlgorithmRevString _getDtsAlgorithmRevString fpc
;            alg -> y+8
;         buffer -> R10,R11
	.even
_getDtsAlgorithmRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,12
	.dbline -1
	.dbline 628
; }
; 
; /**
;  * return the DTS card algorithm revision
;  */
; char* getDtsAlgorithmRevString(char* buffer)
; {
	.dbline 629
;    unsigned long alg = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+8,R24
	std y+9,R25
	std y+10,R26
	std y+11,R27
	.dbline 631
; 
;    if (Get_DTSAlgorithmREV (0x00, &alg))
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	clr R16
	xcall _Get_DTSAlgorithmREV
	cpi R16,0
	cpc R16,R17
	breq L171
X73:
	.dbline 632
;    {
	.dbline 633
;       dtsAlgRevMaj = (alg & 0x00000FF);
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	sts _dtsAlgRevMaj,R2
	.dbline 634
;       dtsAlgRevMin = (alg & 0x0000FF00) >> 8;
	ldi R24,0
	ldi R25,255
	ldi R26,0
	ldi R27,0
	ldd R16,y+8
	ldd R17,y+9
	ldd R18,y+10
	ldd R19,y+11
	and R16,R24
	and R17,R25
	and R18,R26
	and R19,R27
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall lsr32
	sts _dtsAlgRevMin,R16
	.dbline 635
;       dtsAlgRevRel = (alg & 0x00FF0000) >> 16;
	ldi R24,0
	ldi R25,0
	ldi R26,255
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	movw R2,R4
	clr R4
	clr R5
	sts _dtsAlgRevRel,R2
	.dbline 636
;    }
	xjmp L172
L171:
	.dbline 638
;    else
;    {
	.dbline 639
;       dtsAlgRevMaj = 0;
	clr R2
	sts _dtsAlgRevMaj,R2
	.dbline 640
;       dtsAlgRevMin = 0;
	sts _dtsAlgRevMin,R2
	.dbline 641
;       dtsAlgRevRel = 0;
	sts _dtsAlgRevRel,R2
	.dbline 642
;    }
L172:
	.dbline 644
;    
;    if (buffer != NULL)
	tst R10
	brne X74
	tst R11
	breq L173
X74:
	.dbline 645
;       csprintf(buffer, "%d.%02d.%02d%S", dtsAlgRevMaj, dtsAlgRevMin, dtsAlgRevRel,"");
	ldi R24,<L100
	ldi R25,>L100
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
	ldi R18,<L169
	ldi R19,>L169
	movw R16,R10
	xcall _csprintf
L173:
	.dbline 647
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L170:
	.dbline 0 ; func end
	adiw R28,12
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l alg 8 l
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e setDtsStatus _setDtsStatus fV
;         status -> R20
;          value -> R10,R11
	.even
_setDtsStatus::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 654
; }
; 
; /**
;  * updates the status of dts card
;  */
; void setDtsStatus(int value)
; {
	.dbline 658
;    // low bit is 1 for OK, 0 for error
; //   uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
;    uint8 status;
;    if (value & BIT0)
	sbrs R10,0
	rjmp L176
X75:
	.dbline 659
;    {
	.dbline 675
; /*      unsigned long temp = 0;
; 	  
; 	  if (Get_MMR_Mode(0x04, &temp))
; 	  {
;          cprintf("Mode = %d\n",temp);
; 	     if (temp == 0)
; 		    status = BIT1;
; 	     else if (temp == 1)
; 		    status = BIT2;
; 	     else if (temp == 2)
; 		    status = BIT3;
; 		 else
; 		    status = BIT0;
;       }
; 	  else */
; 	     status = BIT4;
	ldi R20,16
	.dbline 676
;    }
	xjmp L177
L176:
	.dbline 678
;    else
;    {
	.dbline 679
;       status = BIT0; 
	ldi R20,1
	.dbline 680
;    }
L177:
	.dbline 682
;    
;    if (dtsStatus != status)
	mov R2,R20
	clr R3
	lds R4,_dtsStatus
	lds R5,_dtsStatus+1
	cp R4,R2
	cpc R5,R3
	breq L178
X76:
	.dbline 683
;    {
	.dbline 684
;       dtsStatus = status;
	clr R3
	sts _dtsStatus+1,R3
	sts _dtsStatus,R2
	.dbline 685
;       reportParamValue(OID_DTS_STATUS);
	ldi R16,3841
	ldi R17,15
	xcall _reportParamValue
	.dbline 686
;    }
L178:
	.dbline -2
L175:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r status 20 c
	.dbsym r value 10 I
	.dbend
	.area lit(rom, con, rel)
L169:
	.byte 37,'d,46,37,48,50,'d,46,37,48,50,'d,37,'S,0
L163:
	.byte 37,'d,46,37,48,50,'d,37,'S,0
L139:
	.byte 37,48,50,'x,0
L100:
	.byte 0
L99:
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
; //Ali-Add End
