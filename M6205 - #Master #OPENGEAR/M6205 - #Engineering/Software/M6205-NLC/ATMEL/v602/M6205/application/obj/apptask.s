	.module apptask.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
_initDts:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s initDts _initDts c
_chkDboard:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s chkDboard _chkDboard c
_dboardOk:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s dboardOk _dboardOk c
_dtsInitialized:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s dtsInitialized _dtsInitialized c
_loopAfterReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s loopAfterReset _loopAfterReset c
_errLed:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s errLed _errLed c
_loopVar1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s loopVar1 _loopVar1 c
_loopVar2:
	.blkb 1
	.area idata
	.byte 220
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s loopVar2 _loopVar2 c
_resetHappened:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s resetHappened _resetHappened c
_goInReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s goInReset _goInReset c
_wentInReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s wentInReset _wentInReset c
_appTaskID:
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s appTaskID _appTaskID c
_runCtrl:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbsym s runCtrl _runCtrl c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
	.dbfunc e initAppTask _initAppTask fV
;         taskid -> R10
	.even
_initAppTask::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 100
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
; #include "bits.h"
; #include "cs8416.h"
; #include "boardtype.h"
; #include "dtsserial.h"
; 
; #include "common/gearos.h"
; #include "common/candrv.h"
; #include "common/clock.h"
; #include "common/upgrade.h" 
; #include "common/as.h" 
; #include "framework/menucomm.h"
; #include "framework/logman.h"
; 
; // loop control constants
; #define PAUSE_TASK  0
; #define RUN_QUIET   1
; #define RUN_ONCE    1
; #define RUN_TASK    2
; 
; #define MAX_GROUP   4
; #define MAX_EXTAUD  2
; #define LED_ON      1
; #define LED_OFF     0
; 
; #define DIALNORM_ENABLE  0x00
; #define DIALNORM_DISABLE 0x07
; 
; #define YES 1
; #define NO  0
; 
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static uint8 initDts = NO;   //if 1 initialize the daughter board
; static uint8 chkDboard = NO; //if 1 check to see if daughter board is compatible
; static uint8 dboardOk = YES; //1 means daughter board is compatible 0 means it is not
; static uint8 dtsInitialized = NO;
; #endif
; #endif
; static uint8 loopAfterReset = 0; // number of main loops after a reset
; static uint8 errLed = 1; //for blinking error LED when daughter board incompatible
; static uint8 loopVar1 = 0;  //counter for blinking error LED
; static uint8 loopVar2 = 220; //counter for disabling the menues when incompatible daughter board
; static uint8 resetHappened = YES; //1 = reset had just happened
; static uint8 goInReset = NO;
; static uint8 wentInReset = NO;
;  
; // task id used to signal task in GearOS
; static uint8 appTaskID = NO_TASKID;
; 
; // run control for debug - run, pause, or single loop
; static uint8 runCtrl = RUN_TASK;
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
	.dbline 101
;    appTaskID = taskid;
	sts _appTaskID,R10
	.dbline 102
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
	.dbline 111
