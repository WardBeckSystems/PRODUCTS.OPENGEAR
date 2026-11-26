	.module apptask.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
_loopAfterReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s loopAfterReset _loopAfterReset c
_errLed:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s errLed _errLed c
_loopVar1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s loopVar1 _loopVar1 c
_loopVar2:
	.blkb 1
	.area idata
	.byte 220
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s loopVar2 _loopVar2 c
_resetHappened:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s resetHappened _resetHappened c
_goInReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s goInReset _goInReset c
_wentInReset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s wentInReset _wentInReset c
_appTaskID:
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s appTaskID _appTaskID c
_runCtrl:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbsym s runCtrl _runCtrl c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
	.dbfunc e initAppTask _initAppTask fV
;         taskid -> R10
	.even
_initAppTask::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 97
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
; #ifndef DOLBY_DECODER
; static uint8 initDts = NO;   //if 1 initialize the daughter board
; static uint8 chkDboard = NO; //if 1 check to see if daughter board is compatible
; static uint8 dboardOk = YES; //1 means daughter board is compatible 0 means it is not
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
	.dbline 98
;    appTaskID = taskid;
	sts _appTaskID,R10
	.dbline 99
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
	.dbline 108
; }
; 
; /**
;  *  Signals the task to execute one loop.
;  *  This works only when the task is run via gearos.
;  *  Use this if you want to shedule the task to run on an interrupt.
;  */
; void signalAppTask(void)
; {
	.dbline 109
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
	.dbline 117
; }
; 
; /**
;  *  Debug tool to pause the task or run a single loop.
;  *  Set 0 to pause, 2 to run, 1 to execute a single loop.
;  */
; void setRunControl(uint8 value)
; {
	.dbline 118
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
	.dbline 126
; }
; 
; /**
;  *  Runs the application without gearos. 
;  *  This function never returns.
;  */
; void runAppTask(void)
; {
	.dbline 127
;    appInit();
	xcall _appInit
	.dbline 130
;    
;    // run forever
;    for (;;)
L8:
	.dbline 131
;    {
	.dbline 133
;       // service the application
;       appTask();
	xcall _appTask
	.dbline 136
; 
;       // see if any messages are waiting
;       canReceive();
	xcall _canReceive
	.dbline 139
;       
;       // ping the watchdog
;       WDR();
	wdr
	.dbline 140
;    }
	.dbline 130
	.dbline 130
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
	.dbline 152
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
	.dbline 160
;    // nothing to do?
; }
;    
; /**
;  *  update the front panel Leds
;  */
; static void updateLeds(uint8 vidStandard, uint8 audioDetect, uint8 extAudDetect)
; {
	.dbline 164
;    uint8 ix;
;    
;    // set the video standard LEDs
;    if (vidStandard == LOCK_SD)
	cpi R20,1
	brne L14
X1:
	.dbline 165
;    {
	.dbline 166
;       setSDLed(LED_ON);
	ldi R16,1
	xcall _setSDLed
	.dbline 167
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 168
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 169
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 170
;    }
	xjmp L15
L14:
	.dbline 171
;    else if (vidStandard == LOCK_HD)
	cpi R20,2
	brne L16
X2:
	.dbline 172
;    {
	.dbline 173
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 174
;       setHDLed(LED_ON);
	ldi R16,1
	xcall _setHDLed
	.dbline 175
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 176
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 177
;    }
	xjmp L17
L16:
	.dbline 178
;    else if (vidStandard == LOCK_3GA ||
	cpi R20,3
	breq L20
X3:
	cpi R20,4
	brne L18
X4:
L20:
	.dbline 180
;             vidStandard == LOCK_3GB)
;    {
	.dbline 181
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 182
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 183
;       set3GLed(LED_ON);
	ldi R16,1
	xcall _set3GLed
	.dbline 184
;       setErrLed(LED_OFF);
	clr R16
	xcall _setErrLed
	.dbline 185
;    }
	xjmp L19
L18:
	.dbline 187
;    else
;    {
	.dbline 188
;       setSDLed(LED_OFF);
	clr R16
	xcall _setSDLed
	.dbline 189
;       setHDLed(LED_OFF);
	clr R16
	xcall _setHDLed
	.dbline 190
;       set3GLed(LED_OFF);
	clr R16
	xcall _set3GLed
	.dbline 191
;       setErrLed(LED_ON);
	ldi R16,1
	xcall _setErrLed
	.dbline 192
;    }
L19:
L17:
L15:
	.dbline 195
;    
;    // set the Audio LEDs to reflect the groups detected on SDI input
;    for (ix = 0; ix < MAX_GROUP; ix++)
	clr R20
	xjmp L24
L21:
	.dbline 196
;    {
	.dbline 197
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
	.dbline 198
;    }
L22:
	.dbline 195
	inc R20
L24:
	.dbline 195
	cpi R20,4
	brlo L21
X6:
	.dbline 201
;    
;    // set the Audio LEDs to reflect the groups detected on SDI input
;    for (ix = 0; ix < MAX_EXTAUD; ix++)
	clr R20
	xjmp L30
L27:
	.dbline 202
;    {
	.dbline 203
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
	.dbline 204
;    }
L28:
	.dbline 201
	inc R20
L30:
	.dbline 201
	cpi R20,2
	brlo L27
X8:
	.dbline 207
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
	.dbline 214
; }
; 
; /*
;  * read external audio input status from cs8416 ICs
;  */
; static uint8 getExtPairLock(void)
; {
	.dbline 216
;    uint8 temp;
;    uint8 pairs = 0;
	clr R20
	.dbline 218
;    
;    temp = cs8416Read(1, 0x0C);
	ldi R18,12
	ldi R16,1
	xcall _cs8416Read
	mov R10,R16
	.dbline 220
; 
;    if ((temp & BIT4) == 0)
	sbrc R16,4
	rjmp L34
X9:
	.dbline 221
;       pairs |= BIT0;
	ori R20,1
L34:
	.dbline 223
; 	  
;    temp = cs8416Read(2, 0x0C);
	ldi R18,12
	ldi R16,2
	xcall _cs8416Read
	mov R10,R16
	.dbline 224
;    if ((temp & BIT4) == 0)
	sbrc R16,4
	rjmp L36
X10:
	.dbline 225
;       pairs |= BIT1;
	ori R20,2
L36:
	.dbline 227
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
	.dbfunc s readEmbAudFmt _readEmbAudFmt fl
;            emb -> y+0
;      audioStat -> R10
	.even
_readEmbAudFmt:
	st -y,R10
	st -y,R12
	sbiw R28,4
	.dbline -1
	.dbline 289
; }
; 
; /*
;  * when a non compatible daughter board is plugged in
;  * this routine will disable the embedding core and all
;  * the control menus on dashboard
;  */
; #ifndef DOLBY_DECODER
; static void dboardIncompatible(void)
; {
;    if (runCtrl == PAUSE_TASK)
;       return;
; 
;    setDtsStatus(0x20); //set DTS status to Incompatible
; 
;    alteraWrite(ALTERA_REG_CONTROL_STATUS, 0x00); //disable FLAG so embedding core wont work
;    
;    setSDLed(LED_OFF);      //Set all LEDs OFF
;    setHDLed(LED_OFF);
;    set3GLed(LED_OFF);
;    setAudioLed(0, LED_OFF);
;    setAudioLed(1, LED_OFF);
;    setAudioLed(2, LED_OFF);
;    setAudioLed(3, LED_OFF);
;    setAesLed(0, LED_OFF);
;    setAesLed(2, LED_OFF);
; 
;    if (errLed == 1)        //Flash Error LED
;       setErrLed(LED_OFF);
;    else
; 	  setErrLed(LED_ON);
; 
;    writeLedReg(); ///send LED data to FPGA
; 	  
;    if (loopVar1++ == 20) //Timer for Error LED Flashing
;    {
;       loopVar1 = 0;
; 	  errLed ^= 1;
;    }	    
; 
;    if (loopVar2++ == 250)  //Disable All the Menues but only once
;    {
;       loopVar2 = 0;
; 	  sendMenuChangeTrap(1, 0, 0);    
;       sendMenuChangeTrap(1, 1, 0);
;       sendMenuChangeTrap(1, 2, 0);
;       sendMenuChangeTrap(1, 3, 0);
; #ifdef DTS_NLC
;       sendMenuChangeTrap(1, 4, 0);
;       sendMenuChangeTrap(1, 5, 0);
;       sendMenuChangeTrap(1, 6, 0);
; #endif
;       sendMenuChangeTrap(0, 2, 0);
;    }	  
; }
; #endif
; 
; /*
;  * read embedded audio formats from FPGA
;  */
; static uint32 readEmbAudFmt(void)
; {
	.dbline 293
;    unsigned char audioStat;
;    unsigned long emb;
;    
;    audioStat = alteraRead(0x33);
	ldi R16,51
	xcall _alteraRead
	mov R10,R16
	.dbline 294
;    emb = audioStat; 
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	.dbline 295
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
	.dbline 296
;    audioStat = alteraRead(0x32);
	ldi R16,50
	xcall _alteraRead
	mov R10,R16
	.dbline 297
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
	.dbline 298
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
	.dbline 299
;    audioStat = alteraRead(0x31);
	ldi R16,49
	xcall _alteraRead
	mov R12,R16
	mov R10,R12
	.dbline 300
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
	.dbline 301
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
	.dbline 302
;    audioStat = alteraRead(0x30);
	ldi R16,48
	xcall _alteraRead
	mov R12,R16
	mov R10,R12
	.dbline 303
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
; 
;    return emb;
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	.dbline -2
L38:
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
	.dbline 315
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
	.dbline 316
;    if (resetHappened)
	lds R2,_resetHappened
	tst R2
	breq L40
X11:
	.dbline 317
;    {
	.dbline 318
;    	  if (loopAfterReset < 1)
	lds R24,_loopAfterReset
	cpi R24,1
	brsh L42
X12:
	.dbline 319
; 	  {    
	.dbline 321
; #ifdef DOLBY_DECODER
;          updateDialnorm();
	xcall _updateDialnorm
	.dbline 323
; #endif		 
; 		 loopAfterReset++;
	lds R24,_loopAfterReset
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 324
; 	  }	
	xjmp L43
L42:
	.dbline 325
; 	  else if(loopAfterReset < 2)
	lds R24,_loopAfterReset
	cpi R24,2
	brsh L44
X13:
	.dbline 326
; 	  {		
	.dbline 327
; 	     gs2970SetPayloadID(vidInf, 1); //setup deseilizer according to SDI format
	ldi R18,1
	movw R16,R10
	xcall _gs2970SetPayloadID
	.dbline 328
;          gs2962Set3GLevel(vidInf, 0); //setup serializer according to SDI format
	clr R18
	movw R16,R10
	xcall _gs2962Set3GLevel
	.dbline 330
; 		 
; 		 alteraWrite(ALTERA_REG_CONTROL_STATUS, 0x01); //enable audio embedder
	ldi R18,1
	ldi R16,9
	xcall _alteraWrite
	.dbline 332
; 
; 		 loopAfterReset++;
	lds R24,_loopAfterReset
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 333
; 	  }
	xjmp L45
L44:
	.dbline 334
; 	  else if (loopAfterReset < 10)
	lds R24,_loopAfterReset
	cpi R24,10
	brsh L46
X14:
	.dbline 335
; 	  {
	.dbline 336
; 		 loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 337
;       }
	xjmp L47
L46:
	.dbline 339
; 	  else
;       {
	.dbline 340
; 		 resetHappened = NO;
	clr R2
	sts _resetHappened,R2
	.dbline 344
; #ifndef DOLBY_DECODER
; 		 chkDboard = YES; //set flag for checking daughter board
; #endif
; 		 loopAfterReset = 0;
	sts _loopAfterReset,R2
	.dbline 345
;       }		 		 		 	
L47:
L45:
L43:
	.dbline 346
;    } 
L40:
	.dbline -2
L39:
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
	.dbline 353
; }
; 
; /*
;  * read embedde audio groups status from FPGA
;  */
; static uint8 readEmbAudGrp(uint8 vidStandard)
; {
	.dbline 354
;    if (vidStandard == LOCK_NONE)
	tst R10
	brne L49
X15:
	.dbline 355
;       return 0;
	clr R16
	xjmp L48
L49:
	.dbline 357
;    else 
;       return alteraRead(0x05);
	ldi R16,5
	xcall _alteraRead
	.dbline -2
L48:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r vidStandard 10 c
	.dbend
	.dbfunc s resetDolbyCard _resetDolbyCard fV
	.even
_resetDolbyCard:
	.dbline -1
	.dbline 400
; }
; 
; /*
;  * read the model number to see if that is the correct daughter board\
;  */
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
;    uint8 dtsErrorPin = alteraRead(0x20) & BIT0;
;    unsigned short modelnum = 0;
;    
;    if ((dtsErrorPin) && (isDtsSpiReady()))
;    {	
;       if (Get_ModelNumber (0x00, &modelnum))
; 	  {
; 	     //cprintf("modelnum = %X\n", modelnum);
; 	     if (modelnum != MODEL_NUMBER)
; 		    dboardOk = NO;
; 	     else 
; 	        initDts = YES;	 
;          chkDboard = NO;
; 	  }	 
;    }
; }
; #endif	 
; 
; /**
;  * Reset Dolby Card for 2ms
;  */
; #ifdef DOLBY_DECODER
; static void resetDolbyCard(void)
; {
	.dbline 401
;    alteraWrite(ALTERA_REG_DOLBY_RESET, 0x01); //make sure it is high
	ldi R18,1
	ldi R16,36
	xcall _alteraWrite
	.dbline 402
;    waitMillis(2);
	ldi R16,2
	ldi R17,0
	xcall _waitMillis
	.dbline 403
;    alteraWrite(ALTERA_REG_DOLBY_RESET, 0x00);
	clr R18
	ldi R16,36
	xcall _alteraWrite
	.dbline 404
;    waitMillis(2);
	ldi R16,2
	ldi R17,0
	xcall _waitMillis
	.dbline 405
;    alteraWrite(ALTERA_REG_DOLBY_RESET, 0x01);
	ldi R18,1
	ldi R16,36
	xcall _alteraWrite
	.dbline -2
L51:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e updateDialnorm _updateDialnorm fV
;       dialnorm -> R10
;          reg21 -> R20
	.even
_updateDialnorm::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 414
; }
; #endif
;  
; /**
;  *  updates the dialnorm setting for FPGA
;  */
; #ifdef DOLBY_DECODER
; void updateDialnorm(void)
; {
	.dbline 415
;    uint8 dialnorm = getDialnormSetting();
	xcall _getDialnormSetting
	mov R10,R16
	.dbline 416
;    uint8 reg21 = 0;
	clr R20
	.dbline 418
;    
;    if (dialnorm == 0)
	tst R16
	brne L53
X16:
	.dbline 419
;       reg21 = DIALNORM_ENABLE;
	xjmp L54
L53:
	.dbline 421
;    else
;       reg21 = DIALNORM_DISABLE;
	ldi R20,7
L54:
	.dbline 423
; 	       
;    alteraWrite(ALTERA_REG_DIALNORM, reg21);
	mov R18,R20
	ldi R16,33
	xcall _alteraWrite
	.dbline 426
; 
;    //hold the Dolby card in reset for at least 150 us
;    resetDolbyCard();
	xcall _resetDolbyCard
	.dbline -2
L52:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r dialnorm 10 c
	.dbsym r reg21 20 c
	.dbend
	.dbfunc s resetAndInit _resetAndInit fV
;           temp -> R20
	.even
_resetAndInit:
	st -y,R20
	.dbline -1
	.dbline 437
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
	.dbline 438
;    enableAltera();  //Make sure it is not reset
	xcall _enableAltera
	.dbline 439
;    waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 440
;    disableAltera(); //pull down reset
	xcall _disableAltera
	.dbline 441
;    waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 442
;    enableAltera();  //take it out of reset
	xcall _enableAltera
	.dbline 443
;    waitMillis(25);
	ldi R16,25
	ldi R17,0
	xcall _waitMillis
	.dbline 444
;    alteraInitSpi();
	xcall _alteraInitSpi
	.dbline 447
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 449
;       // bring the GS2970 out of reset
;       uint8 temp = alteraRead(0x16);
	ldi R16,22
	xcall _alteraRead
	mov R20,R16
	.dbline 450
;       temp |= 0x10;
	ori R20,16
	.dbline 451
;       alteraWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraWrite
	.dbline 452
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 455
; 
;       // bring the GS2962 out of reset
;       temp = alteraRead(0x14);
	ldi R16,20
	xcall _alteraRead
	mov R20,R16
	.dbline 456
;       temp |= 0x10;
	ori R20,16
	.dbline 457
;       alteraWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraWrite
	.dbline 458
;       waitMillis(10);
	ldi R16,10
	ldi R17,0
	xcall _waitMillis
	.dbline 461
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraWrite
	.dbline 462
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraWrite
	.dbline 463
;    }
	.dbline 466
