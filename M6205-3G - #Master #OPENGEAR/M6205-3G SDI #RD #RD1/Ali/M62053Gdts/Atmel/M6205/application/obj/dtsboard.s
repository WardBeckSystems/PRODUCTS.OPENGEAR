	.module dtsboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
_dtsBoardModelNo:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardModelNo _dtsBoardModelNo i
_dtsBoardSerialNo:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardSerialNo _dtsBoardSerialNo l
_dtsBoardHardRev:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardHardRev _dtsBoardHardRev c
_dtsBoardFirmRev:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardFirmRev _dtsBoardFirmRev l
_dtsBoardAlgRev:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardAlgRev _dtsBoardAlgRev l
_dtsBoardUpmixLfe:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardUpmixLfe _dtsBoardUpmixLfe c
_dtsBoardUpmixOutMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardUpmixOutMode _dtsBoardUpmixOutMode c
_dtsBoardUpmixInMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbsym s dtsBoardUpmixInMode _dtsBoardUpmixInMode c
	.area lit(rom, con, rel)
_uniComResCom::
	.byte 1,2
	.byte 3,4
	.byte 5
	.dbsym e uniComResCom _uniComResCom A[5:5]kc
_uniComResLen::
	.byte 2,4
	.byte 1,3
	.byte 3
	.dbsym e uniComResLen _uniComResLen A[5:5]kc
_upComSndLen::
	.byte 4,0
	.byte 4,0
	.byte 4,0
	.dbsym e upComSndLen _upComSndLen A[6:6]kc
_upComResCom::
	.byte 254,2
	.byte 254,4
	.byte 254,6
	.dbsym e upComResCom _upComResCom A[6:6]kc
_upComResLen::
	.byte 1,4
	.byte 1,4
	.byte 1,4
	.dbsym e upComResLen _upComResLen A[6:6]kc
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
	.dbfunc e calc_sum _calc_sum fc
;            acc -> R20,R21
;           size -> R18,R19
;     binary_buf -> R16,R17
	.even