; }
; 
; /**
;  *  Signals the task to execute one loop.
;  *  This works only when the task is run via gearos.
;  *  Use this if you want to shedule the task to run on an interrupt.
;  */
; void signalAppTask(void)
; {
	.dbline 112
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
	.dbline 120
; }
; 
; /**
;  *  Debug tool to pause the task or run a single loop.
;  *  Set 0 to pause, 2 to run, 1 to execute a single loop.
;  */
; void setRunControl(uint8 value)
; {
	.dbline 121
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
	.dbline 129
; }
; 
; /**
;  *  Runs the application without gearos. 
;  *  This function never returns.
;  */
; void runAppTask(void)
; {
	.dbline 130
;    appInit();
	xcall _appInit
	.dbline 133
;    
;    // run forever
;    for (;;)
L8:
	.dbline 134
;    {
	.dbline 136
;       // service the application
;       appTask();
	xcall _appTask
	.dbline 139
; 
;       // see if any messages are waiting
;       canReceive();
	xcall _canReceive
	.dbline 142
;       
;       // ping the watchdog
;       WDR();
	wdr
	.dbline 143
;    }
	.dbline 133
	.dbline 133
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
	.dbline 155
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
	.dbline 163
;    // nothing to do?
; }
;    
; /**
;  *  update the front panel Leds
;  */
; static void updateLeds(uint8 vidStandard, uint8 audioDetect, uint8 extAudDetect)
; {
	.dbline 167
;    uint8 ix;
;    
;    // set the video standard LEDs
;    if (vidStandard == LOCK_SD)
	cpi R20,1
	brne L14
X1:
	.dbline 168
;    {
	.dbline 169
;       setSDLed(LED_ON);
	ldi R16,1
	xcall _setSDLed
	.dbline 170
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 171
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 172
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 173
;    }
	xjmp L15
L14:
	.dbline 174
;    else if (vidStandard == LOCK_HD)
	cpi R20,2
	brne L16
X2:
	.dbline 175
;    {
	.dbline 176
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 177
;       setHDLed(LED_ON);
	ldi R16,1
	xcall _setHDLed
	.dbline 178
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 179
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 180
;    }
	xjmp L17
L16:
	.dbline 181
;    else if (vidStandard == LOCK_3GA ||
	cpi R20,3
	breq L20
X3:
	cpi R20,4
	brne L18
X4:
L20:
	.dbline 183
;             vidStandard == LOCK_3GB)
;    {
	.dbline 184
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 185
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 186
;       set3GLed(LED_ON);
	ldi R16,1
	xcall _set3GLed
	.dbline 187
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 188
;    }
	xjmp L19
L18:
	.dbline 190
;    else
;    {
	.dbline 191
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 192
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 193
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 194
;       setErrLed(LED_ON);
	ldi R16,1
	xcall _setErrLed
	.dbline 195
;    }
L19:
L17:
L15:
	.dbline 198
;    
;    // set the Audio LEDs to reflect the groups detected on SDI input
;    for (ix = 0; ix < MAX_GROUP; ix++)
	clr R20
	xjmp L24
L21:
	.dbline 199
;    {
	.dbline 200
;       setAudioLed(ix, ((audioDetect >> ix) & 0x01) != 0);
	mov R16,R10
	mov R17,R20
	xcall lsr8
	mov R24,R16
	andi R24,1
	breq L25
X5:
	ldi R22,1
	ldi R23,0
	xjmp L26
L25:
	clr R22
	clr R23
L26:
	mov R18,R22
	mov R16,R20
	xcall _setAudioLed
	.dbline 201
;    }
L22:
	.dbline 198
	inc R20
L24:
	.dbline 198
	cpi R20,4
	brlo L21
X6:
	.dbline 204
;    
;    // set the Audio LEDs to reflect the groups detected on SDI input
;    for (ix = 0; ix < MAX_EXTAUD; ix++)
	clr R20
	xjmp L30
L27:
	.dbline 205
;    {
	.dbline 206
;       setAesLed(ix, ((extAudDetect >> ix) & 0x01) != 0);
	ldd R16,y+6
	mov R17,R20
	xcall lsr8
	mov R24,R16
	andi R24,1
	breq L31
X7:
	ldi R22,1
	ldi R23,0
	xjmp L32
L31:
	clr R22
	clr R23
L32:
	mov R18,R22
	mov R16,R20
	xcall _setAesLed
	.dbline 207
;    }
L28:
	.dbline 204
	inc R20
L30:
	.dbline 204
	cpi R20,2
	brlo L27
X8:
	.dbline 210
;    
;    // send the values out to the LEDs
;    writeLedReg();
	xcall _writeLedReg
	.dbline -2
L13:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r ix 20 c
	.dbsym l extAudDetect 6 c
	.dbsym r audioDetect 10 c
	.dbsym r vidStandard 20 c
	.dbend
	.dbfunc s getExtPairLock _getExtPairLock fc
;          pairs -> R20
;           temp -> R10
	.even
_getExtPairLock:
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 217
; }
; 
; /*
;  * read external audio input status from cs8416 ICs
;  */
; static uint8 getExtPairLock(void)
; {
	.dbline 219
;    uint8 temp;
;    uint8 pairs = 0;
	clr R20
	.dbline 221
;    
;    temp = cs8416Read(1, 0x0C);
	ldi R18,12
	ldi R16,1
	xcall _cs8416Read
	mov R10,R16
	.dbline 223
; 
;    if ((temp & BIT4) == 0)
	sbrc R16,4
	rjmp L34
X9:
	.dbline 224
;       pairs |= BIT0;
	ori R20,1
L34:
	.dbline 226
; 	  
;    temp = cs8416Read(2, 0x0C);
	ldi R18,12
	ldi R16,2
	xcall _cs8416Read
	mov R10,R16
	.dbline 227
;    if ((temp & BIT4) == 0)
	sbrc R16,4
	rjmp L36
X10:
	.dbline 228
;       pairs |= BIT1;
	ori R20,2
L36:
	.dbline 230
; 
;    return pairs;	  
	mov R16,R20
	.dbline -2
L33:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r pairs 20 c
	.dbsym r temp 10 c
	.dbend
	.dbfunc s dboardIncompatible _dboardIncompatible fV
	.even
_dboardIncompatible:
	sbiw R28,1
	.dbline -1
	.dbline 241
; }
; 
; /*
;  * when a non compatible daughter board is plugged in
;  * this routine will disable the embedding core and all
;  * the control menus on dashboard
;  */
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static void dboardIncompatible(void)
; {
	.dbline 242
;    if (runCtrl == PAUSE_TASK)
	lds R2,_runCtrl
	tst R2
	brne L39
X11:
	.dbline 243
;       return;
	xjmp L38
L39:
	.dbline 245
; 
;    setDtsStatus(0x20); //set DTS status to Incompatible
	ldi R16,32
	ldi R17,0
	xcall _setDtsStatus
	.dbline 247
; 
;    alteraWrite(ALTERA_REG_CONTROL_STATUS, 0x00); //disable FLAG so embedding core wont work
	clr R18
	ldi R16,9
	xcall _alteraWrite
	.dbline 249
;    
;    setSDLed(LED_OFF);      //Set all LEDs OFF
	clr R16
	xcall _setSDLed
	.dbline 250
;    setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 251
;    set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 252
;    setAudioLed(0, LED_OFF);
	clr R18
	clr R16
	xcall _setAudioLed
	.dbline 253
;    setAudioLed(1, LED_OFF);
	clr R18
	ldi R16,1
	xcall _setAudioLed
	.dbline 254
;    setAudioLed(2, LED_OFF);
	clr R18
	ldi R16,2
	xcall _setAudioLed
	.dbline 255
;    setAudioLed(3, LED_OFF);
	clr R18
	ldi R16,3
	xcall _setAudioLed
	.dbline 256
;    setAesLed(0, LED_OFF);
	clr R18
	clr R16
	xcall _setAesLed
	.dbline 257
;    setAesLed(2, LED_OFF);
	clr R18
	ldi R16,2
	xcall _setAesLed
	.dbline 259
; 
;    if (errLed == 1)        //Flash Error LED
	lds R24,_errLed
	cpi R24,1
	brne L41
X12:
	.dbline 260
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	xjmp L42
L41:
	.dbline 262
;    else
; 	  setErrLed(LED_ON);
	ldi R16,1
	xcall _setErrLed
L42:
	.dbline 264
; 
;    writeLedReg(); ///send LED data to FPGA
	xcall _writeLedReg
	.dbline 266
; 	  
;    if (loopVar1++ == 20) //Timer for Error LED Flashing
	lds R2,_loopVar1
	clr R3
	mov R24,R2
	subi R24,255    ; addi 1
	sts _loopVar1,R24
	mov R24,R2
	cpi R24,20
	brne L43
X13:
	.dbline 267
;    {
	.dbline 268
;       loopVar1 = 0;
	clr R2
	sts _loopVar1,R2
	.dbline 269
; 	  errLed ^= 1;
	ldi R24,1
	lds R2,_errLed
	eor R2,R24
	sts _errLed,R2
	.dbline 270
;    }	    
L43:
	.dbline 272
; 
;    if (loopVar2++ == 250)  //Disable All the Menues but only once
	lds R2,_loopVar2
	clr R3
	mov R24,R2
	subi R24,255    ; addi 1
	sts _loopVar2,R24
	mov R24,R2
	cpi R24,250
	brne L45
X14:
	.dbline 273
;    {
	.dbline 274
;       loopVar2 = 0;
	clr R2
	sts _loopVar2,R2
	.dbline 275
; 	  sendMenuChangeTrap(1, 0, 0);    
	std y+0,R2
	clr R18
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 276
;       sendMenuChangeTrap(1, 1, 0);
	clr R2
	std y+0,R2
	ldi R18,1
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 277
;       sendMenuChangeTrap(1, 2, 0);
	clr R2
	std y+0,R2
	ldi R18,2
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 278
;       sendMenuChangeTrap(1, 3, 0);
	clr R2
	std y+0,R2
	ldi R18,3
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 280
; #ifdef DTS_NLC
;       sendMenuChangeTrap(1, 4, 0);
	clr R2
	std y+0,R2
	ldi R18,4
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 281
;       sendMenuChangeTrap(1, 5, 0);
	clr R2
	std y+0,R2
	ldi R18,5
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 282
;       sendMenuChangeTrap(1, 6, 0);
	clr R2
	std y+0,R2
	ldi R18,6
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 284
; #endif
;       sendMenuChangeTrap(0, 2, 0);
	clr R2
	std y+0,R2
	ldi R18,2
	clr R16
	xcall _sendMenuChangeTrap
	.dbline 285
;    }	  
L45:
	.dbline -2
L38:
	.dbline 0 ; func end
	adiw R28,1
	ret
	.dbend
	.dbfunc s readEmbAudFmt _readEmbAudFmt fl
;            emb -> y+0
;      audioStat -> R10
	.even
_readEmbAudFmt:
	st -y,R10
	st -y,R12
	sbiw R28,4
	.dbline -1
	.dbline 293
; }
; #endif
; #endif
; /*
;  * read embedded audio formats from FPGA
;  */
; static uint32 readEmbAudFmt(void)
; {
	.dbline 297
;    unsigned char audioStat;
;    unsigned long emb;
;    
;    audioStat = alteraRead(0x33);
	ldi R16,51
	xcall _alteraRead
	mov R10,R16
	.dbline 298
;    emb = audioStat; 
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	.dbline 299
;    emb <<= 8;
	ldi R24,8
	ldi R25,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R24
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 300
;    audioStat = alteraRead(0x32);
	ldi R16,50
	xcall _alteraRead
	mov R10,R16
	.dbline 301
;    emb |= audioStat; 
	mov R2,R10
	clr R3
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 302
;    emb <<= 8;
	ldi R24,8
	ldi R25,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R24
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 303
;    audioStat = alteraRead(0x31);
	ldi R16,49
	xcall _alteraRead
	mov R12,R16
	mov R10,R12
	.dbline 304
;    emb |= audioStat; 
	mov R2,R10
	clr R3
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 305
;    emb <<= 8;
	ldi R24,8
	ldi R25,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R24
	xcall lsl32
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 306
;    audioStat = alteraRead(0x30);
	ldi R16,48
	xcall _alteraRead
	mov R12,R16
	mov R10,R12
	.dbline 307
;    emb |= audioStat; 
	mov R2,R10
	clr R3
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 309
; 
;    return emb;
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	.dbline -2
L47:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l emb 0 l
	.dbsym r audioStat 10 c
	.dbend
	.dbfunc s countLoopsAfterReset _countLoopsAfterReset fV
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
;         vidInf -> R10,R11
	.even
_countLoopsAfterReset:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 319
; }
; 
; /*
;  * count the first 10 loops after each reset
;  * set FLAG to enable audio embedder in second loop when everything else is set
;  * after 10 loops set the flag for check the daughter board
;  */
;  
; static void countLoopsAfterReset(VidInfo* vidInf)
; {
	.dbline 320
;    if (resetHappened)
	lds R2,_resetHappened
	tst R2
	breq L49
X15:
	.dbline 321
;    {
	.dbline 322
;    	  if (loopAfterReset < 1)
	lds R24,_loopAfterReset
	cpi R24,1
	brsh L51
X16:
	.dbline 323
; 	  {    
	.dbline 327
; #ifdef DOLBY_DECODER
;          updateDialnorm();
; #endif		 
; 		 loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 328
; 	  }	
	xjmp L52
L51:
	.dbline 329
; 	  else if(loopAfterReset < 2)
	lds R24,_loopAfterReset
	cpi R24,2
	brsh L53
X17:
	.dbline 330
; 	  {		
	.dbline 331
; 	     gs2970SetPayloadID(vidInf, 1); //setup deseilizer according to SDI format
	ldi R18,1
	movw R16,R10
	xcall _gs2970SetPayloadID
	.dbline 332
;          gs2962Set3GLevel(vidInf, 0); //setup serializer according to SDI format
	clr R18
	movw R16,R10
	xcall _gs2962Set3GLevel
	.dbline 334
; 		 
; 		 alteraWrite(ALTERA_REG_CONTROL_STATUS, 0x01); //enable audio embedder
	ldi R18,1
	ldi R16,9
	xcall _alteraWrite
	.dbline 336
; 
; 		 loopAfterReset++;
	lds R24,_loopAfterReset
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 337
; 	  }
	xjmp L54
L53:
	.dbline 338
; 	  else if (loopAfterReset < 10)
	lds R24,_loopAfterReset
	cpi R24,10
	brsh L55
X18:
	.dbline 339
; 	  {
	.dbline 340
; 		 loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 341
;       }
	xjmp L56
L55:
	.dbline 343
; 	  else
;       {
	.dbline 344
; 		 resetHappened = NO;
	clr R2
	sts _resetHappened,R2
	.dbline 347
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; 		 chkDboard = YES; //set flag for checking daughter board
	ldi R24,1
	sts _chkDboard,R24
	.dbline 350
; #endif
; #endif
; 		 loopAfterReset = 0;
	sts _loopAfterReset,R2
	.dbline 351
;       }		 		 		 	
L56:
L54:
L52:
	.dbline 352
;    } 
L49:
	.dbline -2
L48:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r vidInf 10 pS[_VidInfo]
	.dbend
	.dbfunc s readEmbAudGrp _readEmbAudGrp fc
;    vidStandard -> R10
	.even
_readEmbAudGrp:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 359
; }
; 
; /*
;  * read embedde audio groups status from FPGA
;  */
; static uint8 readEmbAudGrp(uint8 vidStandard)
; {
	.dbline 360
;    if (vidStandard == LOCK_NONE)
	tst R10
	brne L58
X19:
	.dbline 361
;       return 0;
	clr R16
	xjmp L57
L58:
	.dbline 363
;    else 
;       return alteraRead(0x05);
	ldi R16,5
	xcall _alteraRead
	.dbline -2
L57:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r vidStandard 10 c
	.dbend
	.dbfunc s chkDboardCompatible _chkDboardCompatible fV
;       modelnum -> y+0
;    dtsErrorPin -> R20
	.even
_chkDboardCompatible:
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 383
; }
; 
; /*
;  * read the model number to see if that is the correct daughter board\
;  */
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; 
; #ifdef DTS_MULTIMERGE
; #define MODEL_NUMBER 0x2604
; #endif
; #ifdef DTS_NLC
; #define MODEL_NUMBER 0x2605
; #endif
; #ifdef DTS_UPMIX
; #define MODEL_NUMBER 0x2601
; #endif
; 
; static void chkDboardCompatible(void)
; {
	.dbline 384
;    uint8 dtsErrorPin = alteraRead(0x20) & BIT0;
	ldi R16,32
	xcall _alteraRead
	mov R20,R16
	andi R20,1
	.dbline 385
;    unsigned short modelnum = 0;
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	.dbline 387
;    
;    if ((dtsErrorPin) && (isDtsSpiReady()))
	tst R20
	breq L61
X20:
	xcall _isDtsSpiReady
	tst R16
	breq L61
X21:
	.dbline 388
;    {	
	.dbline 389
;       if (Get_ModelNumber (0x00, &modelnum))
	movw R18,R28
	clr R16
	xcall _Get_ModelNumber
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	breq L63
X22:
	.dbline 390
; 	  {
	.dbline 392
; 	     //cprintf("modelnum = %X\n", modelnum);
; 	     if (modelnum != MODEL_NUMBER)
	ldd R24,y+0
	ldd R25,y+1
	cpi R24,5
	ldi R30,38
	cpc R25,R30
	breq L65
X23:
	.dbline 393
; 		    dboardOk = NO;
	clr R2
	sts _dboardOk,R2
	xjmp L66
L65:
	.dbline 395
; 	     else 
; 	        initDts = YES;	 
	ldi R24,1
	sts _initDts,R24
L66:
	.dbline 396
;          chkDboard = NO;
	clr R2
	sts _chkDboard,R2
	.dbline 397
; 	  }	 
L63:
	.dbline 398
;    }
L61:
	.dbline -2
L60:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym l modelnum 0 s
	.dbsym r dtsErrorPin 20 c
	.dbend
	.dbfunc s resetAndInit _resetAndInit fV
;           temp -> R20
	.even
_resetAndInit:
	st -y,R20
	.dbline -1
	.dbline 445
; }
; #endif	 
; #endif
; 
; /**
;  * Reset Dolby Card for 2ms
;  */
; #ifdef DOLBY_DECODER
; static void resetDolbyCard(void)
; {
;    alteraWrite(ALTERA_REG_DOLBY_RESET, 0x01); //make sure it is high
;    waitMillis(2);
;    alteraWrite(ALTERA_REG_DOLBY_RESET, 0x00);
;    waitMillis(2);
;    alteraWrite(ALTERA_REG_DOLBY_RESET, 0x01);
; }
; #endif
;  
; /**
;  *  updates the dialnorm setting for FPGA
;  */
; #ifdef DOLBY_DECODER
; void updateDialnorm(void)
; {
;    uint8 dialnorm = getDialnormSetting();
;    uint8 reg21 = 0;
;    
;    if (dialnorm == 0)
;       reg21 = DIALNORM_ENABLE;
;    else
;       reg21 = DIALNORM_DISABLE;
; 	       
;    alteraWrite(ALTERA_REG_DIALNORM, reg21);
; 
;    //hold the Dolby card in reset for at least 150 us
;    resetDolbyCard();
; }
; #endif
; 
; /**
;  * This is the routine  for providing a reset signal
;  * for 25ms long which resets the whole FPGA core and
;  * daughter board(dolby or dts) and after that initializes
;  * all the components
;  */
; static void resetAndInit(void)
; {
	.dbline 446
;    enableAltera();  //Make sure it is not reset
	xcall _enableAltera
	.dbline 447
;    waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 448
;    disableAltera(); //pull down reset
	xcall _disableAltera
	.dbline 449
;    waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 450
;    enableAltera();  //take it out of reset
	xcall _enableAltera
	.dbline 451
;    waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 452
;    alteraInitSpi();
	xcall _alteraInitSpi
	.dbline 455
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 457
;       // bring the GS2970 out of reset
;       uint8 temp = alteraRead(0x16);
	ldi R16,22
	xcall _alteraRead
	mov R20,R16
	.dbline 458
;       temp |= 0x10;
	ori R20,16
	.dbline 459
;       alteraWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraWrite
	.dbline 460
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 463
; 
;       // bring the GS2962 out of reset
;       temp = alteraRead(0x14);
	ldi R16,20
	xcall _alteraRead
	mov R20,R16
	.dbline 464
;       temp |= 0x10;
	ori R20,16
	.dbline 465
;       alteraWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraWrite
	.dbline 466
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 469
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraWrite
	.dbline 470
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraWrite
	.dbline 471
;    }
	.dbline 474
