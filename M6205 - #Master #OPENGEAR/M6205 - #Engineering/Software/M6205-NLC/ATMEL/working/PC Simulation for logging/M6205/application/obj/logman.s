	.module logman.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
_sendVal:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.dbsym s sendVal _sendVal c
_logvals:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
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
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.dbsym s numLogVals _numLogVals I
_currentAdd:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.dbsym s currentAdd _currentAdd c
_logTaskId:
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.dbsym s logTaskId _logTaskId c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.dbfunc s clearReplyList _clearReplyList fV
;              i -> R16
	.even
_clearReplyList:
	.dbline -1
	.dbline 45
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/gearos.h"
; #include "common/types.h"
; #include "common/clock.h"
; #include "common/candrv.h"
; 
; #include "params/oids.h"
; #include "params/paramdef.h"
; 
; #include "framework/logman.h"
; #include "framework/logcomm.h"
; 
; static char sendVal = 0; //temporary
; 
; 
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
	.dbline 48
;    uint8 i;
;    
;    for (i = 0; i < currentAdd; i++)
	clr R16
	xjmp L8
L5:
	.dbline 49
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
	.dbline 48
	inc R16
L8:
	.dbline 48
	lds R2,_currentAdd
	cp R16,R2
	brlo L5
X0:
	.dbline 50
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
	.dbline 58
