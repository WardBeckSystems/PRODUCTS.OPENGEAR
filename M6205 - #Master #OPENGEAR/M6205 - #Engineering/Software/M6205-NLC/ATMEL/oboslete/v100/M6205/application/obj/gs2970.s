	.module gs2970.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\gs2970.c
	.dbfunc e gs2970Write _gs2970Write fV
;           data -> R12,R13
;           addr -> R10,R11
	.even
_gs2970Write::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 82
; /*******************************************************************************
;  * FILENAME:
;  *    gs2970.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Gennum Serial Peripheral Interface to GS2970 Deserializer.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (19 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include "gs2970.h"
; #include "gspi.h"
; #include "bits.h"
; 
; // this is the device ID for gspi functions
; #define GS2970_SELECT  0x01
; 
; // important GS2970 registers - GSR = GS receiver
; #define GSR_IOPROC_1        0x00  // I/O processing control
; #define GSR_IOPROC_2        0x01
; #define GSR_DATA_FORMAT_DS1 0x06  // Video format for stream 1
; #define GSR_DATA_FORMAT_DS2 0x07  // Video format for stream 2
; #define GSR_IOCONFIG_1      0x08  // configures STAT[2:0]
; #define GSR_IOCONFIG_2      0x09  // configures STAT[5:3]
; 
; //Ali-Add Start
; #define GSR_ANC_CONTROL		0x0A
; #define GSR_ANC_TYPE1_AP1	0x0F
; #define GSR_ANC_TYPE1_AP2	0x14
; //Ali-Add End
; 
; #define GSR_352M_DS1_21     0x19  // SMPTE 352M packet from stream 1
; #define GSR_352M_DS1_43     0x1A
; #define GSR_352M_DS2_21     0x1B  // SMPTE 352M packet from stream 2
; #define GSR_352M_DS3_43     0x1C
; #define GSR_352M_INS_21     0x1D  // SMPTE 352M packet to be inserted after B/A
; #define GSR_352M_INS_43     0x1E
; 
; #define GSR_ACTIVE_WORDS    0x1F  // Active words per line
; #define GSR_TOTAL_WORDS     0x20  // Total words per line
; #define GSR_TOTAL_LINES     0x21  // Total lines per frame
; #define GSR_RASTER_TIMING   0x22  // Timing plus active lines per field
; 
; // STAT configuration register and values
; #define IO_CONFIG2   0x0009
; #define RATE_DET_0   0x000B
; #define RATE_DET_1   0x000C
; #define PLL_LOCKED   0x0003
; 
; //Ali-Add Start
; #define SMPTE352_50           0x0900
; #define SMPTE352_60     	  0x0B00
; #define SMPTE352_5994   	  0x0A00
; 
; #define SMPTE352_BYTE1_A   	  0x0089
; #define SMPTE352_BYTE2_A   	  0xC000
; #define SMPTE352_BYTE3_A   	  0x0000 
; #define SMPTE352_BYTE4_A   	  0x0100
; #define SMPTE352_BYTE1_B   	  0x008A
; #define SMPTE352_BYTE2_B   	  0x4000 
; #define SMPTE352_BYTE3_B   	  0x0000 
; #define SMPTE352_BYTE4_B_1	  0x0100
; #define SMPTE352_BYTE4_B_2    0x4100
; 
; #define SMPTE352_DID		  0x4100
; #define SMPTE352_SDID		  0x0001
; //ALi-Add End
; 
; /**
;  *  write a 16-bit word to the gs2970.
;  *
;  *  Params:
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void gs2970Write(uint16 addr, uint16 data)
; {
	.dbline 83
;    gspiWrite(GS2970_SELECT, addr, data);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _gspiWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r data 12 i
	.dbsym r addr 10 i
	.dbend
	.dbfunc e gs2970Read _gs2970Read fi
;           addr -> R10,R11
	.even
_gs2970Read::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 96
; }
; 
; /**
;  *  read a 16-bit word from the gs2970.
;  *
;  *  Params:
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified address
;  */
; uint16 gs2970Read(uint16 addr)
; {
	.dbline 97
;    return gspiRead(GS2970_SELECT, addr);
	movw R18,R10
	ldi R16,1
	xcall _gspiRead
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r addr 10 i
	.dbend
	.dbfunc e gs2970Init _gs2970Init fV
	.even
_gs2970Init::
	.dbline -1
	.dbline 104
; }
; 
; /**
;  *  Initialize the GS2970 registers on startup
;  */
; void gs2970Init(void)
; {
	.dbline 109
;    // clear ioproc_2 bit 8 to enable conversion of level B to level A
;    // set ioproc_2 bit 10 to inhibit insertion of SMPTE 352M packets
; //   gs2970Write(GSR_IOPROC_2, 0x0400);
;    // output RATE_DET[1:0] on STAT[5:4] and LOCKED on STAT[3] 
;    gs2970Write(GSR_IOCONFIG_2, 
	ldi R18,12643
	ldi R19,49
	ldi R16,9
	ldi R17,0
	xcall _gs2970Write
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s isSdiFormat _isSdiFormat fc
;         regval -> R16,R17
	.even
_isSdiFormat:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 117
;               (RATE_DET_1 << 10) | (RATE_DET_0 << 5) | PLL_LOCKED);
; }
; 
; /**
;  *  check video standard register to see if video is SDI
;  */
; static boolean isSdiFormat(uint16 regval)
; {
	.dbline 118
;    return (regval & 0xFF) == 0x66; 
	movw R24,R16
	andi R25,0
	cpi R24,102
	ldi R30,0
	cpc R25,R30
	brne L5
X0:
	ldi R20,1
	ldi R21,0
	xjmp L6
L5:
	clr R20
	clr R21
L6:
	mov R16,R20
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r regval 16 i
	.dbend
	.dbfunc e gs2970ReadVidInfo _gs2970ReadVidInfo fV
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
;       standard -> <dead>
;          reg07 -> R12,R13
;        rateSel -> R14
;         locked -> R10
;          reg06 -> R10,R11
;          reg22 -> R22,R23
;           info -> R20,R21
	.even
_gs2970ReadVidInfo::
	xcall push_xgsetF0FC
	movw R20,R16
	.dbline -1
	.dbline 128
; }
; 
; /**
;  *  read the video info into the structure provided.
;  *
;  *  Params:
;  *     info  - structure to store the data
;  */
; void gs2970ReadVidInfo(VidInfo *info)
; {
	.dbline 136
;    uint16 reg06;  // register 06h: DATA_FORMAT_DS1 - format for stream 1
;    uint16 reg07;  // register 07h: DATA_FORMAT_DS2 - format for stream 2
;    uint16 reg22;  // register 22h: RASTER_STRUC_4 - data rate, etc.
;    uint8  standard;
;    uint8  rateSel;
;    uint8  locked;
; 
;    if (info == NULL)
	cpi R20,0
	cpc R20,R21
	brne L8
X1:
	.dbline 137
;       return;
	xjmp L7
L8:
	.dbline 139
;    
;    reg22  =  gs2970Read(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970Read
	movw R22,R16
	.dbline 140
;    locked = (reg22 & BIT12 ? 1 : 0);
	sbrs R17,4
	rjmp L10
X2:
	ldi R24,1
	ldi R25,0
	movw R10,R24
	xjmp L11
L10:
	clr R10
	clr R11
L11:
	.dbline 142
; 
;    if (locked)
	tst R10
	brne X14
	xjmp L12
X14:
X3:
	.dbline 143
;    {
	.dbline 144
;       reg06 = gs2970Read(GSR_DATA_FORMAT_DS1);
	ldi R16,6
	ldi R17,0
	xcall _gs2970Read
	movw R10,R16
	.dbline 145
;       reg07 = gs2970Read(GSR_DATA_FORMAT_DS2);
	ldi R16,7
	ldi R17,0
	xcall _gs2970Read
	movw R12,R16
	.dbline 147
;       
;       rateSel = (reg22 >> 14) & 0x03;
	ldi R18,14
	ldi R19,0
	movw R16,R22
	xcall lsr16
	movw R24,R16
	andi R24,3
	andi R25,0
	mov R14,R24
	.dbline 149
;       
;       if (rateSel == 0)
	tst R24
	brne L14
X4:
	.dbline 150
;          info->standard = LOCK_HD;  
	ldi R24,2
	movw R30,R20
	std z+0,R24
	xjmp L15
L14:
	.dbline 151
;       else if (rateSel == 2)
	mov R24,R14
	cpi R24,2
	brne L16
X5:
	.dbline 152
;          info->standard = LOCK_3GA;  
	ldi R24,3
	movw R30,R20
	std z+0,R24
	xjmp L17
L16:
	.dbline 154
;       else 
;          info->standard = LOCK_SD;  
	ldi R24,1
	movw R30,R20
	std z+0,R24
L17:
L15:
	.dbline 156
; 
;       info->mValue     = (reg22 & BIT13 ? M_1001 : M_1000);
	sbrs R23,5
	rjmp L18
X6:
	ldi R24,1
	ldi R25,0
	movw R14,R24
	xjmp L19
L18:
	clr R14
	clr R15
L19:
	movw R30,R20
	std z+2,R14
	.dbline 157
;       info->interlaced = (reg22 & BIT11 ? INTERLACED : PROGRESSIVE);
	sbrs R23,3
	rjmp L20
X7:
	ldi R24,1
	ldi R25,0
	movw R14,R24
	xjmp L21
L20:
	clr R14
	clr R15
L21:
	movw R30,R20
	std z+3,R14
	.dbline 159
; 
;       info->format = (reg06 >> 8) & 0x3F;
	movw R24,R10
	mov R24,R25
	clr R25
	andi R24,63
	andi R25,0
	std z+1,R24
	.dbline 160
;       info->activeWords = gs2970Read(GSR_ACTIVE_WORDS) & 0x3FFF;
	ldi R16,31
	ldi R17,0
	xcall _gs2970Read
	movw R14,R16
	movw R24,R14
	andi R25,63
	movw R30,R20
	std z+5,R25
	std z+4,R24
	.dbline 161
;       info->totalWords  = gs2970Read(GSR_TOTAL_WORDS) & 0x3FFF;
	ldi R16,32
	ldi R17,0
	xcall _gs2970Read
	movw R14,R16
	movw R24,R14
	andi R25,63
	movw R30,R20
	std z+7,R25
	std z+6,R24
	.dbline 162
;       info->activeLines = reg22 & 0x07FF;
	movw R24,R22
	andi R25,7
	std z+9,R25
	std z+8,R24
	.dbline 163
;       info->totalLines  = gs2970Read(GSR_TOTAL_LINES) & 0x07FF;
	ldi R16,33
	ldi R17,0
	xcall _gs2970Read
	movw R22,R16
	movw R24,R22
	andi R25,7
	movw R30,R20
	std z+11,R25
	std z+10,R24
	.dbline 166
;       
;       // check for 3G level B
;       if ((info->standard == LOCK_3GA) && (reg06 == reg07) &&
	ldd R24,z+0
	cpi R24,3
	breq X15
	xjmp L13
X15:
X8:
	cp R10,R12
	cpc R11,R13
	breq X16
	xjmp L13
X16:
X9:
	movw R16,R10
	xcall _isSdiFormat
	mov R10,R16
	tst R16
	brne X17
	xjmp L13
X17:
X10:
	.dbline 168
;            isSdiFormat(reg06))
;       {
	.dbline 169
;          info->standard = LOCK_3GB;
	ldi R24,4
	movw R30,R20
	std z+0,R24
	.dbline 171
;          // if it is reported as interlaced, mark as progressive
;          if (info->interlaced == INTERLACED)
	ldd R24,z+3
	cpi R24,1
	brne L24
X11:
	.dbline 172
;          {
	.dbline 173
;             info->interlaced = PROGRESSIVE;
	clr R2
	std z+3,R2
	.dbline 174
;             info->activeLines *= 2;
	movw R22,R30
	subi R22,248  ; offset = 8
	sbci R23,255
	movw R30,R22
	ldd R2,z+0
	ldd R3,z+1
	lsl R2
	rol R3
	std z+1,R3
	std z+0,R2
	.dbline 175
;          }
L24:
	.dbline 176
;          if (info->format == GEN_1080I60)
	movw R30,R20
	ldd R24,z+1
	cpi R24,10
	brne L26
X12:
	.dbline 177
;             info->format = GEN_1080P60;
	ldi R24,43
	std z+1,R24
	xjmp L13
L26:
	.dbline 178
;          else if (info->format == GEN_1080I50)
	movw R30,R20
	ldd R24,z+1
	cpi R24,12
	brne L13
X13:
	.dbline 179
;             info->format = GEN_1080P50;
	ldi R24,45
	std z+1,R24
	.dbline 180
;       }
	.dbline 181
;    }
	xjmp L13
L12:
	.dbline 183
;    else
;    {
	.dbline 184
;       info->standard = LOCK_NONE; 
	clr R2
	movw R30,R20
	std z+0,R2
	.dbline 185
;       info->format = 0;
	std z+1,R2
	.dbline 186
;       info->mValue = 0;
	std z+2,R2
	.dbline 187
;       info->interlaced = 0;    
	std z+3,R2
	.dbline 188
;       info->activeWords = 0;
	clr R3
	std z+5,R3
	std z+4,R2
	.dbline 189
;       info->totalWords = 0;
	std z+7,R3
	std z+6,R2
	.dbline 190
;       info->activeLines = 0;
	std z+9,R3
	std z+8,R2
	.dbline 191
;       info->totalLines = 0;
	std z+11,R3
	std z+10,R2
	.dbline 192
;    }
L13:
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym l standard 1 c
	.dbsym r reg07 12 i
	.dbsym r rateSel 14 c
	.dbsym r locked 10 c
	.dbsym r reg06 10 i
	.dbsym r reg22 22 i
	.dbsym r info 20 pS[_VidInfo]
	.dbend
	.dbfunc e gs2970SetPayloadID _gs2970SetPayloadID fV
;      frameRate -> R20,R21
;        outputA -> R10
;           info -> R22,R23
	.even
_gs2970SetPayloadID::
	xcall push_xgsetF00C
	mov R10,R18
	movw R22,R16
	.dbline -1
	.dbline 205
; }
; 
; /**
;  * Set the 352m payload identifier to be written on conversion from B to A
;  *
;  * Parameters:  outputA - if true, always convert B to A
;  *
;  * TODO:  this function is now poorly named
;  * TODO:  if we always want level A, can we just config the register to 0x0400 on boot?
;  * TODO:  deprecated... remove
;  */
; void gs2970SetPayloadID(VidInfo *info, boolean outputA)
; {
	.dbline 206
;    uint16 frameRate = SMPTE352_50;
	ldi R20,2304
	ldi R21,9
	.dbline 208
; 
;    if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
	movw R30,R22
	ldd R2,z+0
	clr R3
	mov R24,R2
	cpi R24,4
	breq L33
X18:
	cpi R24,3
	breq X23
	xjmp L31
X23:
X19:
L33:
	.dbline 209
;    {
	.dbline 210
;       if (outputA)
	tst R10
	brne X24
	xjmp L34
X24:
X20:
	.dbline 211
;       {
	.dbline 215
;          // convert to level A, but inhibit 352 insert
; //Ali-Rem         gs2970Write(GSR_IOPROC_2, 0x0400);
; //Ali-Add Start
;          if (info->format == GEN_1080P60) 
	movw R30,R22
	ldd R24,z+1
	cpi R24,43
	brne L36
X21:
	.dbline 216
;             frameRate = (info->mValue == M_1001 ? SMPTE352_5994 : SMPTE352_60);
	ldd R24,z+2
	cpi R24,1
	brne L38
X22:
	ldi R22,2560
	ldi R23,10
	xjmp L39
L38:
	ldi R22,2816
	ldi R23,11
L39:
	movw R20,R22
L36:
	.dbline 217
; 		 gs2970Write(GSR_352M_INS_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
	movw R18,R20
	ori R18,137
	ori R19,192
	ldi R16,29
	ldi R17,0
	xcall _gs2970Write
	.dbline 218
; 		 gs2970Write(GSR_352M_INS_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
	ldi R18,256
	ldi R19,1
	ldi R16,30
	ldi R17,0
	xcall _gs2970Write
	.dbline 219
;          gs2970Write(GSR_IOPROC_2, 0x0080);
	ldi R18,128
	ldi R19,0
	ldi R16,1
	ldi R17,0
	xcall _gs2970Write
	.dbline 220
; 		 gs2970Write(GSR_ANC_TYPE1_AP1, SMPTE352_DID | SMPTE352_SDID);
	ldi R18,16641
	ldi R19,65
	ldi R16,15
	ldi R17,0
	xcall _gs2970Write
	.dbline 221
; 		 gs2970Write(GSR_ANC_TYPE1_AP2, SMPTE352_DID | SMPTE352_SDID);
	ldi R18,16641
	ldi R19,65
	ldi R16,20
	ldi R17,0
	xcall _gs2970Write
	.dbline 222
; 		 gs2970Write(GSR_ANC_CONTROL, 0x0006);
	ldi R18,6
	ldi R19,0
	ldi R16,10
	ldi R17,0
	xcall _gs2970Write
	.dbline 225
; 		 		   
; //Ali-Add End
;       }
	xjmp L32
L34:
	.dbline 227
;       else
;       {
	.dbline 229
;          // leave as level B
;          gs2970Write(GSR_IOPROC_2, 0x0100);
	ldi R18,256
	ldi R19,1
	ldi R16,1
	ldi R17,0
	xcall _gs2970Write
	.dbline 230
;       }
	.dbline 231
;    }
	xjmp L32
L31:
	.dbline 233
;    else
;    {
	.dbline 235
;       // Gennum default value for this register
;       gs2970Write(GSR_IOPROC_2, 0x0100);
	ldi R18,256
	ldi R19,1
	ldi R16,1
	ldi R17,0
	xcall _gs2970Write
	.dbline 236
;    }
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r frameRate 20 i
	.dbsym r outputA 10 c
	.dbsym r info 22 pS[_VidInfo]
	.dbend
	.dbfunc e gs2970ReadHDAudioDetect _gs2970ReadHDAudioDetect fc
	.even
_gs2970ReadHDAudioDetect::
	.dbline -1
	.dbline 243
; }
; 
; /**
;  * read the HD audio detect register 
;  */
; uint8 gs2970ReadHDAudioDetect(void)
; {
	.dbline 244
;    return ((gs2970Read(0x202) >> 1) & 0x0F);
	ldi R16,514
	ldi R17,2
	xcall _gs2970Read
	lsr R17
	ror R16
	andi R16,15
	andi R17,0
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e gs2970ReadSDAudioDetect _gs2970ReadSDAudioDetect fc
	.even
_gs2970ReadSDAudioDetect::
	.dbline -1
	.dbline 251
; }
; 
; /**
;  * read the SD audio detect register 
;  */
; uint8 gs2970ReadSDAudioDetect(void)
; {
	.dbline 252
;    return ((gs2970Read(0x403) >> 4) & 0x0F);
	ldi R16,1027
	ldi R17,4
	xcall _gs2970Read
	lsr R17
	ror R16
	lsr R17
	ror R16
	lsr R17
	ror R16
	lsr R17
	ror R16
	andi R16,15
	andi R17,0
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; 