; 
;    // init the LED registers
;    initLeds();
	xcall _initLeds
	.dbline 477
;    
;    // enable and initialize the audio receivers
;    cs8416Reset();
	xcall _cs8416Reset
	.dbline 478
;    cs8416Enable();
	xcall _cs8416Enable
	.dbline 479
;    cs8416Init(1);
	ldi R16,1
	xcall _cs8416Init
	.dbline 480
;    cs8416Init(2);
	ldi R16,2
	xcall _cs8416Init
	.dbline 483
; 
;    // initialize the deserializer and serializer
;    gs2970Init();
	xcall _gs2970Init
	.dbline 484
;    gs2962Init();
	xcall _gs2962Init
	.dbline 486
; 
;    writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 487
;    writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 491
; 
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    dtsInitialized = NO;
	clr R2
	sts _dtsInitialized,R2
	.dbline 494
; #endif   
; #endif
;    resetHappened = YES;
	ldi R24,1
	sts _resetHappened,R24
	.dbline -2
L67:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbend
	.dbfunc s resetIfNewLock _resetIfNewLock fV
;     lockstatus -> R10
	.even
_resetIfNewLock:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 503
; }
; 
; /**
;  * Checks the lock status, when acquires LOCK after
;  * a NO_LOCK situation, It resets the FPGA for 10mS
;  * then initializes everything
;  */
; static void resetIfNewLock(uint8 lockstatus)
; {
	.dbline 504
;    if (goInReset == YES)
	lds R24,_goInReset
	cpi R24,1
	brne L69
X24:
	.dbline 505
;    {
	.dbline 506
;       if (!resetHappened)
	lds R2,_resetHappened
	tst R2
	brne L71
X25:
	.dbline 507
; 	  {
	.dbline 508
;          resetAndInit();
	xcall _resetAndInit
	.dbline 509
; 	  }	 
L71:
	.dbline 510
; 	  goInReset = NO;
	clr R2
	sts _goInReset,R2
	.dbline 511
; 	  wentInReset = YES;
	ldi R24,1
	sts _wentInReset,R24
	.dbline 512
;    }
	xjmp L70
L69:
	.dbline 514
;    else
;    {
	.dbline 515
;       if (lockstatus == LOCK_NONE)
	tst R10
	brne L73
X26:
	.dbline 516
;       {
	.dbline 517
;           wentInReset = NO;
	clr R2
	sts _wentInReset,R2
	.dbline 518
; 	  }
	xjmp L74
L73:
	.dbline 519
;       else if (wentInReset == NO)
	lds R2,_wentInReset
	tst R2
	brne L75
X27:
	.dbline 520
; 	  {
	.dbline 521
; 		     goInReset = YES;
	ldi R24,1
	sts _goInReset,R24
	.dbline 522
; 	  }
L75:
L74:
	.dbline 523
;    }
L70:
	.dbline -2
L68:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r lockstatus 10 c
	.dbend
	.dbfunc s sdiFormatSelector _sdiFormatSelector fV
	.area  func_lit(rom, con, rel)
L97:
	.word `L86
	.word `L78
	.word `L83
	.word `L78
	.word `L84
	.word `L78
	.word `L82
	.word `L78
	.word `L81
	.word `L78
	.word `L93
	.word `L90
	.word `L92
	.word `L88
	.word `L78
	.word `L78
	.word `L87
	.word `L85
	.word `L78
	.word `L78
	.word `L95
	.word `L94
	.area text(rom, con, rel)
;          group -> R22
;           reg4 -> R20
;           info -> R22,R23
	.even
_sdiFormatSelector:
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 531
; }    
; 
; /**
;  * sends SDI format to fpga to be used
;  * in embedding core
;  */
; static void sdiFormatSelector(VidInfo *info)
; {
	.dbline 532
;    uint8 reg4 = 0;
	clr R20
	.dbline 535
;    uint8 group;
;    
;    switch (info->format)
	movw R30,R22
	ldd R22,z+1
	clr R23
	cpi R22,0
	ldi R30,0
	cpc R23,R30
	brge X37
	xjmp L78
X37:
X28:
	ldi R24,21
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L96
X29:
	ldi R24,<L97
	ldi R25,>L97
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X30:
	.dbfile C:\Ali\Projects\v602\M6205\application\apptask.c
L96:
	cpi R22,43
	ldi R30,0
	cpc R23,R30
	breq L91
X31:
	cpi R22,45
	ldi R30,0
	cpc R23,R30
	breq L89
X32:
	xjmp L78
L81:
	.dbline 538
;    {
;       case GEN_720P24:
; 	     reg4 = 0x0C;
	ldi R20,12
	.dbline 539
; 	  break;
	xjmp L79
L82:
	.dbline 542
; 	  
; 	  case GEN_720P25:
; 	     reg4 = 0x0B;
	ldi R20,11
	.dbline 543
; 	  break;
	xjmp L79
L83:
	.dbline 546
; 	  
; 	  case GEN_720P30:
; 	     reg4 = 0x0A;
	ldi R20,10
	.dbline 547
; 	  break;
	xjmp L79
L84:
	.dbline 550
; 	  
; 	  case GEN_720P50:
; 	     reg4 = 0x09;
	ldi R20,9
	.dbline 551
; 	  break;
	xjmp L79
L85:
	.dbline 554
; 	  
; 	  case GEN_1080SF24:
; 	     reg4 = 0x08;
	ldi R20,8
	.dbline 555
; 	  break;
	xjmp L79
L86:
	.dbline 558
; 	  
; 	  case GEN_720P60:
; 	     reg4 = 0x07;
	ldi R20,7
	.dbline 559
; 	  break;
	xjmp L79
L87:
	.dbline 562
; 	  
; 	  case GEN_1080P24:
; 	     reg4 = 0x06;
	ldi R20,6
	.dbline 563
; 	  break;
	xjmp L79
L88:
	.dbline 566
; 	  
; 	  case GEN_1080P25:
; 	     reg4 = 0x05;
	ldi R20,5
	.dbline 567
; 	  break;
	xjmp L79
L89:
	.dbline 570
; 	  
; 	  case GEN_1080P50:
; 	     reg4 = 0x05;
	ldi R20,5
	.dbline 571
; 	  break;
	xjmp L79
L90:
	.dbline 574
; 	  
; 	  case GEN_1080P30:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 575
; 	  break;
	xjmp L79
L91:
	.dbline 578
; 	  
; 	  case GEN_1080P60:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 579
; 	  break;
	xjmp L79
L92:
	.dbline 582
; 	  
; 	  case GEN_1080I50:
; 	     reg4 = 0x03;
	ldi R20,3
	.dbline 583
; 	  break;
	xjmp L79
L93:
	.dbline 586
; 	  
; 	  case GEN_1080I60:
; 	     reg4 = 0x02;
	ldi R20,2
	.dbline 587
; 	  break;
	xjmp L79
L94:
	.dbline 590
; 	  
; 	  case GEN_1080I50X:
; 	     reg4 = 0x01;
	ldi R20,1
	.dbline 591
; 	  break;
	xjmp L79
L95:
	.dbline 594
; 	   
; 	  case GEN_1035I60:
; 	     reg4 = 0x00;
	clr R20
	.dbline 595
; 	  break;
	xjmp L79
L78:
	.dbline 598
;    
;       default:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 599
; 	  break;
L79:
	.dbline 602
;    }
;    
;    group = getAudioGroups();
	xcall _getAudioGroups
	mov R22,R16
	.dbline 603
;    if (group == 3)
	cpi R16,3
	brne L98
X33:
	.dbline 604
;       reg4 |= 0xF0;
	ori R20,240
	xjmp L99
L98:
	.dbline 605
;    else if (group == 2)
	cpi R22,2
	brne L100
X34:
	.dbline 606
;       reg4 |= 0x70;
	ori R20,112
	xjmp L101
L100:
	.dbline 607
;    else if (group == 1)
	cpi R22,1
	brne L102
X35:
	.dbline 608
;       reg4 |= 0x30;
	ori R20,48
	xjmp L103
L102:
	.dbline 609
;    else if (group == 0)
	tst R22
	brne L104
X36:
	.dbline 610
;       reg4 |= 0x10;
	ori R20,16
L104:
L103:
L101:
L99:
	.dbline 613
; 
;    //cprintf("Writing %X to Address 0x04\n", reg4);
;    alteraWrite(ALTERA_REG_VIDEO_XLNX_HDEMBD, reg4);
	mov R18,R20
	ldi R16,4
	xcall _alteraWrite
	.dbline -2
L77:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r group 22 c
	.dbsym r reg4 20 c
	.dbsym r info 22 pS[_VidInfo]
	.dbend
	.dbfunc s set1001Flag _set1001Flag fV
;      timingReg -> R10,R11
	.even
_set1001Flag:
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 623
; //   cprintf("Reading %X from Address 0x04\n", alteraRead(0x04)); 	  
;    
; }
; 
; /**
;  * Sends a flag to fpga whenever the frequency 
;  * is non-integer (divided by 1.001)
;  */
; static void set1001Flag(void)
; {
	.dbline 626
;    uint16 timingReg;
;     
;    timingReg = gs2970Read(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970Read
	movw R10,R16
	.dbline 627
;    if (timingReg & BIT13)
	sbrs R17,5
	rjmp L107
X38:
	.dbline 628
; 	  alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);
	clr R18
	ldi R16,13
	xcall _alteraWrite
	xjmp L108
L107:
	.dbline 630
;    else
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x10);
	ldi R18,16
	ldi R16,13
	xcall _alteraWrite
