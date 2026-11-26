	.module wbsutils.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
_goInReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
	.dbsym s goInReset _goInReset c
_wentInReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
	.dbsym s wentInReset _wentInReset c
_resetHappened:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
	.dbsym s resetHappened _resetHappened c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
	.dbfunc e resetAndInit _resetAndInit fV
;           temp -> R20
	.even
_resetAndInit::
	st -y,R20
	.dbline -1
	.dbline 67
; /*******************************************************************************
;  * FILENAME:
;  *    wbsutils.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    These are the functions added in WBS to the Project
;  *
;  * REVISION HISTORY:
;  *    Ali Sharifan (22 December 2010)
;  *       Created.
;  ******************************************************************************/
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "wbsutils.h"
; #include "apptask.h"
; #include "altera.h"
; #include "altspi.h"
; #include "bits.h"
; #include "cli.h"
; #include "cs8416.h"
; #include "dbmenus.h"
; #include "dboids.h"
; #include "dbparams.h"
; #include "gspi.h"
; #include "gs2962.h"
; #include "gs2970.h"
; #include "leds.h"
; #include "portcli.h"
; #include "settings.h"
; #include "sigstat.h"
; #include "tasklist.h"
; #include "util.h"
; #include "vidinfo.h"
; #include "boardtype.h"
; 
; #include "common/types.h"
; #include "common/upgrade.h"
; 
; #define ALTERA_RESET_CONSTANT       10
; #define DIP_PORT_SW1  PINA
; 
; #define YES 1
; #define NO  0
; 
; static uint8 goInReset = NO;
; static uint8 wentInReset = NO;
; static uint16 desReg;
; static uint16 serReg;
; static uint16 serLock;
; static uint16 desLock;
; static uint8 resetHappened = 1;
; 
; 
; /**
;  * This is the routine  for providing a reset signal
;  * for 10ms long which resets the whole FPGA core and
;  * daughter board(dolby or dts) and after that initializes
;  * all the components
;  */
; void resetAndInit(void)
; {
	.dbline 68
;    enableAltera();  //Make sure it is not reset
	xcall _enableAltera
	.dbline 69
;    waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 70
;    disableAltera(); //pull down reset
	xcall _disableAltera
	.dbline 71
;    waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 72
;    enableAltera();  //take it out of reset
	xcall _enableAltera
	.dbline 73
;    waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 74
;    alteraInitSpi();
	xcall _alteraInitSpi
	.dbline 77
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 79
;       // bring the GS2970 out of reset
;       uint8 temp = alteraRead(0x16);
	ldi R16,22
	xcall _alteraRead
	mov R20,R16
	.dbline 80
;       temp |= 0x10;
	ori R20,16
	.dbline 81
;       alteraWrite(0x16, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraWrite
	.dbline 82
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 85
; 
;       // bring the GS2962 out of reset
;       temp = alteraRead(0x14);
	ldi R16,20
	xcall _alteraRead
	mov R20,R16
	.dbline 86
;       temp |= 0x10;
	ori R20,16
	.dbline 87
;       alteraWrite(0x14, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraWrite
	.dbline 88
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 91
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraWrite(0x0d, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraWrite
	.dbline 92
;       alteraWrite(0x0d, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraWrite
	.dbline 93
;    }
	.dbline 96
; 
;    // init the LED registers
;    initLeds();
	xcall _initLeds
	.dbline 99
;    
;    // enable and initialize the audio receivers
;    cs8416Reset();
	xcall _cs8416Reset
	.dbline 100
;    cs8416Enable();
	xcall _cs8416Enable
	.dbline 101
;    cs8416Init(1);
	ldi R16,1
	xcall _cs8416Init
	.dbline 102
;    cs8416Init(2);
	ldi R16,2
	xcall _cs8416Init
	.dbline 105
; 
;    // initialize the deserializer and serializer
;    gs2970Init();
	xcall _gs2970Init
	.dbline 106
;    gs2962Init();
	xcall _gs2962Init
	.dbline 112
; 
; //   waitMillis(100);
; 
; //   initDtsBoard();
; 
;    resetHappened = 1;
	ldi R24,1
	sts _resetHappened,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbend
	.dbfunc e resetIfNewLock _resetIfNewLock fV
;     lockstatus -> R10
	.even
_resetIfNewLock::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 122
; }
; 
; 
; /**
;  * Checks the lock status, when acquires LOCK after
;  * a NO_LOCK situation, It resets the FPGA for 10mS
;  * then initializes everything
;  */
; void resetIfNewLock(uint8 lockstatus)
; {
	.dbline 123
;    if (goInReset == YES)
	lds R24,_goInReset
	cpi R24,1
	brne L3
X0:
	.dbline 124
;    {
	.dbline 125
;       if (!resetHappened)
	lds R2,_resetHappened
	tst R2
	brne L5
X1:
	.dbline 126
; 	  {
	.dbline 127
; 	     cprintf("resetIfNewLock\n");
	ldi R16,<L7
	ldi R17,>L7
	xcall _cprintf
	.dbline 128
;          resetAndInit();
	xcall _resetAndInit
	.dbline 129
; 	  }	 
L5:
	.dbline 130
; 	  goInReset = NO;
	clr R2
	sts _goInReset,R2
	.dbline 131
; 	  wentInReset = YES;
	ldi R24,1
	sts _wentInReset,R24
	.dbline 132
;    }
	xjmp L4
L3:
	.dbline 134
;    else
;    {
	.dbline 135
;       if (lockstatus == LOCK_NONE)
	tst R10
	brne L8
X2:
	.dbline 136
;       {
	.dbline 137
;           wentInReset = NO;
	clr R2
	sts _wentInReset,R2
	.dbline 138
; 	  }
	xjmp L9
L8:
	.dbline 139
;       else if (wentInReset == NO)
	lds R2,_wentInReset
	tst R2
	brne L10
X3:
	.dbline 140
; 	  {
	.dbline 141
; 		     goInReset = 1;
	ldi R24,1
	sts _goInReset,R24
	.dbline 142
; 	  }
L10:
L9:
	.dbline 143
;    }
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r lockstatus 10 c
	.dbend
	.dbfunc e serDesReset _serDesReset fV
	.even
_serDesReset::
	.dbline -1
	.dbline 164
; /*   if (lockstatus == LOCK_NONE)
;    {
;       goInReset = 1;
; 	  resetHappened = 0;
;    }
;    else
;    {
;       if (goInReset == 1)
; 	  {
; 	     goInReset = 0;	  
; 	     cprintf("resetIfNewLock\n");
;          resetAndInit();
; 	  }
;    }*/	  
; }    
; 
; /**
;  * Resetting and re-initializing Serializer and Deserializer 
;  */
; void serDesReset(void)
; {
	.dbline 165
;    if (!resetHappened)
	lds R2,_resetHappened
	tst R2
	brne L13
X4:
	.dbline 166
;    {
	.dbline 167
;       cprintf("serDesReset\n");
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline 168
;       resetAndInit();
	xcall _resetAndInit
	.dbline 169
;    }	  
L13:
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e set1001Flag _set1001Flag fV
;           dipS -> <dead>
;      timingReg -> R10,R11
;         timReg -> R20
	.even
_set1001Flag::
	xcall push_xgset300C
	.dbline -1
	.dbline 177
; }
; 
; /**
;  * Sends a flag to fpga whenever the frequency 
;  * is non-integer (divided by 1.001)
;  */
; void set1001Flag(void)
; {
	.dbline 179
;    uint16 timingReg;
;    uint8 timReg = 0;
	clr R20
	.dbline 182
;    uint8 dipS;
;     
;    timingReg = gs2970Read(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970Read
	movw R10,R16
	.dbline 183
;    if (timingReg & BIT13)
	sbrs R17,5
	rjmp L17
X5:
	.dbline 184
;       timReg &= ~BIT4;
	andi R20,239
	xjmp L18
L17:
	.dbline 186
;    else
;       timReg |= BIT4;
	ori R20,16
L18:
	.dbline 188
; 
;    alteraWrite(0x0D, timReg);
	mov R18,R20
	ldi R16,13
	xcall _alteraWrite
	.dbline -2
L16:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym l dipS 1 c
	.dbsym r timingReg 10 i
	.dbsym r timReg 20 c
	.dbend
	.dbfunc e set50Flag _set50Flag fV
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
;          reg10 -> R20
;           info -> R22,R23
	.even
_set50Flag::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 193
;    
; }
; 
; void set50Flag(VidInfo *info)
; {
	.dbline 196
;    uint8 reg10;
;    
;    if ( (info->format == GEN_1080P50) || 
	movw R30,R22
	ldd R2,z+1
	clr R3
	mov R24,R2
	cpi R24,45
	breq L25
X6:
	cpi R24,21
	breq L25
X7:
	cpi R24,12
	breq L25
X8:
	cpi R24,4
	breq L25
X9:
	cpi R24,5
	brne L20
X10:
L25:
	.dbline 202
;    	  	(info->format == GEN_1080I50X) || 
; 		(info->format == GEN_1080I50) || 
; 		(info->format == GEN_720P50) ||
;        	(info->format == GEN_720P50EM)
; 	  )     
;          {
	.dbline 203
; 		    reg10 = BIT3;
	ldi R20,8
	.dbline 204
; 		 }   
	xjmp L21
L20:
	.dbline 206
;    else
;       reg10 = 0;
	clr R20
L21:
	.dbline 209
; 
;    if (
;          (info->standard == LOCK_3GB) || 
	movw R30,R22
	ldd R2,z+0
	clr R3
	mov R24,R2
	cpi R24,4
	breq L28
X11:
	cpi R24,3
	brne L26
X12:
L28:
	.dbline 213
; 		 (info->standard == LOCK_3GA) //||
; //		 (info->format == GEN_1080P30) 
; 	  )
;          reg10 |= BIT4;
	ori R20,16
	xjmp L27
L26:
	.dbline 215
;    else 
;       reg10 &= ~BIT4;
	andi R20,239
L27:
	.dbline 217
; 	  
;    alteraWrite(0x10, reg10);
	mov R18,R20
	ldi R16,16
	xcall _alteraWrite
	.dbline -2
L19:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r reg10 20 c
	.dbsym r info 22 pS[_VidInfo]
	.dbend
	.dbfunc e aesGroupSelect _aesGroupSelect fV
;          reg17 -> R20
;           dip2 -> R10
	.even
_aesGroupSelect::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 222
; 	  
; }
; 
; void aesGroupSelect(void)
; {
	.dbline 226
;    uint8 dip2; 
;    uint8 reg17;
;    
;    dip2 = getSW2();
	xcall _getSW2
	mov R10,R16
	.dbline 227
;    if (dip2 & BIT7)
	sbrs R16,7
	rjmp L30
X13:
	.dbline 228
;       reg17 = BIT0;
	ldi R20,1
	xjmp L31
L30:
	.dbline 230
;    else 
;       reg17 = 0;
	clr R20
L31:
	.dbline 231
;    alteraWrite(0x17, reg17);	  
	mov R18,R20
	ldi R16,23
	xcall _alteraWrite
	.dbline -2
L29:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg17 20 c
	.dbsym r dip2 10 c
	.dbend
	.dbfunc e sdiFormatSelector _sdiFormatSelector fV
	.area  func_lit(rom, con, rel)
L52:
	.word `L41
	.word `L33
	.word `L38
	.word `L33
	.word `L39
	.word `L33
	.word `L37
	.word `L33
	.word `L36
	.word `L33
	.word `L48
	.word `L45
	.word `L47
	.word `L43
	.word `L33
	.word `L33
	.word `L42
	.word `L40
	.word `L33
	.word `L33
	.word `L50
	.word `L49
	.area text(rom, con, rel)
;          group -> R22
;           reg4 -> R20
;           info -> R22,R23
	.even
_sdiFormatSelector::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 239
; }
; 
; /**
;  * sends SDI format to fpga to be used
;  * in embedding core
;  */
; void sdiFormatSelector(VidInfo *info)
; {
	.dbline 240
;    uint8 reg4 = 0;
	clr R20
	.dbline 243
;    uint8 group;
;    
;    switch (info->format)
	movw R30,R22
	ldd R22,z+1
	clr R23
	cpi R22,0
	ldi R30,0
	cpc R23,R30
	brge X23
	xjmp L33
X23:
X14:
	ldi R24,21
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L51
X15:
	ldi R24,<L52
	ldi R25,>L52
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X16:
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
L51:
	cpi R22,43
	ldi R30,0
	cpc R23,R30
	breq L46
X17:
	cpi R22,45
	ldi R30,0
	cpc R23,R30
	breq L44
X18:
	xjmp L33
L36:
	.dbline 246
;    {
;       case GEN_720P24:
; 	     reg4 = 0x0C;
	ldi R20,12
	.dbline 247
; 	  break;
	xjmp L34
L37:
	.dbline 250
; 	  
; 	  case GEN_720P25:
; 	     reg4 = 0x0B;
	ldi R20,11
	.dbline 251
; 	  break;
	xjmp L34
L38:
	.dbline 254
; 	  
; 	  case GEN_720P30:
; 	     reg4 = 0x0A;
	ldi R20,10
	.dbline 255
; 	  break;
	xjmp L34
L39:
	.dbline 258
; 	  
; 	  case GEN_720P50:
; 	     reg4 = 0x09;
	ldi R20,9
	.dbline 259
; 	  break;
	xjmp L34
L40:
	.dbline 262
; 	  
; 	  case GEN_1080SF24:
; 	     reg4 = 0x08;
	ldi R20,8
	.dbline 263
; 	  break;
	xjmp L34
L41:
	.dbline 266
; 	  
; 	  case GEN_720P60:
; 	     reg4 = 0x07;
	ldi R20,7
	.dbline 267
; 	  break;
	xjmp L34
L42:
	.dbline 270
; 	  
; 	  case GEN_1080P24:
; 	     reg4 = 0x06;
	ldi R20,6
	.dbline 271
; 	  break;
	xjmp L34
L43:
	.dbline 274
; 	  
; 	  case GEN_1080P25:
; 	     reg4 = 0x05;
	ldi R20,5
	.dbline 275
; 	  break;
	xjmp L34
L44:
	.dbline 278
; 	  
; 	  case GEN_1080P50:
; 	     reg4 = 0x05;
	ldi R20,5
	.dbline 279
; 	  break;
	xjmp L34
L45:
	.dbline 282
; 	  
; 	  case GEN_1080P30:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 283
; 	  break;
	xjmp L34
L46:
	.dbline 286
; 	  
; 	  case GEN_1080P60:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 287
; 	  break;
	xjmp L34
L47:
	.dbline 290
; 	  
; 	  case GEN_1080I50:
; 	     reg4 = 0x03;
	ldi R20,3
	.dbline 291
; 	  break;
	xjmp L34
L48:
	.dbline 294
; 	  
; 	  case GEN_1080I60:
; 	     reg4 = 0x02;
	ldi R20,2
	.dbline 295
; 	  break;
	xjmp L34
L49:
	.dbline 298
; 	  
; 	  case GEN_1080I50X:
; 	     reg4 = 0x01;
	ldi R20,1
	.dbline 299
; 	  break;
	xjmp L34
L50:
	.dbline 302
; 	   
; 	  case GEN_1035I60:
; 	     reg4 = 0x00;
	clr R20
	.dbline 303
; 	  break;
	xjmp L34
L33:
	.dbline 306
;    
;       default:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 307
; 	  break;
L34:
	.dbline 310
;    }
;    
;    group = getAudioGroups();
	xcall _getAudioGroups
	mov R22,R16
	.dbline 311
;    if (group == 3)
	cpi R16,3
	brne L53
X19:
	.dbline 312
;       reg4 |= 0xF0;
	ori R20,240
	xjmp L54
L53:
	.dbline 313
;    else if (group == 2)
	cpi R22,2
	brne L55
X20:
	.dbline 314
;       reg4 |= 0x70;
	ori R20,112
	xjmp L56
L55:
	.dbline 315
;    else if (group == 1)
	cpi R22,1
	brne L57
X21:
	.dbline 316
;       reg4 |= 0x30;
	ori R20,48
	xjmp L58
L57:
	.dbline 317
;    else if (group == 0)
	tst R22
	brne L59
X22:
	.dbline 318
;       reg4 |= 0x10;
	ori R20,16
L59:
L58:
L56:
L54:
	.dbline 321
; 
;    //cprintf("Writing %X to Address 0x04\n", reg4);
;    alteraWrite(0x04, reg4);
	mov R18,R20
	ldi R16,4
	xcall _alteraWrite
	.dbline -2
L32:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r group 22 c
	.dbsym r reg4 20 c
	.dbsym r info 22 pS[_VidInfo]
	.dbend
	.dbfunc e sendUpmixIputMode _sendUpmixIputMode fV
;           reg6 -> R20
	.even
_sendUpmixIputMode::
	st -y,R20
	.dbline -1
	.dbline 327
; //   cprintf("Reading %X from Address 0x04\n", alteraRead(0x04)); 	  
;    
; }
; 
; void sendUpmixIputMode(void)
; {
	.dbline 328
;    unsigned char reg6 = 0;
	.dbline 331
;    
; #ifdef DTS_UPMIX
;    reg6 = getDtsUmOutMode();
	xcall _getDtsUmOutMode
	mov R20,R16
	.dbline 334
; #endif
; 
;    if (reg6 == 0)
	tst R16
	brne L62
X24:
	.dbline 335
;       reg6 = 1;
	ldi R20,1
	xjmp L63
L62:
	.dbline 337
;    else
;       reg6 = 0;
	clr R20
L63:
	.dbline 339
; 	  
;    alteraWrite(0x06, reg6);
	mov R18,R20
	ldi R16,6
	xcall _alteraWrite
	.dbline -2
L61:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r reg6 20 c
	.dbend
	.dbfunc e resetSerDes _resetSerDes fV
	.even
_resetSerDes::
	.dbline -1
	.dbline 343
; }
; 
; void resetSerDes(void)
; {
	.dbline 344
;    alteraWrite(0x16, 0x00);
	clr R18
	ldi R16,22
	xcall _alteraWrite
	.dbline 345
;    waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 346
;    alteraWrite(0x16, 0x10);
	ldi R18,16
	ldi R16,22
	xcall _alteraWrite
	.dbline 348
; 
;    alteraWrite(0x14, 0x00);
	clr R18
	ldi R16,20
	xcall _alteraWrite
	.dbline 349
;    waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 350
;    alteraWrite(0x14, 0x10);
	ldi R18,16
	ldi R16,20
	xcall _alteraWrite
	.dbline -2
L64:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e serDesConflict _serDesConflict fV
;          reg22 -> R10,R11
;           reg4 -> R10,R11
	.even
_serDesConflict::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 359
; }
; 
; /**
;  * Checks to see if the serializer and the deserializer
;  * are in the same state (locked/unlocked). if not, it 
;  * resets the cores
;  */
; void serDesConflict(void)
; {
	.dbline 363
;    uint16 reg4;
;    uint16 reg22;
;    
;    if(!resetHappened)
	lds R2,_resetHappened
	tst R2
	breq X32
	xjmp L66
X32:
X25:
	.dbline 364
;    {
	.dbline 365
;       serLock = NO;
	clr R2
	clr R3
	sts _serLock+1,R3
	sts _serLock,R2
	.dbline 366
;       desLock = NO;
	sts _desLock+1,R3
	sts _desLock,R2
	.dbline 368
;    
;       reg4 = gs2962Read(0x04);
	ldi R16,4
	ldi R17,0
	xcall _gs2962Read
	movw R10,R16
	.dbline 370
; 
;       if (reg4 & 0x04)
	sbrs R16,2
	rjmp L68
X26:
	.dbline 371
;       {
	.dbline 372
; 	     serLock = YES;
	ldi R24,1
	ldi R25,0
	sts _serLock+1,R25
	sts _serLock,R24
	.dbline 373
;       }	
L68:
	.dbline 375
; 
;       reg22 = gs2970Read(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970Read
	movw R10,R16
	.dbline 376
;       if (reg22 & 0x1000) 
	sbrs R17,4
	rjmp L70
X27:
	.dbline 377
;       {
	.dbline 378
; 	     desLock = YES;
	ldi R24,1
	ldi R25,0
	sts _desLock+1,R25
	sts _desLock,R24
	.dbline 379
;       }
L70:
	.dbline 381
; 				
;       if ((!serLock && desLock) || (!desLock && serLock)) 
	lds R2,_serLock
	lds R3,_serLock+1
	tst R2
	brne L75
	tst R3
	brne L75
X28:
	lds R2,_desLock
	lds R3,_desLock+1
	tst R2
	brne L74
	tst R3
	brne L74
X29:
L75:
	lds R2,_desLock
	lds R3,_desLock+1
	tst R2
	brne L72
	tst R3
	brne L72
X30:
	lds R2,_serLock
	lds R3,_serLock+1
	tst R2
	brne X31
	tst R3
	breq L72
X31:
L74:
	.dbline 382
;       {
	.dbline 383
;          cprintf("serDesConflict\n");
	ldi R16,<L76
	ldi R17,>L76
	xcall _cprintf
	.dbline 384
;          resetAndInit();
	xcall _resetAndInit
	.dbline 385
;       }
L72:
	.dbline 386
;    }
L66:
	.dbline -2
L65:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r reg22 10 i
	.dbsym r reg4 10 i
	.dbend
	.dbfunc e getResetHappened _getResetHappened fc
	.even
_getResetHappened::
	.dbline -1
	.dbline 389
; }
; uint8 getResetHappened(void)
; {
	.dbline 390
;    return resetHappened;
	lds R16,_resetHappened
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setResetHappened _setResetHappened fV
;            val -> R16
	.even
_setResetHappened::
	.dbline -1
	.dbline 394
; }
; 
; void setResetHappened(uint8 val)
; {
	.dbline 395
;    resetHappened = val;
	sts _resetHappened,R16
	.dbline -2
L78:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 c
	.dbend
	.dbfunc e resInitSer _resInitSer fV
	.even
_resInitSer::
	.dbline -1
	.dbline 427
; }
; /**
;  * Check if we are converting from B to A in Deserializer
;  * and from A to B in Serializer 
;  */
; /*void checkConversionModes(void)
; {
;    desReg = gs2970Read(0x0001);
;    desReg &= 0x0100;
;    if (desReg)
;    {
;       PORTC |= BIT0;
;    }
;    else
;    {
;       PORTC &= ~BIT0;
;    }
;    	    
;    serReg = gs2962Read(0x0000);
;    serReg &= 0x0200;
;    if (serReg)
;    {
;       PORTC |= BIT1;
;    }
;    else
;    {
;       PORTC &= ~BIT1;
;    }
; }*/
; 
; void resInitSer(void)
; {
	.dbline 428
;    alteraWrite(0x14, 0x00);
	clr R18
	ldi R16,20
	xcall _alteraWrite
	.dbline 429
;    waitMillis(100);
	ldi R16,100
	ldi R17,0
	xcall _waitMillis
	.dbline 430
;    alteraWrite(0x14, 0x10);
	ldi R18,16
	ldi R16,20
	xcall _alteraWrite
	.dbline 431
;    gs2962Init();
	xcall _gs2962Init
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\wbsutils.c
_desLock:
	.blkb 2
	.dbsym s desLock _desLock i
_serLock:
	.blkb 2
	.dbsym s serLock _serLock i
_serReg:
	.blkb 2
	.dbsym s serReg _serReg i
_desReg:
	.blkb 2
	.dbsym s desReg _desReg i
	.area lit(rom, con, rel)
L76:
	.byte 's,'e,'r,'D,'e,'s,'C,'o,'n,'f,'l,'i,'c,'t,10,0
L15:
	.byte 's,'e,'r,'D,'e,'s,'R,'e,'s,'e,'t,10,0
L7:
	.byte 'r,'e,'s,'e,'t,'I,'f,'N,'e,'w,'L,'o,'c,'k,10,0
; }