; }
; 
; /** 
;  * adds an address to the array that holds all 
;  * the addresses that need to be replied 
;  */
; void addAddressToReplyList(uint8 addr)
; {
	.dbline 60
;    uint8 i;
;    uint8 addrFound = 0;
	clr R20
	.dbline 62
;    
;    for (i = 0; i < currentAdd; i++)
	clr R12
	xjmp L13
L10:
	.dbline 63
;    {
	.dbline 64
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
	.dbline 65
; 	  {
	.dbline 66
; 		 addrFound = 1;
	ldi R20,1
	.dbline 68
; 		 //cprintf("address %X was already index %d\n", addr, i);
; 		 break;
	xjmp L12
L14:
	.dbline 70
; 	  }
;    }
L11:
	.dbline 62
	inc R12
L13:
	.dbline 62
	lds R2,_currentAdd
	cp R12,R2
	brlo L10
X2:
L12:
	.dbline 72
;    
;    if (currentAdd < MAX_LOG_ADDRESS)
	lds R24,_currentAdd
	cpi R24,20
	brsh L16
X3:
	.dbline 73
;    {
	.dbline 74
;       if  (!addrFound)
	tst R20
	brne L17
X4:
	.dbline 75
; 	  {
	.dbline 76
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
	.dbline 78
;          //cprintf("address %X was added to index %d\n", addr, currentAdd - 1);
; 	  }	 
	.dbline 79
;    }	  
	xjmp L17
L16:
	.dbline 81
;    else
;    {
	.dbline 82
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
	.dbline 83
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
	.dbline 90
; }
;    
; /**
;  *  initialize the logval manager by providing an array of LogVals
;  */
; void initLogValManager(LogVal * const *larray, int count)
; {
	.dbline 91
;    logvals = larray;
	sts _logvals+1,R17
	sts _logvals,R16
	.dbline 92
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
	.dbline 99
; }
; 
; /**
;  *  return a pointer to the logval with the specified addr
;  */
; LogVal* getLogValByAddress(uint8 addr)
; {
	.dbline 101
;    int ix;
;    for (ix = 0; ix < numLogVals; ix++)
	clr R20
	clr R21
	xjmp L26
L23:
	.dbline 102
;    {
	.dbline 103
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
	.dbline 104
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
	.dbline 105
;    }
L24:
	.dbline 101
	subi R20,255  ; offset = 1
	sbci R21,255
L26:
	.dbline 101
	lds R2,_numLogVals
	lds R3,_numLogVals+1
	cp R20,R2
	cpc R21,R3
	brlt L23
X6:
	.dbline 106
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
	.dbline 118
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
	.dbline 119
;    LogVal *logval = getLogValByAddress(addr);
	mov R16,R10
	xcall _getLogValByAddress
	movw R10,R16
	.dbline 122
; 
;    // return error if not found
;    if (logval == NULL)
	cpi R16,0
	cpc R16,R17
	brne L30
X7:
	.dbline 123
;    {
	.dbline 124
;       return OGP_PARAM_NOTFOUND;
	ldi R16,17
	xjmp L29
L30:
	.dbline 129
;    }
; 
;    // otherwise fill in the struct and return OK
;    else
;    {
	.dbline 130
;       boolean accepted = readLogValValue(logval, data, dlen);
	ldd R0,y+5
	std y+0,R0
	movw R18,R12
	movw R16,R10
	xcall _readLogValValue
	mov R10,R16
	.dbline 131
;       if (accepted)
	tst R16
	breq L32
X8:
	.dbline 132
;       {
	.dbline 133
;          return OGP_OK;
	clr R16
	xjmp L29
L32:
	.dbline 136
;       }
;       else
;       {
	.dbline 137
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
	.dbfunc s sendLoggingResponse _sendLoggingResponse fV
;         logval -> R12,R13
;           addr -> R14
;           data -> y+2
;              i -> R10
;       indexAdd -> R20
	.even
_sendLoggingResponse:
	xcall push_xgset30FC
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,10  ; offset = 262
	.dbline -1
	.dbline 148
;       }
;    }
; }
; 
; /** 
;  * this function looks at the reply list and sends out the information
;  * for all the addresses which are in the reply list
;  * in the end it clears the reply list for next round 
;  */
; static void sendLoggingResponse(void)
; {
	.dbline 153
;    unsigned char data[260];
;    unsigned char i;
;    unsigned char indexAdd;
;    
;    data[0] = 0x00;   	   	  		 	   				 //rc
	clr R2
	std y+2,R2
	.dbline 154
;    writeUint(DATA_LOGGING_OID, &data[1]);				 //oid
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	ldi R16,3937
	ldi R17,15
	xcall _writeUint
	.dbline 155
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
	.dbline 156
;    data[COUNT_ADDRESS] =  currentAdd;					 //number of adds
	lds R2,_currentAdd
	std y+10,R2
	.dbline 157
;    indexAdd = COUNT_ADDRESS + 1;
	ldi R20,9
	.dbline 159
;    
;    for (i = 0; i < currentAdd; i++)
	clr R10
	xjmp L41
L38:
	.dbline 160
;    {
	.dbline 161
;       uint8 addr = replyList[i];
	ldi R24,<_replyList
	ldi R25,>_replyList
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R14,z+0
	.dbline 162
; 	  LogVal *logval = getLogValByAddress(addr);
	mov R16,R14
	xcall _getLogValByAddress
	movw R12,R16
	.dbline 164
; 	  
; 	  if (logval != NULL)
	cpi R16,0
	cpc R16,R17
	breq L42
X9:
	.dbline 165
; 	  {
	.dbline 166
; 	     data[indexAdd] = addr;							     //addr i
	movw R24,R28
	adiw R24,2
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 169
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
	.dbline 170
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
	.dbline 171
; 	  }
L42:
	.dbline 172
;    }
L39:
	.dbline 159
	inc R10
L41:
	.dbline 159
	lds R2,_currentAdd
	cp R10,R2
	brsh X11
	xjmp L38
X11:
X10:
	.dbline 174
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
	.dbline 175
;    data[LEN_ADDRESS] = indexAdd;						  //len		   
	std y+5,R20
	.dbline 177
; 
;    clearReplyList();
	xcall _clearReplyList
	.dbline 178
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
	.dbline 187
;    //cprintf("response sent\n");
; }
; 
; /**
;  *  Initializes the task to run with gearos.
;  *  This saves the taskid so the task can be signalled. 
;  */
; void initLogTask(uint8 taskid)
; {
	.dbline 188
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
	.dbline 195
; }
; 
; /**
;  *  Signals the task to execute.
;  */
; void signalLogTask(void)
; {
	.dbline 196
;    osSignal(logTaskId);
	lds R16,_logTaskId
	xcall _osSignal
	.dbline -2
L49:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e waitMillisAli _waitMillisAli fV
;          start -> R10,R11
;          delay -> R12,R13
	.even
_waitMillisAli::
	xcall push_xgset003C
	movw R12,R16
	.dbline -1
	.dbline 201
; }
; 
; //temporary start
; void waitMillisAli(unsigned int delay)
; {
	.dbline 202
;    uint16 start = getTickCount();
	xcall _getTickCount
	movw R10,R16
	xjmp L52
L51:
	.dbline 204
;    while (getTickCount() - start < delay)
;       WDR();
	wdr
L52:
	.dbline 203
	xcall _getTickCount
	movw R2,R16
	sub R2,R10
	sbc R3,R11
	cp R2,R12
	cpc R3,R13
	brlo L51
X12:
	.dbline -2
L50:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r start 10 i
	.dbsym r delay 12 i
	.dbend
	.dbfunc e sendLogRequest1 _sendLogRequest1 fV
;            len -> R20,R21
;            src -> R10
;          delta -> R12,R13
;           data -> y+6
;          time2 -> R12,R13
;          time1 -> R14,R15
	.even
_sendLogRequest1::
	xcall push_xgset30FC
	movw R12,R18
	movw R14,R16
	sbiw R28,33
	.dbline -1
	.dbline 208
; }
; 
; void sendLogRequest1 (unsigned int time1, unsigned int time2)
; {
	.dbline 211
;    unsigned char data[27];
;    //unsigned char data[31];
;    unsigned char src = getOgpLocalAddr();
	xcall _getOgpLocalAddr
	mov R10,R16
	.dbline 213
;    unsigned int len;
;    unsigned int delta = time1 - time2;
	movw R2,R14
	sub R2,R12
	sbc R3,R13
	movw R12,R2
	.dbline 215
;      
;    data[ 0] = 0x00; // return code
	clr R2
	std y+6,R2
	.dbline 216
;    data[ 1] = 0x0F; // oid[1]
	ldi R24,15
	std y+7,R24
	.dbline 217
;    data[ 2] = 0x61; // oid[0]
	ldi R24,97
	std y+8,R24
	.dbline 219
;         
;    data[ 3] = 0x15; // dlen
	ldi R24,21
	std y+9,R24
	.dbline 222
; //   data[ 3] = 0x1B; // dlen
;         
;    data[ 4] = 0xFE; // Log protocol SYNC
	ldi R24,254
	std y+10,R24
	.dbline 223
;    data[ 5] = 0xB5;
	ldi R24,181
	std y+11,R24
	.dbline 224
;    data[ 6] = 0xCA;
	ldi R24,202
	std y+12,R24
	.dbline 225
;    data[ 7] = 0xB4; // End of SYNC
	ldi R24,180
	std y+13,R24
	.dbline 227
;         
;    data[ 8] = 0x02; // Address Request length
	ldi R24,2
	std y+14,R24
	.dbline 230
; //   data[ 8] = 0x05; // Address Request length
;         
;    data[ 9] = 0x01; //first address 01
	ldi R24,1
	std y+15,R24
	.dbline 231
;    data[10] = 0x08;
	ldi R24,8
	std y+16,R24
	.dbline 232
;    data[11] = time1 >> 8;
	movw R2,R14
	mov R2,R3
	clr R3
	std y+17,R2
	.dbline 233
;    data[12] = time1;
	std y+18,R14
	.dbline 234
;    data[13] = delta >> 8;
	movw R2,R12
	mov R2,R3
	clr R3
	std y+19,R2
	.dbline 235
;    data[14] = delta;
	std y+20,R12
	.dbline 236
;    data[15] = 0;
	clr R2
	std y+21,R2
	.dbline 237
;    data[16] = 0;
	std y+22,R2
	.dbline 238
;    data[17] = 0;
	std y+23,R2
	.dbline 239
;    data[18] = 0;
	std y+24,R2
	.dbline 241
;         
;    data[19] = 0x06; // third address 06
	ldi R24,6
	std y+25,R24
	.dbline 242
;    data[20] = 0x00;
	std y+26,R2
	.dbline 255
; 
; /*   data[23] = 0x07; // forth address 07
;    data[24] = 0x00; 
; 
;    data[25] = 0x08; // fifth address 08
;    data[26] = 0x00;
; 
;    data[27] = 0xFE;
;    data[28] = 0xB5;
;    data[29] = 0xCA;
;    data[30] = 0xB4; */
; 
;    data[21] = 0xFE;
	ldi R24,254
	std y+27,R24
	.dbline 256
;    data[22] = 0xB5;
	ldi R24,181
	std y+28,R24
	.dbline 257
;    data[23] = 0xCA;
	ldi R24,202
	std y+29,R24
	.dbline 258
;    data[24] = 0xB4;
	ldi R24,180
	std y+30,R24
	.dbline 260
; 
;    len = data[3] + 4;
	ldd R20,y+9
	clr R21
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 262
; 
;    canSend(
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	std y+3,R21
	std y+2,R20
	ldi R24,73
	std y+0,R24
	ldi R18,26
	xcall _canSend
	.dbline -2
L54:
	.dbline 0 ; func end
	adiw R28,33
	xjmp pop_xgset30FC
	.dbsym r len 20 i
	.dbsym r src 10 c
	.dbsym r delta 12 i
	.dbsym l data 6 A[27:27]c
	.dbsym r time2 12 i
	.dbsym r time1 14 i
	.dbend
	.dbfunc e sendLogRequest2 _sendLogRequest2 fV
;            len -> R20,R21
;            src -> R10
;          delta -> R12,R13
;           data -> y+6
;          time2 -> R12,R13
;          time1 -> R14,R15
	.even
_sendLogRequest2::
	xcall push_xgset30FC
	movw R12,R18
	movw R14,R16
	sbiw R28,33
	.dbline -1
	.dbline 272
;              src,       // source address
;            	 0x1A,      // destination address
;            	 0x49,      // message type
;            	 len,       // message length
;            	 data 		// message body
; 		  );   
; }
; 
; void sendLogRequest2 (unsigned int time1, unsigned int time2)
; {
	.dbline 274
;    unsigned char data[27];
;    unsigned char src = getOgpLocalAddr();
	xcall _getOgpLocalAddr
	mov R10,R16
	.dbline 276
;    unsigned int len;
;    unsigned int delta = time1 - time2;
	movw R2,R14
	sub R2,R12
	sbc R3,R13
	movw R12,R2
	.dbline 278
;      
;    data[ 0] = 0x00; // return code
	clr R2
	std y+6,R2
	.dbline 279
;    data[ 1] = 0x0F; // oid[1]
	ldi R24,15
	std y+7,R24
	.dbline 280
;    data[ 2] = 0x61; // oid[0]
	ldi R24,97
	std y+8,R24
	.dbline 282
;         
;    data[ 3] = 0x17; // dlen
	ldi R24,23
	std y+9,R24
	.dbline 284
;         
;    data[ 4] = 0xFE; // Log protocol SYNC
	ldi R24,254
	std y+10,R24
	.dbline 285
;    data[ 5] = 0xB5;
	ldi R24,181
	std y+11,R24
	.dbline 286
;    data[ 6] = 0xCA;
	ldi R24,202
	std y+12,R24
	.dbline 287
;    data[ 7] = 0xB4; // End of SYNC
	ldi R24,180
	std y+13,R24
	.dbline 289
;         
;    data[ 8] = 0x03; // Address Request length
	ldi R24,3
	std y+14,R24
	.dbline 291
;         
;    data[ 9] = 0x01; //first address 01
	ldi R24,1
	std y+15,R24
	.dbline 292
;    data[10] = 0x08;
	ldi R24,8
	std y+16,R24
	.dbline 293
;    data[11] = time1 >> 8;
	movw R2,R14
	mov R2,R3
	clr R3
	std y+17,R2
	.dbline 294
;    data[12] = time1;
	std y+18,R14
	.dbline 295
;    data[13] = delta >> 8;
	movw R2,R12
	mov R2,R3
	clr R3
	std y+19,R2
	.dbline 296
;    data[14] = delta;
	std y+20,R12
	.dbline 297
;    data[15] = 0;
	clr R2
	std y+21,R2
	.dbline 298
;    data[16] = 0;
	std y+22,R2
	.dbline 299
;    data[17] = 0;
	std y+23,R2
	.dbline 300
;    data[18] = 0;
	std y+24,R2
	.dbline 302
;         
;    data[19] = 0x07; // second address 07
	ldi R24,7
	std y+25,R24
	.dbline 303
;    data[20] = 0x00; 
	std y+26,R2
	.dbline 305
; 
;    data[21] = 0x08; // third address 08
	ldi R24,8
	std y+27,R24
	.dbline 306
;    data[22] = 0x00;
	std y+28,R2
	.dbline 308
; 
;    data[23] = 0xFE;
	ldi R24,254
	std y+29,R24
	.dbline 309
;    data[24] = 0xB5;
	ldi R24,181
	std y+30,R24
	.dbline 310
;    data[25] = 0xCA;
	ldi R24,202
	std y+31,R24
	.dbline 311
;    data[26] = 0xB4;
	ldi R24,180
	std y+32,R24
	.dbline 313
; 
;    len = data[3] + 4;
	ldd R20,y+9
	clr R21
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 315
; 
;    canSend(
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	std y+3,R21
	std y+2,R20
	ldi R24,73
	std y+0,R24
	ldi R18,26
	xcall _canSend
	.dbline -2
L80:
	.dbline 0 ; func end
	adiw R28,33
	xjmp pop_xgset30FC
	.dbsym r len 20 i
	.dbsym r src 10 c
	.dbsym r delta 12 i
	.dbsym l data 6 A[27:27]c
	.dbsym r time2 12 i
	.dbsym r time1 14 i
	.dbend
	.dbfunc e sendLogRequest3 _sendLogRequest3 fV
;            len -> R20,R21
;            src -> R10
;          delta -> R12,R13
;           data -> y+6
;          time2 -> R12,R13
;          time1 -> R14,R15
	.even
_sendLogRequest3::
	xcall push_xgset30FC
	movw R12,R18
	movw R14,R16
	sbiw R28,31
	.dbline -1
	.dbline 325
;              src,       // source address
;            	 0x1A,      // destination address
;            	 0x49,      // message type
;            	 len,       // message length
;            	 data 		// message body
; 		  );   
; }
; 
; void sendLogRequest3 (unsigned int time1, unsigned int time2)
; {
	.dbline 327
;    unsigned char data[25];
;    unsigned char src = getOgpLocalAddr();
	xcall _getOgpLocalAddr
	mov R10,R16
	.dbline 329
;    unsigned int len;
;    unsigned int delta = time1 - time2;
	movw R2,R14
	sub R2,R12
	sbc R3,R13
	movw R12,R2
	.dbline 331
;      
;    data[ 0] = 0x00; // return code
	clr R2
	std y+6,R2
	.dbline 332
;    data[ 1] = 0x0F; // oid[1]
	ldi R24,15
	std y+7,R24
	.dbline 333
;    data[ 2] = 0x61; // oid[0]
	ldi R24,97
	std y+8,R24
	.dbline 335
;         
;    data[ 3] = 0x15; // dlen
	ldi R24,21
	std y+9,R24
	.dbline 337
;         
;    data[ 4] = 0xFE; // Log protocol SYNC
	ldi R24,254
	std y+10,R24
	.dbline 338
;    data[ 5] = 0xB5;
	ldi R24,181
	std y+11,R24
	.dbline 339
;    data[ 6] = 0xCA;
	ldi R24,202
	std y+12,R24
	.dbline 340
;    data[ 7] = 0xB4; // End of SYNC
	ldi R24,180
	std y+13,R24
	.dbline 342
;         
;    data[ 8] = 0x02; // Address Request length
	ldi R24,2
	std y+14,R24
	.dbline 344
;         
;    data[ 9] = 0x01; //first address 01
	ldi R24,1
	std y+15,R24
	.dbline 345
;    data[10] = 0x08;
	ldi R24,8
	std y+16,R24
	.dbline 346
;    data[11] = time1 >> 8;
	movw R2,R14
	mov R2,R3
	clr R3
	std y+17,R2
	.dbline 347
;    data[12] = time1;
	std y+18,R14
	.dbline 348
;    data[13] = delta >> 8;
	movw R2,R12
	mov R2,R3
	clr R3
	std y+19,R2
	.dbline 349
;    data[14] = delta;
	std y+20,R12
	.dbline 350
;    data[15] = 0;
	clr R2
	std y+21,R2
	.dbline 351
;    data[16] = 0;
	std y+22,R2
	.dbline 352
;    data[17] = 0;
	std y+23,R2
	.dbline 353
;    data[18] = 0;
	std y+24,R2
	.dbline 355
;         
;    data[19] = 0x02; // second address 02
	ldi R24,2
	std y+25,R24
	.dbline 356
;    data[20] = 0x00; 
	std y+26,R2
	.dbline 358
; 
;    data[21] = 0xFE;
	ldi R24,254
	std y+27,R24
	.dbline 359
;    data[22] = 0xB5;
	ldi R24,181
	std y+28,R24
	.dbline 360
;    data[23] = 0xCA;
	ldi R24,202
	std y+29,R24
	.dbline 361
;    data[24] = 0xB4;
	ldi R24,180
	std y+30,R24
	.dbline 363
; 
;    len = data[3] + 4;
	ldd R20,y+9
	clr R21
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 365
; 
;    canSend(
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	std y+3,R21
	std y+2,R20
	ldi R24,73
	std y+0,R24
	ldi R18,26
	xcall _canSend
	.dbline -2
L108:
	.dbline 0 ; func end
	adiw R28,31
	xjmp pop_xgset30FC
	.dbsym r len 20 i
	.dbsym r src 10 c
	.dbsym r delta 12 i
	.dbsym l data 6 A[25:25]c
	.dbsym r time2 12 i
	.dbsym r time1 14 i
	.dbend
	.dbfunc e setSendVal _setSendVal fV
;            val -> R16
	.even
_setSendVal::
	.dbline -1
	.dbline 375
;              src,       // source address
;            	 0x1A,      // destination address
;            	 0x49,      // message type
;            	 len,       // message length
;            	 data 		// message body
; 		  );   
; }
; 
; void setSendVal (char val)
; {
	.dbline 376
;    sendVal = val;
	sts _sendVal,R16
	.dbline -2
L134:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 c
	.dbend
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
L138:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
L139:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
L140:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
	.dbfunc e LogTask _LogTask fV
	.dbsym s t3p L140 i
	.dbsym s t2p L139 i
	.dbsym s t1p L138 i
;              t -> R10,R11
	.even
_LogTask::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 384
; }
; //temporary end
; 
; /**
;  * main logging task
;  */
; void LogTask(void)
; {
	.dbline 385
;    if (sendVal == 1)
	lds R24,_sendVal
	cpi R24,1
	brne L136
X13:
	.dbline 386
;    {
	.dbline 387
;       unsigned int t = getTickCount();
	xcall _getTickCount
	movw R10,R16
	.dbline 392
;       static unsigned int t1p = 0;
; 	  static unsigned int t2p = 0;
;       static unsigned int t3p = 0;
; 	        
; 	  sendLogRequest1(t, t1p);
	lds R18,L138
	lds R19,L138+1
	xcall _sendLogRequest1
	.dbline 394
;    
;       t1p = t;
	sts L138+1,R11
	sts L138,R10
	.dbline 411
; 	  
; 	  //waitMillisAli(50);
;    
;       //t = getTickCount();
; 
;       //sendLogRequest2(t, t2p);
; 	  
; 	  //t2p = t;
; 
; 	  //waitMillisAli(150);
;    
;       //t = getTickCount();
; 
;       //sendLogRequest3(t, t3p);
; 	  
; 	  //t3p = t;
;    }	  
L136:
	.dbline -2
L135:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r t 10 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\backup11\M6205\zeuslib\framework\logman.c
_replyList:
	.blkb 20
	.dbsym s replyList _replyList A[20:20]c
	.area lit(rom, con, rel)
L20:
	.byte 'n,'o,32,'r,'o,'o,'m,32,'f,'o,'r,32,'a,'d,'d,'i
	.byte 'n,'g,32,'a,'d,'d,'r,'e,'s,'s,32,37,'X,10,0
;    //cprintf("LogTask Int , %.5u\n", t);
;    //if (currentAdd)
;    //   sendLoggingResponse();
;    //waitMillisAli(100);
;    
;    //t = getTickCount();
;    //cprintf("LogTask Out , %.5u\n", t);	  
; }
