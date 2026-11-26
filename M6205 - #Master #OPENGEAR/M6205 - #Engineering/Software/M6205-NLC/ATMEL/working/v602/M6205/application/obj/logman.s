	.module logman.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
_logvals:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
	.dbstruct 0 6 sLogValType
	.dbfield 0 readValue pfc
	.dbfield 2 writeValue pfc
	.dbfield 4 getSize pfc
	.dbend
	.dbstruct 0 5 sLogVal
	.dbfield 0 addr c
	.dbfield 1 impl pkS[sLogValType]
	.dbfield 3 data pkV
	.dbend
	.dbsym s logvals _logvals pkpkS[sLogVal]
_numLogVals:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
	.dbsym s numLogVals _numLogVals I
_currentAdd:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
	.dbsym s currentAdd _currentAdd c
_logTaskId:
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
	.dbsym s logTaskId _logTaskId c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
	.dbfunc s clearReplyList _clearReplyList fV
;              i -> R16
	.even
_clearReplyList:
	.dbline -1
	.dbline 40
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/gearos.h"
; #include "common/types.h"
; #include "common/clock.h"
; 
; #include "params/oids.h"
; #include "params/paramdef.h"
; 
; #include "framework/logman.h"
; #include "framework/logcomm.h"
; 
; // the array of logvals to be managed
; static LogVal * const *logvals = NULL;
; // the number of logvals to be managed
; static int numLogVals  = 0;
; 
; #define MAX_LOG_ADDRESS    20
; // this is the list of addresses that should be sent out.
; // every time a request comes to the card, it adds the addresses
; // to this list(without redundancy). The list will be cleared
; // after sending the response
; static unsigned char replyList[MAX_LOG_ADDRESS];
; 
; // this is the index on the reply list which is empty 
; // it also is the number of addresses added to the reply list
; static uint8 currentAdd = 0;
; 
; // task id used to signal task in GearOS
; static uint8 logTaskId = NO_TASKID;
; 
; /** 
;  * sets all the values in reply list to 0 and resets the currentAdd 
;  */ 
; static void clearReplyList(void)
; {
	.dbline 43
;    uint8 i;
;    
;    for (i = 0; i < currentAdd; i++)
	clr R16
	xjmp L8
L5:
	.dbline 44
;       replyList[i] = 0;
	ldi R24,<_replyList
	ldi R25,>_replyList
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
L6:
	.dbline 43
	inc R16
L8:
	.dbline 43
	lds R2,_currentAdd
	cp R16,R2
	brlo L5
X0:
	.dbline 45
;    currentAdd = 0;
	clr R2
	sts _currentAdd,R2
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e addAddressToReplyList _addAddressToReplyList fV
;      addrFound -> R20
;              i -> R12
;           addr -> R10
	.even
_addAddressToReplyList::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 53
; }
; 
; /** 
;  * adds an address to the array that holds all 
;  * the addresses that need to be replied 
;  */
; void addAddressToReplyList(uint8 addr)
; {
	.dbline 55
;    uint8 i;
;    uint8 addrFound = 0;
	clr R20
	.dbline 57
;    
;    for (i = 0; i < currentAdd; i++)
	clr R12
	xjmp L13
L10:
	.dbline 58
;    {
	.dbline 59
;       if (replyList[i] == addr)
	ldi R24,<_replyList
	ldi R25,>_replyList
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	cp R2,R10
	brne L14
X1:
	.dbline 60
; 	  {
	.dbline 61
; 		 addrFound = 1;
	ldi R20,1
	.dbline 63
; 		 //cprintf("address %X was already index %d\n", addr, i);
; 		 break;
	xjmp L12
L14:
	.dbline 65
; 	  }
;    }
L11:
	.dbline 57
	inc R12
L13:
	.dbline 57
	lds R2,_currentAdd
	cp R12,R2
	brlo L10
X2:
L12:
	.dbline 67
;    
;    if (currentAdd < MAX_LOG_ADDRESS)
	lds R24,_currentAdd
	cpi R24,20
	brsh L16
X3:
	.dbline 68
;    {
	.dbline 69
;       if  (!addrFound)
	tst R20
	brne L17
X4:
	.dbline 70
; 	  {
	.dbline 71
; 	     replyList[currentAdd++] = addr;
	mov R2,R24
	clr R3
	subi R24,255    ; addi 1
	sts _currentAdd,R24
	ldi R24,<_replyList
	ldi R25,>_replyList
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 73
;          //cprintf("address %X was added to index %d\n", addr, currentAdd - 1);
; 	  }	 
	.dbline 74
;    }	  
	xjmp L17
L16:
	.dbline 76
;    else
;    {
	.dbline 77
;       cprintf("no room for adding address %X\n",addr,i);
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R10
	clr R19
	ldi R16,<L20
	ldi R17,>L20
	xcall _cprintf
	.dbline 78
;    }   
L17:
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset303C
	.dbsym r addrFound 20 c
	.dbsym r i 12 c
	.dbsym r addr 10 c
	.dbend
	.dbfunc e initLogValManager _initLogValManager fV
;          count -> R18,R19
;         larray -> R16,R17
	.even
_initLogValManager::
	.dbline -1
	.dbline 85
; }
;    
; /**
;  *  initialize the logval manager by providing an array of LogVals
;  */
; void initLogValManager(LogVal * const *larray, int count)
; {
	.dbline 86
;    logvals = larray;
	sts _logvals+1,R17
	sts _logvals,R16
	.dbline 87
;    numLogVals = count;
	sts _numLogVals+1,R19
	sts _numLogVals,R18
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbsym r count 18 I
	.dbsym r larray 16 pkpkS[sLogVal]
	.dbend
	.dbfunc e getLogValByAddress _getLogValByAddress fpkS[sLogVal]
;             ix -> R20,R21
;           addr -> R16
	.even
_getLogValByAddress::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 94
; }
; 
; /**
;  *  return a pointer to the logval with the specified addr
;  */
; LogVal* getLogValByAddress(uint8 addr)
; {
	.dbline 96
;    int ix;
;    for (ix = 0; ix < numLogVals; ix++)
	clr R20
	clr R21
	xjmp L26
L23:
	.dbline 97
;    {
	.dbline 98
;       if (logvals[ix]->addr == addr)
	lds R2,_logvals
	lds R3,_logvals+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	elpm R2,Z
	cp R2,R16
	brne L27
X5:
	.dbline 99
;          return logvals[ix];
	lds R2,_logvals
	lds R3,_logvals+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xjmp L22
L27:
	.dbline 100
;    }
L24:
	.dbline 96
	subi R20,255  ; offset = 1
	sbci R21,255
L26:
	.dbline 96
	lds R2,_numLogVals
	lds R3,_numLogVals+1
	cp R20,R2
	cpc R21,R3
	brlt L23
X6:
	.dbline 101
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L22:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbsym r addr 16 c
	.dbend
	.dbfunc e setLogValValueAbs _setLogValValueAbs fc
;       accepted -> R10
;         logval -> R10,R11
;           dlen -> y+5
;           data -> R12,R13
;           addr -> R10
	.even
_setLogValValueAbs::
	xcall push_xgset003C
	movw R12,R18
	mov R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 113
; }
; 
; /**
;  *  @brief set the value of the specified logval
;  *  @logval addr - address for the logval to change
;  *  @logval data - byte array containing the binary encoded logval value
;  *  @logval dlen - length of the data array
;  *  @param source - who is changing the logval
;  *  @return - returns OGP_OK on success, or an error code
;  */
; uint8 setLogValValueAbs(uint8 addr, char* data, uint8 dlen)
; {
	.dbline 114
;    LogVal *logval = getLogValByAddress(addr);
	mov R16,R10
	xcall _getLogValByAddress
	movw R10,R16
	.dbline 117
; 
;    // return error if not found
;    if (logval == NULL)
	cpi R16,0
	cpc R16,R17
	brne L30
X7:
	.dbline 118
;    {
	.dbline 119
;       return OGP_PARAM_NOTFOUND;
	ldi R16,17
	xjmp L29
L30:
	.dbline 124
;    }
; 
;    // otherwise fill in the struct and return OK
;    else
;    {
	.dbline 125
;       boolean accepted = readLogValValue(logval, data, dlen);
	ldd R0,y+5
	std y+0,R0
	movw R18,R12
	movw R16,R10
	xcall _readLogValValue
	mov R10,R16
	.dbline 126
;       if (accepted)
	tst R16
	breq L32
X8:
	.dbline 127
;       {
	.dbline 128
;          return OGP_OK;
	clr R16
	xjmp L29
L32:
	.dbline 131
;       }
;       else
;       {
	.dbline 132
;          return OGP_PARAM_BADVAL;
	ldi R16,18
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset003C
	.dbsym r accepted 10 c
	.dbsym r logval 10 pkS[sLogVal]
	.dbsym l dlen 5 c
	.dbsym r data 12 pc
	.dbsym r addr 10 c
	.dbend
	.dbfunc e sendLoggingResponse _sendLoggingResponse fV
;         logval -> R12,R13
;           addr -> R14
;           data -> y+2
;              i -> R10
;       indexAdd -> R20
	.even
_sendLoggingResponse::
	xcall push_xgset30FC
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,10  ; offset = 262
	.dbline -1
	.dbline 143
;       }
;    }
; }
; 
; /** 
;  * this function looks at the reply list and sends out the information
;  * for all the addresses which are in the reply list
;  * in the end it clears the reply list for next round 
;  */
; void sendLoggingResponse(void)
; {
	.dbline 148
;    unsigned char data[260];
;    unsigned char i;
;    unsigned char indexAdd;
;    
;    data[0] = 0x00;   	   	  		 	   				 //rc
	clr R2
	std y+2,R2
	.dbline 149
;    writeUint(DATA_LOGGING_OID, &data[1]);				 //oid
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	ldi R16,3937
	ldi R17,15
	xcall _writeUint
	.dbline 150
;    writeUlong(SYNC_VAL, &data[SYNC_ADDRESS]);			 //sync1
	movw R24,R28
	adiw R24,6
	std y+1,R25
	std y+0,R24
	ldi R16,180
	ldi R17,202
	ldi R18,181
	ldi R19,254
	xcall _writeUlong
	.dbline 151
;    data[COUNT_ADDRESS] =  currentAdd;					 //number of adds
	lds R2,_currentAdd
	std y+10,R2
	.dbline 152
;    indexAdd = COUNT_ADDRESS + 1;
	ldi R20,9
	.dbline 154
;    
;    for (i = 0; i < currentAdd; i++)
	clr R10
	xjmp L41
L38:
	.dbline 155
;    {
	.dbline 156
;       uint8 addr = replyList[i];
	ldi R24,<_replyList
	ldi R25,>_replyList
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R14,z+0
	.dbline 157
; 	  LogVal *logval = getLogValByAddress(addr);
	mov R16,R14
	xcall _getLogValByAddress
	movw R12,R16
	.dbline 159
; 	  
; 	  if (logval != NULL)
	cpi R16,0
	cpc R16,R17
	breq L42
X9:
	.dbline 160
; 	  {
	.dbline 161
; 	     data[indexAdd] = addr;							     //addr i
	movw R24,R28
	adiw R24,2
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 164
; //		 data[indexAdd + 1] = getLogValSize(logval);		 //len  i
; //       writeLogValValue(logval, &data[indexAdd + 2]);      //data i
; 		 data[indexAdd + 1] = writeLogValValue(logval, &data[indexAdd + 2]);
	movw R24,R28
	adiw R24,4
	mov R18,R20
	clr R19
	add R18,R24
	adc R19,R25
	xcall _writeLogValValue
	movw R24,R28
	adiw R24,3
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 165
; 		 indexAdd = indexAdd + data[indexAdd + 1] + 2;
	movw R24,R28
	adiw R24,3
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	add R20,R2
	subi R20,254    ; addi 2
	.dbline 166
; 	  }
L42:
	.dbline 167
;    }
L39:
	.dbline 154
	inc R10
L41:
	.dbline 154
	lds R2,_currentAdd
	cp R10,R2
	brsh X11
	xjmp L38
X11:
X10:
	.dbline 169
;    
;    writeUlong(SYNC_VAL, &data[indexAdd]);			   	  //sync2
	movw R24,R28
	adiw R24,2
	mov R2,R20
	clr R3
	add R2,R24
	adc R3,R25
	std y+1,R3
	std y+0,R2
	ldi R16,180
	ldi R17,202
	ldi R18,181
	ldi R19,254
	xcall _writeUlong
	.dbline 170
;    data[LEN_ADDRESS] = indexAdd;						  //len		   
	std y+5,R20
	.dbline 172
; 
;    clearReplyList();
	xcall _clearReplyList
	.dbline 173
;    txLoggingData(data);
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _txLoggingData
	.dbline -2
L34:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,10  ; offset = 262
	xjmp pop_xgset30FC
	.dbsym r logval 12 pkS[sLogVal]
	.dbsym r addr 14 c
	.dbsym l data 2 A[260:260]c
	.dbsym r i 10 c
	.dbsym r indexAdd 20 c
	.dbend
	.dbfunc e initLogTask _initLogTask fV
;         taskid -> R16
	.even
_initLogTask::
	.dbline -1
	.dbline 182
;    //cprintf("response sent\n");
; }
; 
; /**
;  *  Initializes the task to run with gearos.
;  *  This saves the taskid so the task can be signalled. 
;  */
; void initLogTask(uint8 taskid)
; {
	.dbline 183
;    logTaskId = taskid;
	sts _logTaskId,R16
	.dbline -2
L48:
	.dbline 0 ; func end
	ret
	.dbsym r taskid 16 c
	.dbend
	.dbfunc e signalLogTask _signalLogTask fV
	.even
_signalLogTask::
	.dbline -1
	.dbline 190
; }
; 
; /**
;  *  Signals the task to execute.
;  */
; void signalLogTask(void)
; {
	.dbline 191
;    osSignal(logTaskId);
	lds R16,_logTaskId
	xcall _osSignal
	.dbline -2
L49:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCurrentAdd _getCurrentAdd fc
	.even
_getCurrentAdd::
	.dbline -1
	.dbline 198
; }
; 
; /**
;  * return the current index on the array of addresses
;  */
; uint8 getCurrentAdd(void)
; {
	.dbline 199
;    return currentAdd;
	lds R16,_currentAdd
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\logman.c
_replyList:
	.blkb 20
	.dbsym s replyList _replyList A[20:20]c
	.area lit(rom, con, rel)
L20:
	.byte 'n,'o,32,'r,'o,'o,'m,32,'f,'o,'r,32,'a,'d,'d,'i
	.byte 'n,'g,32,'a,'d,'d,'r,'e,'s,'s,32,37,'X,10,0
; }
; 
; //temporary
; /*void waitMillisAli(unsigned int delay)
; {
;    uint16 start = getTickCount();
;    while (getTickCount() - start < delay)
;       WDR();
; }*/
; 
