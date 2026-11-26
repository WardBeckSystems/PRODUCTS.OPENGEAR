	.module apptask.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
_aud1:
	.blkb 4
	.area idata
	.word 255,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s aud1 _aud1 l
_aud2:
	.blkb 4
	.area idata
	.word 255,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s aud2 _aud2 l
_aud3:
	.blkb 4
	.area idata
	.word 255,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s aud3 _aud3 l
_aud4:
	.blkb 4
	.area idata
	.word 255,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s aud4 _aud4 l
_embAudFmt:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s embAudFmt _embAudFmt L
_extAudFmt:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s extAudFmt _extAudFmt c
_loopAfterReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s loopAfterReset _loopAfterReset c
_appTaskID:
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s appTaskID _appTaskID c
_runCtrl:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbsym s runCtrl _runCtrl c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbfunc e initAppTask _initAppTask fV
;         taskid -> R10
	.even
_initAppTask::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 109
; /*******************************************************************************
;  * FILENAME:
;  *    apptask.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    This is the main application task for the M6205 card.
;  *    It can be run either directly (as a single main loop)
;  *    or as a task managed by the gearos.
;  *
;  *    To run it directly, just call runAppTask().
;  *    To run it within the gearos, add:
;  *       the task appTask() with initializer initAppTask(), and
;  *       a) a timer to schedule the loop (20 ms timing interval), or
;  *       b) an interrupt to schedule the loop (signal using signalAppTask())
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (24 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "apptask.h"
; #include "altera.h"
; #include "altspi.h"
; #include "gs2962.h"
; #include "gs2970.h"
; #include "leds.h"
; #include "settings.h"
; #include "sigstat.h"
; #include "util.h"
; #include "vidinfo.h"
; #include "wbsutils.h"
; #include "bits.h"
; #include "cs8416.h"
; #include "boardtype.h"
; 
; #include "common/gearos.h"
; #include "common/candrv.h"
; #include "common/clock.h"
; #include "common/upgrade.h" 
; #include "common/as.h" 
; // loop control constants
; #define PAUSE_TASK  0
; #define RUN_QUIET   1
; #define RUN_ONCE    1
; #define RUN_TASK    2
; 
; #define MAX_GROUP   4
; #define MAX_PAIR    8
; #define MAX_EXTAUD  2
; #define LED_ON      1
; #define LED_OFF     0
; 
; // sync word for altera transfer - define elsewhere?
; #define ALIGNED_DATA0  'S'
; #define ALIGNED_DATA1  'Y'
; #define ALIGNED_DATA2  'N'
; #define ALIGNED_DATA3  'C'
; 
; #define DIALNORM_ENABLE  0x01
; #define DIALNORM_DISABLE 0x07
; 
; // size of buffers transferred to/from FPGA
; #define CONTROL_BUFF_SIZE  40   // TODO:  can this be smaller? 12? or 24?
; #define SIGNAL_BUFF_SIZE   40   // use 304 if metadada is recovered
; #define AUDIO_STAT_SIZE     4   // 4 byte buffer holding audio status
; 
; static unsigned long aud1 = 0xFF;
; static unsigned long aud2 = 0xFF;
; static unsigned long aud3 = 0xFF;
; static unsigned long aud4 = 0xFF;
;  
; typedef struct _SignalReg
; {
;    uint8 nothing;
; } SignalReg;
; 
; static uint8 serResetStatus;
; static uint8 desResetStatus;
; static long embAudFmt = 0;
; static uint8 extAudFmt = 0;
; static uint8 loopAfterReset = 0;
; 
; // task id used to signal task in GearOS
; static uint8 appTaskID = NO_TASKID;
; 
; // run control for debug - run, pause, or single loop
; static uint8 runCtrl = RUN_TASK;
; 
; // signal registry used to store signal status variable
; static SignalReg signalReg;
; 
; // prototypes for local functions
; static void appInit(void);
; 
; /**
;  *  Initializes the task to run with gearos.
;  *  This saves the taskid so the task can be signalled using signalApp(),
;  *  then it calls appInit() to perform other initialization.
;  */
; void initAppTask(uint8 taskid)
; {
	.dbline 110
;    appTaskID = taskid;
	sts _appTaskID,R10
	.dbline 111
;    appInit();
	xcall _appInit
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r taskid 10 c
	.dbend
	.dbfunc e signalAppTask _signalAppTask fV
	.even
_signalAppTask::
	.dbline -1
	.dbline 120
; }
; 
; /**
;  *  Signals the task to execute one loop.
;  *  This works only when the task is run via gearos.
;  *  Use this if you want to shedule the task to run on an interrupt.
;  */
; void signalAppTask(void)
; {
	.dbline 121
;    osSignal(appTaskID);
	lds R16,_appTaskID
	xcall _osSignal
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setRunControl _setRunControl fV
;          value -> R16
	.even
_setRunControl::
	.dbline -1
	.dbline 129
; }
; 
; /**
;  *  Debug tool to pause the task or run a single loop.
;  *  Set 0 to pause, 2 to run, 1 to execute a single loop.
;  */
; void setRunControl(uint8 value)
; {
	.dbline 130
;    runCtrl = value;
	sts _runCtrl,R16
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r value 16 c
	.dbend
	.dbfunc e runAppTask _runAppTask fV
	.even
_runAppTask::
	.dbline -1
	.dbline 138
; }
; 
; /**
;  *  Runs the application without gearos. 
;  *  This function never returns.
;  */
; void runAppTask(void)
; {
	.dbline 139
;    appInit();
	xcall _appInit
	.dbline 142
;    
;    // run forever
;    for (;;)
L8:
	.dbline 143
;    {
	.dbline 145
;       // service the application
;       appTask();
	xcall _appTask
	.dbline 148
; 
;       // see if any messages are waiting
;       canReceive();
	xcall _canReceive
	.dbline 151
;       
;       // ping the watchdog
;       WDR();
	wdr
	.dbline 152
;    }
	.dbline 142
	.dbline 142
	xjmp L8
X0:
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s appInit _appInit fV
	.even
_appInit:
	.dbline -1
	.dbline 164
; }
; 
; /******************************************************************************
;  *  Static helper functions for the application task
;  ******************************************************************************/
; 
; /**
;  *  Initializer to run before starting the main loop.
;  *  Normally this should not be called directly.
;  */
; static void appInit(void)
; {
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L14:
	.byte 4,1
	.byte 2,3
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
	.dbfunc e configureAudioDemux _configureAudioDemux fV
;       audioReg -> R20,R21
;       audioReg -> R22,R23
;       selector -> y+0
;          group -> R10
;    sdiStandard -> R20
	.even
_configureAudioDemux::
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 172
;    // nothing to do?
; }
;    
; /**
;  *  set the GS2970 to demux the correct audio channels
;  */
; void configureAudioDemux(uint8 sdiStandard, uint8 group)
; {
	.dbline 174
;    // primary/secondary = 1/2, 2/1, 3/1, 4/1
;    const uint8 selector[] = { 4, 1, 2, 3 };
	ldi R24,<L14
	ldi R25,>L14
	movw R30,R28
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgncblk
	.dbline 175
;    if (sdiStandard == LOCK_SD)
	cpi R20,1
	brne L15
X1:
	.dbline 176
;    {
	.dbline 177
;       uint16 audioReg = gs2970Read(0x400);
	ldi R16,1024
	ldi R17,4
	xcall _gs2970Read
	movw R22,R16
	.dbline 178
;       gs2970Write(0x400, (audioReg & ~0x0F) + selector[group]);
	movw R24,R28
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R18,R22
	andi R18,240
	add R18,R2
	adc R19,R3
	ldi R16,1024
	ldi R17,4
	xcall _gs2970Write
	.dbline 179
;    }
	xjmp L16
L15:
	.dbline 180
;    else if (sdiStandard != LOCK_NONE)
	tst R20
	breq L17
X2:
	.dbline 181
;    {
	.dbline 182
;       uint16 audioReg = gs2970Read(0x200);
	ldi R16,512
	ldi R17,2
	xcall _gs2970Read
	movw R20,R16
	.dbline 183
;       gs2970Write(0x200, (audioReg & ~0x0F) + selector[group]);
	movw R24,R28
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R18,R20
	andi R18,240
	add R18,R2
	adc R19,R3
	ldi R16,512
	ldi R17,2
	xcall _gs2970Write
	.dbline 184
;    }
L17:
L16:
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF00C
	.dbsym r audioReg 20 i
	.dbsym r audioReg 22 i
	.dbsym l selector 0 A[4:4]c
	.dbsym r group 10 c
	.dbsym r sdiStandard 20 c
	.dbend
	.dbfunc s readExternalAudioStatus _readExternalAudioStatus fc
	.even
_readExternalAudioStatus:
	.dbline -1
	.dbline 191
; }
; 
; /**
;  *  read external audio status
;  */
; static uint8 readExternalAudioStatus(void)
; {
	.dbline 193
;    // TODO: read the status bit from CS8416 parts
;    return 0;
	clr R16
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s hdAudioPairDetect _hdAudioPairDetect fc
;          pairs -> R20
;             ix -> R22
;         groups -> R16
	.even
_hdAudioPairDetect:
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 200
; }
; 
; /**
;  *  convert 4-bit group detect to 8-bit pair detect
;  */
; static uint8 hdAudioPairDetect(uint8 groups)
; {
	.dbline 202
;    uint8 ix;
;    uint8 pairs = 0;
	clr R20
	.dbline 204
;    
;    for (ix = 0; ix < MAX_GROUP; ix++)
	clr R22
	xjmp L24
L21:
	.dbline 205
;    {
	.dbline 206
;       pairs >>= 2;
	lsr R20
	lsr R20
	.dbline 208
;       // consider both pairs to be present if the group is present
;       if ((groups & 0x01) != 0)
	sbrs R16,0
	rjmp L25
X3:
	.dbline 209
;          pairs |= 0xC0;
	ori R20,192
L25:
	.dbline 210
;       groups >>= 1;
	lsr R16
	.dbline 211
;    }
L22:
	.dbline 204
	inc R22
L24:
	.dbline 204
	cpi R22,4
	brlo L21
X4:
	.dbline 212
;    return pairs;
	mov R16,R20
	.dbline -2
L20:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r pairs 20 c
	.dbsym r ix 22 c
	.dbsym r groups 16 c
	.dbend
	.dbfunc s getEmbeddedAudioInfo _getEmbeddedAudioInfo fV
	.dbstruct 0 11 _AudInfo
	.dbfield 0 groupDetect c
	.dbfield 1 pairDetect c
	.dbfield 2 audioFlags c
	.dbfield 3 aesFormat A[8:8]c
	.dbend
;         detect -> R10
;             ix -> R22
;           info -> R20,R21
;    vidStandard -> R22
	.even
_getEmbeddedAudioInfo:
	xcall push_xgsetF00C
	movw R20,R18
	mov R22,R16
	.dbline -1
	.dbline 219
; }
; 
; /**
;  *  read the embedded audio status
;  */
; static void getEmbeddedAudioInfo(uint8 vidStandard, AudInfo *info)
; {
	.dbline 223
;    uint8 ix;
;    
;    // read the group detect based on standard
;    if (vidStandard == LOCK_NONE)
	tst R22
	brne L28
X5:
	.dbline 224
;       info->groupDetect = 0;
	clr R2
	movw R30,R20
	std z+0,R2
	xjmp L29
L28:
	.dbline 225
;    else if (vidStandard == LOCK_SD)
	cpi R22,1
	brne L30
X6:
	.dbline 226
;       info->groupDetect = gs2970ReadSDAudioDetect();
	xcall _gs2970ReadSDAudioDetect
	movw R30,R20
	std z+0,R16
	xjmp L31
L30:
	.dbline 228
;    else
;       info->groupDetect = gs2970ReadHDAudioDetect();
	xcall _gs2970ReadHDAudioDetect
	movw R30,R20
	std z+0,R16
L31:
L29:
	.dbline 231
;    
;    // get the pair detect from the group or channel info, based on standard.
;    info->pairDetect = hdAudioPairDetect(info->groupDetect);
	movw R30,R20
	ldd R16,z+0
	xcall _hdAudioPairDetect
	mov R10,R16
	movw R30,R20
	std z+1,R10
	.dbline 237
;    
;    // TODO:  convert SD from the channel register
;    
;    // read the format from the appropriate register
;    // TODO:  fix this
;    for (ix = 0; ix < MAX_PAIR; ix++)
	clr R22
	xjmp L35
L32:
	.dbline 238
;    {
	.dbline 239
;       uint8 detect = (info->pairDetect >> ix) & 0x01;
	movw R30,R20
	ldd R16,z+1
	mov R17,R22
	xcall lsr8
	mov R24,R16
	andi R24,1
	mov R10,R24
	.dbline 240
;       if (detect)
	tst R24
	breq L36
X7:
	.dbline 241
;       {
	.dbline 242
;          info->aesFormat[ix] = AUDIO_PCM;
	movw R24,R20
	adiw R24,3
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 244
;          // TODO: handle the compressed and Dolby cases
;       }
	xjmp L37
L36:
	.dbline 246
;       else
;          info->aesFormat[ix] = AUDIO_NONE;
	movw R24,R20
	adiw R24,3
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
L37:
	.dbline 247
;    }
L33:
	.dbline 237
	inc R22
L35:
	.dbline 237
	cpi R22,8
	brlo L32
X8:
	.dbline -2
L27:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r detect 10 c
	.dbsym r ix 22 c
	.dbsym r info 20 pS[_AudInfo]
	.dbsym r vidStandard 22 c
	.dbend
	.dbfunc s getExternalAudioInfo _getExternalAudioInfo fV
;         detect -> R10
;             ix -> R22
;           info -> R20,R21
;    vidStandard -> R10
	.even
_getExternalAudioInfo:
	xcall push_xgsetF00C
	movw R20,R18
	mov R10,R16
	.dbline -1
	.dbline 254
; }
; 
; /**
;  *  read the external audio status
;  */
; static void getExternalAudioInfo(uint8 vidStandard, AudInfo *info)
; {
	.dbline 258
;    uint8 ix;
;    
;    // read the group detect based on standard
;    if (vidStandard == LOCK_NONE)
	tst R10
	brne L39
X9:
	.dbline 259
;       info->groupDetect = 0;
	clr R2
	movw R30,R20
	std z+0,R2
	xjmp L40
L39:
	.dbline 261
;    else
;       info->groupDetect = 0;// TODO: read from Astatus
	clr R2
	movw R30,R20
	std z+0,R2
L40:
	.dbline 264
; 
;    // get the pair detect from the group or channel info, based on standard.
;    info->pairDetect = hdAudioPairDetect(info->groupDetect);
	movw R30,R20
	ldd R16,z+0
	xcall _hdAudioPairDetect
	movw R30,R20
	std z+1,R16
	.dbline 268
;    
;    // read the format from the appropriate register
;    // TODO:  fix this
;    for (ix = 0; ix < MAX_PAIR; ix++)
	clr R22
	xjmp L44
L41:
	.dbline 269
;    {
	.dbline 270
;       uint8 detect = (info->pairDetect >> ix) & 0x01;
	movw R30,R20
	ldd R16,z+1
	mov R17,R22
	xcall lsr8
	mov R24,R16
	andi R24,1
	mov R10,R24
	.dbline 271
;       if (detect)
	tst R24
	breq L45
X10:
	.dbline 272
;       {
	.dbline 273
;          info->aesFormat[ix] = AUDIO_PCM;
	movw R24,R20
	adiw R24,3
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 275
;          // TODO: handle the compressed and Dolby cases
;       }
	xjmp L46
L45:
	.dbline 277
;       else
;          info->aesFormat[ix] = AUDIO_NONE;
	movw R24,R20
	adiw R24,3
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
L46:
	.dbline 278
;    }
L42:
	.dbline 268
	inc R22
L44:
	.dbline 268
	cpi R22,8
	brlo L41
X11:
	.dbline -2
L38:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r detect 10 c
	.dbsym r ix 22 c
	.dbsym r info 20 pS[_AudInfo]
	.dbsym r vidStandard 10 c
	.dbend
	.dbfunc s updateHardwareState _updateHardwareState fV
;    sdiStandard -> R16
	.even
_updateHardwareState:
	.dbline -1
	.dbline 285
; }
;    
; /**
;  *  check to see if any hardware needs to be reset or enabled
;  */
; static void updateHardwareState(uint8 sdiStandard)
; {
	.dbline 299
;    // TODO:  CAT552 (dolby) needs to be reset
;    // 1. when we lose and reacquire SDI
;    // 2. when the dialnorm setting changes
;    // 3. if the error flag is asserted for too long
; 
;    // TODO:  SHARC DSP needs to be reset
;    // 1. on any sdi input change
;    // 2. whenever dolby is reset
;    // 3. on various audio errors:
;    //    a) audio sync check 
;    //    b) error flag from fpga
;    //    c) fifo full 
;    //    d) group mux detect = 0
;    if (sdiStandard == LOCK_NONE)
	tst R16
	brne L48
X12:
	.dbline 300
;    {
	.dbline 301
;       PORTB &= ~BIT3;   // DSP reset
	cbi 0x5,3
	.dbline 302
;       PORTC &= ~BIT3;   // SD_RESET on AT90_FPGA3
	cbi 0x8,3
	.dbline 303
;       PORTC &= ~BIT1;   // CAT552 reset on AT90_FPGA1
	cbi 0x8,1
	.dbline 304
;    }
	xjmp L49
L48:
	.dbline 306
;    else
;    {
	.dbline 307
;       PORTB |= BIT3;   // DSP reset
	sbi 0x5,3
	.dbline 308
;       PORTC |= BIT3;   // SD_RESET on AT90_FPGA3
	sbi 0x8,3
	.dbline 309
;       PORTC |= BIT1;   // CAT552 reset on AT90_FPGA1
	sbi 0x8,1
	.dbline 310
;    }
L49:
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbsym r sdiStandard 16 c
	.dbend
	.dbfunc s updateStatusParams _updateStatusParams fV
	.even
_updateStatusParams:
	.dbline -1
	.dbline 317
; }
; 
; /**
;  *  update the status parameters for Dashboard
;  */
; static void updateStatusParams(void)
; {
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s updateLeds _updateLeds fV
;             ix -> R20
;   extAudDetect -> y+6
;    audioDetect -> R10
;    vidStandard -> R20
	.even
_updateLeds:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 329
;    // TODO: we need to compute:
;    // 1. sdiFormat to be displayed
;    // 2. embedded audio status
;    // 3. dolbyStatus for selected channel
;    // after setting, call reportParamValue if changed
; }
;    
; /**
;  *  update the front panel Leds
;  */
; static void updateLeds(uint8 vidStandard, uint8 audioDetect, uint8 extAudDetect)
; {
	.dbline 333
;    uint8 ix;
;    
;    // set the video standard LEDs
;    if (vidStandard == LOCK_SD)
	cpi R20,1
	brne L52
X13:
	.dbline 334
;    {
	.dbline 335
;       setSDLed(LED_ON);
	ldi R16,1
	xcall _setSDLed
	.dbline 336
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 337
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 338
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 339
;    }
	xjmp L53
L52:
	.dbline 340
;    else if (vidStandard == LOCK_HD)
	cpi R20,2
	brne L54
X14:
	.dbline 341
;    {
	.dbline 342
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 343
;       setHDLed(LED_ON);
	ldi R16,1
	xcall _setHDLed
	.dbline 344
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 345
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 346
;    }
	xjmp L55
L54:
	.dbline 347
;    else if (vidStandard == LOCK_3GA ||
	cpi R20,3
	breq L58
X15:
	cpi R20,4
	brne L56
X16:
L58:
	.dbline 349
;             vidStandard == LOCK_3GB)
;    {
	.dbline 350
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 351
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 352
;       set3GLed(LED_ON);
	ldi R16,1
	xcall _set3GLed
	.dbline 353
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 354
;    }
	xjmp L57
L56:
	.dbline 356
;    else
;    {
	.dbline 357
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 358
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 359
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 360
;       setErrLed(LED_ON);
	ldi R16,1
	xcall _setErrLed
	.dbline 361
;    }
L57:
L55:
L53:
	.dbline 364
;    
;    // set the Audio LEDs to reflect the groups detected on SDI input
;    for (ix = 0; ix < MAX_GROUP; ix++)
	clr R20
	xjmp L62
L59:
	.dbline 365
;    {
	.dbline 366
;       setAudioLed(ix, ((audioDetect >> ix) & 0x01) != 0);
	mov R16,R10
	mov R17,R20
	xcall lsr8
	mov R24,R16
	andi R24,1
	breq L63
X17:
	ldi R22,1
	ldi R23,0
	xjmp L64
L63:
	clr R22
	clr R23
L64:
	mov R18,R22
	mov R16,R20
	xcall _setAudioLed
	.dbline 367
;    }
L60:
	.dbline 364
	inc R20
L62:
	.dbline 364
	cpi R20,4
	brlo L59
X18:
	.dbline 370
;    
;    // set the Audio LEDs to reflect the groups detected on SDI input
;    for (ix = 0; ix < MAX_EXTAUD; ix++)
	clr R20
	xjmp L68
L65:
	.dbline 371
;    {
	.dbline 372
;       setAesLed(ix, ((extAudDetect >> ix) & 0x01) != 0);
	ldd R16,y+6
	mov R17,R20
	xcall lsr8
	mov R24,R16
	andi R24,1
	breq L69
X19:
	ldi R22,1
	ldi R23,0
	xjmp L70
L69:
	clr R22
	clr R23
L70:
	mov R18,R22
	mov R16,R20
	xcall _setAesLed
	.dbline 373
;    }
L66:
	.dbline 370
	inc R20
L68:
	.dbline 370
	cpi R20,2
	brlo L65
X20:
	.dbline 376
;    
;    // send the values out to the LEDs
;    writeLedReg();
	xcall _writeLedReg
	.dbline -2
L51:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r ix 20 c
	.dbsym l extAudDetect 6 c
	.dbsym r audioDetect 10 c
	.dbsym r vidStandard 20 c
	.dbend
	.dbfunc e getExtPairLock _getExtPairLock fc
;          pairs -> R20
;           temp -> R10
	.even
_getExtPairLock::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 405
; }
; 
; /**
;  *  updates the dialnorm setting if it has changed
;  */
; #ifdef DOLBY_DECODER
; void updateDialnorm(uint8 standard)
; {
;    static uint8 pDialnorm = -1;
;    uint8 dialnorm = getDialnormSetting();
;    
;    // update the dolby card if the setting has changed
;    if (dialnorm != pDialnorm)
;    {
;       if (standard != LOCK_NONE)
;       {
;          alteraWrite(0x21, dialnorm ? DIALNORM_ENABLE : DIALNORM_DISABLE);
;          //hold the Dolby card in reset for at least 150 us
;          PORTC &= ~BIT1;   // CAT552 reset on AT90_FPGA1
;          waitMillis(2);
;          PORTC |= BIT1;   // CAT552 reset on AT90_FPGA1
;       }
;       pDialnorm = dialnorm;
;    }
; }
; #endif
; 
; uint8 getExtPairLock(void)
; {
	.dbline 407
;    uint8 temp;
;    uint8 pairs = 0;
	clr R20
	.dbline 409
;    
;    temp = cs8416Read(1, 0x0C);
	ldi R18,12
	ldi R16,1
	xcall _cs8416Read
	mov R10,R16
	.dbline 411
; 
;    if ((temp & BIT4) == 0)
	sbrc R16,4
	rjmp L72
X21:
	.dbline 412
;       pairs |= BIT0;
	ori R20,1
L72:
	.dbline 414
; 	  
;    temp = cs8416Read(2, 0x0C);
	ldi R18,12
	ldi R16,2
	xcall _cs8416Read
	mov R10,R16
	.dbline 415
;    if ((temp & BIT4) == 0)
	sbrc R16,4
	rjmp L74
X22:
	.dbline 416
;       pairs |= BIT1;
	ori R20,2
L74:
	.dbline 418
; 
;    return pairs;	  
	mov R16,R20
	.dbline -2
L71:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r pairs 20 c
	.dbsym r temp 10 c
	.dbend
	.dbfunc e appTask _appTask fV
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
;        outputB -> R12
;       extAudio -> y+40
;       embAudio -> y+29
;       pVidInfo -> y+17
;       sdoLevel -> R10
;      loopStart -> R10,R11
;      embAudGrp -> y+52
;      pSdoLevel -> y+51
;     extAudPair -> R14
;      audioStat -> y+13
;        vidInfo -> y+1
	.even
_appTask::
	xcall push_xgsetF0FC
	sbiw R28,53
	.dbline -1
	.dbline 425
; }
; 
; /**
;  *  Single iteration of the main task loop (used for gearos).
;  */
; void appTask(void)
; {
	.dbline 431
;    unsigned char audioStat[AUDIO_STAT_SIZE];
;    VidInfo vidInfo;
;    VidInfo pVidInfo;
;    AudInfo embAudio;
;    AudInfo extAudio;
;    uint16 loopStart = getTickCount();
	xcall _getTickCount
	movw R10,R16
	.dbline 432
;    uint8 sdoLevel, pSdoLevel = -1;
	ldi R24,255
	std y+51,R24
	.dbline 433
;    uint8  embAudGrp = 0;
	clr R0
	std y+52,R0
	.dbline 434
;    uint8  extAudPair = 0;
	clr R14
	.dbline 436
; 
;    if (hasAlteraProgStart())
	xcall _hasAlteraProgStart
	tst R16
	breq L77
X23:
	.dbline 437
;       PORTE |= BIT0;
	sbi 0xe,0
	xjmp L78
L77:
	.dbline 438
;    else if (isAlteraReady())
	xcall _isAlteraReady
	mov R10,R16
	tst R16
	brne X41
	xjmp L79
X41:
X24:
	.dbline 439
;    {
	.dbline 440
;       if (runCtrl == PAUSE_TASK)
	lds R2,_runCtrl
	tst R2
	brne L81
X25:
	.dbline 441
;          return;
	xjmp L76
L81:
	.dbline 449
;       
; 	  /*PORTD |= BIT2;
; 	  
; 	  wait(10000);
; 	  
; 	  PORTD &= ~BIT2;*/   
;    
;       updateSettings();
	xcall _updateSettings
	.dbline 452
; 
;       // get the video input information - this includes the lock bit
;       gs2970ReadVidInfo(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _gs2970ReadVidInfo
	.dbline 454
; 
;       resetIfNewLock(vidInfo.standard);
	ldd R16,y+1
	xcall _resetIfNewLock
	.dbline 457
;    
;       // configure the serializer to provide the correct 3G output level
;       sdoLevel = (vidInfo.standard == LOCK_3GB ? SDO_3G_B : SDO_3G_A);
	ldd R24,y+1
	cpi R24,4
	brne L83
X26:
	ldi R24,1
	ldi R25,0
	movw R10,R24
	xjmp L84
L83:
	clr R10
	clr R11
L84:
	.dbline 460
;          
;       // update the smpte 352M payload info if converting from B to A
;       if (sdoLevel != pSdoLevel ||
	ldd R0,y+51
	cp R10,R0
	brne L90
X27:
	ldd R2,y+17
	ldd R3,y+1
	cp R3,R2
	brne L90
X28:
	ldd R2,y+18
	ldd R3,y+2
	cp R3,R2
	breq L85
X29:
L90:
	.dbline 463
;           vidInfo.standard != pVidInfo.standard ||
;           vidInfo.format   != pVidInfo.format)
;       { 
	.dbline 464
;          boolean outputB = (sdoLevel == SDO_3G_B);
	mov R24,R10
	cpi R24,1
	brne L91
X30:
	ldi R24,1
	ldi R25,0
	movw R12,R24
	xjmp L92
L91:
	clr R12
	clr R13
L92:
	.dbline 465
; 	     gs2970SetPayloadID(&vidInfo, 1); //Ali-Add
	ldi R18,1
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _gs2970SetPayloadID
	.dbline 466
;          gs2962Set3GLevel(&vidInfo, 0);
	clr R18
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _gs2962Set3GLevel
	.dbline 467
;       }
L85:
	.dbline 477
; 
;       // configure the audio group count on the FPGA
; #ifdef DOLBY_DECODER
; 	  alteraWrite(0x22, (getDolbySelector() << 2) | getAudioGroups());
; #endif      
; #ifdef DTS_UPMIX      
; 	  alteraWrite(0x22, (getDtsSelector() << 2) | getAudioGroups());
; #endif
; #ifdef DTS_MULTIMERGE      
; 	  alteraWrite(0x22, getAudioGroups());
	xcall _getAudioGroups
	movw R12,R16
	mov R18,R12
	ldi R16,34
	xcall _alteraWrite
	.dbline 482
; #endif
; #ifdef DTS_NLC
; 	  alteraWrite(0x22, getAudioGroups());
; #endif
;       desResetStatus = alteraRead(0x16);
	ldi R16,22
	xcall _alteraRead
	mov R12,R16
	sts _desResetStatus,R12
	.dbline 483
;       if (desResetStatus != BIT4) 
	cpi R16,16
	breq L93
X31:
	.dbline 484
;       {
	.dbline 485
;          serDesReset();
	xcall _serDesReset
	.dbline 486
;       }
L93:
	.dbline 492
;    
;       // set the GS2970 to demux the correct audio channels
; //      configureAudioDemux(vidInfo.standard, getDolbySelector());
; 
;       // get the embedded audio information
;       getEmbeddedAudioInfo(vidInfo.standard, &embAudio);
	movw R18,R28
	subi R18,227  ; offset = 29
	sbci R19,255
	ldd R16,y+1
	xcall _getEmbeddedAudioInfo
	.dbline 495
; 
;       // DEBUG: send the audio info to the param
;       audioStat[0] = alteraRead(0x30);
	ldi R16,48
	xcall _alteraRead
	mov R12,R16
	std y+13,R12
	.dbline 496
;       audioStat[1] = alteraRead(0x31);
	ldi R16,49
	xcall _alteraRead
	mov R12,R16
	std y+14,R12
	.dbline 497
;       audioStat[2] = alteraRead(0x32);
	ldi R16,50
	xcall _alteraRead
	mov R12,R16
	std y+15,R12
	.dbline 498
;       audioStat[3] = alteraRead(0x33);
	ldi R16,51
	xcall _alteraRead
	mov R12,R16
	std y+16,R12
	.dbline 501
; 
;       if (
; 	        (aud1 != audioStat[0]) ||
	ldd R2,y+13
	clr R3
	clr R4
	clr R5
	lds R8,_aud1+2
	lds R9,_aud1+2+1
	lds R6,_aud1
	lds R7,_aud1+1
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brne L105
X32:
	ldd R2,y+14
	clr R3
	clr R4
	clr R5
	lds R8,_aud2+2
	lds R9,_aud2+2+1
	lds R6,_aud2
	lds R7,_aud2+1
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brne L105
X33:
	ldd R2,y+15
	clr R3
	clr R4
	clr R5
	lds R8,_aud3+2
	lds R9,_aud3+2+1
	lds R6,_aud3
	lds R7,_aud3+1
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brne L105
X34:
	mov R2,R12
	clr R3
	clr R4
	clr R5
	lds R8,_aud4+2
	lds R9,_aud4+2+1
	lds R6,_aud4
	lds R7,_aud4+1
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brne X42
	xjmp L98
X42:
X35:
L105:
	.dbline 506
; 			(aud2 != audioStat[1]) ||
; 			(aud3 != audioStat[2]) ||
; 			(aud4 != audioStat[3])
; 		 )
;       {
	.dbline 507
;          aud1 = audioStat[0];
	ldd R2,y+13
	clr R3
	clr R4
	clr R5
	sts _aud1+1,R3
	sts _aud1,R2
	sts _aud1+2+1,R5
	sts _aud1+2,R4
	.dbline 508
;          aud2 = audioStat[1];
	ldd R2,y+14
	clr R3
	clr R4
	clr R5
	sts _aud2+1,R3
	sts _aud2,R2
	sts _aud2+2+1,R5
	sts _aud2+2,R4
	.dbline 509
;          aud3 = audioStat[2];
	ldd R2,y+15
	clr R3
	clr R4
	clr R5
	sts _aud3+1,R3
	sts _aud3,R2
	sts _aud3+2+1,R5
	sts _aud3+2,R4
	.dbline 510
;          aud4 = audioStat[3];
	ldd R2,y+16
	clr R3
	clr R4
	clr R5
	sts _aud4+1,R3
	sts _aud4,R2
	sts _aud4+2+1,R5
	sts _aud4+2,R4
	.dbline 512
; 	  
;          embAudFmt = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _embAudFmt+1,R21
	sts _embAudFmt,R20
	sts _embAudFmt+2+1,R23
	sts _embAudFmt+2,R22
	.dbline 513
;          embAudFmt = (aud4 << 24)|(aud3 << 16)|(aud2 << 8)|(aud1);
	ldi R24,24
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R8,_aud3+2
	lds R9,_aud3+2+1
	lds R6,_aud3
	lds R7,_aud3+1
	movw R8,R6
	clr R6
	clr R7
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	ldi R24,8
	ldi R25,0
	lds R18,_aud2+2
	lds R19,_aud2+2+1
	lds R16,_aud2
	lds R17,_aud2+1
	st -y,R24
	xcall lsl32
	or R2,R16
	or R3,R17
	or R4,R18
	or R5,R19
	lds R8,_aud1+2
	lds R9,_aud1+2+1
	lds R6,_aud1
	lds R7,_aud1+1
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _embAudFmt+1,R3
	sts _embAudFmt,R2
	sts _embAudFmt+2+1,R5
	sts _embAudFmt+2,R4
	.dbline 514
;       }
L98:
	.dbline 515
;       embAudGrp = alteraRead(0x05);
	ldi R16,5
	xcall _alteraRead
	mov R12,R16
	std y+52,R12
	.dbline 517
;       
; 	  extAudFmt = alteraRead(0x41);
	ldi R16,65
	xcall _alteraRead
	mov R12,R16
	sts _extAudFmt,R12
	.dbline 518
; 	  extAudPair = getExtPairLock();
	xcall _getExtPairLock
	mov R12,R16
	mov R14,R12
	.dbline 521
; 	  
;       // update the status parameters for Dashboard
;       setSdiStandard(vidInfo.standard);
	ldd R16,y+1
	clr R17
	xcall _setSdiStandard
	.dbline 522
;       setSdiFormat(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _setSdiFormat
	.dbline 523
;       setEmbFormat(embAudFmt, embAudGrp);
	ldd R0,y+52
	std y+0,R0
	lds R18,_embAudFmt+2
	lds R19,_embAudFmt+2+1
	lds R16,_embAudFmt
	lds R17,_embAudFmt+1
	xcall _setEmbFormat
	.dbline 524
; 	  setExtFormat(extAudFmt, extAudPair);
	mov R18,R14
	lds R16,_extAudFmt
	xcall _setExtFormat
	.dbline 529
; #ifdef DOLBY_DECODER
;       setDolbyStatus(alteraRead(0x20));
; #endif
; #ifndef DOLBY_DECODER	  
;       setDtsStatus(alteraRead(0x20));
	ldi R16,32
	xcall _alteraRead
	mov R12,R16
	clr R17
	xcall _setDtsStatus
	.dbline 532
; #endif
;       // update the LEDs
;       updateLeds(vidInfo.standard, embAudio.groupDetect, extAudPair);
	std y+0,R14
	ldd R18,y+29
	ldd R16,y+1
	xcall _updateLeds
	.dbline 535
;    
;       // save vidInfo for next loop
;       copyVidInfo(&pVidInfo, &vidInfo);
	movw R18,R28
	subi R18,255  ; offset = 1
	sbci R19,255
	movw R16,R28
	subi R16,239  ; offset = 17
	sbci R17,255
	xcall _copyVidInfo
	.dbline 536
;       pSdoLevel = sdoLevel;
	std y+51,R10
	.dbline 539
; 
; //Ali-Rem      checkConversionModes();
;       set1001Flag();
	xcall _set1001Flag
	.dbline 540
;       set50Flag(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _set50Flag
	.dbline 541
;       sdiFormatSelector(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _sdiFormatSelector
	.dbline 542
;       sendUpmixIputMode();
	xcall _sendUpmixIputMode
	.dbline 546
;      
; 	  //serDesConflict();
; 	  
; 	  if (getResetHappened())
	xcall _getResetHappened
	mov R10,R16
	tst R16
	breq L109
X36:
	.dbline 547
; 	  {
	.dbline 548
; 		 if (loopAfterReset < 1)
	lds R24,_loopAfterReset
	cpi R24,1
	brsh L111
X37:
	.dbline 549
; 		 {    
	.dbline 551
; //		    cprintf("reset, loop No %d\n", loopAfterReset);
; 			loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 552
; 			alteraWrite(0x09, 0x00);
	clr R18
	ldi R16,9
	xcall _alteraWrite
	.dbline 554
; //			cprintf("flag 0\n");
; 		 }	
	xjmp L112
L111:
	.dbline 555
; 	     else if(loopAfterReset < 2)
	lds R24,_loopAfterReset
	cpi R24,2
	brsh L113
X38:
	.dbline 556
; 		 {		
	.dbline 559
; //		    cprintf("reset, loop No %d\n", loopAfterReset);
; //		    cprintf("flag 1\n");
; 			alteraWrite(0x09, 0x01);
	ldi R18,1
	ldi R16,9
	xcall _alteraWrite
	.dbline 560
; 			loopAfterReset++;
	lds R24,_loopAfterReset
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 561
; 		 }
	xjmp L114
L113:
	.dbline 562
; 		 else if (loopAfterReset < 10)
	lds R24,_loopAfterReset
	cpi R24,10
	brsh L115
X39:
	.dbline 563
; 		 {
	.dbline 565
; //		    cprintf("reset, loop No %d\n", loopAfterReset);
; 			loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 566
;          }
	xjmp L116
L115:
	.dbline 568
; 		 else
;          {
	.dbline 569
; 			setResetHappened(0);
	clr R16
	xcall _setResetHappened
	.dbline 570
; 			loopAfterReset = 0;
	clr R2
	sts _loopAfterReset,R2
	.dbline 571
;          }		 		 		 	
L116:
L114:
L112:
	.dbline 572
; 	  } 
L109:
	.dbline 574
; 	  
; 	  updateMuxAudio();
	xcall _updateMuxAudio
	.dbline 575
; 	  updateDboardInputs();
	xcall _updateDboardInputs
	.dbline 576
;    } 
L79:
L78:
	.dbline 578
;    // update loop control
;    if (runCtrl < RUN_TASK)
	lds R24,_runCtrl
	cpi R24,2
	brsh L117
X40:
	.dbline 579
;       runCtrl = PAUSE_TASK;
	clr R2
	sts _runCtrl,R2
L117:
	.dbline -2
L76:
	.dbline 0 ; func end
	adiw R28,53
	xjmp pop_xgsetF0FC
	.dbsym r outputB 12 c
	.dbsym l extAudio 40 S[_AudInfo]
	.dbsym l embAudio 29 S[_AudInfo]
	.dbsym l pVidInfo 17 S[_VidInfo]
	.dbsym r sdoLevel 10 c
	.dbsym r loopStart 10 i
	.dbsym l embAudGrp 52 c
	.dbsym l pSdoLevel 51 c
	.dbsym r extAudPair 14 c
	.dbsym l audioStat 13 A[4:4]c
	.dbsym l vidInfo 1 S[_VidInfo]
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\apptask.c
_signalReg:
	.blkb 1
	.dbstruct 0 1 _SignalReg
	.dbfield 0 nothing c
	.dbend
	.dbsym s signalReg _signalReg S[_SignalReg]
_desResetStatus:
	.blkb 1
	.dbsym s desResetStatus _desResetStatus c
_serResetStatus:
	.blkb 1
	.dbsym s serResetStatus _serResetStatus c
; }