; 
;    // init the LED registers
;    initLeds();
	xcall _initLeds
	.dbline 469
;    
;    // enable and initialize the audio receivers
;    cs8416Reset();
	xcall _cs8416Reset
	.dbline 470
;    cs8416Enable();
	xcall _cs8416Enable
	.dbline 471
;    cs8416Init(1);
	ldi R16,1
	xcall _cs8416Init
	.dbline 472
;    cs8416Init(2);
	ldi R16,2
	xcall _cs8416Init
	.dbline 475
; 
;    // initialize the deserializer and serializer
;    gs2970Init();
	xcall _gs2970Init
	.dbline 476
;    gs2962Init();
	xcall _gs2962Init
	.dbline 478
; 
;    writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 479
;    writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 481
; 
;    resetHappened = YES;
	ldi R24,1
	sts _resetHappened,R24
	.dbline -2
L55:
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
	.dbline 490
; }
; 
; /**
;  * Checks the lock status, when acquires LOCK after
;  * a NO_LOCK situation, It resets the FPGA for 10mS
;  * then initializes everything
;  */
; static void resetIfNewLock(uint8 lockstatus)
; {
	.dbline 491
;    if (goInReset == YES)
	lds R24,_goInReset
	cpi R24,1
	brne L57
X17:
	.dbline 492
;    {
	.dbline 493
;       if (!resetHappened)
	lds R2,_resetHappened
	tst R2
	brne L59
X18:
	.dbline 494
; 	  {
	.dbline 495
;          resetAndInit();
	xcall _resetAndInit
	.dbline 496
; 	  }	 
L59:
	.dbline 497
; 	  goInReset = NO;
	clr R2
	sts _goInReset,R2
	.dbline 498
; 	  wentInReset = YES;
	ldi R24,1
	sts _wentInReset,R24
	.dbline 499
;    }
	xjmp L58
L57:
	.dbline 501
;    else
;    {
	.dbline 502
;       if (lockstatus == LOCK_NONE)
	tst R10
	brne L61
X19:
	.dbline 503
;       {
	.dbline 504
;           wentInReset = NO;
	clr R2
	sts _wentInReset,R2
	.dbline 505
; 	  }
	xjmp L62
L61:
	.dbline 506
;       else if (wentInReset == NO)
	lds R2,_wentInReset
	tst R2
	brne L63
X20:
	.dbline 507
; 	  {
	.dbline 508
; 		     goInReset = YES;
	ldi R24,1
	sts _goInReset,R24
	.dbline 509
; 	  }
L63:
L62:
	.dbline 510
;    }
L58:
	.dbline -2
L56:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r lockstatus 10 c
	.dbend
	.dbfunc s sdiFormatSelector _sdiFormatSelector fV
	.area  func_lit(rom, con, rel)
L85:
	.word `L74
	.word `L66
	.word `L71
	.word `L66
	.word `L72
	.word `L66
	.word `L70
	.word `L66
	.word `L69
	.word `L66
	.word `L81
	.word `L78
	.word `L80
	.word `L76
	.word `L66
	.word `L66
	.word `L75
	.word `L73
	.word `L66
	.word `L66
	.word `L83
	.word `L82
	.area text(rom, con, rel)
;          group -> R22
;           reg4 -> R20
;           info -> R22,R23
	.even
_sdiFormatSelector:
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 518
; }    
; 
; /**
;  * sends SDI format to fpga to be used
;  * in embedding core
;  */
; static void sdiFormatSelector(VidInfo *info)
; {
	.dbline 519
;    uint8 reg4 = 0;
	clr R20
	.dbline 522
;    uint8 group;
;    
;    switch (info->format)
	movw R30,R22
	ldd R22,z+1
	clr R23
	cpi R22,0
	ldi R30,0
	cpc R23,R30
	brge X30
	xjmp L66
X30:
X21:
	ldi R24,21
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L84
X22:
	ldi R24,<L85
	ldi R25,>L85
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X23:
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\apptask.c
L84:
	cpi R22,43
	ldi R30,0
	cpc R23,R30
	breq L79
X24:
	cpi R22,45
	ldi R30,0
	cpc R23,R30
	breq L77
X25:
	xjmp L66
L69:
	.dbline 525
;    {
;       case GEN_720P24:
; 	     reg4 = 0x0C;
	ldi R20,12
	.dbline 526
; 	  break;
	xjmp L67
L70:
	.dbline 529
; 	  
; 	  case GEN_720P25:
; 	     reg4 = 0x0B;
	ldi R20,11
	.dbline 530
; 	  break;
	xjmp L67
L71:
	.dbline 533
; 	  
; 	  case GEN_720P30:
; 	     reg4 = 0x0A;
	ldi R20,10
	.dbline 534
; 	  break;
	xjmp L67
L72:
	.dbline 537
; 	  
; 	  case GEN_720P50:
; 	     reg4 = 0x09;
	ldi R20,9
	.dbline 538
; 	  break;
	xjmp L67
L73:
	.dbline 541
; 	  
; 	  case GEN_1080SF24:
; 	     reg4 = 0x08;
	ldi R20,8
	.dbline 542
; 	  break;
	xjmp L67
L74:
	.dbline 545
; 	  
; 	  case GEN_720P60:
; 	     reg4 = 0x07;
	ldi R20,7
	.dbline 546
; 	  break;
	xjmp L67
L75:
	.dbline 549
; 	  
; 	  case GEN_1080P24:
; 	     reg4 = 0x06;
	ldi R20,6
	.dbline 550
; 	  break;
	xjmp L67
L76:
	.dbline 553
; 	  
; 	  case GEN_1080P25:
; 	     reg4 = 0x05;
	ldi R20,5
	.dbline 554
; 	  break;
	xjmp L67
L77:
	.dbline 557
; 	  
; 	  case GEN_1080P50:
; 	     reg4 = 0x05;
	ldi R20,5
	.dbline 558
; 	  break;
	xjmp L67
L78:
	.dbline 561
; 	  
; 	  case GEN_1080P30:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 562
; 	  break;
	xjmp L67
L79:
	.dbline 565
; 	  
; 	  case GEN_1080P60:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 566
; 	  break;
	xjmp L67
L80:
	.dbline 569
; 	  
; 	  case GEN_1080I50:
; 	     reg4 = 0x03;
	ldi R20,3
	.dbline 570
; 	  break;
	xjmp L67
L81:
	.dbline 573
; 	  
; 	  case GEN_1080I60:
; 	     reg4 = 0x02;
	ldi R20,2
	.dbline 574
; 	  break;
	xjmp L67
L82:
	.dbline 577
; 	  
; 	  case GEN_1080I50X:
; 	     reg4 = 0x01;
	ldi R20,1
	.dbline 578
; 	  break;
	xjmp L67
L83:
	.dbline 581
; 	   
; 	  case GEN_1035I60:
; 	     reg4 = 0x00;
	clr R20
	.dbline 582
; 	  break;
	xjmp L67
L66:
	.dbline 585
;    
;       default:
; 	     reg4 = 0x04;
	ldi R20,4
	.dbline 586
; 	  break;
L67:
	.dbline 589
;    }
;    
;    group = getAudioGroups();
	xcall _getAudioGroups
	mov R22,R16
	.dbline 590
;    if (group == 3)
	cpi R16,3
	brne L86
X26:
	.dbline 591
;       reg4 |= 0xF0;
	ori R20,240
	xjmp L87
L86:
	.dbline 592
;    else if (group == 2)
	cpi R22,2
	brne L88
X27:
	.dbline 593
;       reg4 |= 0x70;
	ori R20,112
	xjmp L89
L88:
	.dbline 594
;    else if (group == 1)
	cpi R22,1
	brne L90
X28:
	.dbline 595
;       reg4 |= 0x30;
	ori R20,48
	xjmp L91
L90:
	.dbline 596
;    else if (group == 0)
	tst R22
	brne L92
X29:
	.dbline 597
;       reg4 |= 0x10;
	ori R20,16
L92:
L91:
L89:
L87:
	.dbline 600
; 
;    //cprintf("Writing %X to Address 0x04\n", reg4);
;    alteraWrite(ALTERA_REG_VIDEO_XLNX_HDEMBD, reg4);
	mov R18,R20
	ldi R16,4
	xcall _alteraWrite
	.dbline -2
L65:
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
	.dbline 610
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
	.dbline 613
;    uint16 timingReg;
;     
;    timingReg = gs2970Read(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970Read
	movw R10,R16
	.dbline 614
;    if (timingReg & BIT13)
	sbrs R17,5
	rjmp L95
X31:
	.dbline 615
; 	  alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);
	clr R18
	ldi R16,13
	xcall _alteraWrite
	xjmp L96
L95:
	.dbline 617
;    else
;       alteraWrite(ALTERA_REG_FPGA_MODE, 0x10);
	ldi R18,16
	ldi R16,13
	xcall _alteraWrite
L96:
	.dbline -2
L94:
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
	.dbline 625
; }
; 
; /**
;  * Sends a flag to fpga whenever the format
;  * is 3G
;  */
; static void set3gFlag(VidInfo *info)
; {
	.dbline 626
;    uint8 reg10 = 0;
	clr R20
	.dbline 628
;    
;    if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
	movw R30,R10
	ldd R2,z+0
	clr R3
	mov R24,R2
	cpi R24,4
	breq L100
X32:
	cpi R24,3
	brne L98
X33:
L100:
	.dbline 629
;       reg10 |= BIT4;
	ori R20,16
L98:
	.dbline 631
; 	  
;    alteraWrite(ALTERA_REG_VIDEO_1, reg10);
	mov R18,R20
	ldi R16,16
	xcall _alteraWrite
	.dbline -2
L97:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r reg10 20 c
	.dbsym r info 10 pS[_VidInfo]
	.dbend
	.dbfunc e appTask _appTask fV
;      extAudFmt -> R14
;      embAudFmt -> y+13
;     extAudPair -> R12
;      embAudGrp -> R10
;        vidInfo -> y+1
	.even
_appTask::
	xcall push_xgset30FC
	sbiw R28,17
	.dbline -1
	.dbline 638
; }
; 
; /**
;  *  Single iteration of the main task loop (used for gearos).
;  */
; void appTask(void)
; {
	.dbline 640
;    VidInfo vidInfo;
;    uint8  embAudGrp = 0;
	clr R10
	.dbline 641
;    uint8  extAudPair = 0;
	clr R12
	.dbline 642
;    long embAudFmt = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+13,R24
	std y+14,R25
	std y+15,R26
	std y+16,R27
	.dbline 643
;    uint8 extAudFmt = 0;
	clr R14
	.dbline 645
; 
;    if (hasAlteraProgStart())
	xcall _hasAlteraProgStart
	tst R16
	breq L102
X34:
	.dbline 646
;    {
	.dbline 647
;       PORTE |= BIT0;
	sbi 0xe,0
	.dbline 648
;    }
	xjmp L103
L102:
	.dbline 655
; #ifndef DOLBY_DECODER
;    else if (dboardOk == NO)
;    {
;       dboardIncompatible();
;    }
; #endif   
;    else if (isAlteraReady())
	xcall _isAlteraReady
	tst R16
	brne X36
	xjmp L104
X36:
X35:
	.dbline 656
;    {
	.dbline 663
; #ifdef CLI_AVAILABLE
;       if (runCtrl == PAUSE_TASK)
;          return;
; #endif      
; 	  
; 	  // get the video input information - this includes the lock bit
;       gs2970ReadVidInfo(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _gs2970ReadVidInfo
	.dbline 666
; 
;       // if aquire a lock after no-lock reset the cores
; 	  resetIfNewLock(vidInfo.standard);
	ldd R16,y+1
	xcall _resetIfNewLock
	.dbline 669
;    
; 	  // configure the audio group count on the FPGA
; 	  alteraWrite(ALTERA_REG_AUDIO_GROUPS, getAudioGroups());
	xcall _getAudioGroups
	movw R20,R16
	mov R18,R20
	ldi R16,34
	xcall _alteraWrite
	.dbline 672
; 
;       // get the embedded audio information
;       embAudGrp = readEmbAudGrp(vidInfo.standard);
	ldd R16,y+1
	xcall _readEmbAudGrp
	mov R20,R16
	mov R10,R20
	.dbline 673
; 	  embAudFmt = readEmbAudFmt();
	xcall _readEmbAudFmt
	std y+13,R16
	std y+14,R17
	std y+15,R18
	std y+16,R19
	.dbline 676
; 	  
;       // get the external audio information
; 	  extAudFmt = alteraRead(0x41);
	ldi R16,65
	xcall _alteraRead
	mov R20,R16
	mov R14,R20
	.dbline 677
; 	  extAudPair = getExtPairLock();
	xcall _getExtPairLock
	mov R20,R16
	mov R12,R20
	.dbline 680
; 	  
;       // update the status parameters for Dashboard
;       setSdiStandard(vidInfo.standard);
	ldd R16,y+1
	clr R17
	xcall _setSdiStandard
	.dbline 681
;       setSdiFormat(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _setSdiFormat
	.dbline 682
;       setEmbFormat(embAudFmt, embAudGrp);
	std y+0,R10
	ldd R16,y+13
	ldd R17,y+14
	ldd R18,y+15
	ldd R19,y+16
	xcall _setEmbFormat
	.dbline 683
; 	  setExtFormat(extAudFmt, extAudPair);
	mov R18,R12
	mov R16,R14
	xcall _setExtFormat
	.dbline 685
; #ifdef DOLBY_DECODER
;       setDolbyStatus(alteraRead(0x20));
	ldi R16,32
	xcall _alteraRead
	mov R14,R16
	clr R17
	xcall _setDolbyStatus
	.dbline 691
; #else
;       setDtsStatus(alteraRead(0x20));
; #endif
; 
;       // update the LEDs
;       updateLeds(vidInfo.standard, embAudGrp, extAudPair);
	std y+0,R12
	mov R18,R10
	ldd R16,y+1
	xcall _updateLeds
	.dbline 694
;    
;       //Send 1001 Flag to FPGA
; 	  set1001Flag();
	xcall _set1001Flag
	.dbline 697
; 
; 	  //Send 3G Flag
; 	  set3gFlag(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _set3gFlag
	.dbline 700
; 
;       // send SDI format information to FPGA
; 	  sdiFormatSelector(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _sdiFormatSelector
	.dbline 704
;      
; 	  // count the number of itterations and setup audio embedder, 
; 	  // serializer, deserializer and daughter board according to that
; 	  countLoopsAfterReset(&vidInfo);
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _countLoopsAfterReset
	.dbline 716
; 	  
; #ifndef DOLBY_DECODER
;       //read daughter board model nuimber and see if it is compatible
; 	  if (chkDboard)
; 	     chkDboardCompatible();
; 	  
; 	  //initialize daughter board
; 	  if (initDts)
;          if (initDtsBoard())
;             initDts = NO;
; #endif
;    } 
L104:
L103:
	.dbline -2
L101:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgset30FC
	.dbsym r extAudFmt 14 c
	.dbsym l embAudFmt 13 L
	.dbsym r extAudPair 12 c
	.dbsym r embAudGrp 10 c
	.dbsym l vidInfo 1 S[_VidInfo]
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
