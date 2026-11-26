	.module logcomm.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\framework\logcomm.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\framework\logcomm.c
_txLogCount::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\framework\logcomm.c
	.dbsym e txLogCount _txLogCount l
_rxLogCount::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\framework\logcomm.c
	.dbsym e rxLogCount _rxLogCount l
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\framework\logcomm.c
	.dbfunc e rxLoggingData _rxLoggingData fV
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
;         logval -> R12,R13
;            len -> R14
;           addr -> R20
;          count -> y+9
;              i -> R10
;       indexAdd -> R22
;          sync2 -> y+5
;          sync1 -> y+1
;            len -> R10
;           data -> y+20
	.even
_rxLoggingData::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,10
	.dbline -1
	.dbline 15
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/candrv.h"
; #include "common/clock.h"
; 
; #include "framework/logcomm.h"
; #include "framework/logman.h"
; unsigned long txLogCount = 0;
; unsigned long rxLogCount = 0;
; 
; void rxLoggingData(unsigned char *data)
; {
	.dbline 16
;    uint8 len = data[LEN_ADDRESS];
	ldd R30,y+20
	ldd R31,y+21
	ldd R10,z+3
	.dbline 17
;    uint32 sync1 = readUlong(&data[SYNC_ADDRESS]);
	movw R16,R30
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _readUlong
	std y+1,R16
	std y+2,R17
	std y+3,R18
	std y+4,R19
	.dbline 18
;    uint32 sync2 = readUlong(&data[len]); //LEN_ADDRESS + len - 3
	mov R16,R10
	clr R17
	ldd R0,y+20
	ldd R1,y+21
	add R16,R0
	adc R17,R1
	xcall _readUlong
	std y+5,R16
	std y+6,R17
	std y+7,R18
	std y+8,R19
	.dbline 28
;    
; //   uint16 temp1 = sync1 >> 16;
; //   uint16 temp2 = sync1;
;    
; //   cprintf("enter function\n");
; //   cprintf("sync1 = %X%X\n",temp1, temp2);
; //   temp1 = sync2 >> 16;
; //   temp2 = sync2;
; //   cprintf("sync2 = %X%X\n",temp1, temp2);
;    rxLogCount++;   
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	lds R4,_rxLogCount+2
	lds R5,_rxLogCount+2+1
	lds R2,_rxLogCount
	lds R3,_rxLogCount+1
	add R2,R24
	adc R3,R25
	adc R4,R26
	adc R5,R27
	sts _rxLogCount+1,R3
	sts _rxLogCount,R2
	sts _rxLogCount+2+1,R5
	sts _rxLogCount+2,R4
	.dbline 30
; 
;    if ((sync1 == SYNC_VAL) && (sync2 == SYNC_VAL))
	ldi R24,180
	ldi R25,202
	ldi R26,181
	ldi R27,254
	ldd R2,y+1
	ldd R3,y+2
	ldd R4,y+3
	ldd R5,y+4
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	breq X5
	xjmp L3
X5:
X0:
	ldi R24,180
	ldi R25,202
	ldi R26,181
	ldi R27,254
	ldd R2,y+5
	ldd R3,y+6
	ldd R4,y+7
	ldd R5,y+8
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	breq X6
	xjmp L3
X6:
X1:
	.dbline 31
;    {
	.dbline 32
;       uint8 count = data[COUNT_ADDRESS];
	ldd R30,y+20
	ldd R31,y+21
	ldd R2,z+8
	std y+9,R2
	.dbline 34
; 	  uint8 i;
; 	  uint8 indexAdd = COUNT_ADDRESS + 1;
	ldi R22,9
	.dbline 39
; 	  
; //      cprintf("sync correct\n");
; //	  cprintf("number of addresses = %d\n",count);
; 	  
; 	  for (i = 0; i < count; i++)
	clr R10
	xjmp L8
L5:
	.dbline 40
; 	  {
	.dbline 41
; 	     uint8 addr = data[indexAdd];
	mov R30,R22
	clr R31
	ldd R0,y+20
	ldd R1,y+21
	add R30,R0
	adc R31,R1
	ldd R20,z+0
	.dbline 42
; 		 LogVal *logval = getLogValByAddress(addr);
	mov R16,R20
	xcall _getLogValByAddress
	movw R12,R16
	.dbline 43
; 	     uint8 len = data[indexAdd + 1];
	mov R30,R22
	clr R31
	ldd R0,y+20
	ldd R1,y+21
	add R30,R0
	adc R31,R1
	ldd R14,z+1
	.dbline 48
; 	 
; //		 cprintf("address %d = %X\n", i, addr);
; //		 cprintf("len %d = %d\n", i, len);
; 		 
; 		 if (logval != NULL)
	cpi R16,0
	cpc R16,R17
	breq L9
X2:
	.dbline 49
; 		 {
	.dbline 50
; 		    addAddressToReplyList(addr);
	mov R16,R20
	xcall _addAddressToReplyList
	.dbline 52
; 			
; 			if (len != 0)
	tst R14
	breq L11
X3:
	.dbline 53
; 			{
	.dbline 54
; 			   setLogValValueAbs(addr, &data[indexAdd + 2], len);
	std y+0,R14
	mov R18,R22
	clr R19
	ldd R0,y+20
	ldd R1,y+21
	add R18,R0
	adc R19,R1
	subi R18,254  ; offset = 2
	sbci R19,255
	mov R16,R20
	xcall _setLogValValueAbs
	.dbline 55
; 			}
L11:
	.dbline 56
; 		 }		 
L9:
	.dbline 58
; 		 
; 		 indexAdd = indexAdd + len + 2;
	add R22,R14
	subi R22,254    ; addi 2
	.dbline 59
; 	  }
L6:
	.dbline 39
	inc R10
L8:
	.dbline 39
	ldd R0,y+9
	cp R10,R0
	brlo L5
X4:
	.dbline 60
;    }   
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,10
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r logval 12 pkS[sLogVal]
	.dbsym r len 14 c
	.dbsym r addr 20 c
	.dbsym l count 9 c
	.dbsym r i 10 c
	.dbsym r indexAdd 22 c
	.dbsym l sync2 5 l
	.dbsym l sync1 1 l
	.dbsym r len 10 c
	.dbsym l data 20 pc
	.dbend
	.dbfunc e txLoggingData _txLoggingData fV
;            len -> R20,R21
;            src -> R10
;           data -> R22,R23
	.even
_txLoggingData::
	xcall push_xgsetF00C
	movw R22,R16
	sbiw R28,6
	.dbline -1
	.dbline 64
; }		
; 
; void txLoggingData(unsigned char* data)
; {
	.dbline 65
;    unsigned char src = getOgpLocalAddr();
	xcall _getOgpLocalAddr
	mov R10,R16
	.dbline 66
;    unsigned int len = data[3] + 4;
	movw R30,R22
	ldd R20,z+3
	clr R21
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 77
;    /*unsigned int t = getTickCount();
;    static unsigned int tp = 0;
;    unsigned int delta = t - tp;
;    
;    data[15] = t >> 8;
;    data[16] = t;
;    data[17] = delta >> 8;
;    data[18] = delta;
;    tp = t;*/
;    
;    txLogCount++;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	lds R4,_txLogCount+2
	lds R5,_txLogCount+2+1
	lds R2,_txLogCount
	lds R3,_txLogCount+1
	add R2,R24
	adc R3,R25
	adc R4,R26
	adc R5,R27
	sts _txLogCount+1,R3
	sts _txLogCount,R2
	sts _txLogCount+2+1,R5
	sts _txLogCount+2,R4
	.dbline 79
;  
;    canSend(
	std y+5,R23
	std y+4,R22
	std y+3,R21
	std y+2,R20
	ldi R24,201
	std y+0,R24
	clr R18
	xcall _canSend
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgsetF00C
	.dbsym r len 20 i
	.dbsym r src 10 c
	.dbsym r data 22 pc
	.dbend
;              src,       // source address
;            	 0x00,      // destination address
;            	 0xC9,      // message type
;            	 len,       // message length
;            	 data 		// message body
; 		  );   
; }