_calc_sum::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 94
; /*******************************************************************************
;  * FILENAME:
;  *    dtsboard.c
;  *
;  * PROJECT:
;  *    M6205-3G w/ DTS
;  *
;  * FILE DESCRIPTION:
;  *    This file edfines the functions to communicate
;  *    with DTS board.    
;  *
;  * REVISION HISTORY:
;  *    Ali Sharifan (13 January 2011)
;  *       Created.
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "dtsboard.h"
; 
; static DtsMessage dtsMsg;
; static ushort dtsSndBuf[MAXMSGLEN]; // Send Data Buffer
; static ushort dtsRecBuf[MAXMSGLEN]; // receive Data Buffer
; 
; static   uint dtsBoardModelNo = 0;
; static  ulong dtsBoardSerialNo = 0;
; static ushort dtsBoardHardRev = 0;
; static  ulong dtsBoardFirmRev = 0;
; static  ulong dtsBoardAlgRev = 0;
; 
; static ushort dtsBoardUpmixLfe = 0;
; static ushort dtsBoardUpmixOutMode = 0;
; static ushort dtsBoardUpmixInMode = 0;
; //static ushort dtsBoardUpmixLatency = 0;
; 
; const ushort uniComResCom[] =
; { 
;   CMD_RES_MODEL_NUMBER,
;   CMD_RES_SERIAL_NUMBER,
;   CMD_RES_HARDWARE_REV,
;   CMD_RES_FIRMWARE_REV,
;   CMD_RES_DTS_ALGORITHM_REV,
; };
; 
; const ushort uniComResLen[] = 
; { 
;   2, 
;   4, 
;   1, 
;   3, 
;   3 
; };
; #define UNI_COM_COUNT  (sizeof(uniComResLen) / sizeof(ushort))
; 
; const ushort upComSndLen [] = 
; {
;   4, //set lfe
;   0, //get lfe
;   4, //set out mode
;   0, //get out mode
;   4, //set in mode
;   0, //get in mode
; //  4, //set latency
; //  0, //get latency
; };
; 
; const ushort upComResCom[] = 
; {
;   CMD_RES_ACK, //set lfe
;   CMD_RES_LFE, //get lfe
;   CMD_RES_ACK, //set out mode
;   CMD_RES_OUTPUT_MODE, //get out mode
;   CMD_RES_ACK, //set in mode
;   CMD_RES_INPUT_MODE, //get in mode
; //  CMD_RES_ACK, //set latency
; //  CMD_RES_LATENCY_MODE, //get latency
; };
; #define UP_COM_COUNT   (sizeof(upComResCom) / sizeof(ushort))
; 
; const ushort upComResLen[] =
; {
;   1, //set lfe
;   4, //get lfe
;   1, //set out mode
;   4, //get out mode
;   1, //set in mode
;   4, //get in mode
; //  1, //set latency
; //  4, //get latency
; };
; /******************************************************************************/
; unsigned char calc_sum(unsigned char *binary_buf, int size)
; {
	.dbline 95
;   int acc = 0xAA; /* Prime the accumulator */
	ldi R20,170
	ldi R21,0
	.dbline 97
; 
;   for( ; size > 0; size -= 1) /* Accumulate the sum */
	xjmp L5
L2:
	.dbline 98
;     acc += *binary_buf++;
	movw R30,R16
	ld R2,Z+
	movw R16,R30
	clr R3
	add R20,R2
	adc R21,R3
L3:
	.dbline 97
	subi R18,1
	sbci R19,0
L5:
	.dbline 97
	clr R2
	clr R3
	cp R2,R18
	cpc R3,R19
	brlt L2
X0:
	xjmp L7
L6:
	.dbline 100
;   while(acc > 255) /* Carry? */
;     acc -= 255; /* Yes. Subtract 256 & add 1 */
	subi R20,255
	sbci R21,0
L7:
	.dbline 99
	ldi R24,255
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L6
X1:
	.dbline 102
;   
;   return ~(unsigned char)acc; /* Return the sum */
	mov R16,R20
	com R16
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r acc 20 I
	.dbsym r size 18 I
	.dbsym r binary_buf 16 pc
	.dbend
	.dbfunc e extractDtsMessage _extractDtsMessage fc
	.dbstruct 0 13 sDtsMessage
	.dbfield 0 type c
	.dbfield 1 command c
	.dbfield 2 response c
	.dbfield 3 dataOut A[4:4]c
	.dbfield 7 dataIn A[4:4]c
	.dbfield 11 sndLen c
	.dbfield 12 recLen c
	.dbend
;           temp -> R10
;              s -> R12
;              p -> R10,R11
;              i -> R10
;            msg -> R20,R21
;          inbuf -> R22,R23
	.even
_extractDtsMessage::
	xcall push_xgsetF03C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 131
; }
; /******************************************************************************/
; /*******************************************************************************
;  * NAME:
;  *    extractDtsMessage
;  *
;  * SYNOPSYS:
;  *    char extractDtsMessage(ushort *inbuf, DtsMessage *msg)
;  *
;  * DESCRIPTION:
;  *    Extracts The Received Message And Checks for Framing Errors,
;  *    Check Sum Error and Data Error
;  *
;  * PARAMETERS:
;  * 	  *inbuf - pointer to the received buffer
;  *	  *msg - pointer to the message		     
;  *
;  * OUTPUTS:
;  *    0 = No Error
;  *	  1 = Error, SL was not received
;  *	  2 = Error, CR was not received
;  *	  3 = Error, Header is not correct
;  *	  4 = Error, Check sum is not correct
;  *	  5 = Error, Board type is not correct
;  *	  6 = Error, Response Command is not correct
;  *
; *******************************************************************************/
; char extractDtsMessage(ushort *inbuf, DtsMessage *msg)
; {
	.dbline 133
;   ushort i;
;   ushort temp = 0;
	clr R10
	.dbline 137
;   ushort *p;
;   ushort s;
; 
;   if (*(inbuf + 0) != SL)
	movw R30,R22
	ldd R24,z+0
	cpi R24,47
	breq L10
X2:
	.dbline 138
;     return 1; //SL Was Not Received
	ldi R16,1
	xjmp L9
L10:
	.dbline 139
;   if (*(inbuf + msg->recLen - 1) != CR)
	movw R30,R20
	ldd R30,z+12
	clr R31
	add R30,R22
	adc R31,R23
	sbiw R30,1
	ldd R24,z+0
	cpi R24,13
	breq L12
X3:
	.dbline 140
;     return 2; //CR Was Not Received
	ldi R16,2
	xjmp L9
L12:
	.dbline 141
;   if (*(inbuf + 1) != COMMON_HEADER)
	movw R30,R22
	ldd R24,z+1
	cpi R24,240
	breq L14
X4:
	.dbline 142
;     return 3; // 0xF0 Was Not Received
	ldi R16,3
	xjmp L9
L14:
	.dbline 144
; 
;   p = inbuf + 1;
	movw R24,R22
	adiw R24,1
	movw R10,R24
	.dbline 145
;   s = msg->recLen - 3;
	movw R30,R20
	ldd R24,z+12
	subi R24,3
	mov R12,R24
	.dbline 147
; 
;   if (calc_sum(p,s) != 0)
	mov R18,R24
	clr R19
	movw R16,R10
	xcall _calc_sum
	tst R16
	breq L16
X5:
	.dbline 148
;     return 4; // CheckSum Is Not Correct
	ldi R16,4
	xjmp L9
L16:
	.dbline 150
; 
;   if (*(inbuf + 2) != msg->type)
	movw R30,R20
	ldd R2,z+0
	movw R30,R22
	ldd R3,z+2
	cp R3,R2
	breq L18
X6:
	.dbline 151
;     return 5; // Board Type Is Not Correct
	ldi R16,5
	xjmp L9
L18:
	.dbline 153
; 
;   if (*(inbuf + 3) != msg->response)
	movw R30,R20
	ldd R2,z+2
	movw R30,R22
	ldd R3,z+3
	cp R3,R2
	breq L20
X7:
	.dbline 154
;     return 6; //Response Is Not Correct
	ldi R16,6
	xjmp L9
L20:
	.dbline 156
; 
;   msg->recLen -= 6;
	movw R24,R20
	adiw R24,12
	movw R30,R24
	ldd R24,z+0
	subi R24,6
	std z+0,R24
	.dbline 157
;   msg->sndLen -= 6;
	movw R24,R20
	adiw R24,11
	movw R30,R24
	ldd R24,z+0
	subi R24,6
	std z+0,R24
	.dbline 159
; 
;   for (i = 0; i < msg->recLen; i++)
	clr R10
	xjmp L25
L22:
	.dbline 160
;   {
	.dbline 161
;     msg->dataIn[i] = *(inbuf + 4 + i);
	movw R24,R22
	adiw R24,4
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R20
	adiw R24,7
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 162
;   }
L23:
	.dbline 159
	inc R10
L25:
	.dbline 159
	movw R30,R20
	ldd R2,z+12
	cp R10,R2
	brlo L22
X8:
	.dbline 164
;   
;   return 0;
	clr R16
	.dbline -2
L9:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r temp 10 c
	.dbsym r s 12 c
	.dbsym r p 10 pc
	.dbsym r i 10 c
	.dbsym r msg 20 pS[sDtsMessage]
	.dbsym r inbuf 22 pc
	.dbend
	.dbfunc e dtsSpi _dtsSpi fc
;              j -> R10
;           temp -> R14
;              i -> R20
;          inlen -> y+12
;         outlen -> y+10
;          inbuf -> R12,R13
;         outbuf -> R22,R23
	.even
_dtsSpi::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R22,R16
	.dbline -1
	.dbline 188
; }
; /******************************************************************************/
; /*******************************************************************************
;  * NAME:
;  *    dtsSpi
;  *
;  * SYNOPSYS:
;  *    char dtsSpi(ushort *outbuf, ushort *inbuf, ushort outlen, ushort inlen)
;  *
;  * DESCRIPTION:
;  *    Sends One Message to DTS Board and Receives the Response Afterwrds 
;  *
;  * PARAMETERS:
;  *	  *outbuf - pointer to the data buffer to be send
;  *	  *inbuf - pointer to the data buffer to be received
;  *	  outlen - Length of the data buffer to be send
;  *	  inlen - Length of the data buffer to be received
;  *
;  * OUTPUTS:
;  *    0 = No Error
;  *
; *******************************************************************************/
; char dtsSpi(ushort *outbuf, ushort *inbuf, ushort outlen, ushort inlen)
; {
	.dbline 189
;   unsigned char i,j = 0;
	clr R10
	.dbline 190
;   unsigned char temp = 0;
	clr R14
	.dbline 192
;   
;   DTS_CLK_L;
	cbi 0x8,6
	.dbline 193
;   DTS_CS_L;
	cbi 0x8,7
	.dbline 195
; 
;   for (j = 0; j < outlen; j++)
	xjmp L30
L27:
	.dbline 196
;   {
	.dbline 197
;     temp = *(outbuf + j);
	mov R30,R10
	clr R31
	add R30,R22
	adc R31,R23
	ldd R14,z+0
	.dbline 198
;     for (i = 0; i < 8; i++)
	clr R20
	xjmp L34
L31:
	.dbline 199
;     {
	.dbline 200
;       if (temp & (1 << (7 - i)))
	ldi R17,7
	sub R17,R20
	ldi R16,1
	xcall lsl8
	mov R2,R14
	and R2,R16
	breq L35
X9:
	.dbline 201
; 	    DTS_DATA_OUT_1;
	sbi 0x8,5
	xjmp L36
L35:
	.dbline 203
; 	  else
; 	    DTS_DATA_OUT_0;
	cbi 0x8,5
L36:
	.dbline 205
; 
; 	  DTS_CLK_H;
	sbi 0x8,6
	.dbline 206
; 	  NOP();
	nop
	.dbline 207
; 	  DTS_CLK_L;
	cbi 0x8,6
	.dbline 208
;   	}
L32:
	.dbline 198
	inc R20
L34:
	.dbline 198
	cpi R20,8
	brlo L31
X10:
	.dbline 209
;   }	
L28:
	.dbline 195
	inc R10
L30:
	.dbline 195
	ldd R0,y+10
	cp R10,R0
	brlo L27
X11:
	.dbline 211
; 
;   for (j = 0; j < inlen; j++)
	clr R10
	xjmp L40
L37:
	.dbline 212
;   {	
	.dbline 213
;     temp = 0;
	clr R14
	.dbline 214
; 	for (i = 0; i < 8; i++)
	clr R20
	xjmp L44
L41:
	.dbline 215
; 	{	
	.dbline 216
; 	  NOP();
	nop
	.dbline 217
; 	  DTS_CLK_H;
	sbi 0x8,6
	.dbline 219
; 
; 	  if (DTS_DATA_IN)
	sbis 0x6,2
	rjmp L45
X12:
	.dbline 220
; 	    temp |= (1 << (7-i));
	ldi R17,7
	sub R17,R20
	ldi R16,1
	xcall lsl8
	or R14,R16
L45:
	.dbline 222
; 
; 	  DTS_CLK_L;
	cbi 0x8,6
	.dbline 223
; 	}
L42:
	.dbline 214
	inc R20
L44:
	.dbline 214
	cpi R20,8
	brlo L41
X13:
	.dbline 224
; 	*(inbuf + j) = temp;
	mov R30,R10
	clr R31
	add R30,R12
	adc R31,R13
	std z+0,R14
	.dbline 225
;   }
L38:
	.dbline 211
	inc R10
L40:
	.dbline 211
	ldd R0,y+12
	cp R10,R0
	brlo L37
X14:
	.dbline 227
;   	
;   DTS_CS_H;
	sbi 0x8,7
	.dbline 229
; 
;   return 0;  
	clr R16
	.dbline -2
L26:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r j 10 c
	.dbsym r temp 14 c
	.dbsym r i 20 c
	.dbsym l inlen 12 c
	.dbsym l outlen 10 c
	.dbsym r inbuf 12 pc
	.dbsym r outbuf 22 pc
	.dbend
	.dbfunc e prepareDtsMessage _prepareDtsMessage fc
;              s -> R12
;              p -> R10,R11
;              i -> R10
;         outbuf -> R22,R23
;            msg -> R20,R21
	.even
_prepareDtsMessage::
	xcall push_xgsetF03C
	movw R22,R18
	movw R20,R16
	.dbline -1
	.dbline 251
; }
; /******************************************************************************/
; /*******************************************************************************
;  * NAME:
;  *    prepareDtsMessage
;  *
;  * SYNOPSYS:
;  *    char prepareDtsMessage(DtsMessage *msg, ushort *outbuf)
;  *
;  * DESCRIPTION:
;  *    Prepares the Data Buffer for a Command Message 
;  *
;  * PARAMETERS:
;  *	  *msg - pointer to the message		     
;  *	  *outbuf - pointer to the data buffer to be prpared
;  *
;  * OUTPUTS:
;  *    0 = No Error
;  *
; *******************************************************************************/
; char prepareDtsMessage(DtsMessage *msg, ushort *outbuf)
; {
	.dbline 256
;   ushort i;
;   ushort *p;
;   ushort s;
;   
;   *(outbuf + 0) = SL;
	ldi R24,47
	movw R30,R22
	std z+0,R24
	.dbline 257
;   *(outbuf + 1) = COMMON_HEADER;
	ldi R24,240
	std z+1,R24
	.dbline 258
;   *(outbuf + 2) = msg->type;
	movw R30,R20
	ldd R2,z+0
	movw R30,R22
	std z+2,R2
	.dbline 259
;   *(outbuf + 3) = msg->command;
	movw R30,R20
	ldd R2,z+1
	movw R30,R22
	std z+3,R2
	.dbline 261
;   
;   for (i = 0; i < msg->sndLen; i++)
	clr R10
	xjmp L51
L48:
	.dbline 262
;   {
	.dbline 263
;     *(outbuf + 4 + i) = msg->dataOut[i];
	movw R24,R20
	adiw R24,3
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R22
	adiw R24,4
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 264
;   }
L49:
	.dbline 261
	inc R10
L51:
	.dbline 261
	movw R30,R20
	ldd R2,z+11
	cp R10,R2
	brlo L48
X15:
	.dbline 266
;   
;   p = outbuf + 1;
	movw R24,R22
	adiw R24,1
	movw R10,R24
	.dbline 267
;   s = msg->sndLen + 3;
	ldd R24,z+11
	subi R24,253    ; addi 3
	mov R12,R24
	.dbline 268
;   *(outbuf + 4 + msg->sndLen) = calc_sum(p, s);
	mov R18,R24
	clr R19
	movw R16,R10
	xcall _calc_sum
	movw R24,R22
	adiw R24,4
	movw R30,R20
	ldd R30,z+11
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 269
;   *(outbuf + 4 + msg->sndLen + 1) = CR;
	movw R24,R22
	adiw R24,4
	movw R30,R20
	ldd R30,z+11
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,13
	std z+1,R24
	.dbline 271
; 
;   msg->sndLen += 6;
	movw R24,R20
	adiw R24,11
	movw R30,R24
	ldd R24,z+0
	subi R24,250    ; addi 6
	std z+0,R24
	.dbline 272
;   msg->recLen += 6;
	subi R20,244  ; offset = 12
	sbci R21,255
	movw R30,R20
	ldd R24,z+0
	subi R24,250    ; addi 6
	std z+0,R24
	.dbline 274
;   
;   return 0;
	clr R16
	.dbline -2
L47:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r s 12 c
	.dbsym r p 10 pc
	.dbsym r i 10 c
	.dbsym r outbuf 22 pc
	.dbsym r msg 20 pS[sDtsMessage]
	.dbend
	.dbfunc e dtsUniCommand _dtsUniCommand fc
;      errorCode -> R14
;            msg -> R10,R11
;            com -> y+13
	.even
_dtsUniCommand::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,3
	.dbline -1
	.dbline 299
; }
; /******************************************************************************/
; 
; /*******************************************************************************
;  * NAME:
;  *    dtsUniCommand
;  *
;  * SYNOPSYS:
;  *    char dtsUniCommand(ushort com)
;  *
;  * DESCRIPTION:
;  *    Sends a Universal Command and Gets the Response 
;  *
;  * PARAMETERS:
;  * 	  com - Desired Command
;  *
;  * OUTPUTS:
;  *    0 = No Error
;  *    1 = Ivalid Command
;  *    3 = Communication Error
;  *    4 = Response is not Correct
;  *
; *******************************************************************************/
; char dtsUniCommand(ushort com)
; { 
	.dbline 300
;   DtsMessage *msg = &dtsMsg;
	ldi R24,<_dtsMsg
	ldi R25,>_dtsMsg
	movw R10,R24
	.dbline 303
;   char errorCode;
;   
;   if (com > UNI_COM_COUNT)
	ldi R24,5
	ldd R0,y+13
	cp R24,R0
	brsh L53
X16:
	.dbline 304
;     return 1; //Command not found
	ldi R16,1
	xjmp L52
L53:
	.dbline 306
; 
;   msg->type = ANYBOARD;
	clr R2
	movw R30,R10
	std z+0,R2
	.dbline 307
;   msg->command = com;
	ldd R0,y+13
	std z+1,R0
	.dbline 308
;   msg->response = uniComResCom[com - 1];
	ldi R24,<_uniComResCom-1
	ldi R25,>_uniComResCom-1
	mov R30,R0
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	movw R30,R10
	std z+2,R2
	.dbline 309
;   msg->sndLen = 0;
	clr R2
	std z+11,R2
	.dbline 310
;   msg->recLen = uniComResLen[com - 1];
	ldi R24,<_uniComResLen-1
	ldi R25,>_uniComResLen-1
	mov R30,R0
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	movw R30,R10
	std z+12,R2
	.dbline 313
;   	
; 
;   errorCode = prepareDtsMessage(msg, dtsSndBuf);
	ldi R18,<_dtsSndBuf
	ldi R19,>_dtsSndBuf
	movw R16,R30
	xcall _prepareDtsMessage
	.dbline 314
;   errorCode = dtsSpi(dtsSndBuf, dtsRecBuf, msg->sndLen, msg->recLen);
	movw R30,R10
	ldd R2,z+12
	std y+2,R2
	ldd R2,z+11
	std y+0,R2
	ldi R18,<_dtsRecBuf
	ldi R19,>_dtsRecBuf
	ldi R16,<_dtsSndBuf
	ldi R17,>_dtsSndBuf
	xcall _dtsSpi
	.dbline 315
;   errorCode = extractDtsMessage(dtsRecBuf, msg);
	movw R18,R10
	ldi R16,<_dtsRecBuf
	ldi R17,>_dtsRecBuf
	xcall _extractDtsMessage
	mov R12,R16
	mov R14,R12
	.dbline 317
; 
;   if ((errorCode >= 1) && (errorCode <= 4))
	cpi R16,1
	brlo L57
X17:
	ldi R24,4
	cp R24,R16
	brlo L57
X18:
	.dbline 318
; 	return 3; //Communication Error
	ldi R16,3
	xjmp L52
L57:
	.dbline 320
; 
;   if ((errorCode == 5) || (errorCode == 6))
	mov R24,R14
	cpi R24,5
	breq L61
X19:
	cpi R24,6
	brne L59
X20:
L61:
	.dbline 321
;     return 4; //Response Error
	ldi R16,4
	xjmp L52
L59:
	.dbline 323
; 
;   if (errorCode == 0)
	tst R14
	breq X27
	xjmp L62
X27:
X21:
	.dbline 324
;   {
	.dbline 325
;     switch (com)
	ldd R12,y+13
	clr R13
	movw R24,R12
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	breq L67
X22:
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	breq L68
X23:
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brne X28
	xjmp L69
X28:
X24:
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brne X29
	xjmp L70
X29:
X25:
	cpi R24,5
	ldi R30,0
	cpc R25,R30
	brne X30
	xjmp L71
X30:
X26:
	xjmp L64
L67:
	.dbline 328
;     {
;       case CMD_REQ_GET_MODEL_NUMBER:
; 	    dtsBoardModelNo = msg->dataIn[0] * 256 + msg->dataIn[1];
	movw R30,R10
	ldd R18,z+7
	clr R19
	ldi R16,256
	ldi R17,1
	xcall empy16s
	movw R2,R16
	movw R30,R10
	ldd R4,z+8
	clr R5
	add R2,R4
	adc R3,R5
	sts _dtsBoardModelNo+1,R3
	sts _dtsBoardModelNo,R2
	.dbline 329
; 	  break;
	xjmp L65
L68:
	.dbline 332
; 	  
; 	  case CMD_REQ_GET_SERIAL_NUMBER:
; 	    dtsBoardSerialNo = msg->dataIn[0] * 1000000 +  
	movw R30,R10
	ldd R18,z+8
	clr R19
	ldi R16,10000
	ldi R17,39
	xcall empy16s
	movw R2,R16
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	movw R30,R10
	ldd R6,z+7
	clr R7
	clr R8
	clr R9
	ldi R20,64
	ldi R21,66
	ldi R22,15
	ldi R23,0
	st -y,R9
	st -y,R8
	st -y,R7
	st -y,R6
	movw R16,R20
	movw R18,R22
	xcall empy32s
	movw R6,R16
	movw R8,R18
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	movw R30,R10
	ldd R2,z+9
	ldi R24,100
	mul R24,R2
	movw R2,R0
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	ldd R2,z+10
	clr R3
	clr R4
	clr R5
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	sts _dtsBoardSerialNo+1,R7
	sts _dtsBoardSerialNo,R6
	sts _dtsBoardSerialNo+2+1,R9
	sts _dtsBoardSerialNo+2,R8
	.dbline 336
; 						   msg->dataIn[1] * 10000 +
; 						   msg->dataIn[2] * 100 +
; 						   msg->dataIn[3];
; 	  break;
	xjmp L65
L69:
	.dbline 339
; 	  
; 	  case CMD_REQ_GET_HARDWARE_REV:
; 	    dtsBoardHardRev = msg->dataIn[0];
	movw R30,R10
	ldd R2,z+7
	sts _dtsBoardHardRev,R2
	.dbline 340
; 	  break;
	xjmp L65
L70:
	.dbline 343
; 	  
; 	  case CMD_REQ_GET_FIRMWARE_REV:
; 		dtsBoardFirmRev = msg->dataIn[0];
	movw R30,R10
	ldd R2,z+7
	clr R3
	clr R4
	clr R5
	sts _dtsBoardFirmRev+1,R3
	sts _dtsBoardFirmRev,R2
	sts _dtsBoardFirmRev+2+1,R5
	sts _dtsBoardFirmRev+2,R4
	.dbline 344
; 		dtsBoardFirmRev <<= 8;
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	sts _dtsBoardFirmRev+1,R17
	sts _dtsBoardFirmRev,R16
	sts _dtsBoardFirmRev+2+1,R19
	sts _dtsBoardFirmRev+2,R18
	.dbline 345
; 		dtsBoardFirmRev |= msg->dataIn[1];
	movw R30,R10
	ldd R2,z+8
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _dtsBoardFirmRev+1,R7
	sts _dtsBoardFirmRev,R6
	sts _dtsBoardFirmRev+2+1,R9
	sts _dtsBoardFirmRev+2,R8
	.dbline 346
; 		dtsBoardFirmRev <<= 8;
	ldi R24,8
	ldi R25,0
	movw R16,R6
	movw R18,R8
	st -y,R24
	xcall lsl32
	sts _dtsBoardFirmRev+1,R17
	sts _dtsBoardFirmRev,R16
	sts _dtsBoardFirmRev+2+1,R19
	sts _dtsBoardFirmRev+2,R18
	.dbline 347
; 		dtsBoardFirmRev |= msg->dataIn[2];
	movw R30,R10
	ldd R2,z+9
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _dtsBoardFirmRev+1,R7
	sts _dtsBoardFirmRev,R6
	sts _dtsBoardFirmRev+2+1,R9
	sts _dtsBoardFirmRev+2,R8
	.dbline 348
; 	  break;
	xjmp L65
L71:
	.dbline 351
; 	  
; 	  case CMD_REQ_GET_DTS_ALGORITHM_REV:
; 		dtsBoardAlgRev = msg->dataIn[0];
	movw R30,R10
	ldd R2,z+7
	clr R3
	clr R4
	clr R5
	sts _dtsBoardAlgRev+1,R3
	sts _dtsBoardAlgRev,R2
	sts _dtsBoardAlgRev+2+1,R5
	sts _dtsBoardAlgRev+2,R4
	.dbline 352
; 		dtsBoardAlgRev <<= 8;
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	sts _dtsBoardAlgRev+1,R17
	sts _dtsBoardAlgRev,R16
	sts _dtsBoardAlgRev+2+1,R19
	sts _dtsBoardAlgRev+2,R18
	.dbline 353
; 		dtsBoardAlgRev |= msg->dataIn[1];
	movw R30,R10
	ldd R2,z+8
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _dtsBoardAlgRev+1,R7
	sts _dtsBoardAlgRev,R6
	sts _dtsBoardAlgRev+2+1,R9
	sts _dtsBoardAlgRev+2,R8
	.dbline 354
; 		dtsBoardAlgRev <<= 8;
	ldi R24,8
	ldi R25,0
	movw R16,R6
	movw R18,R8
	st -y,R24
	xcall lsl32
	sts _dtsBoardAlgRev+1,R17
	sts _dtsBoardAlgRev,R16
	sts _dtsBoardAlgRev+2+1,R19
	sts _dtsBoardAlgRev+2,R18
	.dbline 355
; 		dtsBoardAlgRev |= msg->dataIn[2];
	movw R30,R10
	ldd R2,z+9
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _dtsBoardAlgRev+1,R7
	sts _dtsBoardAlgRev,R6
	sts _dtsBoardAlgRev+2+1,R9
	sts _dtsBoardAlgRev+2,R8
	.dbline 356
; 	  break;
	xjmp L65
L64:
	.dbline 359
; 	  
; 	  default:
; 		return 1; //Command  not found		
	ldi R16,1
	xjmp L52
L65:
	.dbline 362
; 	  break;
;     }
;   }   
L62:
	.dbline 363
;   return 0;
	clr R16
	.dbline -2
L52:
	.dbline 0 ; func end
	adiw R28,3
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r errorCode 14 c
	.dbsym r msg 10 pS[sDtsMessage]
	.dbsym l com 13 c
	.dbend
	.dbfunc e isValueValid _isValueValid fc
;            val -> R18
;            com -> R16
	.even
_isValueValid::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 371
; }
; /******************************************************************************/
; /**
;  * Checks the Validity of the value sent for a specific command
;  */
; 
; char isValueValid(ushort com, ushort val)
; {
	.dbline 372
;   switch (com)
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L80
X31:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L84
X32:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L88
X33:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L93
X34:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	breq L98
X35:
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	breq L102
X36:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brlt L73
X37:
L106:
	cpi R20,254
	ldi R30,0
	cpc R21,R30
	breq L76
X38:
	xjmp L73
L76:
	.dbline 375
;   {
;     case CMD_RES_ACK:
; 	  if ((val != DTS_ACK) || (val != DTS_NACK))
	cpi R18,170
	brne L79
X39:
	cpi R18,255
	breq L74
X40:
L79:
	.dbline 376
; 	    return 0;
	clr R16
	xjmp L72
L80:
	.dbline 380
; 	break;	 
;     
; 	case CMD_REQ_SET_LFE:
; 	  if ((val != DTS_LFE_NORMAL) || (val != DTS_LFE_MUTE))
	tst R18
	brne L83
X41:
	cpi R18,1
	breq L74
X42:
L83:
	.dbline 381
; 		return 0; 
	clr R16
	xjmp L72
L84:
	.dbline 385
; 	break;
; 
; 	case CMD_RES_LFE:
; 	  if ((val != DTS_LFE_NORMAL) || (val != DTS_LFE_MUTE))
	tst R18
	brne L87
X43:
	cpi R18,1
	breq L74
X44:
L87:
	.dbline 386
; 	    return 0;
	clr R16
	xjmp L72
L88:
	.dbline 390
; 	break;
; 	
; 	case CMD_REQ_SET_OUTPUT_MODE:
; 	  if ((val != DTS_OUTPUT_MODE_BYPASS) || (val != DTS_OUTPUT_MODE_51) || (val != DTS_OUTPUT_MODE_71))
	tst R18
	brne L92
X45:
	cpi R18,1
	brne L92
X46:
	cpi R18,2
	breq L74
X47:
L92:
	.dbline 391
; 	    return 0;
	clr R16
	xjmp L72
L93:
	.dbline 395
; 	break;	
; 		
; 	case CMD_RES_OUTPUT_MODE:
; 	  if ((val != DTS_OUTPUT_MODE_BYPASS) || (val != DTS_OUTPUT_MODE_51) || (val != DTS_OUTPUT_MODE_71))
	tst R18
	brne L97
X48:
	cpi R18,1
	brne L97
X49:
	cpi R18,2
	breq L74
X50:
L97:
	.dbline 396
; 	    return 0;
	clr R16
	xjmp L72
L98:
	.dbline 400
; 	break;	
; 
; 	case CMD_REQ_SET_INPUT_MODE:
; 	  if ((val != DTS_INPUT_MODE_20) || (val != DTS_INPUT_MODE_51))
	tst R18
	brne L101
X51:
	cpi R18,1
	breq L74
X52:
L101:
	.dbline 401
; 	    return 0;
	clr R16
	xjmp L72
L102:
	.dbline 405
; 	break;
; 		
; 	case CMD_RES_INPUT_MODE:
; 	  if ((val != DTS_INPUT_MODE_20) || (val != DTS_INPUT_MODE_51))
	tst R18
	brne L105
X53:
	cpi R18,1
	breq L74
X54:
L105:
	.dbline 406
; 	    return 0;
	clr R16
	xjmp L72
L73:
	.dbline 410
; 	break;
; 
; 	default:
; 	  return 1;
	ldi R16,1
	xjmp L72
L74:
	.dbline 413
; 	break;
;   } 
;   return 1;
	ldi R16,1
	.dbline -2
L72:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r val 18 c
	.dbsym r com 16 c
	.dbend
	.dbfunc e dtsUpmixCommand _dtsUpmixCommand fc
;      errorCode -> R22
;            msg -> R20,R21
;            val -> R12
;            com -> R10
	.even
_dtsUpmixCommand::
	xcall push_xgsetF03C
	mov R12,R18
	mov R10,R16
	sbiw R28,3
	.dbline -1
	.dbline 440
; }
; /*******************************************************************************
;  * NAME:
;  *   dtsUpmixCommand
;  *
;  * SYNOPSYS:
;  *    char dtsUpmixCommand(ushort com, ushort val)
;  *
;  * DESCRIPTION:
;  *    Sends an UpMix Command and Gets the Response
;  *
;  * PARAMETERS:
;  * 	  com - Desired Command
;  *	  val - Desired Value to be Set; for Get Commands this is ignored
;  *
;  * OUTPUTS:
;  *    0 = No Error
;  *    1 = Invalid Command
;  *    2 = Invalid Value
;  *    3 = Communication Error
;  *    4 = Response command is not Correct
;  *    5 = Card Function Error (invalid value from card)
;  *    6 = Command is not acknowledged by the card
;  *
; *******************************************************************************/
; char dtsUpmixCommand(ushort com, ushort val)
; {
	.dbline 441
;   DtsMessage *msg = &dtsMsg;
	ldi R20,<_dtsMsg
	ldi R21,>_dtsMsg
	.dbline 444
;   char errorCode;
;   
;   if (com > UP_COM_COUNT)
	ldi R24,6
	cp R24,R10
	brsh L108
X55:
	.dbline 445
;     return 1; //Invalid Command
	ldi R16,1
	xjmp L107
L108:
	.dbline 447
; 	
;   if (!isValueValid(com, val))
	mov R18,R12
	mov R16,R10
	xcall _isValueValid
	tst R16
	brne L110
X56:
	.dbline 448
;     return 2; //Invalid Value
	ldi R16,2
	xjmp L107
L110:
	.dbline 450
; 
;   msg->type = UPMIX_BOARD;
	ldi R24,1
	movw R30,R20
	std z+0,R24
	.dbline 451
;   msg->command = com;
	std z+1,R10
	.dbline 452
;   msg->response = upComResCom[com - 1];
	ldi R24,<_upComResCom-1
	ldi R25,>_upComResCom-1
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	movw R30,R20
	std z+2,R2
	.dbline 453
;   msg->sndLen = upComSndLen[com - 1];
	ldi R24,<_upComSndLen-1
	ldi R25,>_upComSndLen-1
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	movw R30,R20
	std z+11,R2
	.dbline 454
;   msg->recLen = upComResLen[com - 1];
	ldi R24,<_upComResLen-1
	ldi R25,>_upComResLen-1
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	movw R30,R20
	std z+12,R2
	.dbline 456
; 
;   errorCode = prepareDtsMessage(msg, dtsSndBuf);
	ldi R18,<_dtsSndBuf
	ldi R19,>_dtsSndBuf
	movw R16,R30
	xcall _prepareDtsMessage
	.dbline 457
;   errorCode = dtsSpi(dtsSndBuf, dtsRecBuf, msg->sndLen, msg->recLen);
	movw R30,R20
	ldd R2,z+12
	std y+2,R2
	ldd R2,z+11
	std y+0,R2
	ldi R18,<_dtsRecBuf
	ldi R19,>_dtsRecBuf
	ldi R16,<_dtsSndBuf
	ldi R17,>_dtsSndBuf
	xcall _dtsSpi
	.dbline 458
;   errorCode = extractDtsMessage(dtsRecBuf, msg);
	movw R18,R20
	ldi R16,<_dtsRecBuf
	ldi R17,>_dtsRecBuf
	xcall _extractDtsMessage
	mov R12,R16
	mov R22,R12
	.dbline 460
; 
;   if ((errorCode >= 1) && (errorCode <= 4))
	cpi R16,1
	brlo L115
X57:
	ldi R24,4
	cp R24,R16
	brlo L115
X58:
	.dbline 461
; 	return 3; //Communication Error
	ldi R16,3
	xjmp L107
L115:
	.dbline 463
;   
;   if ((errorCode == 5) || (errorCode == 6))
	cpi R22,5
	breq L119
X59:
	cpi R22,6
	brne L117
X60:
L119:
	.dbline 464
; 	return 4; //Response Error
	ldi R16,4
	xjmp L107
L117:
	.dbline 466
; 
;   if (!isValueValid(msg->response, msg->dataIn[msg->recLen - 1]))
	movw R24,R20
	adiw R24,7
	movw R30,R20
	ldd R30,z+12
	clr R31
	sbiw R30,1
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	movw R30,R20
	ldd R16,z+2
	xcall _isValueValid
	mov R12,R16
	tst R16
	brne L120
X61:
	.dbline 467
;     return 5; //Card Function Error 
	ldi R16,5
	xjmp L107
L120:
	.dbline 469
; 
;   if (errorCode == 0)
	tst R22
	breq X75
	xjmp L122
X75:
X62:
	.dbline 470
;   {
	.dbline 471
;     switch (com)
	mov R22,R10
	clr R23
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L127
X63:
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	breq L132
X64:
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X76
	xjmp L133
X76:
X65:
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne X77
	xjmp L138
X77:
X66:
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne X78
	xjmp L139
X78:
X67:
	cpi R22,6
	ldi R30,0
	cpc R23,R30
	brne X79
	xjmp L144
X79:
X68:
	xjmp L124
L127:
	.dbline 474
;     {
;       case CMD_REQ_SET_LFE:
; 		if (msg->dataIn[0] == DTS_NACK)
	movw R30,R20
	ldd R24,z+7
	cpi R24,255
	brne L128
X69:
	.dbline 475
; 		   return 6; //Not Acknowledged
	ldi R16,6
	xjmp L107
L128:
	.dbline 476
; 	    else if (msg->dataIn[0] == DTS_ACK)
	movw R30,R20
	ldd R24,z+7
	cpi R24,170
	breq X80
	xjmp L125
X80:
X70:
	.dbline 477
; 		  dtsBoardUpmixLfe = msg->dataOut[3];
	ldd R2,z+6
	sts _dtsBoardUpmixLfe,R2
	.dbline 478
; 	  break;
	xjmp L125
L132:
	.dbline 481
; 
; 	  case CMD_REQ_GET_LFE:
; 	    dtsBoardUpmixLfe = msg->dataIn[3];
	movw R30,R20
	ldd R2,z+10
	sts _dtsBoardUpmixLfe,R2
	.dbline 482
; 	  break;	
	xjmp L125
L133:
	.dbline 485
; 	   
; 	  case CMD_REQ_SET_OUTPUT_MODE:
; 	    if (msg->dataIn[0] == DTS_NACK)
	movw R30,R20
	ldd R24,z+7
	cpi R24,255
	brne L134
X71:
	.dbline 486
; 		  return 6;
	ldi R16,6
	xjmp L107
L134:
	.dbline 487
; 		else if (msg->dataIn[0] == DTS_ACK)
	movw R30,R20
	ldd R24,z+7
	cpi R24,170
	breq X81
	xjmp L125
X81:
X72:
	.dbline 488
; 		  dtsBoardUpmixOutMode = msg->dataOut[3];
	ldd R2,z+6
	sts _dtsBoardUpmixOutMode,R2
	.dbline 489
; 	  break;
	xjmp L125
L138:
	.dbline 492
; 	  	   
; 	  case CMD_REQ_GET_OUTPUT_MODE:
; 	    dtsBoardUpmixOutMode = msg->dataIn[3];
	movw R30,R20
	ldd R2,z+10
	sts _dtsBoardUpmixOutMode,R2
	.dbline 493
; 	  break;
	xjmp L125
L139:
	.dbline 496
; 	  	
; 	  case CMD_REQ_SET_INPUT_MODE:
; 	    if (msg->dataIn[0] == DTS_NACK)
	movw R30,R20
	ldd R24,z+7
	cpi R24,255
	brne L140
X73:
	.dbline 497
; 		  return 6;
	ldi R16,6
	xjmp L107
L140:
	.dbline 498
; 		else if (msg->dataIn[0] == DTS_ACK)
	movw R30,R20
	ldd R24,z+7
	cpi R24,170
	brne L125
X74:
	.dbline 499
; 		  dtsBoardUpmixInMode = msg->dataOut[3];
	ldd R2,z+6
	sts _dtsBoardUpmixInMode,R2
	.dbline 500
; 	  break;
	xjmp L125
L144:
	.dbline 503
; 	  	   
; 	  case CMD_REQ_GET_INPUT_MODE:
; 	    dtsBoardUpmixInMode = msg->dataIn[3];
	movw R30,R20
	ldd R2,z+10
	sts _dtsBoardUpmixInMode,R2
	.dbline 504
; 	  break;
	xjmp L125
L124:
	.dbline 507
; 
; 	  default:
; 	    return 1; //Invalid Command
	ldi R16,1
	xjmp L107
L125:
	.dbline 510
; 	  break;
; 	}
;   }   
L122:
	.dbline 511
;   return 0;
	clr R16
	.dbline -2
L107:
	.dbline 0 ; func end
	adiw R28,3
	xjmp pop_xgsetF03C
	.dbsym r errorCode 22 c
	.dbsym r msg 20 pS[sDtsMessage]
	.dbsym r val 12 c
	.dbsym r com 10 c
	.dbend
	.dbfunc e getDtsBoardModelNo _getDtsBoardModelNo fi
;      errorCode -> R10
	.even
_getDtsBoardModelNo::
	st -y,R10
	.dbline -1
	.dbline 520
; }
; /******************************************************************************/
; 
; /**
;  * Returns the Model Number of the DTS Board
;  * as a 16 BIT value
;  */
; uint getDtsBoardModelNo(void)
; {
	.dbline 521
;    char errorCode = 0;
	.dbline 523
;    
;    errorCode = dtsUniCommand(CMD_REQ_GET_MODEL_NUMBER);
	ldi R16,1
	xcall _dtsUniCommand
	mov R10,R16
	.dbline 525
;  
;    if (errorCode == 0)
	tst R16
	brne L146
X82:
	.dbline 526
;      return dtsBoardModelNo;
	lds R16,_dtsBoardModelNo
	lds R17,_dtsBoardModelNo+1
	xjmp L145
L146:
	.dbline 528
;    else 
;      return 0;
	clr R16
	clr R17
	.dbline -2
L145:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e getDtsBoardSerialNo _getDtsBoardSerialNo fl
;      errorCode -> R10
	.even
_getDtsBoardSerialNo::
	st -y,R10
	.dbline -1
	.dbline 536
; }
; 
; /**
;  * Returns the Serial Number of the DTS Board
;  * as a 32 BIT value
;  */
; ulong getDtsBoardSerialNo(void)
; {
	.dbline 537
;    char errorCode = 0;
	.dbline 539
;    
;    errorCode = dtsUniCommand(CMD_REQ_GET_SERIAL_NUMBER);
	ldi R16,2
	xcall _dtsUniCommand
	mov R10,R16
	.dbline 541
;  
;    if (errorCode == 0)
	tst R16
	brne L149
X83:
	.dbline 542
;      return dtsBoardSerialNo;
	lds R18,_dtsBoardSerialNo+2
	lds R19,_dtsBoardSerialNo+2+1
	lds R16,_dtsBoardSerialNo
	lds R17,_dtsBoardSerialNo+1
	xjmp L148
L149:
	.dbline 544
;    else 
;      return 0;
	ldi R16,0
	ldi R17,0
	ldi R18,0
	ldi R19,0
	.dbline -2
L148:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e getDtsBoardHardRev _getDtsBoardHardRev fc
;      errorCode -> R10
	.even
_getDtsBoardHardRev::
	st -y,R10
	.dbline -1
	.dbline 552
; }
; 
; /**
;  * Returns the Hardware Revision of the DTS Board
;  * as a 8 BIT value
;  */
; ushort getDtsBoardHardRev(void)
; {
	.dbline 553
;    char errorCode = 0;
	.dbline 555
;    
;    errorCode = dtsUniCommand(CMD_REQ_GET_HARDWARE_REV);
	ldi R16,3
	xcall _dtsUniCommand
	mov R10,R16
	.dbline 557
;  
;    if (errorCode == 0)
	tst R16
	brne L152
X84:
	.dbline 558
;      return dtsBoardHardRev;
	lds R16,_dtsBoardHardRev
	xjmp L151
L152:
	.dbline 560
;    else 
;      return 0;
	clr R16
	.dbline -2
L151:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e getDtsBoardFirmRev _getDtsBoardFirmRev fl
;      errorCode -> R10
	.even
_getDtsBoardFirmRev::
	st -y,R10
	.dbline -1
	.dbline 570
; }
; 
; /**
;  * Returns the Firmware Revision of the DTS Board
;  * as a 32 BIT value :
;  * dtsBoardFirmRev = 0xXXJJNNRR
;  * Firmware Revision = (Major)JJ.(Minor)NN.(Release)RR
;  */
; ulong getDtsBoardFirmRev(void)
; {
	.dbline 571
;    char errorCode = 0;
	.dbline 573
;    
;    errorCode = dtsUniCommand(CMD_REQ_GET_FIRMWARE_REV);
	ldi R16,4
	xcall _dtsUniCommand
	mov R10,R16
	.dbline 575
;  
;    if (errorCode == 0)
	tst R16
	brne L155
X85:
	.dbline 576
;      return dtsBoardFirmRev;
	lds R18,_dtsBoardFirmRev+2
	lds R19,_dtsBoardFirmRev+2+1
	lds R16,_dtsBoardFirmRev
	lds R17,_dtsBoardFirmRev+1
	xjmp L154
L155:
	.dbline 578
;    else 
;      return 0;
	ldi R16,0
	ldi R17,0
	ldi R18,0
	ldi R19,0
	.dbline -2
L154:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e getDtsBoardAlgRev _getDtsBoardAlgRev fl
;      errorCode -> R10
	.even
_getDtsBoardAlgRev::
	st -y,R10
	.dbline -1
	.dbline 588
; }
; 
; /**
;  * Returns the Algorithm Revision of the DTS Board
;  * as a 32 BIT value :
;  * dtsBoardAlgRev = 0xXXJJNNRR
;  * Algorithm Revision = (Major)JJ.(Minor)NN.(Release)RR
;  */
; ulong getDtsBoardAlgRev(void)
; {
	.dbline 589
;    char errorCode = 0;
	.dbline 591
;    
;    errorCode = dtsUniCommand(CMD_REQ_GET_DTS_ALGORITHM_REV);
	ldi R16,5
	xcall _dtsUniCommand
	mov R10,R16
	.dbline 593
;  
;    if (errorCode == 0)
	tst R16
	brne L158
X86:
	.dbline 594
;      return dtsBoardAlgRev;
	lds R18,_dtsBoardAlgRev+2
	lds R19,_dtsBoardAlgRev+2+1
	lds R16,_dtsBoardAlgRev
	lds R17,_dtsBoardAlgRev+1
	xjmp L157
L158:
	.dbline 596
;    else 
;      return 0;
	ldi R16,0
	ldi R17,0
	ldi R18,0
	ldi R19,0
	.dbline -2
L157:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e setDtsBoardUpmixLfe _setDtsBoardUpmixLfe fc
;      errorCode -> R10
;            lfe -> R12
	.even
_setDtsBoardUpmixLfe::
	st -y,R10
	st -y,R12
	mov R12,R16
	.dbline -1
	.dbline 603
; }
; 
; /**
;  * Sets the Upmix LFE of the DTS Board
;  */
; ushort setDtsBoardUpmixLfe(ushort lfe)
; {
	.dbline 604
;    char errorCode = 0;
	.dbline 606
;    
;    errorCode = dtsUpmixCommand(CMD_REQ_SET_LFE, lfe);
	mov R18,R12
	ldi R16,1
	xcall _dtsUpmixCommand
	mov R10,R16
	.dbline 608
;  
;    return errorCode;
	.dbline -2
L160:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbsym r lfe 12 c
	.dbend
	.dbfunc e getDtsBoardUpmixLfe _getDtsBoardUpmixLfe fc
;      errorCode -> R10
	.even
_getDtsBoardUpmixLfe::
	st -y,R10
	.dbline -1
	.dbline 615
; }
; 
; /**
;  * Returns the Upmix LFE of the DTS Board
;  */
; ushort getDtsBoardUpmixLfe(void)
; {
	.dbline 616
;    char errorCode = 0;
	.dbline 618
;    
;    errorCode = dtsUpmixCommand(CMD_REQ_GET_LFE, 0);
	clr R18
	ldi R16,2
	xcall _dtsUpmixCommand
	mov R10,R16
	.dbline 620
;  
;    if (errorCode == 0)
	tst R16
	brne L162
X87:
	.dbline 621
;      return dtsBoardUpmixLfe;
	lds R16,_dtsBoardUpmixLfe
	xjmp L161
L162:
	.dbline 623
;    else 
;      return 0xFF;
	ldi R16,255
	.dbline -2
L161:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e setDtsBoardUpmixOutMode _setDtsBoardUpmixOutMode fc
;      errorCode -> R10
;           mode -> R12
	.even
_setDtsBoardUpmixOutMode::
	st -y,R10
	st -y,R12
	mov R12,R16
	.dbline -1
	.dbline 630
; }
; 
; /**
;  * Sets the Upmix Output Mode of the DTS Board
;  */
; ushort setDtsBoardUpmixOutMode(ushort mode)
; {
	.dbline 631
;    char errorCode = 0;
	.dbline 633
;    
;    errorCode = dtsUpmixCommand(CMD_REQ_SET_OUTPUT_MODE, mode);
	mov R18,R12
	ldi R16,3
	xcall _dtsUpmixCommand
	mov R10,R16
	.dbline 635
;  
;    return errorCode;
	.dbline -2
L164:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbsym r mode 12 c
	.dbend
	.dbfunc e getDtsBoardUpmixOutMode _getDtsBoardUpmixOutMode fc
;      errorCode -> R10
	.even
_getDtsBoardUpmixOutMode::
	st -y,R10
	.dbline -1
	.dbline 642
; }
; 
; /**
;  * Returns the Upmix Output Mode of the DTS Board
;  */
; ushort getDtsBoardUpmixOutMode(void)
; {
	.dbline 643
;    char errorCode = 0;
	.dbline 645
;    
;    errorCode = dtsUpmixCommand(CMD_REQ_GET_OUTPUT_MODE, 0);
	clr R18
	ldi R16,4
	xcall _dtsUpmixCommand
	mov R10,R16
	.dbline 647
;  
;    if (errorCode == 0)
	tst R16
	brne L166
X88:
	.dbline 648
;      return dtsBoardUpmixOutMode;
	lds R16,_dtsBoardUpmixOutMode
	xjmp L165
L166:
	.dbline 650
;    else 
;      return 0xFF;
	ldi R16,255
	.dbline -2
L165:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.dbfunc e setDtsBoardUpmixInMode _setDtsBoardUpmixInMode fc
;      errorCode -> R10
;           mode -> R12
	.even
_setDtsBoardUpmixInMode::
	st -y,R10
	st -y,R12
	mov R12,R16
	.dbline -1
	.dbline 657
; }
; 
; /**
;  * Sets the Upmix Input Mode of the DTS Board
;  */
; ushort setDtsBoardUpmixInMode(ushort mode)
; {
	.dbline 658
;    char errorCode = 0;
	.dbline 660
;    
;    errorCode = dtsUpmixCommand(CMD_REQ_SET_INPUT_MODE, mode);
	mov R18,R12
	ldi R16,5
	xcall _dtsUpmixCommand
	mov R10,R16
	.dbline 662
;  
;    return errorCode;
	.dbline -2
L168:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbsym r mode 12 c
	.dbend
	.dbfunc e getDtsBoardUpmixInMode _getDtsBoardUpmixInMode fc
;      errorCode -> R10
	.even
_getDtsBoardUpmixInMode::
	st -y,R10
	.dbline -1
	.dbline 669
; }
; 
; /**
;  * Returns the Upmix Input Mode of the DTS Board
;  */
; ushort getDtsBoardUpmixInMode(void)
; {
	.dbline 670
;    char errorCode = 0;
	.dbline 672
;    
;    errorCode = dtsUpmixCommand(CMD_REQ_GET_INPUT_MODE, 0);
	clr R18
	ldi R16,6
	xcall _dtsUpmixCommand
	mov R10,R16
	.dbline 674
;  
;    if (errorCode == 0)
	tst R16
	brne L170
X89:
	.dbline 675
;      return dtsBoardUpmixOutMode;
	lds R16,_dtsBoardUpmixOutMode
	xjmp L169
L170:
	.dbline 677
;    else 
;      return 0xFF;
	ldi R16,255
	.dbline -2
L169:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r errorCode 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dtsboard.c
_dtsRecBuf:
	.blkb 10
	.dbsym s dtsRecBuf _dtsRecBuf A[10:10]c
_dtsSndBuf:
	.blkb 10
	.dbsym s dtsSndBuf _dtsSndBuf A[10:10]c
_dtsMsg:
	.blkb 13
	.dbsym s dtsMsg _dtsMsg S[sDtsMessage]
; }
; 