L108:
	.dbline -2
L106:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r timingReg 10 i
	.dbend
	.dbfunc s set3gFlag _set3gFlag fV
;          reg10 -> R20
;           info -> R10,R11
	.even
_set3gFlag:
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 638
; }
; 
; /**
;  * Sends a flag to fpga whenever the format
;  * is 3G
;  */
; static void set3gFlag(VidInfo *info)
; {
	.dbline 639
;    uint8 reg10 = 0;
	clr R20
	.dbline 641
;    
;    if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
	movw R30,R10
	ldd R2,z+0
	clr R3
	mov R24,R2
	cpi R24,4
	breq L112
X39:
	cpi R24,3
	brne L110
X40:
L112:
	.dbline 642
;       reg10 |= BIT4;
	ori R20,16
L110:
	.dbline 644
; 	  
;    alteraWrite(ALTERA_REG_VIDEO_1, reg10);
	mov R18,R20
	ldi R16,16
	xcall _alteraWrite
	.dbline -2
L109:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r reg10 20 c
	.dbsym r info 10 pS[_VidInfo]
	.dbend
	.dbfunc e isDtsInitialized _isDtsInitialized fc
	.even
_isDtsInitialized::
	.dbline -1
	.dbline 650
; }
; 
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; uint8 isDtsInitialized(void)
; {
	.dbline 651
;    return dtsInitialized;
	lds R16,_dtsInitialized
	.dbline -2
L113:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e appTask _appTask fV
;        vidInfo -> y+5
;      extAudFmt -> R14
;      embAudFmt -> y+1
;     extAudPair -> R12
;      embAudGrp -> R10
	.even
_appTask::
	xcall push_xgset30FC
	sbiw R28,17
	.dbline -1
	.dbline 660
; }
; #endif
; #endif
; 
; /**
;  *  Single iteration of the main task loop (used for gearos).
;  */
; void appTask(void)
; {
	.dbline 662
;    VidInfo vidInfo;
;    uint8  embAudGrp = 0;
	clr R10
	.dbline 663
;    uint8  extAudPair = 0;
	clr R12
	.dbline 664
;    long embAudFmt = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+1,R24
	std y+2,R25
	std y+3,R26
	std y+4,R27
	.dbline 665
;    uint8 extAudFmt = 0;
	clr R14
	.dbline 667
; 
;    if (hasAlteraProgStart())
	xcall _hasAlteraProgStart
	tst R16
	breq L115
X41:
	.dbline 668
;    {
	.dbline 669
;       PORTE |= BIT0;
	sbi 0xe,0
	.dbline 670
;    }
	xjmp L116
L115:
	.dbline 673
; #ifndef M6205A   
; #ifndef DOLBY_DECODER
;    else if (dboardOk == NO)
	lds R2,_dboardOk
	tst R2
	brne L117
X42:
	.dbline 674
;    {
	.dbline 675
;       dboardIncompatible();
	xcall _dboardIncompatible
	.dbline 676
;    }
	xjmp L118
L117:
	.dbline 679
; #endif
; #endif   
;    else if (isAlteraReady())
	xcall _isAlteraReady
	tst R16
	brne X47
	xjmp L119
X47:
X43:
	.dbline 680
;    {
	.dbline 687
; #ifdef CLI_AVAILABLE
;       if (runCtrl == PAUSE_TASK)
;          return;
; #endif      
; 	  
; 	  // get the video input information - this includes the lock bit
;       gs2970ReadVidInfo(&vidInfo);
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _gs2970ReadVidInfo
	.dbline 690
; 
;       // if aquire a lock after no-lock reset the cores
; 	  resetIfNewLock(vidInfo.standard);
	ldd R16,y+5
	xcall _resetIfNewLock
	.dbline 693
;    
; 	  // configure the audio group count on the FPGA
; 	  alteraWrite(ALTERA_REG_AUDIO_GROUPS, getAudioGroups());
	xcall _getAudioGroups
	movw R20,R16
	mov R18,R20
	ldi R16,34
	xcall _alteraWrite
	.dbline 696
; 
;       // get the embedded audio information
;       embAudGrp = readEmbAudGrp(vidInfo.standard);
	ldd R16,y+5
	xcall _readEmbAudGrp
	mov R20,R16
	mov R10,R20
	.dbline 697
; 	  embAudFmt = readEmbAudFmt();
	xcall _readEmbAudFmt
	std y+1,R16
	std y+2,R17
	std y+3,R18
	std y+4,R19
	.dbline 700
; 	  
;       // get the external audio information
; 	  extAudFmt = alteraRead(0x41);
	ldi R16,65
	xcall _alteraRead
	mov R20,R16
	mov R14,R20
	.dbline 701
; 	  extAudPair = getExtPairLock();
	xcall _getExtPairLock
	mov R20,R16
	mov R12,R20
	.dbline 704
; 	  
;       // update the status parameters for Dashboard
;       setSdiStandard(vidInfo.standard);
	ldd R16,y+5
	clr R17
	xcall _setSdiStandard
	.dbline 705
;       setSdiFormat(&vidInfo);
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _setSdiFormat
	.dbline 706
;       setEmbFormat(embAudFmt, embAudGrp);
	std y+0,R10
	ldd R16,y+1
	ldd R17,y+2
	ldd R18,y+3
	ldd R19,y+4
	xcall _setEmbFormat
	.dbline 707
; 	  setExtFormat(extAudFmt, extAudPair);
	mov R18,R12
	mov R16,R14
	xcall _setExtFormat
	.dbline 712
; #ifndef M6205A
; #ifdef DOLBY_DECODER
;       setDolbyStatus(alteraRead(0x20));
; #else
;       setDtsStatus(alteraRead(0x20));
	ldi R16,32
	xcall _alteraRead
	mov R14,R16
	clr R17
	xcall _setDtsStatus
	.dbline 717
; #endif
; #endif
; 
;       // update the LEDs
;       updateLeds(vidInfo.standard, embAudGrp, extAudPair);
	std y+0,R12
	mov R18,R10
	ldd R16,y+5
	xcall _updateLeds
	.dbline 720
;    
;       //Send 1001 Flag to FPGA
; 	  set1001Flag();
	xcall _set1001Flag
	.dbline 723
; 
; 	  //Send 3G Flag
; 	  set3gFlag(&vidInfo);
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _set3gFlag
	.dbline 726
; 
;       // send SDI format information to FPGA
; 	  sdiFormatSelector(&vidInfo);
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _sdiFormatSelector
	.dbline 730
;      
; 	  // count the number of itterations and setup audio embedder, 
; 	  // serializer, deserializer and daughter board according to that
; 	  countLoopsAfterReset(&vidInfo);
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _countLoopsAfterReset
	.dbline 735
; 	  
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;       //read daughter board model nuimber and see if it is compatible
; 	  if (chkDboard)
	lds R2,_chkDboard
	tst R2
	breq L121
X44:
	.dbline 736
; 	     chkDboardCompatible();
	xcall _chkDboardCompatible
L121:
	.dbline 739
; 	  
; 	  //initialize daughter board
; 	  if (initDts)
	lds R2,_initDts
	tst R2
	breq L123
X45:
	.dbline 740
;          if (initDtsBoard())
	xcall _initDtsBoard
	mov R10,R16
	tst R16
	breq L125
X46:
	.dbline 741
; 		 {
	.dbline 742
;             initDts = NO;
	clr R2
	sts _initDts,R2
	.dbline 743
; 			dtsInitialized = YES;
	ldi R24,1
	sts _dtsInitialized,R24
	.dbline 744
; 	     }		
L125:
L123:
	.dbline 747
; #endif
; #endif
;    } 
L119:
L118:
L116:
	.dbline -2
L114:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgset30FC
	.dbsym l vidInfo 5 S[_VidInfo]
	.dbsym r extAudFmt 14 c
	.dbsym l embAudFmt 1 L
	.dbsym r extAudPair 12 c
	.dbsym r embAudGrp 10 c
	.dbend
;    // update loop control
; #ifdef CLI_AVAILABLE
;    if (runCtrl < RUN_TASK)
;       runCtrl = PAUSE_TASK;
; #endif
; }
; /******************************************************************************/
; /******************************************************************************/
; /******************************************************************************/
; 
