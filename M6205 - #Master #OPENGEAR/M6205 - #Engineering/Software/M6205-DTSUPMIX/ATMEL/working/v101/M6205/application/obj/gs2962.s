	.module gs2962.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\gs2962.c
	.dbfunc e gs2962Write _gs2962Write fV
;           data -> R12,R13
;           addr -> R10,R11
	.even
_gs2962Write::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 67
; /*******************************************************************************
;  * FILENAME:
;  *    gs2962.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Gennum Serial Peripheral Interface to GS2962 Serializer.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (19 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include "gs2962.h"
; #include "gspi.h"
; #include "bits.h"
; 
; // this is the device ID for gspi functions
; #define GS2962_SELECT  0x02    
; 
; // important GS2962 registers - GSS = GS serializer
; #define GSS_IOPROC          0x00  // I/O processing control
; #define GSS_DATA_FORMAT     0x04  // data format register
; 
; #define GSS_352M_OUT1_21    0x0A  // SMPTE 352M packet for stream 1 output
; #define GSS_352M_OUT1_43    0x0B
; #define GSS_352M_OUT2_21    0x0C  // SMPTE 352M packet for stream 2 output
; #define GSS_352M_OUT2_43    0x0D
; 
; #define GSS_352M_IN1_21     0x0E  // SMPTE 352M packet from stream 1 input
; #define GSS_352M_IN1_43     0x0F
; #define GSS_352M_IN2_21     0x10  // SMPTE 352M packet from stream 2 input
; #define GSS_352M_IN2_43     0x11
; 
; #define GSS_TOTAL_LINES     0x12  // Total lines per frame
; #define GSS_TOTAL_WORDS     0x13  // Total words per line
; #define GSS_ACTIVE_WORDS    0x14  // Active words per line
; #define GSS_ACTIVE_LINES    0x15  // Active lines per frame
; 
; // SMPTE 352M frame rate
; #define SMPTE352_50     0x0900
; #define SMPTE352_60     0x0B00
; #define SMPTE352_5994   0x0A00
; 
; //Ali-Add Start
; #define SMPTE352_BYTE1_A   	  0x0089
; #define SMPTE352_BYTE2_A   	  0xC000
; #define SMPTE352_BYTE3_A   	  0x0000 
; #define SMPTE352_BYTE4_A   	  0x0100
; #define SMPTE352_BYTE1_B   	  0x008A
; #define SMPTE352_BYTE2_B   	  0x4000 
; #define SMPTE352_BYTE3_B   	  0x0000 
; #define SMPTE352_BYTE4_B_1	  0x0100
; #define SMPTE352_BYTE4_B_2    0x4100
; //ALi-Add End
; 
; /**
;  *  write a 16-bit word to the gs2962.
;  *
;  *  Params:
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void gs2962Write(uint16 addr, uint16 data)
; {
	.dbline 68
;    gspiWrite(GS2962_SELECT, addr, data);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _gspiWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r data 12 i
	.dbsym r addr 10 i
	.dbend
	.dbfunc e gs2962Read _gs2962Read fi
;           addr -> R10,R11
	.even
_gs2962Read::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 81
; }
; 
; /**
;  *  read a 16-bit word from the gs2962.
;  *
;  *  Params:
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified address
;  */
; uint16 gs2962Read(uint16 addr)
; {
	.dbline 82
;    return gspiRead(GS2962_SELECT, addr);
	movw R18,R10
	ldi R16,2
	xcall _gspiRead
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r addr 10 i
	.dbend
	.dbfunc e gs2962Init _gs2962Init fV
	.even
_gs2962Init::
	.dbline -1
	.dbline 89
; }
; 
; /**
;  *  Initialize the GS2962 registers on startup
;  */
; void gs2962Init(void)
; {
	.dbline 91
;    // add any necessary inits here
;    gs2962Write(GSS_IOPROC, 0x0240);
	ldi R18,576
	ldi R19,2
	clr R16
	clr R17
	xcall _gs2962Write
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e gs2962Set3GLevel _gs2962Set3GLevel fV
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
;      frameRate -> R20,R21
;         regval -> R12,R13
;        outputB -> R10
;           info -> R22,R23
	.even
_gs2962Set3GLevel::
	xcall push_xgsetF03C
	mov R10,R18
	movw R22,R16
	.dbline -1
	.dbline 98
; }
; 
; /**
;  * Set the 3G output level and export the correct SMPTE 352M packet
;  */
; void gs2962Set3GLevel(VidInfo *info, boolean outputB)
; {
	.dbline 99
;    uint16 regval = gs2962Read(GSS_IOPROC);
	clr R16
	clr R17
	xcall _gs2962Read
	movw R12,R16
	.dbline 101
;    
;    if (info->standard == LOCK_3GA ||
	movw R30,R22
	ldd R2,z+0
	clr R3
	mov R24,R2
	cpi R24,3
	breq L7
X0:
	cpi R24,4
	breq X5
	xjmp L5
X5:
X1:
L7:
	.dbline 103
;        info->standard == LOCK_3GB)
;    {
	.dbline 104
;       uint16 frameRate = SMPTE352_50;
	ldi R20,2304
	ldi R21,9
	.dbline 105
;       if (info->format == GEN_1080P60) 
	movw R30,R22
	ldd R24,z+1
	cpi R24,43
	brne L8
X2:
	.dbline 106
;          frameRate = (info->mValue == M_1001 ? SMPTE352_5994 : SMPTE352_60);
	ldd R24,z+2
	cpi R24,1
	brne L10
X3:
	ldi R22,2560
	ldi R23,10
	xjmp L11
L10:
	ldi R22,2816
	ldi R23,11
L11:
	movw R20,R22
L8:
	.dbline 108
;          
;       if (outputB)
	tst R10
	breq L12
X4:
	.dbline 109
;       {
	.dbline 121
; /* Ali-Rem Start         // enable conversion to level B
;          gs2962Write(GSS_IOPROC, 0x0000);
;          // output level B SMPTE 352M packet
;          gs2962Write(GSS_352M_OUT1_21, 0xC08A | frameRate);
;          gs2962Write(GSS_352M_OUT1_43, 0x0180);
;          gs2962Write(GSS_352M_OUT2_21, 0xC08A | frameRate);
;          gs2962Write(GSS_352M_OUT2_43, 0x4180); // Ali-Rem End */
; 
; //Ali-Add Start
;          // enable conversion to level B
; //         gs2962Write(GSS_IOPROC, 0x0000);
;          gs2962Write(GSS_IOPROC, 0x0060); //Disable VPID
	ldi R18,96
	ldi R19,0
	clr R16
	clr R17
	xcall _gs2962Write
	.dbline 123
;          // output level B SMPTE 352M packet
;          gs2962Write(GSS_352M_OUT1_21, SMPTE352_BYTE2_B | SMPTE352_BYTE1_B | frameRate);
	movw R18,R20
	ori R18,138
	ori R19,64
	ldi R16,10
	ldi R17,0
	xcall _gs2962Write
	.dbline 124
;          gs2962Write(GSS_352M_OUT1_43, SMPTE352_BYTE4_B_1 | SMPTE352_BYTE3_B);
	ldi R18,256
	ldi R19,1
	ldi R16,11
	ldi R17,0
	xcall _gs2962Write
	.dbline 125
;          gs2962Write(GSS_352M_OUT2_21, SMPTE352_BYTE2_B | SMPTE352_BYTE1_B | frameRate);
	movw R18,R20
	ori R18,138
	ori R19,64
	ldi R16,12
	ldi R17,0
	xcall _gs2962Write
	.dbline 126
;          gs2962Write(GSS_352M_OUT2_43, SMPTE352_BYTE4_B_2 | SMPTE352_BYTE3_B);
	ldi R18,16640
	ldi R19,65
	ldi R16,13
	ldi R17,0
	xcall _gs2962Write
	.dbline 128
; //Ali-Add End
;       }
	xjmp L6
L12:
	.dbline 130
;       else
;       {
	.dbline 141
; /*Ali-Rem Start         // output as level A (disable conversion to B)
;          gs2962Write(GSS_IOPROC, 0x0200);
;          // output level A SMPTE 352M packet
;          gs2962Write(GSS_352M_OUT1_21, 0xC089 | frameRate);
;          gs2962Write(GSS_352M_OUT1_43, 0x0180);
;          gs2962Write(GSS_352M_OUT2_21, 0x0000);
;          gs2962Write(GSS_352M_OUT2_43, 0x0000); //Ali-Rem End */
; 
; //Ali-Add Start
;          // output level A SMPTE 352M packet
;          gs2962Write(GSS_352M_OUT1_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
	movw R18,R20
	ori R18,137
	ori R19,192
	ldi R16,10
	ldi R17,0
	xcall _gs2962Write
	.dbline 142
;          gs2962Write(GSS_352M_OUT1_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
	ldi R18,256
	ldi R19,1
	ldi R16,11
	ldi R17,0
	xcall _gs2962Write
	.dbline 143
;          gs2962Write(GSS_352M_OUT2_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
	movw R18,R20
	ori R18,137
	ori R19,192
	ldi R16,12
	ldi R17,0
	xcall _gs2962Write
	.dbline 144
;          gs2962Write(GSS_352M_OUT2_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
	ldi R18,256
	ldi R19,1
	ldi R16,13
	ldi R17,0
	xcall _gs2962Write
	.dbline 146
;          // output as level A (disable conversion to B)
;          gs2962Write(GSS_IOPROC, 0x0240);
	ldi R18,576
	ldi R19,2
	clr R16
	clr R17
	xcall _gs2962Write
	.dbline 149
; //         gs2962Write(GSS_IOPROC, 0x0260); //Disable VPID
; //Ali-Add End
;       }
	.dbline 150
;    }
	xjmp L6
L5:
	.dbline 152
;    else
;    {
	.dbline 154
;       // SD/HD - output as is and do not add SMPTE 352M packet
;       gs2962Write(GSS_IOPROC, 0x0240);
	ldi R18,576
	ldi R19,2
	clr R16
	clr R17
	xcall _gs2962Write
	.dbline 155
;       gs2962Write(GSS_352M_OUT1_21, 0x0000);
	clr R18
	clr R19
	ldi R16,10
	ldi R17,0
	xcall _gs2962Write
	.dbline 156
;       gs2962Write(GSS_352M_OUT1_43, 0x0000);
	clr R18
	clr R19
	ldi R16,11
	ldi R17,0
	xcall _gs2962Write
	.dbline 157
;       gs2962Write(GSS_352M_OUT2_21, 0x0000);
	clr R18
	clr R19
	ldi R16,12
	ldi R17,0
	xcall _gs2962Write
	.dbline 158
;       gs2962Write(GSS_352M_OUT2_43, 0x0000);
	clr R18
	clr R19
	ldi R16,13
	ldi R17,0
	xcall _gs2962Write
	.dbline 159
;    }
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r frameRate 20 i
	.dbsym r regval 12 i
	.dbsym r outputB 10 c
	.dbsym r info 22 pS[_VidInfo]
	.dbend
; }
; 
