	.module dtsserial.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\dtsserial.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\dtsserial.c
_spi_tx_len:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\dtsserial.c
	.dbsym s spi_tx_len _spi_tx_len c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\dtsserial.c
	.dbfunc e wait2 _wait2 fV
;           time -> R16,R17
	.even
_wait2::
	.dbline -1
	.dbline 36
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "dtsserial.h"
; #include "bits.h"
; #include "settings.h"
; #include "boardtype.h"
; 
; /**
;  * Interface Pins
;  */ 
; #define SER_CS_H  		  PORTB |=  BIT0
; #define SER_CS_L  		  PORTB &= ~BIT0	  	
; 
; #define SER_CLK_L_FIRST	  PORTB &=  0xF9	
; #define SER_CLK_H		  PORTB |=  BIT1
; #define SER_CLK_L		  PORTB &= ~BIT1	
; 
; #define SER_DATA_OUT_1    PORTB |=  BIT2
; #define SER_DATA_OUT_0    PORTB &= ~BIT2
; 
; #define SER_DATA_IN		  PINC & BIT2 
; 
; #ifndef DOLBY_DECODER
; 
; static unsigned char spi_data[CMD_BUFFER_SIZE];
; static unsigned char spi_tx_len = 0;
; #define RETURN_DATA &spi_data[4]
; 
; //#define FAST_COM
; #define SLOW_COM
; 
; void wait2(int time)
; {
	xjmp L3
L2:
	.dbline 38
;    while(time)
;    {
	.dbline 39
;       WDR();
	wdr
	.dbline 40
; 	  time--;
	subi R16,1
	sbci R17,0
	.dbline 41
;    }
L3:
	.dbline 37
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e initDtsSpi _initDtsSpi fV
	.even
_initDtsSpi::
	.dbline -1
	.dbline 46
; }	 
; /******************************************************************************/ 
; /** make sure all the lines are high */
; void initDtsSpi(void)
; {
	.dbline 47
;    SER_CS_H;
	sbi 0x5,0
	.dbline 48
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 49
;    SER_DATA_OUT_1;
	sbi 0x5,2
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isDtsSpiReady _isDtsSpiReady fc
	.even
_isDtsSpiReady::
	.dbline -1
	.dbline 54
; }
; /******************************************************************************/
; /** check if dts board is ready for communication */
; char isDtsSpiReady(void)
; {
	.dbline 55
;    return (SER_DATA_IN);
	in R16,0x6
	andi R16,4
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s Bytes_to_Integer _Bytes_to_Integer fl
;      returnval -> y+4
;              i -> y+0
;        bytecnt -> R10,R11
;              p -> R12,R13
	.even
_Bytes_to_Integer:
	xcall push_xgsetF03C
	movw R10,R18
	movw R12,R16
	sbiw R28,8
	.dbline -1
	.dbline 59
; }
; /******************************************************************************/ 
; static unsigned long Bytes_to_Integer(unsigned char * p, short bytecnt)
; {
	.dbline 60
; 	unsigned long returnval = 0,i;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+4,R20
	std y+5,R21
	std y+6,R22
	std y+7,R23
	.dbline 62
; 
; 	for(i=0; i<bytecnt; i++)
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	xjmp L11
L8:
	.dbline 63
; 	{
	.dbline 64
; 		returnval |= (unsigned long)(*(p + i)) << (i*8);
	ldi R24,3
	ldi R25,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R24
	xcall lsl32
	movw R2,R16
	ldd R30,y+0
	ldd R31,y+1
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	clr R17
	clr R18
	clr R19
	st -y,R2
	xcall lsl32
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	or R2,R16
	or R3,R17
	or R4,R18
	or R5,R19
	std y+4,R2
	std y+5,R3
	std y+6,R4
	std y+7,R5
	.dbline 65
; 	}
L9:
	.dbline 62
	ldi R20,1
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	add R2,R20
	adc R3,R21
	adc R4,R22
	adc R5,R23
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
L11:
	.dbline 62
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brsh X2
	xjmp L8
X2:
X1:
	.dbline 67
; 
; 	return returnval;
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgsetF03C
	.dbsym l returnval 4 l
	.dbsym l i 0 l
	.dbsym r bytecnt 10 S
	.dbsym r p 12 pc
	.dbend
	.dbfunc s Bytes_to_Float _Bytes_to_Float fD
;      returnval -> y+2
;        bytecnt -> R12,R13
;              p -> R10,R11
	.even
_Bytes_to_Float:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 71
; }
; /******************************************************************************/ 
; static float Bytes_to_Float(unsigned char * p, short bytecnt)
; {
	.dbline 74
; 	float returnval;
; 
; 	memcpy(&returnval, p, bytecnt);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _memcpy
	.dbline 76
; 
; 	return returnval;
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	.dbline -2
L12:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym l returnval 2 D
	.dbsym r bytecnt 12 S
	.dbsym r p 10 pc
	.dbend
	.dbfunc e spi_selectChip _spi_selectChip fV
	.even
_spi_selectChip::
	.dbline -1
	.dbline 81
; }
; /******************************************************************************/ 
; #ifdef SLOW_COM
; void spi_selectChip(void)
; {
	.dbline 82
;    NOP();
	nop
	.dbline 83
;    NOP();
	nop
	.dbline 84
;    NOP();
	nop
	.dbline 85
;    NOP();
	nop
	.dbline 86
;    NOP();
	nop
	.dbline 87
;    NOP();
	nop
	.dbline 88
;    NOP();
	nop
	.dbline 89
;    NOP();
	nop
	.dbline 90
;    NOP();
	nop
	.dbline 91
;    NOP();
	nop
	.dbline 92
;    NOP();
	nop
	.dbline 93
;    NOP();
	nop
	.dbline 95
; 
;    NOP();
	nop
	.dbline 96
;    NOP();
	nop
	.dbline 97
;    NOP();
	nop
	.dbline 98
;    NOP();
	nop
	.dbline 99
;    NOP();
	nop
	.dbline 100
;    NOP();
	nop
	.dbline 101
;    NOP();
	nop
	.dbline 102
;    NOP();
	nop
	.dbline 103
;    NOP();
	nop
	.dbline 104
;    NOP();
	nop
	.dbline 105
;    NOP();
	nop
	.dbline 106
;    NOP();
	nop
	.dbline 108
; 
;    NOP();
	nop
	.dbline 109
;    NOP();
	nop
	.dbline 110
;    NOP();
	nop
	.dbline 111
;    NOP();
	nop
	.dbline 112
;    NOP();
	nop
	.dbline 113
;    NOP();
	nop
	.dbline 114
;    NOP();
	nop
	.dbline 115
;    NOP();
	nop
	.dbline 116
;    NOP();
	nop
	.dbline 117
;    NOP();
	nop
	.dbline 118
;    NOP();
	nop
	.dbline 119
;    NOP();
	nop
	.dbline 121
; 
;    NOP();
	nop
	.dbline 122
;    NOP();
	nop
	.dbline 123
;    NOP();
	nop
	.dbline 124
;    NOP();
	nop
	.dbline 125
;    NOP();
	nop
	.dbline 126
;    NOP();
	nop
	.dbline 127
;    NOP();
	nop
	.dbline 128
;    NOP();
	nop
	.dbline 129
;    NOP();
	nop
	.dbline 130
;    NOP();
	nop
	.dbline 131
;    NOP();
	nop
	.dbline 132
;    NOP();
	nop
	.dbline 134
; 
;    NOP();
	nop
	.dbline 135
;    NOP();
	nop
	.dbline 136
;    NOP();
	nop
	.dbline 137
;    NOP();
	nop
	.dbline 138
;    NOP();
	nop
	.dbline 139
;    NOP();
	nop
	.dbline 140
;    NOP();
	nop
	.dbline 141
;    NOP();
	nop
	.dbline 142
;    NOP();
	nop
	.dbline 143
;    NOP();
	nop
	.dbline 144
;    NOP();
	nop
	.dbline 145
;    NOP();
	nop
	.dbline 147
; 
;    NOP();
	nop
	.dbline 148
;    NOP();
	nop
	.dbline 149
;    NOP();
	nop
	.dbline 150
;    NOP();
	nop
	.dbline 151
;    NOP();
	nop
	.dbline 152
;    NOP();
	nop
	.dbline 153
;    NOP();
	nop
	.dbline 154
;    NOP();
	nop
	.dbline 155
;    NOP();
	nop
	.dbline 156
;    NOP();
	nop
	.dbline 157
;    NOP();
	nop
	.dbline 158
;    NOP();
	nop
	.dbline 160
; 
;    NOP();
	nop
	.dbline 161
;    NOP();
	nop
	.dbline 162
;    NOP();
	nop
	.dbline 163
;    NOP();
	nop
	.dbline 164
;    NOP();
	nop
	.dbline 165
;    NOP();
	nop
	.dbline 166
;    NOP();
	nop
	.dbline 167
;    NOP();
	nop
	.dbline 168
;    NOP();
	nop
	.dbline 169
;    NOP();
	nop
	.dbline 170
;    NOP();
	nop
	.dbline 171
;    NOP();
	nop
	.dbline 173
; 
;    NOP();
	nop
	.dbline 174
;    NOP();
	nop
	.dbline 175
;    NOP();
	nop
	.dbline 176
;    NOP();
	nop
	.dbline 177
;    NOP();
	nop
	.dbline 178
;    NOP();
	nop
	.dbline 179
;    NOP();
	nop
	.dbline 180
;    NOP();
	nop
	.dbline 181
;    NOP();
	nop
	.dbline 182
;    NOP();
	nop
	.dbline 183
;    NOP();
	nop
	.dbline 184
;    NOP();
	nop
	.dbline 186
; 
;    NOP();
	nop
	.dbline 187
;    NOP();
	nop
	.dbline 188
;    NOP();
	nop
	.dbline 189
;    NOP();
	nop
	.dbline 190
;    NOP();
	nop
	.dbline 191
;    NOP();
	nop
	.dbline 192
;    NOP();
	nop
	.dbline 193
;    NOP();
	nop
	.dbline 194
;    NOP();
	nop
	.dbline 195
;    NOP();
	nop
	.dbline 196
;    NOP();
	nop
	.dbline 197
;    NOP();
	nop
	.dbline 199
; 
;    NOP();
	nop
	.dbline 200
;    NOP();
	nop
	.dbline 201
;    NOP();
	nop
	.dbline 202
;    NOP();
	nop
	.dbline 203
;    NOP();
	nop
	.dbline 204
;    NOP();
	nop
	.dbline 205
;    NOP();
	nop
	.dbline 206
;    NOP();
	nop
	.dbline 207
;    NOP();
	nop
	.dbline 208
;    NOP();
	nop
	.dbline 209
;    NOP();
	nop
	.dbline 210
;    NOP();
	nop
	.dbline 212
; 
;    NOP();
	nop
	.dbline 213
;    NOP();
	nop
	.dbline 214
;    NOP();
	nop
	.dbline 215
;    NOP();
	nop
	.dbline 216
;    NOP();
	nop
	.dbline 217
;    NOP();
	nop
	.dbline 218
;    NOP();
	nop
	.dbline 219
;    NOP();
	nop
	.dbline 220
;    NOP();
	nop
	.dbline 221
;    NOP();
	nop
	.dbline 222
;    NOP();
	nop
	.dbline 223
;    NOP();
	nop
	.dbline 225
; 
;    NOP();
	nop
	.dbline 226
;    NOP();
	nop
	.dbline 227
;    NOP();
	nop
	.dbline 228
;    NOP();
	nop
	.dbline 229
;    NOP();
	nop
	.dbline 230
;    NOP();
	nop
	.dbline 231
;    NOP();
	nop
	.dbline 232
;    NOP();
	nop
	.dbline 233
;    NOP();
	nop
	.dbline 234
;    NOP();
	nop
	.dbline 235
;    NOP();
	nop
	.dbline 236
;    NOP();
	nop
	.dbline 238
; 
;    NOP();
	nop
	.dbline 239
;    NOP();
	nop
	.dbline 240
;    NOP();
	nop
	.dbline 241
;    NOP();
	nop
	.dbline 242
;    NOP();
	nop
	.dbline 243
;    NOP();
	nop
	.dbline 244
;    NOP();
	nop
	.dbline 245
;    NOP();
	nop
	.dbline 246
;    NOP();
	nop
	.dbline 247
;    NOP();
	nop
	.dbline 248
;    NOP();
	nop
	.dbline 249
;    NOP();
	nop
	.dbline 251
; 
;    NOP();
	nop
	.dbline 252
;    NOP();
	nop
	.dbline 253
;    NOP();
	nop
	.dbline 254
;    NOP();
	nop
	.dbline 255
;    NOP();
	nop
	.dbline 256
;    NOP();
	nop
	.dbline 257
;    NOP();
	nop
	.dbline 258
;    NOP();
	nop
	.dbline 259
;    NOP();
	nop
	.dbline 260
;    NOP();
	nop
	.dbline 261
;    NOP();
	nop
	.dbline 262
;    NOP();
	nop
	.dbline 264
; 
;    NOP();
	nop
	.dbline 265
;    NOP();
	nop
	.dbline 266
;    NOP();
	nop
	.dbline 267
;    NOP();
	nop
	.dbline 268
;    NOP();
	nop
	.dbline 269
;    NOP();
	nop
	.dbline 270
;    NOP();
	nop
	.dbline 271
;    NOP();
	nop
	.dbline 272
;    NOP();
	nop
	.dbline 273
;    NOP();
	nop
	.dbline 274
;    NOP();
	nop
	.dbline 275
;    NOP();
	nop
	.dbline 277
; 
;    NOP();
	nop
	.dbline 278
;    NOP();
	nop
	.dbline 279
;    NOP();
	nop
	.dbline 280
;    NOP();
	nop
	.dbline 281
;    NOP();
	nop
	.dbline 282
;    NOP();
	nop
	.dbline 283
;    NOP();
	nop
	.dbline 284
;    NOP();
	nop
	.dbline 285
;    NOP();
	nop
	.dbline 286
;    NOP();
	nop
	.dbline 287
;    NOP();
	nop
	.dbline 288
;    NOP();
	nop
	.dbline 290
; 
;    NOP();
	nop
	.dbline 291
;    NOP();
	nop
	.dbline 292
;    NOP();
	nop
	.dbline 293
;    NOP();
	nop
	.dbline 294
;    NOP();
	nop
	.dbline 295
;    NOP();
	nop
	.dbline 296
;    NOP();
	nop
	.dbline 297
;    NOP();
	nop
	.dbline 298
;    NOP();
	nop
	.dbline 299
;    NOP();
	nop
	.dbline 300
;    NOP();
	nop
	.dbline 301
;    NOP();
	nop
	.dbline 303
; 
;    NOP();
	nop
	.dbline 304
;    NOP();
	nop
	.dbline 305
;    NOP();
	nop
	.dbline 306
;    NOP();
	nop
	.dbline 307
;    NOP();
	nop
	.dbline 308
;    NOP();
	nop
	.dbline 309
;    NOP();
	nop
	.dbline 310
;    NOP();
	nop
	.dbline 311
;    NOP();
	nop
	.dbline 312
;    NOP();
	nop
	.dbline 313
;    NOP();
	nop
	.dbline 314
;    NOP();
	nop
	.dbline 316
; 
;    NOP();
	nop
	.dbline 317
;    NOP();
	nop
	.dbline 318
;    NOP();
	nop
	.dbline 319
;    NOP();
	nop
	.dbline 320
;    NOP();
	nop
	.dbline 321
;    NOP();
	nop
	.dbline 322
;    NOP();
	nop
	.dbline 323
;    NOP();
	nop
	.dbline 324
;    NOP();
	nop
	.dbline 325
;    NOP();
	nop
	.dbline 326
;    NOP();
	nop
	.dbline 327
;    NOP();
	nop
	.dbline 330
; 
;    //SER_CS_L; //Moved to read and write routines
;    SER_CLK_H;
	sbi 0x5,1
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_unselectChip _spi_unselectChip fV
	.even
_spi_unselectChip::
	.dbline -1
	.dbline 429
; }
; #endif
; /******************************************************************************/ 
; #ifdef FAST_COM
; void spi_selectChip_fast(void)
; {
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    //SER_CS_L; //Moved to read and write routines
;    SER_CLK_H;
; }
; #endif
; /******************************************************************************/ 
; #ifdef SLOW_COM
; void spi_unselectChip(void)
; {
	.dbline 431
; 
;    NOP();
	nop
	.dbline 432
;    NOP();
	nop
	.dbline 433
;    NOP();
	nop
	.dbline 434
;    NOP();
	nop
	.dbline 435
;    NOP();
	nop
	.dbline 436
;    NOP();
	nop
	.dbline 437
;    NOP();
	nop
	.dbline 438
;    NOP();
	nop
	.dbline 439
;    NOP();
	nop
	.dbline 440
;    NOP();
	nop
	.dbline 441
;    NOP();
	nop
	.dbline 442
;    NOP();
	nop
	.dbline 444
; 
;    NOP();
	nop
	.dbline 445
;    NOP();
	nop
	.dbline 446
;    NOP();
	nop
	.dbline 447
;    NOP();
	nop
	.dbline 448
;    NOP();
	nop
	.dbline 449
;    NOP();
	nop
	.dbline 450
;    NOP();
	nop
	.dbline 451
;    NOP();
	nop
	.dbline 452
;    NOP();
	nop
	.dbline 453
;    NOP();
	nop
	.dbline 454
;    NOP();
	nop
	.dbline 455
;    NOP();
	nop
	.dbline 457
; 
;    NOP();
	nop
	.dbline 458
;    NOP();
	nop
	.dbline 459
;    NOP();
	nop
	.dbline 460
;    NOP();
	nop
	.dbline 461
;    NOP();
	nop
	.dbline 462
;    NOP();
	nop
	.dbline 463
;    NOP();
	nop
	.dbline 464
;    NOP();
	nop
	.dbline 465
;    NOP();
	nop
	.dbline 466
;    NOP();
	nop
	.dbline 467
;    NOP();
	nop
	.dbline 468
;    NOP();
	nop
	.dbline 470
; 
;    NOP();
	nop
	.dbline 471
;    NOP();
	nop
	.dbline 472
;    NOP();
	nop
	.dbline 473
;    NOP();
	nop
	.dbline 474
;    NOP();
	nop
	.dbline 475
;    NOP();
	nop
	.dbline 476
;    NOP();
	nop
	.dbline 477
;    NOP();
	nop
	.dbline 478
;    NOP();
	nop
	.dbline 479
;    NOP();
	nop
	.dbline 480
;    NOP();
	nop
	.dbline 481
;    NOP();
	nop
	.dbline 483
; 
;    NOP();
	nop
	.dbline 484
;    NOP();
	nop
	.dbline 485
;    NOP();
	nop
	.dbline 486
;    NOP();
	nop
	.dbline 487
;    NOP();
	nop
	.dbline 488
;    NOP();
	nop
	.dbline 489
;    NOP();
	nop
	.dbline 490
;    NOP();
	nop
	.dbline 491
;    NOP();
	nop
	.dbline 492
;    NOP();
	nop
	.dbline 493
;    NOP();
	nop
	.dbline 494
;    NOP();
	nop
	.dbline 496
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 497
;    SER_CS_H;
	sbi 0x5,0
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_write _spi_write fV
;              p -> R20
;              b -> R16
	.even
_spi_write::
	st -y,R20
	.dbline -1
	.dbline 532
; }
; #endif
; /******************************************************************************/ 
; #ifdef FAST_COM
; void spi_unselectChip_fast(void)
; {
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
;    SER_CS_H;
; }
; #endif
; /******************************************************************************/ 
; #ifdef SLOW_COM
; void spi_write(unsigned char b)
; {
	.dbline 535
;    unsigned char p;
;    
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 537
; 
;    if (b & BIT7)   //Data 7
	sbrs R16,7
	rjmp L16
X3:
	.dbline 538
;        p |= BIT2;
	ori R20,4
	xjmp L17
L16:
	.dbline 540
;    else 
;        p &= ~BIT2;
	andi R20,251
L17:
	.dbline 541
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 543
; 
;    p &= ~BIT0; //CS LOW
	andi R20,254
	.dbline 545
;    
;    NOP();
	nop
	.dbline 546
;    NOP();
	nop
	.dbline 547
;    NOP();
	nop
	.dbline 549
; 
;    NOP();
	nop
	.dbline 550
;    NOP();
	nop
	.dbline 551
;    NOP();
	nop
	.dbline 553
; 
;    NOP();
	nop
	.dbline 554
;    NOP();
	nop
	.dbline 555
;    NOP();
	nop
	.dbline 556
;    NOP();
	nop
	.dbline 557
;    NOP();
	nop
	.dbline 558
;    NOP();
	nop
	.dbline 559
;    NOP();
	nop
	.dbline 560
;    NOP();
	nop
	.dbline 561
;    NOP();
	nop
	.dbline 562
;    NOP();
	nop
	.dbline 563
;    NOP();
	nop
	.dbline 564
;    NOP();
	nop
	.dbline 566
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 568
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 570
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 572
;    
;    if (b & BIT7)
	sbrs R16,7
	rjmp L18
X4:
	.dbline 573
;        p |= BIT2;
	ori R20,4
	xjmp L19
L18:
	.dbline 575
;    else 
;        p &= ~BIT2;
	andi R20,251
L19:
	.dbline 576
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 579
; 
; 
;    NOP();
	nop
	.dbline 580
;    NOP();
	nop
	.dbline 581
;    NOP();
	nop
	.dbline 583
; 
;    NOP();
	nop
	.dbline 584
;    NOP();
	nop
	.dbline 585
;    NOP();
	nop
	.dbline 587
; 
;    NOP();
	nop
	.dbline 588
;    NOP();
	nop
	.dbline 589
;    NOP();
	nop
	.dbline 590
;    NOP();
	nop
	.dbline 591
;    NOP();
	nop
	.dbline 592
;    NOP();
	nop
	.dbline 593
;    NOP();
	nop
	.dbline 594
;    NOP();
	nop
	.dbline 595
;    NOP();
	nop
	.dbline 596
;    NOP();
	nop
	.dbline 597
;    NOP();
	nop
	.dbline 598
;    NOP();
	nop
	.dbline 601
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 604
; 
; /////////////////////////////////////////////   	   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 606
; 
;    if (b & BIT6)   //Data 6
	sbrs R16,6
	rjmp L20
X5:
	.dbline 607
;        p |= BIT2;
	ori R20,4
	xjmp L21
L20:
	.dbline 609
;    else 
;        p &= ~BIT2;
	andi R20,251
L21:
	.dbline 610
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 612
; 
;    NOP();
	nop
	.dbline 613
;    NOP();
	nop
	.dbline 614
;    NOP();
	nop
	.dbline 616
;    
;    NOP();
	nop
	.dbline 617
;    NOP();
	nop
	.dbline 618
;    NOP();
	nop
	.dbline 620
;    
;    NOP();
	nop
	.dbline 621
;    NOP();
	nop
	.dbline 622
;    NOP();
	nop
	.dbline 623
;    NOP();
	nop
	.dbline 624
;    NOP();
	nop
	.dbline 625
;    NOP();
	nop
	.dbline 626
;    NOP();
	nop
	.dbline 627
;    NOP();
	nop
	.dbline 628
;    NOP();
	nop
	.dbline 629
;    NOP();
	nop
	.dbline 630
;    NOP();
	nop
	.dbline 631
;    NOP();
	nop
	.dbline 633
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 635
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 637
; 
;    if (b & BIT6)
	sbrs R16,6
	rjmp L22
X6:
	.dbline 638
;        p |= BIT2;
	ori R20,4
	xjmp L23
L22:
	.dbline 640
;    else 
;        p &= ~BIT2;
	andi R20,251
L23:
	.dbline 641
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 643
; 
;    NOP();
	nop
	.dbline 644
;    NOP();
	nop
	.dbline 645
;    NOP();
	nop
	.dbline 647
; 
;    NOP();
	nop
	.dbline 648
;    NOP();
	nop
	.dbline 649
;    NOP();
	nop
	.dbline 651
; 
;    NOP();
	nop
	.dbline 652
;    NOP();
	nop
	.dbline 653
;    NOP();
	nop
	.dbline 654
;    NOP();
	nop
	.dbline 655
;    NOP();
	nop
	.dbline 656
;    NOP();
	nop
	.dbline 657
;    NOP();
	nop
	.dbline 658
;    NOP();
	nop
	.dbline 659
;    NOP();
	nop
	.dbline 660
;    NOP();
	nop
	.dbline 661
;    NOP();
	nop
	.dbline 662
;    NOP();
	nop
	.dbline 666
; 
;    
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 668
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 670
; 
;    if (b & BIT5)   //Data 5
	sbrs R16,5
	rjmp L24
X7:
	.dbline 671
;        p |= BIT2;
	ori R20,4
	xjmp L25
L24:
	.dbline 673
;    else 
;        p &= ~BIT2;
	andi R20,251
L25:
	.dbline 674
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 676
; 
;    NOP();
	nop
	.dbline 677
;    NOP();
	nop
	.dbline 678
;    NOP();
	nop
	.dbline 680
; 
;    NOP();
	nop
	.dbline 681
;    NOP();
	nop
	.dbline 682
;    NOP();
	nop
	.dbline 684
;    
;    NOP();
	nop
	.dbline 685
;    NOP();
	nop
	.dbline 686
;    NOP();
	nop
	.dbline 687
;    NOP();
	nop
	.dbline 688
;    NOP();
	nop
	.dbline 689
;    NOP();
	nop
	.dbline 690
;    NOP();
	nop
	.dbline 691
;    NOP();
	nop
	.dbline 692
;    NOP();
	nop
	.dbline 693
;    NOP();
	nop
	.dbline 694
;    NOP();
	nop
	.dbline 695
;    NOP();
	nop
	.dbline 698
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 700
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 702
; 
;    if (b & BIT5)
	sbrs R16,5
	rjmp L26
X8:
	.dbline 703
;        p |= BIT2;
	ori R20,4
	xjmp L27
L26:
	.dbline 705
;    else 
;        p &= ~BIT2;
	andi R20,251
L27:
	.dbline 706
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 708
; 
;    NOP();
	nop
	.dbline 709
;    NOP();
	nop
	.dbline 710
;    NOP();
	nop
	.dbline 712
; 
;    NOP();
	nop
	.dbline 713
;    NOP();
	nop
	.dbline 714
;    NOP();
	nop
	.dbline 716
;    
;    NOP();
	nop
	.dbline 717
;    NOP();
	nop
	.dbline 718
;    NOP();
	nop
	.dbline 719
;    NOP();
	nop
	.dbline 720
;    NOP();
	nop
	.dbline 721
;    NOP();
	nop
	.dbline 722
;    NOP();
	nop
	.dbline 723
;    NOP();
	nop
	.dbline 724
;    NOP();
	nop
	.dbline 725
;    NOP();
	nop
	.dbline 726
;    NOP();
	nop
	.dbline 727
;    NOP();
	nop
	.dbline 729
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 731
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 733
; 
;    if (b & BIT4)   //Data 4
	sbrs R16,4
	rjmp L28
X9:
	.dbline 734
;        p |= BIT2;
	ori R20,4
	xjmp L29
L28:
	.dbline 736
;    else 
;        p &= ~BIT2;
	andi R20,251
L29:
	.dbline 737
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 739
; 
;    NOP();
	nop
	.dbline 740
;    NOP();
	nop
	.dbline 741
;    NOP();
	nop
	.dbline 743
; 
;    NOP();
	nop
	.dbline 744
;    NOP();
	nop
	.dbline 745
;    NOP();
	nop
	.dbline 747
;    
;    NOP();
	nop
	.dbline 748
;    NOP();
	nop
	.dbline 749
;    NOP();
	nop
	.dbline 750
;    NOP();
	nop
	.dbline 751
;    NOP();
	nop
	.dbline 752
;    NOP();
	nop
	.dbline 753
;    NOP();
	nop
	.dbline 754
;    NOP();
	nop
	.dbline 755
;    NOP();
	nop
	.dbline 756
;    NOP();
	nop
	.dbline 757
;    NOP();
	nop
	.dbline 758
;    NOP();
	nop
	.dbline 761
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 763
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 765
; 
;    if (b & BIT4)
	sbrs R16,4
	rjmp L30
X10:
	.dbline 766
;        p |= BIT2;
	ori R20,4
	xjmp L31
L30:
	.dbline 768
;    else 
;        p &= ~BIT2;
	andi R20,251
L31:
	.dbline 769
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 771
; 
;    NOP();
	nop
	.dbline 772
;    NOP();
	nop
	.dbline 773
;    NOP();
	nop
	.dbline 775
; 
;    NOP();
	nop
	.dbline 776
;    NOP();
	nop
	.dbline 777
;    NOP();
	nop
	.dbline 779
;    
;    NOP();
	nop
	.dbline 780
;    NOP();
	nop
	.dbline 781
;    NOP();
	nop
	.dbline 782
;    NOP();
	nop
	.dbline 783
;    NOP();
	nop
	.dbline 784
;    NOP();
	nop
	.dbline 785
;    NOP();
	nop
	.dbline 786
;    NOP();
	nop
	.dbline 787
;    NOP();
	nop
	.dbline 788
;    NOP();
	nop
	.dbline 789
;    NOP();
	nop
	.dbline 790
;    NOP();
	nop
	.dbline 793
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 795
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 797
; 
;    if (b & BIT3)   //Data 3
	sbrs R16,3
	rjmp L32
X11:
	.dbline 798
;        p |= BIT2;
	ori R20,4
	xjmp L33
L32:
	.dbline 800
;    else 
;        p &= ~BIT2;
	andi R20,251
L33:
	.dbline 801
;    p &= ~BIT1;	  //CLK LOW
	andi R20,253
	.dbline 803
;    
;    NOP();
	nop
	.dbline 804
;    NOP();
	nop
	.dbline 805
;    NOP();
	nop
	.dbline 807
; 
;    NOP();
	nop
	.dbline 808
;    NOP();
	nop
	.dbline 809
;    NOP();
	nop
	.dbline 811
;    
;    NOP();
	nop
	.dbline 812
;    NOP();
	nop
	.dbline 813
;    NOP();
	nop
	.dbline 814
;    NOP();
	nop
	.dbline 815
;    NOP();
	nop
	.dbline 816
;    NOP();
	nop
	.dbline 817
;    NOP();
	nop
	.dbline 818
;    NOP();
	nop
	.dbline 819
;    NOP();
	nop
	.dbline 820
;    NOP();
	nop
	.dbline 821
;    NOP();
	nop
	.dbline 822
;    NOP();
	nop
	.dbline 825
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 827
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 829
; 
;    if (b & BIT3)
	sbrs R16,3
	rjmp L34
X12:
	.dbline 830
;        p |= BIT2;
	ori R20,4
	xjmp L35
L34:
	.dbline 832
;    else 
;        p &= ~BIT2;
	andi R20,251
L35:
	.dbline 833
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 835
; 
;    NOP();
	nop
	.dbline 836
;    NOP();
	nop
	.dbline 837
;    NOP();
	nop
	.dbline 839
; 
;    NOP();
	nop
	.dbline 840
;    NOP();
	nop
	.dbline 841
;    NOP();
	nop
	.dbline 843
;    
;    NOP();
	nop
	.dbline 844
;    NOP();
	nop
	.dbline 845
;    NOP();
	nop
	.dbline 846
;    NOP();
	nop
	.dbline 847
;    NOP();
	nop
	.dbline 848
;    NOP();
	nop
	.dbline 849
;    NOP();
	nop
	.dbline 850
;    NOP();
	nop
	.dbline 851
;    NOP();
	nop
	.dbline 852
;    NOP();
	nop
	.dbline 853
;    NOP();
	nop
	.dbline 854
;    NOP();
	nop
	.dbline 857
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 859
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 861
; 
;    if (b & BIT2)   //Data 2
	sbrs R16,2
	rjmp L36
X13:
	.dbline 862
;        p |= BIT2;
	ori R20,4
	xjmp L37
L36:
	.dbline 864
;    else 
;        p &= ~BIT2;
	andi R20,251
L37:
	.dbline 865
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 867
; 
;    NOP();
	nop
	.dbline 868
;    NOP();
	nop
	.dbline 869
;    NOP();
	nop
	.dbline 871
; 
;    NOP();
	nop
	.dbline 872
;    NOP();
	nop
	.dbline 873
;    NOP();
	nop
	.dbline 875
;    
;    NOP();
	nop
	.dbline 876
;    NOP();
	nop
	.dbline 877
;    NOP();
	nop
	.dbline 878
;    NOP();
	nop
	.dbline 879
;    NOP();
	nop
	.dbline 880
;    NOP();
	nop
	.dbline 881
;    NOP();
	nop
	.dbline 882
;    NOP();
	nop
	.dbline 883
;    NOP();
	nop
	.dbline 884
;    NOP();
	nop
	.dbline 885
;    NOP();
	nop
	.dbline 886
;    NOP();
	nop
	.dbline 889
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 891
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 893
; 
;    if (b & BIT2)
	sbrs R16,2
	rjmp L38
X14:
	.dbline 894
;        p |= BIT2;
	ori R20,4
	xjmp L39
L38:
	.dbline 896
;    else 
;        p &= ~BIT2;
	andi R20,251
L39:
	.dbline 897
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 899
; 
;    NOP();
	nop
	.dbline 900
;    NOP();
	nop
	.dbline 901
;    NOP();
	nop
	.dbline 903
; 
;    NOP();
	nop
	.dbline 904
;    NOP();
	nop
	.dbline 905
;    NOP();
	nop
	.dbline 907
;    
;    NOP();
	nop
	.dbline 908
;    NOP();
	nop
	.dbline 909
;    NOP();
	nop
	.dbline 910
;    NOP();
	nop
	.dbline 911
;    NOP();
	nop
	.dbline 912
;    NOP();
	nop
	.dbline 913
;    NOP();
	nop
	.dbline 914
;    NOP();
	nop
	.dbline 915
;    NOP();
	nop
	.dbline 916
;    NOP();
	nop
	.dbline 917
;    NOP();
	nop
	.dbline 918
;    NOP();
	nop
	.dbline 921
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 923
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 925
; 
;    if (b & BIT1)   //Data 1
	sbrs R16,1
	rjmp L40
X15:
	.dbline 926
;        p |= BIT2;
	ori R20,4
	xjmp L41
L40:
	.dbline 928
;    else 
;        p &= ~BIT2;
	andi R20,251
L41:
	.dbline 929
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 931
; 
;    NOP();
	nop
	.dbline 932
;    NOP();
	nop
	.dbline 933
;    NOP();
	nop
	.dbline 935
; 
;    NOP();
	nop
	.dbline 936
;    NOP();
	nop
	.dbline 937
;    NOP();
	nop
	.dbline 939
;    
;    NOP();
	nop
	.dbline 940
;    NOP();
	nop
	.dbline 941
;    NOP();
	nop
	.dbline 942
;    NOP();
	nop
	.dbline 943
;    NOP();
	nop
	.dbline 944
;    NOP();
	nop
	.dbline 945
;    NOP();
	nop
	.dbline 946
;    NOP();
	nop
	.dbline 947
;    NOP();
	nop
	.dbline 948
;    NOP();
	nop
	.dbline 949
;    NOP();
	nop
	.dbline 950
;    NOP();
	nop
	.dbline 953
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 955
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 957
; 
;    if (b & BIT1)
	sbrs R16,1
	rjmp L42
X16:
	.dbline 958
;        p |= BIT2;
	ori R20,4
	xjmp L43
L42:
	.dbline 960
;    else 
;        p &= ~BIT2;
	andi R20,251
L43:
	.dbline 961
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 963
; 
;    NOP();
	nop
	.dbline 964
;    NOP();
	nop
	.dbline 965
;    NOP();
	nop
	.dbline 967
; 
;    NOP();
	nop
	.dbline 968
;    NOP();
	nop
	.dbline 969
;    NOP();
	nop
	.dbline 971
;    
;    NOP();
	nop
	.dbline 972
;    NOP();
	nop
	.dbline 973
;    NOP();
	nop
	.dbline 974
;    NOP();
	nop
	.dbline 975
;    NOP();
	nop
	.dbline 976
;    NOP();
	nop
	.dbline 977
;    NOP();
	nop
	.dbline 978
;    NOP();
	nop
	.dbline 979
;    NOP();
	nop
	.dbline 980
;    NOP();
	nop
	.dbline 981
;    NOP();
	nop
	.dbline 982
;    NOP();
	nop
	.dbline 985
; 
;   
;    PORTB = p;
	out 0x5,R20
	.dbline 987
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 989
; 
;    if (b & BIT0)   //Data 0
	sbrs R16,0
	rjmp L44
X17:
	.dbline 990
;        p |= BIT2;
	ori R20,4
	xjmp L45
L44:
	.dbline 992
;    else 
;        p &= ~BIT2;
	andi R20,251
L45:
	.dbline 993
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 995
; 
;    NOP();
	nop
	.dbline 996
;    NOP();
	nop
	.dbline 997
;    NOP();
	nop
	.dbline 999
; 
;    NOP();
	nop
	.dbline 1000
;    NOP();
	nop
	.dbline 1001
;    NOP();
	nop
	.dbline 1003
;    
;    NOP();
	nop
	.dbline 1004
;    NOP();
	nop
	.dbline 1005
;    NOP();
	nop
	.dbline 1006
;    NOP();
	nop
	.dbline 1007
;    NOP();
	nop
	.dbline 1008
;    NOP();
	nop
	.dbline 1009
;    NOP();
	nop
	.dbline 1010
;    NOP();
	nop
	.dbline 1011
;    NOP();
	nop
	.dbline 1012
;    NOP();
	nop
	.dbline 1013
;    NOP();
	nop
	.dbline 1014
;    NOP();
	nop
	.dbline 1017
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1019
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1021
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L46
X18:
	.dbline 1022
;        p |= BIT2;
	ori R20,4
	xjmp L47
L46:
	.dbline 1024
;    else 
;        p &= ~BIT2;
	andi R20,251
L47:
	.dbline 1025
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1027
;  
;    NOP();
	nop
	.dbline 1028
;    NOP();
	nop
	.dbline 1029
;    NOP();
	nop
	.dbline 1031
; 
;    NOP();
	nop
	.dbline 1032
;    NOP();
	nop
	.dbline 1033
;    NOP();
	nop
	.dbline 1035
;    
;    NOP();
	nop
	.dbline 1036
;    NOP();
	nop
	.dbline 1037
;    NOP();
	nop
	.dbline 1038
;    NOP();
	nop
	.dbline 1039
;    NOP();
	nop
	.dbline 1040
;    NOP();
	nop
	.dbline 1041
;    NOP();
	nop
	.dbline 1042
;    NOP();
	nop
	.dbline 1043
;    NOP();
	nop
	.dbline 1044
;    NOP();
	nop
	.dbline 1045
;    NOP();
	nop
	.dbline 1046
;    NOP();
	nop
	.dbline 1048
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1050
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1052
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L48
X19:
	.dbline 1053
;        p |= BIT2;
	ori R20,4
	xjmp L49
L48:
	.dbline 1055
;    else 
;        p |= BIT2;
	ori R20,4
L49:
	.dbline 1056
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1058
;    
;    NOP();
	nop
	.dbline 1059
;    NOP();
	nop
	.dbline 1060
;    NOP();
	nop
	.dbline 1062
; 
;    NOP();
	nop
	.dbline 1063
;    NOP();
	nop
	.dbline 1064
;    NOP();
	nop
	.dbline 1066
;    
;    NOP();
	nop
	.dbline 1067
;    NOP();
	nop
	.dbline 1068
;    NOP();
	nop
	.dbline 1069
;    NOP();
	nop
	.dbline 1070
;    NOP();
	nop
	.dbline 1071
;    NOP();
	nop
	.dbline 1072
;    NOP();
	nop
	.dbline 1073
;    NOP();
	nop
	.dbline 1074
;    NOP();
	nop
	.dbline 1075
;    NOP();
	nop
	.dbline 1076
;    NOP();
	nop
	.dbline 1077
;    NOP();
	nop
	.dbline 1079
; 
;    PORTB = p;
	out 0x5,R20
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r p 20 c
	.dbsym r b 16 c
	.dbend
	.dbfunc e spi_read _spi_read fV
;              t -> R20,R21
;              b -> R16,R17
	.even
_spi_read::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 1351
; /////////////////////////////////////////////   
; }
; #endif
; /******************************************************************************/ 
; #ifdef FAST_COM
; void spi_write_fast(unsigned char b)
; {
;    unsigned char p;
;    
;    p = PINB & 0x07;
; 
;    if (b & BIT7)   //Data 7
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    p &= ~BIT0; //CS LOW
;    
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CS_L;
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
;    
;    if (b & BIT7)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
; /////////////////////////////////////////////   	   
;    p = PINB & 0x07;
; 
;    if (b & BIT6)   //Data 6
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT6)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
;    
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
; 
;    if (b & BIT5)   //Data 5
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT5)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
; 
;    if (b & BIT4)   //Data 4
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT4)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
; 
;    if (b & BIT3)   //Data 3
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW
;    
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT3)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
; 
;    if (b & BIT2)   //Data 2
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT2)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
; 
;    if (b & BIT1)   //Data 1
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT1)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
; 
;    if (b & BIT0)   //Data 0
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p &= ~BIT1;	  //CLK LOW 
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT0)
;        p |= BIT2;
;    else 
;        p &= ~BIT2;
;    p |= BIT1; //CLK HIGH
;  
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT0)
;        p |= BIT2;
;    else 
;        p |= BIT2;
;    p |= BIT1; //CLK HIGH
;    
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; 
;    p = PINB & 0x07;
; 
;    if (b & BIT0)
;        p |= BIT2;
;    else 
;        p |= BIT2;
;    p |= BIT1; //CLK HIGH
;    
;    NOP();
;    NOP();
;    NOP();
; 
;    PORTB = p;
; /////////////////////////////////////////////   
; }
; #endif
; /******************************************************************************/ 
; #ifdef SLOW_COM
; void spi_read(unsigned short *b)
; {
	.dbline 1352
;    unsigned short t = 0;
	clr R20
	clr R21
	.dbline 1354
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 1356
; 
;    SER_CLK_L_FIRST;
	in R24,0x5
	andi R24,249
	out 0x5,R24
	.dbline 1358
; 
;    NOP();
	nop
	.dbline 1359
;    NOP();
	nop
	.dbline 1360
;    NOP();
	nop
	.dbline 1362
; 
;    NOP();
	nop
	.dbline 1363
;    NOP();
	nop
	.dbline 1364
;    NOP();
	nop
	.dbline 1366
;    
;    NOP();
	nop
	.dbline 1367
;    NOP();
	nop
	.dbline 1368
;    NOP();
	nop
	.dbline 1369
;    NOP();
	nop
	.dbline 1370
;    NOP();
	nop
	.dbline 1371
;    NOP();
	nop
	.dbline 1372
;    NOP();
	nop
	.dbline 1373
;    NOP();
	nop
	.dbline 1374
;    NOP();
	nop
	.dbline 1375
;    NOP();
	nop
	.dbline 1376
;    NOP();
	nop
	.dbline 1377
;    NOP();
	nop
	.dbline 1380
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1382
; 
;    NOP();
	nop
	.dbline 1383
;    NOP();
	nop
	.dbline 1384
;    NOP();
	nop
	.dbline 1386
; 
;    NOP();
	nop
	.dbline 1387
;    NOP();
	nop
	.dbline 1388
;    NOP();
	nop
	.dbline 1390
;    
;    NOP();
	nop
	.dbline 1391
;    NOP();
	nop
	.dbline 1392
;    NOP();
	nop
	.dbline 1393
;    NOP();
	nop
	.dbline 1394
;    NOP();
	nop
	.dbline 1395
;    NOP();
	nop
	.dbline 1396
;    NOP();
	nop
	.dbline 1397
;    NOP();
	nop
	.dbline 1398
;    NOP();
	nop
	.dbline 1399
;    NOP();
	nop
	.dbline 1400
;    NOP();
	nop
	.dbline 1401
;    NOP();
	nop
	.dbline 1404
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L51
X20:
	.dbline 1405
;       t |= BIT7;
	ori R20,128
L51:
	.dbline 1407
; 	  
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1409
;    
;    NOP();
	nop
	.dbline 1410
;    NOP();
	nop
	.dbline 1411
;    NOP();
	nop
	.dbline 1413
; 
;    NOP();
	nop
	.dbline 1414
;    NOP();
	nop
	.dbline 1415
;    NOP();
	nop
	.dbline 1417
;    
;    NOP();
	nop
	.dbline 1418
;    NOP();
	nop
	.dbline 1419
;    NOP();
	nop
	.dbline 1420
;    NOP();
	nop
	.dbline 1421
;    NOP();
	nop
	.dbline 1422
;    NOP();
	nop
	.dbline 1423
;    NOP();
	nop
	.dbline 1424
;    NOP();
	nop
	.dbline 1425
;    NOP();
	nop
	.dbline 1426
;    NOP();
	nop
	.dbline 1427
;    NOP();
	nop
	.dbline 1428
;    NOP();
	nop
	.dbline 1431
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1433
; 
;    NOP();
	nop
	.dbline 1434
;    NOP();
	nop
	.dbline 1435
;    NOP();
	nop
	.dbline 1437
; 
;    NOP();
	nop
	.dbline 1438
;    NOP();
	nop
	.dbline 1439
;    NOP();
	nop
	.dbline 1441
;    
;    NOP();
	nop
	.dbline 1442
;    NOP();
	nop
	.dbline 1443
;    NOP();
	nop
	.dbline 1444
;    NOP();
	nop
	.dbline 1445
;    NOP();
	nop
	.dbline 1446
;    NOP();
	nop
	.dbline 1447
;    NOP();
	nop
	.dbline 1448
;    NOP();
	nop
	.dbline 1449
;    NOP();
	nop
	.dbline 1450
;    NOP();
	nop
	.dbline 1451
;    NOP();
	nop
	.dbline 1452
;    NOP();
	nop
	.dbline 1456
; 
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L53
X21:
	.dbline 1457
;       t |= BIT6;
	ori R20,64
L53:
	.dbline 1459
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1461
;    
;    NOP();
	nop
	.dbline 1462
;    NOP();
	nop
	.dbline 1463
;    NOP();
	nop
	.dbline 1465
; 
;    NOP();
	nop
	.dbline 1466
;    NOP();
	nop
	.dbline 1467
;    NOP();
	nop
	.dbline 1469
;    
;    NOP();
	nop
	.dbline 1470
;    NOP();
	nop
	.dbline 1471
;    NOP();
	nop
	.dbline 1472
;    NOP();
	nop
	.dbline 1473
;    NOP();
	nop
	.dbline 1474
;    NOP();
	nop
	.dbline 1475
;    NOP();
	nop
	.dbline 1476
;    NOP();
	nop
	.dbline 1477
;    NOP();
	nop
	.dbline 1478
;    NOP();
	nop
	.dbline 1479
;    NOP();
	nop
	.dbline 1480
;    NOP();
	nop
	.dbline 1483
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1485
; 
;    NOP();
	nop
	.dbline 1486
;    NOP();
	nop
	.dbline 1487
;    NOP();
	nop
	.dbline 1489
; 
;    NOP();
	nop
	.dbline 1490
;    NOP();
	nop
	.dbline 1491
;    NOP();
	nop
	.dbline 1493
;    
;    NOP();
	nop
	.dbline 1494
;    NOP();
	nop
	.dbline 1495
;    NOP();
	nop
	.dbline 1496
;    NOP();
	nop
	.dbline 1497
;    NOP();
	nop
	.dbline 1498
;    NOP();
	nop
	.dbline 1499
;    NOP();
	nop
	.dbline 1500
;    NOP();
	nop
	.dbline 1501
;    NOP();
	nop
	.dbline 1502
;    NOP();
	nop
	.dbline 1503
;    NOP();
	nop
	.dbline 1504
;    NOP();
	nop
	.dbline 1507
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L55
X22:
	.dbline 1508
;       t |= BIT5;
	ori R20,32
L55:
	.dbline 1510
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1512
;    
;    NOP();
	nop
	.dbline 1513
;    NOP();
	nop
	.dbline 1514
;    NOP();
	nop
	.dbline 1516
; 
;    NOP();
	nop
	.dbline 1517
;    NOP();
	nop
	.dbline 1518
;    NOP();
	nop
	.dbline 1520
;    
;    NOP();
	nop
	.dbline 1521
;    NOP();
	nop
	.dbline 1522
;    NOP();
	nop
	.dbline 1523
;    NOP();
	nop
	.dbline 1524
;    NOP();
	nop
	.dbline 1525
;    NOP();
	nop
	.dbline 1526
;    NOP();
	nop
	.dbline 1527
;    NOP();
	nop
	.dbline 1528
;    NOP();
	nop
	.dbline 1529
;    NOP();
	nop
	.dbline 1530
;    NOP();
	nop
	.dbline 1531
;    NOP();
	nop
	.dbline 1534
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1536
; 
;    NOP();
	nop
	.dbline 1537
;    NOP();
	nop
	.dbline 1538
;    NOP();
	nop
	.dbline 1540
; 
;    NOP();
	nop
	.dbline 1541
;    NOP();
	nop
	.dbline 1542
;    NOP();
	nop
	.dbline 1544
;    
;    NOP();
	nop
	.dbline 1545
;    NOP();
	nop
	.dbline 1546
;    NOP();
	nop
	.dbline 1547
;    NOP();
	nop
	.dbline 1548
;    NOP();
	nop
	.dbline 1549
;    NOP();
	nop
	.dbline 1550
;    NOP();
	nop
	.dbline 1551
;    NOP();
	nop
	.dbline 1552
;    NOP();
	nop
	.dbline 1553
;    NOP();
	nop
	.dbline 1554
;    NOP();
	nop
	.dbline 1555
;    NOP();
	nop
	.dbline 1558
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L57
X23:
	.dbline 1559
;       t |= BIT4;
	ori R20,16
L57:
	.dbline 1561
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1563
;    
;    NOP();
	nop
	.dbline 1564
;    NOP();
	nop
	.dbline 1565
;    NOP();
	nop
	.dbline 1567
; 
;    NOP();
	nop
	.dbline 1568
;    NOP();
	nop
	.dbline 1569
;    NOP();
	nop
	.dbline 1571
;    
;    NOP();
	nop
	.dbline 1572
;    NOP();
	nop
	.dbline 1573
;    NOP();
	nop
	.dbline 1574
;    NOP();
	nop
	.dbline 1575
;    NOP();
	nop
	.dbline 1576
;    NOP();
	nop
	.dbline 1577
;    NOP();
	nop
	.dbline 1578
;    NOP();
	nop
	.dbline 1579
;    NOP();
	nop
	.dbline 1580
;    NOP();
	nop
	.dbline 1581
;    NOP();
	nop
	.dbline 1582
;    NOP();
	nop
	.dbline 1585
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1587
; 
;    NOP();
	nop
	.dbline 1588
;    NOP();
	nop
	.dbline 1589
;    NOP();
	nop
	.dbline 1591
; 
;    NOP();
	nop
	.dbline 1592
;    NOP();
	nop
	.dbline 1593
;    NOP();
	nop
	.dbline 1595
;    
;    NOP();
	nop
	.dbline 1596
;    NOP();
	nop
	.dbline 1597
;    NOP();
	nop
	.dbline 1598
;    NOP();
	nop
	.dbline 1599
;    NOP();
	nop
	.dbline 1600
;    NOP();
	nop
	.dbline 1601
;    NOP();
	nop
	.dbline 1602
;    NOP();
	nop
	.dbline 1603
;    NOP();
	nop
	.dbline 1604
;    NOP();
	nop
	.dbline 1605
;    NOP();
	nop
	.dbline 1606
;    NOP();
	nop
	.dbline 1609
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L59
X24:
	.dbline 1610
;       t |= BIT3;
	ori R20,8
L59:
	.dbline 1612
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1614
;    
;    NOP();
	nop
	.dbline 1615
;    NOP();
	nop
	.dbline 1616
;    NOP();
	nop
	.dbline 1618
; 
;    NOP();
	nop
	.dbline 1619
;    NOP();
	nop
	.dbline 1620
;    NOP();
	nop
	.dbline 1622
;    
;    NOP();
	nop
	.dbline 1623
;    NOP();
	nop
	.dbline 1624
;    NOP();
	nop
	.dbline 1625
;    NOP();
	nop
	.dbline 1626
;    NOP();
	nop
	.dbline 1627
;    NOP();
	nop
	.dbline 1628
;    NOP();
	nop
	.dbline 1629
;    NOP();
	nop
	.dbline 1630
;    NOP();
	nop
	.dbline 1631
;    NOP();
	nop
	.dbline 1632
;    NOP();
	nop
	.dbline 1633
;    NOP();
	nop
	.dbline 1636
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1638
; 
;    NOP();
	nop
	.dbline 1639
;    NOP();
	nop
	.dbline 1640
;    NOP();
	nop
	.dbline 1642
; 
;    NOP();
	nop
	.dbline 1643
;    NOP();
	nop
	.dbline 1644
;    NOP();
	nop
	.dbline 1646
;    
;    NOP();
	nop
	.dbline 1647
;    NOP();
	nop
	.dbline 1648
;    NOP();
	nop
	.dbline 1649
;    NOP();
	nop
	.dbline 1650
;    NOP();
	nop
	.dbline 1651
;    NOP();
	nop
	.dbline 1652
;    NOP();
	nop
	.dbline 1653
;    NOP();
	nop
	.dbline 1654
;    NOP();
	nop
	.dbline 1655
;    NOP();
	nop
	.dbline 1656
;    NOP();
	nop
	.dbline 1657
;    NOP();
	nop
	.dbline 1660
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L61
X25:
	.dbline 1661
;       t |= BIT2;
	ori R20,4
L61:
	.dbline 1663
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1665
;    
;    NOP();
	nop
	.dbline 1666
;    NOP();
	nop
	.dbline 1667
;    NOP();
	nop
	.dbline 1669
; 
;    NOP();
	nop
	.dbline 1670
;    NOP();
	nop
	.dbline 1671
;    NOP();
	nop
	.dbline 1673
;    
;    NOP();
	nop
	.dbline 1674
;    NOP();
	nop
	.dbline 1675
;    NOP();
	nop
	.dbline 1676
;    NOP();
	nop
	.dbline 1677
;    NOP();
	nop
	.dbline 1678
;    NOP();
	nop
	.dbline 1679
;    NOP();
	nop
	.dbline 1680
;    NOP();
	nop
	.dbline 1681
;    NOP();
	nop
	.dbline 1682
;    NOP();
	nop
	.dbline 1683
;    NOP();
	nop
	.dbline 1684
;    NOP();
	nop
	.dbline 1687
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1689
; 
;    NOP();
	nop
	.dbline 1690
;    NOP();
	nop
	.dbline 1691
;    NOP();
	nop
	.dbline 1693
; 
;    NOP();
	nop
	.dbline 1694
;    NOP();
	nop
	.dbline 1695
;    NOP();
	nop
	.dbline 1697
;    
;    NOP();
	nop
	.dbline 1698
;    NOP();
	nop
	.dbline 1699
;    NOP();
	nop
	.dbline 1700
;    NOP();
	nop
	.dbline 1701
;    NOP();
	nop
	.dbline 1702
;    NOP();
	nop
	.dbline 1703
;    NOP();
	nop
	.dbline 1704
;    NOP();
	nop
	.dbline 1705
;    NOP();
	nop
	.dbline 1706
;    NOP();
	nop
	.dbline 1707
;    NOP();
	nop
	.dbline 1708
;    NOP();
	nop
	.dbline 1711
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L63
X26:
	.dbline 1712
;       t |= BIT1;
	ori R20,2
L63:
	.dbline 1714
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1716
;    
;    NOP();
	nop
	.dbline 1717
;    NOP();
	nop
	.dbline 1718
;    NOP();
	nop
	.dbline 1720
; 
;    NOP();
	nop
	.dbline 1721
;    NOP();
	nop
	.dbline 1722
;    NOP();
	nop
	.dbline 1724
;    
;    NOP();
	nop
	.dbline 1725
;    NOP();
	nop
	.dbline 1726
;    NOP();
	nop
	.dbline 1727
;    NOP();
	nop
	.dbline 1728
;    NOP();
	nop
	.dbline 1729
;    NOP();
	nop
	.dbline 1730
;    NOP();
	nop
	.dbline 1731
;    NOP();
	nop
	.dbline 1732
;    NOP();
	nop
	.dbline 1733
;    NOP();
	nop
	.dbline 1734
;    NOP();
	nop
	.dbline 1735
;    NOP();
	nop
	.dbline 1738
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1740
; 
;    NOP();
	nop
	.dbline 1741
;    NOP();
	nop
	.dbline 1742
;    NOP();
	nop
	.dbline 1744
; 
;    NOP();
	nop
	.dbline 1745
;    NOP();
	nop
	.dbline 1746
;    NOP();
	nop
	.dbline 1748
;    
;    NOP();
	nop
	.dbline 1749
;    NOP();
	nop
	.dbline 1750
;    NOP();
	nop
	.dbline 1751
;    NOP();
	nop
	.dbline 1752
;    NOP();
	nop
	.dbline 1753
;    NOP();
	nop
	.dbline 1754
;    NOP();
	nop
	.dbline 1755
;    NOP();
	nop
	.dbline 1756
;    NOP();
	nop
	.dbline 1757
;    NOP();
	nop
	.dbline 1758
;    NOP();
	nop
	.dbline 1759
;    NOP();
	nop
	.dbline 1762
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L65
X27:
	.dbline 1763
;       t |= BIT0;
	ori R20,1
L65:
	.dbline 1765
;    
;    SER_DATA_OUT_1;
	sbi 0x5,2
	.dbline 1767
; 
; 	*b = t;
	movw R30,R16
	std z+1,R21
	std z+0,R20
	.dbline -2
L50:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r t 20 s
	.dbsym r b 16 ps
	.dbend
	.dbfunc e spi_drv_writebytes _spi_drv_writebytes fV
;              d -> R10,R11
;              i -> R20,R21
;            len -> R14,R15
;           buff -> R12,R13
	.even
_spi_drv_writebytes::
	xcall push_xgset30FC
	movw R14,R18
	movw R12,R16
	.dbline -1
	.dbline 1991
; }
; #endif
; /******************************************************************************/ 
; #ifdef FAST_COM
; void spi_read_fast(unsigned short *b)
; {
;    unsigned short t = 0;
; 
;    SER_CS_L;
; 
;    SER_CLK_L_FIRST;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
; 
;    if (SER_DATA_IN) //data7
;       t |= BIT7;
; 	  
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 6
;       t |= BIT6;
; 
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 5
;       t |= BIT5;
; 
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 4
;       t |= BIT4;
; 
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 3
;       t |= BIT3;
; 
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 2
;       t |= BIT2;
; 
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 1
;       t |= BIT1;
; 
;    SER_CLK_L;
;    
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    SER_CLK_H;
; 
;    NOP();
;    NOP();
;    NOP();
; 
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
;    NOP();
; 
;    if (SER_DATA_IN) //Data 0
;       t |= BIT0;
; 
;    SER_DATA_OUT_1;
; 
;    *b = t;
; }
; #endif
; /******************************************************************************/ 
; void spi_drv_writebytes(unsigned char *buff, unsigned short len)
; {
	.dbline 1992
; 	unsigned short i, d=0;
	clr R10
	clr R11
	.dbline 1994
; 
; 	for(i=0;i<len;i++)
	clr R20
	clr R21
	xjmp L71
L68:
	.dbline 1995
; 	{
	.dbline 1996
; 		WDR();
	wdr
	.dbline 1998
; #ifdef SLOW_COM		
; 		spi_selectChip();
	xcall _spi_selectChip
	.dbline 1999
; 		spi_write(buff[i]);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	xcall _spi_write
	.dbline 2000
; 		spi_unselectChip();
	xcall _spi_unselectChip
	.dbline 2008
; #endif
; 
; #ifdef FAST_COM
; 		spi_selectChip_fast();
; 		spi_write_fast(buff[i]);
; 		spi_unselectChip_fast();
; #endif		
; 		buff[i] = d;
	movw R30,R20
	add R30,R12
	adc R31,R13
	std z+0,R10
	.dbline 2009
; 	}
L69:
	.dbline 1994
	subi R20,255  ; offset = 1
	sbci R21,255
L71:
	.dbline 1994
	cp R20,R14
	cpc R21,R15
	brlo L68
X28:
	.dbline 2010
; 	i=0;
	clr R20
	clr R21
	.dbline -2
L67:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r d 10 s
	.dbsym r i 20 s
	.dbsym r len 14 s
	.dbsym r buff 12 pc
	.dbend
	.dbfunc e spi_drv_readbytes _spi_drv_readbytes fV
;     dummy_data -> R14,R15
;              d -> y+0
;              i -> R20,R21
;            len -> R12,R13
;           buff -> R10,R11
	.even
_spi_drv_readbytes::
	xcall push_xgset30FC
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2014
; }
; /******************************************************************************/ 
; void spi_drv_readbytes(unsigned char *buff, unsigned short len)
; {
	.dbline 2016
; 	unsigned short i, d;
; 	unsigned short dummy_data = 0x00;
	clr R14
	clr R15
	.dbline 2018
; 	
; 	for(i=0;i<len;i++)
	clr R20
	clr R21
	xjmp L76
L73:
	.dbline 2019
; 	{
	.dbline 2020
; 		WDR();
	wdr
	.dbline 2022
; #ifdef SLOW_COM
; 		spi_selectChip();
	xcall _spi_selectChip
	.dbline 2023
; 		spi_read(&d);
	movw R16,R28
	xcall _spi_read
	.dbline 2024
; 		spi_unselectChip();
	xcall _spi_unselectChip
	.dbline 2031
; #endif
; #ifdef FAST_COM
; 		spi_selectChip_fast();
; 		spi_read_fast(&d);
; 		spi_unselectChip_fast();
; #endif
; 		buff[i] = d;
	movw R30,R20
	add R30,R10
	adc R31,R11
	ldd R2,y+0
	ldd R3,y+1
	std z+0,R2
	.dbline 2032
; 	}
L74:
	.dbline 2018
	subi R20,255  ; offset = 1
	sbci R21,255
L76:
	.dbline 2018
	cp R20,R12
	cpc R21,R13
	brlo L73
X29:
	.dbline 2033
;     i = i++;
	movw R2,R20
	subi R20,255  ; offset = 1
	sbci R21,255
	movw R20,R2
	.dbline -2
L72:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r dummy_data 14 s
	.dbsym l d 0 s
	.dbsym r i 20 s
	.dbsym r len 12 s
	.dbsym r buff 10 pc
	.dbend
	.dbfunc s Master_Transfer _Master_Transfer fI
;              i -> R10,R11
;      boardtype -> R10
;          valid -> R20,R21
;        timeout -> R22,R23
	.even
_Master_Transfer:
	xcall push_xgsetF00C
	.dbline -1
	.dbline 2037
; }
; /******************************************************************************/ 
; static BOOL Master_Transfer (void)
; {
	.dbline 2038
;     BOOL valid = FALSE;
	clr R20
	clr R21
	.dbline 2040
;     unsigned char boardtype;
; 	int i=0;
	.dbline 2046
; #ifdef FAST_COM
; 	int timeout = 256;
; #endif
; 
; #ifdef SLOW_COM
;     int timeout = 1024;
	ldi R22,1024
	ldi R23,4
	.dbline 2050
; #endif		
;     //cprintf("master transfer in\n");
; 
;     spi_drv_writebytes(spi_data, CMD_BUFFER_SIZE);
	ldi R18,256
	ldi R19,1
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _spi_drv_writebytes
	.dbline 2051
;     boardtype = spi_data[2];
	lds R10,_spi_data+2
	.dbline 2057
;     
; #ifdef FAST_COM
; 	wait2(5000);
; #endif
; #ifdef SLOW_COM	
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	.dbline 2058
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	.dbline 2059
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	xjmp L80
L79:
	.dbline 2063
; #endif
; 	
; 	while(1)
; 	{
	.dbline 2064
; 	 	spi_drv_readbytes(&spi_data[0], 1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _spi_drv_readbytes
	.dbline 2065
; 		if(spi_data[0] == SLASH_CHAR)
	lds R24,_spi_data
	cpi R24,47
	brne L82
X30:
	.dbline 2066
; 			break;
	xjmp L81
L82:
	.dbline 2068
; 			
; 		if(spi_data[0] == CARRIAGE_RETURN)
	lds R24,_spi_data
	cpi R24,13
	brne L84
X31:
	.dbline 2069
; 			return FALSE;
	clr R16
	clr R17
	xjmp L77
L84:
	.dbline 2071
; 			
; 		if(--timeout == 0)
	movw R24,R22
	sbiw R24,1
	movw R22,R24
	cpi R22,0
	cpc R22,R23
	brne L86
X32:
	.dbline 2072
; 			return FALSE;
	clr R16
	clr R17
	xjmp L77
L86:
	.dbline 2074
; 			
; 		WDR();
	wdr
	.dbline 2075
; 	}
L80:
	.dbline 2062
	xjmp L79
L81:
	.dbline 2077
; 	
; 	spi_drv_readbytes(&spi_data[1], CMD_BUFFER_SIZE-1);
	ldi R18,255
	ldi R19,0
	ldi R16,<_spi_data+1
	ldi R17,>_spi_data+1
	xcall _spi_drv_readbytes
	.dbline 2079
; 
; 	valid = TRUE;
	ldi R20,1
	ldi R21,0
	.dbline 2082
; 
;     //cprintf("master transfer out\n");
;     return valid;
	movw R16,R20
	.dbline -2
L77:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r i 10 I
	.dbsym r boardtype 10 c
	.dbsym r valid 20 I
	.dbsym r timeout 22 I
	.dbend
	.dbfunc e CalcCheckSum _CalcCheckSum fc
;            acc -> y+0
;           size -> R18,R19
;     binary_buf -> R16,R17
	.even
_CalcCheckSum::
	xcall push_xgsetF000
	sbiw R28,4
	.dbline -1
	.dbline 2086
; }
; /******************************************************************************/ 
; unsigned char CalcCheckSum(unsigned char *binary_buf, int size)
; {
	.dbline 2087
; 	long acc = 0xAA;			/* Prime the accumulator */
	ldi R20,170
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 2088
; 	for( ; size>0; size -= 1)		/* Accumulate the sum */
	xjmp L93
L90:
	.dbline 2089
; 		acc += *binary_buf++;
	movw R30,R16
	ld R2,Z+
	movw R16,R30
	clr R3
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
L91:
	.dbline 2088
	subi R18,1
	sbci R19,0
L93:
	.dbline 2088
	clr R2
	clr R3
	cp R2,R18
	cpc R3,R19
	brlt L90
X33:
	xjmp L95
L94:
	.dbline 2092
; 
; 	while(acc > 255)			/* Carry? */
; 		acc -= 255;		/* Yes. Subtract 256 & add 1 */
	ldi R20,255
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sub R2,R20
	sbc R3,R21
	sbc R4,R22
	sbc R5,R23
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
L95:
	.dbline 2091
	ldi R20,255
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R20,R2
	cpc R21,R3
	cpc R22,R4
	cpc R23,R5
	brlt L94
X34:
	.dbline 2094
; 
; 	return  ~(unsigned char)acc;	/* Return the sum */
	mov R16,R2
	com R16
	.dbline -2
L89:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF000
	.dbsym l acc 0 L
	.dbsym r size 18 I
	.dbsym r binary_buf 16 pc
	.dbend
	.dbfunc e Build_Master_write_message _Build_Master_write_message fV
;              i -> R20,R21
;       cmd_data -> y+12
;    data_length -> y+10
;     msg_length -> R10
;    n_boardtype -> R14
;         opcode -> R12
	.even
_Build_Master_write_message::
	xcall push_xgset30FC
	mov R14,R18
	mov R12,R16
	ldd R10,y+8
	.dbline -1
	.dbline 2102
; }
; /******************************************************************************/ 
; void Build_Master_write_message (unsigned char opcode, //opcode for the command
; 							  unsigned char n_boardtype,	//board type
;                               unsigned char msg_length,	//length of the completed packet.
;                               unsigned char data_length,	//length of the cmd_data buffer
;                               unsigned char *cmd_data)		//command specific data
; {
	.dbline 2106
; 
;     int i;
; 
;     for (i=0; i<CMD_BUFFER_SIZE; i++)
	clr R20
	clr R21
L98:
	.dbline 2107
; 	   spi_data[i] = 0x00;
	ldi R24,<_spi_data
	ldi R25,>_spi_data
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
L99:
	.dbline 2106
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 2106
	cpi R20,0
	ldi R30,1
	cpc R21,R30
	brlt L98
X35:
	.dbline 2109
; 	    
; 	spi_data[0] = SLASH_CHAR;
	ldi R24,47
	sts _spi_data,R24
	.dbline 2110
;     spi_data[1] = MSG_HDR;
	ldi R24,240
	sts _spi_data+1,R24
	.dbline 2111
;     spi_data[2] = n_boardtype;
	sts _spi_data+2,R14
	.dbline 2113
; 		
; 	spi_data[3] = opcode;
	sts _spi_data+3,R12
	.dbline 2115
; 
; 	for (i=0;i<data_length; i++)
	clr R20
	clr R21
	xjmp L108
L105:
	.dbline 2116
;     {
	.dbline 2117
;         spi_data[i+4] = cmd_data[i];
	movw R30,R20
	ldd R0,y+12
	ldd R1,y+13
	add R30,R0
	adc R31,R1
	ldd R2,z+0
	ldi R24,<_spi_data+4
	ldi R25,>_spi_data+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2118
;     }
L106:
	.dbline 2115
	subi R20,255  ; offset = 1
	sbci R21,255
L108:
	.dbline 2115
	ldd R2,y+10
	clr R3
	cp R20,R2
	cpc R21,R3
	brlt L105
X36:
	.dbline 2119
; 	spi_data[msg_length-2] = CalcCheckSum(&spi_data[0], msg_length-2);
	mov R18,R10
	clr R19
	subi R18,2
	sbci R19,0
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _CalcCheckSum
	ldi R24,<_spi_data-2
	ldi R25,>_spi_data-2
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 2120
; 	spi_data[msg_length-1] = CARRIAGE_RETURN;
	ldi R24,<_spi_data-1
	ldi R25,>_spi_data-1
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,13
	std z+0,R24
	.dbline 2121
; 	spi_tx_len = msg_length;
	sts _spi_tx_len,R10
	.dbline -2
L97:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r i 20 I
	.dbsym l cmd_data 12 pc
	.dbsym l data_length 10 c
	.dbsym r msg_length 10 c
	.dbsym r n_boardtype 14 c
	.dbsym r opcode 12 c
	.dbend
	.dbfunc e Get_ModelNumber _Get_ModelNumber fI
;         modnum -> R10,R11
;      boardtype -> R12
	.even
_Get_ModelNumber::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2126
; }
; 
; /******************************************************************************/
; BOOL Get_ModelNumber (unsigned char boardtype, unsigned short* modnum)
; {
	.dbline 2127
;    Build_Master_write_message(GET_MODEL_NUMBER_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,1
	xcall _Build_Master_write_message
	.dbline 2133
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L113
X37:
	.dbline 2134
;     {
	.dbline 2135
; 		*modnum =  Bytes_to_Integer(RETURN_DATA,2);
	ldi R18,2
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+1,R17
	std z+0,R16
	.dbline 2136
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L112
L113:
	.dbline 2139
;     } 
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L112:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r modnum 10 ps
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_SerialNumber _Get_SerialNumber fI
;         sernum -> R10,R11
;      boardtype -> R12
	.even
_Get_SerialNumber::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2143
; }
; /******************************************************************************/
; BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum)
; {
	.dbline 2144
;    Build_Master_write_message(GET_SERIAL_NUMBER_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,2
	xcall _Build_Master_write_message
	.dbline 2150
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L117
X38:
	.dbline 2151
;     {
	.dbline 2152
; 		*sernum =  Bytes_to_Integer(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2153
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L116
L117:
	.dbline 2156
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L116:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r sernum 10 pl
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_HardwareREV _Get_HardwareREV fI
;        hardrev -> R10,R11
;      boardtype -> R12
	.even
_Get_HardwareREV::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2160
; }
; /******************************************************************************/
; BOOL Get_HardwareREV (unsigned char boardtype, unsigned int* hardrev)
; {
	.dbline 2161
;    Build_Master_write_message(GET_HARDWARE_REVISION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,3
	xcall _Build_Master_write_message
	.dbline 2167
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L121
X39:
	.dbline 2168
;     {
	.dbline 2169
; 		*hardrev =  Bytes_to_Integer(RETURN_DATA,2);
	ldi R18,2
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+1,R17
	std z+0,R16
	.dbline 2170
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L120
L121:
	.dbline 2173
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L120:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r hardrev 10 pi
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_FirmwareREV _Get_FirmwareREV fI
;        firmrev -> R10,R11
;      boardtype -> R12
	.even
_Get_FirmwareREV::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2177
; }
; /******************************************************************************/
; BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev)
; {
	.dbline 2178
;    Build_Master_write_message(GET_FIRMWARE_REVISION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,4
	xcall _Build_Master_write_message
	.dbline 2184
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L125
X40:
	.dbline 2185
;     {
	.dbline 2186
; 		*firmrev =  Bytes_to_Integer(RETURN_DATA,3);
	ldi R18,3
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2187
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L124
L125:
	.dbline 2190
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L124:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r firmrev 10 pl
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_DTSAlgorithmREV _Get_DTSAlgorithmREV fI
;         dtsalg -> R10,R11
;      boardtype -> R12
	.even
_Get_DTSAlgorithmREV::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2194
; }
; /******************************************************************************/
; BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg)
; {
	.dbline 2195
;    Build_Master_write_message(GET_DTS_ALGORITHM_REVISION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,5
	xcall _Build_Master_write_message
	.dbline 2201
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L129
X41:
	.dbline 2202
;     {
	.dbline 2203
; 		*dtsalg =  Bytes_to_Integer(RETURN_DATA,3);
	ldi R18,3
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2204
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L128
L129:
	.dbline 2207
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L128:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r dtsalg 10 pl
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_OutputMode _Set_OutputMode fI
;    data_buffer -> y+6
;         output -> y+11
;      boardtype -> R10
	.even
_Set_OutputMode::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2211
; }
; /******************************************************************************/
; BOOL Set_OutputMode (unsigned char boardtype, unsigned long output)
; {
	.dbline 2214
; 	unsigned char data_buffer[4];
; 
; 	data_buffer[0] = output;      
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	std y+6,R2
	.dbline 2215
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2216
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2217
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2219
; 
; 	Build_Master_write_message(SET_OUTPUT_MODE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,8
	xcall _Build_Master_write_message
	.dbline 2225
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L132:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l output 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_OutputMode _Get_OutputMode fI
;         output -> R10,R11
;      boardtype -> R12
	.even
_Get_OutputMode::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2229
; }
; /******************************************************************************/
; BOOL Get_OutputMode (unsigned char boardtype, unsigned long* output)
; {
	.dbline 2230
;    Build_Master_write_message(GET_OUTPUT_MODE_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,9
	xcall _Build_Master_write_message
	.dbline 2236
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L137
X42:
	.dbline 2237
;     {
	.dbline 2238
; 		*output =  Bytes_to_Integer(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2239
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L136
L137:
	.dbline 2242
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L136:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r output 10 pl
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_LfeMode _Set_LfeMode fI
;    data_buffer -> y+6
;            lfe -> y+11
;      boardtype -> R10
	.even
_Set_LfeMode::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2246
; }
; /******************************************************************************/
; BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe)
; {
	.dbline 2249
; 	unsigned char data_buffer[4];
; 
; 	data_buffer[0] = lfe & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+6,R2
	.dbline 2250
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2251
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2252
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2254
; 
; 	Build_Master_write_message(SET_LFE_MODE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,6
	xcall _Build_Master_write_message
	.dbline 2260
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L140:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l lfe 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_LfeMode _Get_LfeMode fI
;            lfe -> R10,R11
;      boardtype -> R12
	.even
_Get_LfeMode::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2264
; }
; /******************************************************************************/
; BOOL Get_LfeMode (unsigned char boardtype, float* lfe)
; {
	.dbline 2265
;    Build_Master_write_message(GET_LFE_MODE_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,7
	xcall _Build_Master_write_message
	.dbline 2271
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L145
X43:
	.dbline 2272
;     {
	.dbline 2273
; 		*lfe =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2274
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L144
L145:
	.dbline 2277
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L144:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r lfe 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_MMR_UM_OutputLFECutoff _Set_MMR_UM_OutputLFECutoff fI
;    data_buffer -> y+6
;    lfe_cuttoff -> y+11
;      boardtype -> R10
	.even
_Set_MMR_UM_OutputLFECutoff::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2281
; }
; /******************************************************************************/
; BOOL Set_MMR_UM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
; {
	.dbline 2284
; 	unsigned char data_buffer[4];
; 
; 	if (lfe_cuttoff == 0)
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L149
X44:
	.dbline 2285
; 	   data_buffer[0] = 0;
	clr R2
	std y+6,R2
	xjmp L150
L149:
	.dbline 2286
; 	else if (lfe_cuttoff == 1)
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L151
X45:
	.dbline 2287
; 	   data_buffer[0] = 60;   
	ldi R24,60
	std y+6,R24
	xjmp L152
L151:
	.dbline 2288
; 	else if (lfe_cuttoff == 2)
	ldi R24,2
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L153
X46:
	.dbline 2289
; 	   data_buffer[0] = 80;   
	ldi R24,80
	std y+6,R24
	xjmp L154
L153:
	.dbline 2290
; 	else if (lfe_cuttoff == 3)
	ldi R24,3
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L155
X47:
	.dbline 2291
; 	   data_buffer[0] = 100;   
	ldi R24,100
	std y+6,R24
	xjmp L156
L155:
	.dbline 2292
; 	else if (lfe_cuttoff == 4)
	ldi R24,4
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L157
X48:
	.dbline 2293
; 	   data_buffer[0] = 120;   
	ldi R24,120
	std y+6,R24
	xjmp L158
L157:
	.dbline 2294
; 	else if (lfe_cuttoff == 5)
	ldi R24,5
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L159
X49:
	.dbline 2295
; 	   data_buffer[0] = 140;   
	ldi R24,140
	std y+6,R24
L159:
L158:
L156:
L154:
L152:
L150:
	.dbline 2296
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2297
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2298
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2300
; 
; 	Build_Master_write_message(SET_MMR_UM_LFE_CUT_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,55
	xcall _Build_Master_write_message
	.dbline 2306
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L148:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l lfe_cuttoff 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Set_MMR_DM_OutputLFECutoff _Set_MMR_DM_OutputLFECutoff fI
;    data_buffer -> y+6
;    lfe_cuttoff -> y+11
;      boardtype -> R10
	.even
_Set_MMR_DM_OutputLFECutoff::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2310
; }
; /******************************************************************************/
; BOOL Set_MMR_DM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
; {
	.dbline 2313
; 	unsigned char data_buffer[4];
; 
; 	if (lfe_cuttoff == 0)
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L165
X50:
	.dbline 2314
; 	   data_buffer[0] = 0;
	clr R2
	std y+6,R2
	xjmp L166
L165:
	.dbline 2315
; 	else if (lfe_cuttoff == 1)
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L167
X51:
	.dbline 2316
; 	   data_buffer[0] = 60;   
	ldi R24,60
	std y+6,R24
	xjmp L168
L167:
	.dbline 2317
; 	else if (lfe_cuttoff == 2)
	ldi R24,2
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L169
X52:
	.dbline 2318
; 	   data_buffer[0] = 80;   
	ldi R24,80
	std y+6,R24
	xjmp L170
L169:
	.dbline 2319
; 	else if (lfe_cuttoff == 3)
	ldi R24,3
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L171
X53:
	.dbline 2320
; 	   data_buffer[0] = 100;   
	ldi R24,100
	std y+6,R24
	xjmp L172
L171:
	.dbline 2321
; 	else if (lfe_cuttoff == 4)
	ldi R24,4
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L173
X54:
	.dbline 2322
; 	   data_buffer[0] = 120;   
	ldi R24,120
	std y+6,R24
	xjmp L174
L173:
	.dbline 2323
; 	else if (lfe_cuttoff == 5)
	ldi R24,5
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L175
X55:
	.dbline 2324
; 	   data_buffer[0] = 140;   
	ldi R24,140
	std y+6,R24
L175:
L174:
L172:
L170:
L168:
L166:
	.dbline 2325
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2326
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2327
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2329
; 
; 	Build_Master_write_message(SET_MMR_DM_LFE_CUT_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,57
	xcall _Build_Master_write_message
	.dbline 2335
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L164:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l lfe_cuttoff 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Set_InputSource _Set_InputSource fI
;    data_buffer -> y+6
;   input_source -> y+11
;      boardtype -> R10
	.even
_Set_InputSource::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2339
; }
; /******************************************************************************/
; BOOL Set_InputSource(unsigned char boardtype, unsigned long input_source)
; {
	.dbline 2342
;    unsigned char data_buffer[4];
; 
;    data_buffer[0] = input_source & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+6,R2
	.dbline 2343
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2344
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2345
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2347
; 
;    Build_Master_write_message(SET_MMR_INPUT_SOURCE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,71
	xcall _Build_Master_write_message
	.dbline 2353
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L180:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l input_source 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_MMR_Mode _Get_MMR_Mode fI
;           mode -> R10,R11
;      boardtype -> R12
	.even
_Get_MMR_Mode::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2357
; }
; /******************************************************************************/
; BOOL Get_MMR_Mode(unsigned char boardtype, unsigned long* mode)
; {
	.dbline 2358
;    Build_Master_write_message(GET_MMR_MODE_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,59
	xcall _Build_Master_write_message
	.dbline 2364
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L185
X56:
	.dbline 2365
;     {
	.dbline 2366
; 		*mode =  Bytes_to_Integer(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2367
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L184
L185:
	.dbline 2370
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L184:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r mode 10 pl
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_NLC_Preset _Set_NLC_Preset fI
;    data_buffer -> y+6
;         preset -> y+11
;      boardtype -> R10
	.even
_Set_NLC_Preset::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2374
; }
; /******************************************************************************/
; BOOL Set_NLC_Preset(unsigned char boardtype, unsigned long preset)
; {
	.dbline 2377
;    unsigned char data_buffer[4];
; 
;    data_buffer[0] = preset & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+6,R2
	.dbline 2378
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2379
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2380
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2382
; 
;    Build_Master_write_message(SET_NLC_PRESET_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,74
	xcall _Build_Master_write_message
	.dbline 2388
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L188:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l preset 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Set_NLC_OutMode _Set_NLC_OutMode fI
;    data_buffer -> y+6
;           mode -> y+11
;      boardtype -> R10
	.even
_Set_NLC_OutMode::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2392
; }
; /******************************************************************************/
; BOOL Set_NLC_OutMode(unsigned char boardtype, unsigned long mode)
; {
	.dbline 2395
;    unsigned char data_buffer[4];
; 
;    data_buffer[0] = mode & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+6,R2
	.dbline 2396
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2397
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2398
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2400
; 
;    Build_Master_write_message(SET_NLC_OUT_MODE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,79
	xcall _Build_Master_write_message
	.dbline 2406
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L192:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l mode 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_NLC_TargetLevel _Get_NLC_TargetLevel fI
;    data_buffer -> y+6
;         target -> R10,R11
;         preset -> R14
;      boardtype -> R12
	.even
_Get_NLC_TargetLevel::
	xcall push_xgset00FC
	mov R14,R18
	mov R12,R16
	sbiw R28,10
	ldd R10,y+16
	ldd R11,y+17
	.dbline -1
	.dbline 2410
; }
; /******************************************************************************/
; BOOL Get_NLC_TargetLevel (unsigned char boardtype, unsigned char preset, unsigned long* target)
; {
	.dbline 2413
;    unsigned char data_buffer[4];
;    
;    data_buffer[0] = preset;
	std y+6,R14
	.dbline 2414
;    data_buffer[1] = 0x00;
	clr R2
	std y+7,R2
	.dbline 2415
;    data_buffer[2] = 0x00;
	std y+8,R2
	.dbline 2416
;    data_buffer[3] = 0x00;
	std y+9,R2
	.dbline 2418
;    
;    Build_Master_write_message(GET_NLC_TARGET_LEVEL_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R12
	ldi R16,77
	xcall _Build_Master_write_message
	.dbline 2424
;                 	  		boardtype,
;                             10,
;                             4,
;                             &data_buffer[0]);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L200
X57:
	.dbline 2425
;     {
	.dbline 2426
; 		*target =  Bytes_to_Integer(RETURN_DATA+4,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+4
	ldi R17,>_spi_data+4+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2427
;         *target += 40;
	ldi R24,40
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	add R2,R24
	adc R3,R25
	adc R4,R26
	adc R5,R27
	std z+0,R2
	std z+1,R3
	std z+2,R4
	std z+3,R5
	.dbline 2428
; 		return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L196
L200:
	.dbline 2431
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L196:
	.dbline 0 ; func end
	adiw R28,10
	xjmp pop_xgset00FC
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym r target 10 pl
	.dbsym r preset 14 c
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_NLC_TargetLevel _Set_NLC_TargetLevel fI
;    data_buffer -> y+6
;         target -> y+16
;         preset -> R12
;      boardtype -> R10
	.even
_Set_NLC_TargetLevel::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,14
	.dbline -1
	.dbline 2435
; }
; /******************************************************************************/
; BOOL Set_NLC_TargetLevel(unsigned char boardtype, unsigned char preset, long target)
; {
	.dbline 2438
;    unsigned char data_buffer[8];
;    
;    data_buffer[0] = preset;
	std y+6,R12
	.dbline 2439
;    data_buffer[1] = 0x00;
	clr R2
	std y+7,R2
	.dbline 2440
;    data_buffer[2] = 0x00;
	std y+8,R2
	.dbline 2441
;    data_buffer[3] = 0x00;
	std y+9,R2
	.dbline 2443
;    
;    target -= 40;
	ldi R24,40
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+16
	ldd R3,y+17
	ldd R4,y+18
	ldd R5,y+19
	sub R2,R24
	sbc R3,R25
	sbc R4,R26
	sbc R5,R27
	std y+16,R2
	std y+17,R3
	std y+18,R4
	std y+19,R5
	.dbline 2445
;    
;    data_buffer[4] = target & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+16
	ldd R3,y+17
	ldd R4,y+18
	ldd R5,y+19
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+10,R2
	.dbline 2446
;    data_buffer[5] = (target >> 8) & 0xFF;
	ldi R24,8
	ldi R25,0
	ldd R16,y+16
	ldd R17,y+17
	ldd R18,y+18
	ldd R19,y+19
	st -y,R24
	xcall asr32
	movw R2,R16
	movw R4,R18
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+11,R2
	.dbline 2447
;    data_buffer[6] = (target >> 16) & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+16
	ldd R3,y+17
	ldd R4,y+18
	ldd R5,y+19
	movw R2,R4
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+12,R2
	.dbline 2448
;    data_buffer[7] = (target >> 24) & 0xFF;
	ldi R24,24
	ldi R25,0
	ldd R16,y+16
	ldd R17,y+17
	ldd R18,y+18
	ldd R19,y+19
	st -y,R24
	xcall asr32
	movw R2,R16
	movw R4,R18
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+13,R2
	.dbline 2465
;    
; /*   if (target != 0)
;    {
;       data_buffer[4] = target;
;       data_buffer[5] = 0xFF;
;       data_buffer[6] = 0xFF;
;       data_buffer[7] = 0xFF;
;    }
;    else
;    {
;       data_buffer[4] = target;
;       data_buffer[5] = 0;
;       data_buffer[6] = 0;
;       data_buffer[7] = 0;
;    }	*/  
; 
;    Build_Master_write_message(SET_NLC_TARGET_LEVEL_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,8
	std y+2,R24
	ldi R24,14
	std y+0,R24
	mov R18,R10
	ldi R16,76
	xcall _Build_Master_write_message
	.dbline 2471
; 							boardtype,
; 							14,
; 							8,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L204:
	.dbline 0 ; func end
	adiw R28,14
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l data_buffer 6 A[8:8]c
	.dbsym l target 16 L
	.dbsym r preset 12 c
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_NLC_Preset _Get_NLC_Preset fI
;         preset -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_Preset::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2475
; }
; /******************************************************************************/
; BOOL Get_NLC_Preset (unsigned char boardtype, unsigned char *preset)
; {
	.dbline 2476
;    Build_Master_write_message(GET_NLC_PRESET_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,75
	xcall _Build_Master_write_message
	.dbline 2482
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L213
X58:
	.dbline 2483
;     {
	.dbline 2484
; 		*preset =  Bytes_to_Integer(RETURN_DATA,1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	.dbline 2485
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L212
L213:
	.dbline 2488
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L212:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r preset 10 pc
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_OutMode _Get_NLC_OutMode fI
;           mode -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_OutMode::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2492
; }
; /******************************************************************************/
; BOOL Get_NLC_OutMode (unsigned char boardtype, unsigned char *mode)
; {
	.dbline 2493
;    Build_Master_write_message(GET_NLC_OUT_MODE_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,80
	xcall _Build_Master_write_message
	.dbline 2499
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L217
X59:
	.dbline 2500
;     {
	.dbline 2501
; 		*mode =  Bytes_to_Integer(RETURN_DATA,1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	.dbline 2502
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L216
L217:
	.dbline 2505
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L216:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r mode 10 pc
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_NLC_UserParams _Set_NLC_UserParams fI
;              i -> <dead>
;      tempFloat -> y+50
;        tempInt -> R22,R23
;             pf -> R20,R21
;    data_buffer -> y+6
;         target -> y+62
;      boardtype -> R10
	.even
_Set_NLC_UserParams::
	st -y,r19
	st -y,r18
	xcall push_xgsetF03C
	mov R10,R16
	sbiw R28,54
	.dbline -1
	.dbline 2640
; }
; /******************************************************************************/
; /*#ifdef DTS_NLC
; BOOL Set_NLC_UserParams(unsigned char boardtype, char target)
; {
;    unsigned char data_buffer[44];
;    int tempInt;
;    float tempFloat;
;    int i;
;    
;    //1st 4 bytes - Correction Ratio
;    tempFloat = getNlcUserCorrectionRatio();
;    tempFloat /= 100;
; //   cprintf("Correction Ratio = %f\n", tempFloat);
;    memcpy(&data_buffer[0], &tempFloat, 4);
; //   for (i = 0; i < 4; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
; 	  
;    //2nd 4 bytes - Upper Threshold
;    tempInt = getNlcUserUpperThreshold();
; //   cprintf("Upper Threshold = %d\n", tempInt);
;    data_buffer[4] = tempInt;
;    data_buffer[5] = 0;
;    data_buffer[6] = 0;
;    data_buffer[7] = 0;
; //   for (i = 4; i < 8; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //3rd 4 bytes - Lower Threshold
;    tempInt = getNlcUserLowerThreshold();
; //   cprintf("Lower Threshold = %d\n", tempInt);
;    data_buffer[8] = tempInt;
;    data_buffer[9] = 0;
;    data_buffer[10] = 0;
;    data_buffer[11] = 0;
; //   for (i = 8; i < 12; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //4th 4 bytes - Dead Band
;    tempFloat = getNlcUserDeadBand();
;    tempFloat /= 2;
; //   cprintf("Dead Band = %f\n", tempFloat);
;    memcpy(&data_buffer[12], &tempFloat, 4);
; //   for (i = 12; i < 16; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //5th 4 bytes - Noise Floor
;    tempInt = getNlcUserNoiseFloor();
;    tempInt -= 80;
; //   cprintf("Noise Floor = %d\n", tempInt);
;    data_buffer[16] = tempInt;
;    data_buffer[17] = 0xFF;
;    data_buffer[18] = 0xFF;
;    data_buffer[19] = 0xFF;
; //   for (i = 16; i < 20; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //6th 4 bytes - Attack/Rise
;    tempInt = getNlcUserAttackRise();
; //   cprintf("Attck/Rise = %d\n", tempInt);
;    data_buffer[20] = tempInt;
;    data_buffer[21] = 0;
;    data_buffer[22] = 0;
;    data_buffer[23] = 0;
; //   for (i = 20; i < 24; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //7th 4 bytes - Release/Fall
;    tempInt = getNlcUserReleaseFall();
; //   cprintf("Release/Fall = %d\n", tempInt);
;    data_buffer[24] = (tempInt & 0x00FF);
;    data_buffer[25] = (tempInt & 0xFF00) >> 8;
;    data_buffer[26] = 0;
;    data_buffer[27] = 0;
; //   for (i = 24; i < 28; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //8th 4 bytes - Frequency Shaping
;    tempFloat = getNlcUserFrequencyShaping();
;    tempFloat /= 100;
;    //if (tempFloat == 0)
;    tempFloat = 0.01;
; //   cprintf("Frequency Shaping = %f\n", tempFloat);
;    memcpy(&data_buffer[28], &tempFloat, 4);
; //   for (i = 28; i < 32; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //9th 4 bytes - Compressor Threshold
;    tempInt = getNlcUserCompressorThreshold();
; //   cprintf("Compressor Threshold = %d\n", tempInt);
;    data_buffer[32] = tempInt;
;    data_buffer[33] = 0;
;    data_buffer[34] = 0;
;    data_buffer[35] = 0;
; //   for (i = 32; i < 36; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //10th 4 bytes - Compressor Ratio
;    tempFloat = getNlcUserCompressorRatio();
;    tempFloat /= 100;
; //   cprintf("FCompressor Ratio = %f\n", tempFloat);
;    memcpy(&data_buffer[36], &tempFloat, 4);
; //   for (i = 36; i < 40; i++)
; //      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
;    
;    //11th 4 bytes - Target Level
;    if (target != 0)
;    {
;       data_buffer[40] = target - 40;
;       data_buffer[41] = 0xFF;
;       data_buffer[42] = 0xFF;
;       data_buffer[43] = 0xFF;
;    }
;    else
;    {
;       data_buffer[40] = 0;
;       data_buffer[41] = 0;
;       data_buffer[42] = 0;
;       data_buffer[43] = 0;
;    }	  
;  
; 
;    Build_Master_write_message(SET_NLC_USER_PARAMS_OPCODE,
; 							boardtype,
; 							50,
; 							44,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
; }
; #endif*/
; /******************************************************************************/
; #ifdef DTS_NLC
; BOOL Set_NLC_UserParams(unsigned char boardtype, long target)
; {
	.dbline 2651
;    unsigned char data_buffer[44];
;    int tempInt;
;    float tempFloat;
;    int i;
;    unsigned char *pf;
;    
; //   cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
; //   cprintf("writing to card : \n");
; 
;    //1st 4 bytes - Correction Ratio
;    tempFloat = getNlcUserCorrectionRatio();
	xcall _getNlcUserCorrectionRatio
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2652
;    tempFloat /= 100;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L221
	ldi R17,>L221
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpdiv2
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2656
; 
; //   cprintf("Correction Ratio = %f\n",tempFloat);
;    
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2657
;    data_buffer[0] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+6,R2
	.dbline 2658
;    data_buffer[1] = pf[1];
	ldd R2,z+1
	std y+7,R2
	.dbline 2659
;    data_buffer[2] = pf[2];
	ldd R2,z+2
	std y+8,R2
	.dbline 2660
;    data_buffer[3] = pf[3];
	ldd R2,z+3
	std y+9,R2
	.dbline 2663
; 	  
;    //2nd 4 bytes - Upper Threshold
;    tempInt = getNlcUserUpperThreshold();
	xcall _getNlcUserUpperThreshold
	movw R22,R16
	.dbline 2667
;    
; //   cprintf("Upper Threshold = %d\n",tempInt);
; 
;    data_buffer[4] = tempInt;
	std y+10,R22
	.dbline 2668
;    data_buffer[5] = 0;
	clr R2
	std y+11,R2
	.dbline 2669
;    data_buffer[6] = 0;
	std y+12,R2
	.dbline 2670
;    data_buffer[7] = 0;
	std y+13,R2
	.dbline 2673
;    
;    //3rd 4 bytes - Lower Threshold
;    tempInt = getNlcUserLowerThreshold();
	xcall _getNlcUserLowerThreshold
	movw R12,R16
	movw R22,R12
	.dbline 2677
; 
; //   cprintf("Lower Threshold = %d\n",tempInt);
; 
;    data_buffer[8] = tempInt;
	std y+14,R22
	.dbline 2678
;    data_buffer[9] = 0;
	clr R2
	std y+15,R2
	.dbline 2679
;    data_buffer[10] = 0;
	std y+16,R2
	.dbline 2680
;    data_buffer[11] = 0;
	std y+17,R2
	.dbline 2683
;    
;    //4th 4 bytes - Dead Band
;    tempFloat = getNlcUserDeadBand();
	xcall _getNlcUserDeadBand
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2684
;    tempFloat /= 2;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L233
	ldi R17,>L233
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpdiv2
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2688
; 
; //   cprintf("Dead Band = %f\n",tempFloat);
; 
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2689
;    data_buffer[12] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+18,R2
	.dbline 2690
;    data_buffer[13] = pf[1];
	ldd R2,z+1
	std y+19,R2
	.dbline 2691
;    data_buffer[14] = pf[2];
	ldd R2,z+2
	std y+20,R2
	.dbline 2692
;    data_buffer[15] = pf[3];
	ldd R2,z+3
	std y+21,R2
	.dbline 2695
;    
;    //5th 4 bytes - Noise Floor
;    tempInt = getNlcUserNoiseFloor();
	xcall _getNlcUserNoiseFloor
	movw R12,R16
	movw R22,R12
	.dbline 2696
;    tempInt -= 80;
	subi R22,80
	sbci R23,0
	.dbline 2700
; 
; //   cprintf("Noise Floor = %d\n",tempInt);
; 
;    data_buffer[16] = tempInt;
	std y+22,R22
	.dbline 2701
;    data_buffer[17] = 0xFF;
	ldi R24,255
	std y+23,R24
	.dbline 2702
;    data_buffer[18] = 0xFF;
	std y+24,R24
	.dbline 2703
;    data_buffer[19] = 0xFF;
	std y+25,R24
	.dbline 2706
;    
;    //6th 4 bytes - Attack/Rise
;    tempInt = getNlcUserAttackRise();
	xcall _getNlcUserAttackRise
	movw R12,R16
	movw R22,R12
	.dbline 2710
; 
; //   cprintf("Attck/Rise = %d\n",tempInt);
; 
;    data_buffer[20] = tempInt;
	std y+26,R22
	.dbline 2711
;    data_buffer[21] = 0;
	clr R2
	std y+27,R2
	.dbline 2712
;    data_buffer[22] = 0;
	std y+28,R2
	.dbline 2713
;    data_buffer[23] = 0;
	std y+29,R2
	.dbline 2716
;    
;    //7th 4 bytes - Release/Fall
;    tempInt = getNlcUserReleaseFall();
	xcall _getNlcUserReleaseFall
	movw R12,R16
	movw R22,R12
	.dbline 2720
; 
; //   cprintf("Release/Fall = %d\n",tempInt);
; 
;    data_buffer[24] = (tempInt & 0x00FF);
	movw R24,R22
	andi R25,0
	std y+30,R24
	.dbline 2721
;    data_buffer[25] = (tempInt & 0xFF00) >> 8;
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std y+31,R2
	.dbline 2722
;    data_buffer[26] = 0;
	clr R2
	std y+32,R2
	.dbline 2723
;    data_buffer[27] = 0;
	std y+33,R2
	.dbline 2726
;    
;    //8th 4 bytes - Frequency Shaping
;    tempFloat = getNlcUserFrequencyShaping();
	xcall _getNlcUserFrequencyShaping
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2727
;    tempFloat /= 100;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L221
	ldi R17,>L221
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpdiv2
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2731
; 
; //   cprintf("Frequency Shaping = %f\n",tempFloat);
; 
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2732
;    data_buffer[28] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+34,R2
	.dbline 2733
;    data_buffer[29] = pf[1];
	ldd R2,z+1
	std y+35,R2
	.dbline 2734
;    data_buffer[30] = pf[2];
	ldd R2,z+2
	std y+36,R2
	.dbline 2735
;    data_buffer[31] = pf[3];
	ldd R2,z+3
	std y+37,R2
	.dbline 2738
;    
;    //9th 4 bytes - Compressor Threshold
;    tempInt = getNlcUserCompressorThreshold();
	xcall _getNlcUserCompressorThreshold
	movw R12,R16
	movw R22,R12
	.dbline 2742
; 
; //   cprintf("Compressor Threshold = %d\n",tempInt);
; 
;    data_buffer[32] = tempInt;
	std y+38,R22
	.dbline 2743
;    data_buffer[33] = 0;
	clr R2
	std y+39,R2
	.dbline 2744
;    data_buffer[34] = 0;
	std y+40,R2
	.dbline 2745
;    data_buffer[35] = 0;
	std y+41,R2
	.dbline 2748
;    
;    //10th 4 bytes - Compressor Ratio
;    tempFloat = getNlcUserCompressorRatio();
	xcall _getNlcUserCompressorRatio
	movw R12,R16
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2749
;    tempFloat /= 100;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L221
	ldi R17,>L221
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpdiv2
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2753
; 
; //   cprintf("Compressor Ratio = %f\n",tempFloat);
; 
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2754
;    data_buffer[36] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+42,R2
	.dbline 2755
;    data_buffer[37] = pf[1];
	ldd R2,z+1
	std y+43,R2
	.dbline 2756
;    data_buffer[38] = pf[2];
	ldd R2,z+2
	std y+44,R2
	.dbline 2757
;    data_buffer[39] = pf[3];
	adiw R30,3
	ldd R2,z+0
	std y+45,R2
	.dbline 2760
;    
;    //11th 4 bytes - Target Level
;    target -= 40;
	ldi R24,40
	ldi R25,0
	ldi R26,0
	ldi R27,0
	push R30
	push R31
	movw R30,R28
	adiw R30,62
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	pop R31
	pop R30
	sub R2,R24
	sbc R3,R25
	sbc R4,R26
	sbc R5,R27
	push R30
	push R31
	movw R30,R28
	adiw R30,62
	std z+0,R2
	std z+1,R3
	std z+2,R4
	std z+3,R5
	pop R31
	pop R30
	.dbline 2763
; //   cprintf("Target Level = %d\n",target);
; 
;    data_buffer[40] = target & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	push R30
	push R31
	movw R30,R28
	adiw R30,62
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	pop R31
	pop R30
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+46,R2
	.dbline 2764
;    data_buffer[41] = (target >> 8) & 0xFF;
	ldi R24,8
	ldi R25,0
	push R30
	push R31
	movw R30,R28
	adiw R30,62
	ldd R16,z+0
	ldd R17,z+1
	ldd R18,z+2
	ldd R19,z+3
	pop R31
	pop R30
	st -y,R24
	xcall asr32
	movw R2,R16
	movw R4,R18
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+47,R2
	.dbline 2765
;    data_buffer[42] = (target >> 16) & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	push R30
	push R31
	movw R30,R28
	adiw R30,62
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	pop R31
	pop R30
	movw R2,R4
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+48,R2
	.dbline 2766
;    data_buffer[43] = (target >> 24) & 0xFF;
	ldi R24,24
	ldi R25,0
	movw R30,R28
	adiw R30,62
	ldd R16,z+0
	ldd R17,z+1
	ldd R18,z+2
	ldd R19,z+3
	st -y,R24
	xcall asr32
	movw R2,R16
	movw R4,R18
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+49,R2
	.dbline 2784
; 
; //   cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
; /*   if (target != 0)
;    {
;       data_buffer[40] = target - 40;
;       data_buffer[41] = 0xFF;
;       data_buffer[42] = 0xFF;
;       data_buffer[43] = 0xFF;
;    }
;    else
;    {
;       data_buffer[40] = 0;
;       data_buffer[41] = 0;
;       data_buffer[42] = 0;
;       data_buffer[43] = 0;
;    }*/	  
; 
;    Build_Master_write_message(SET_NLC_USER_PARAMS_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,44
	std y+2,R24
	ldi R24,50
	std y+0,R24
	mov R18,R10
	ldi R16,78
	xcall _Build_Master_write_message
	.dbline 2790
; 							boardtype,
; 							50,
; 							44,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	movw R10,R16
	.dbline -2
L220:
	.dbline 0 ; func end
	adiw R28,54
	xcall pop_xgsetF03C
	adiw R28,2
	ret
	.dbsym l i 7 I
	.dbsym l tempFloat 50 D
	.dbsym r tempInt 22 I
	.dbsym r pf 20 pc
	.dbsym l data_buffer 6 A[44:44]c
	.dbsym l target 62 L
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Set_EnableFinalLimitter _Set_EnableFinalLimitter fI
;    data_buffer -> y+6
;       b_enable -> R12
;      boardtype -> R10
	.even
_Set_EnableFinalLimitter::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,7
	.dbline -1
	.dbline 2795
; }
; #endif
; /******************************************************************************/
; BOOL Set_EnableFinalLimitter(unsigned char boardtype, unsigned char b_enable)
; {
	.dbline 2798
;    unsigned char data_buffer;
; 
;    data_buffer = b_enable;
	std y+6,R12
	.dbline 2800
; 
;    Build_Master_write_message(SET_OUTPUT_LIMITER_ENABLE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,1
	std y+2,R24
	ldi R24,7
	std y+0,R24
	mov R18,R10
	ldi R16,95
	xcall _Build_Master_write_message
	.dbline 2806
; 							boardtype,
; 							7,
; 							1,
; 							&data_buffer);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L266:
	.dbline 0 ; func end
	adiw R28,7
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l data_buffer 6 c
	.dbsym r b_enable 12 c
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_NLC_InShortAvg _Get_NLC_InShortAvg fI
;        shrtavg -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_InShortAvg::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2810
; }
; /******************************************************************************/
; BOOL Get_NLC_InShortAvg (unsigned char boardtype, float *shrtavg)
; {
	.dbline 2811
;    Build_Master_write_message(GET_NLC_IN_SHORT_AVG_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,83
	xcall _Build_Master_write_message
	.dbline 2817
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L268
X60:
	.dbline 2818
;     {
	.dbline 2819
; 		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2820
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L267
L268:
	.dbline 2823
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L267:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r shrtavg 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_InTruePeak _Get_NLC_InTruePeak fI
;       truepeak -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_InTruePeak::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2827
; }
; /******************************************************************************/
; BOOL Get_NLC_InTruePeak (unsigned char boardtype, float *truepeak)
; {
	.dbline 2828
;    Build_Master_write_message(GET_NLC_IN_TRUE_PEAK_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,84
	xcall _Build_Master_write_message
	.dbline 2834
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L272
X61:
	.dbline 2835
;     {
	.dbline 2836
; 		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2837
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L271
L272:
	.dbline 2840
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L271:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r truepeak 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_OutShortAvg _Get_NLC_OutShortAvg fI
;        shrtavg -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_OutShortAvg::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2844
; }
; /******************************************************************************/
; BOOL Get_NLC_OutShortAvg (unsigned char boardtype, float *shrtavg)
; {
	.dbline 2845
;    Build_Master_write_message(GET_NLC_OUT_SHORT_AVG_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,85
	xcall _Build_Master_write_message
	.dbline 2851
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L276
X62:
	.dbline 2852
;     {
	.dbline 2853
; 		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2854
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L275
L276:
	.dbline 2857
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L275:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r shrtavg 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_OutTruePeak _Get_NLC_OutTruePeak fI
;       truepeak -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_OutTruePeak::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2861
; }
; /******************************************************************************/
; BOOL Get_NLC_OutTruePeak (unsigned char boardtype, float *truepeak)
; {
	.dbline 2862
;    Build_Master_write_message(GET_NLC_OUT_TRUE_PEAK_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,86
	xcall _Build_Master_write_message
	.dbline 2868
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L280
X63:
	.dbline 2869
;     {
	.dbline 2870
; 		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2871
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L279
L280:
	.dbline 2874
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L279:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r truepeak 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_OutCorrection _Get_NLC_OutCorrection fI
;          ratio -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_OutCorrection::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2879
; }
; /******************************************************************************/
; /******************************************************************************/
; BOOL Get_NLC_OutCorrection (unsigned char boardtype, float *ratio)
; {
	.dbline 2880
;    Build_Master_write_message(GET_NLC_OUT_CORRECTION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,87
	xcall _Build_Master_write_message
	.dbline 2886
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L284
X64:
	.dbline 2887
;     {
	.dbline 2888
; 		*ratio =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2889
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L283
L284:
	.dbline 2892
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L283:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r ratio 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_OutCompression _Get_NLC_OutCompression fI
;          ratio -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_OutCompression::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 2896
; }
; /******************************************************************************/
; BOOL Get_NLC_OutCompression (unsigned char boardtype, float *ratio)
; {
	.dbline 2897
;    Build_Master_write_message(GET_NLC_OUT_COMPRESSION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,88
	xcall _Build_Master_write_message
	.dbline 2903
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L288
X65:
	.dbline 2904
;     {
	.dbline 2905
; 		*ratio =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 2906
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L287
L288:
	.dbline 2909
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L287:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r ratio 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_OutputLimiter _Set_OutputLimiter fI
;    data_buffer -> y+6
;        limiter -> y+8
;      boardtype -> R10
	.even
_Set_OutputLimiter::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,7
	.dbline -1
	.dbline 2913
; }
; /******************************************************************************/
; BOOL Set_OutputLimiter(unsigned char boardtype, unsigned long limiter)
; {
	.dbline 2916
; 	unsigned char data_buffer;
; 
; 	data_buffer = limiter & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+6,R2
	.dbline 2918
; 
; 	Build_Master_write_message(SET_OUTPUT_LIMITER_ENABLE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,1
	std y+2,R24
	ldi R24,7
	std y+0,R24
	mov R18,R10
	ldi R16,95
	xcall _Build_Master_write_message
	.dbline 2924
; 							boardtype,
; 							7,
; 							1,
; 							&data_buffer);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L291:
	.dbline 0 ; func end
	adiw R28,7
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 c
	.dbsym l limiter 8 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Set_MM_EnableMultiFinalLimiter _Set_MM_EnableMultiFinalLimiter fI
;    data_buffer -> y+6
;       b_enable -> R12
;      boardtype -> R10
	.even
_Set_MM_EnableMultiFinalLimiter::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,7
	.dbline -1
	.dbline 2928
; }
; /******************************************************************************/
; BOOL Set_MM_EnableMultiFinalLimiter(unsigned char boardtype, unsigned char b_enable)
; {
	.dbline 2931
;  	unsigned char data_buffer;
; 
; 	data_buffer = b_enable;
	std y+6,R12
	.dbline 2933
; 
; 	Build_Master_write_message(SET_MMR_MULTIFINALLIMITERS_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,1
	std y+2,R24
	ldi R24,7
	std y+0,R24
	mov R18,R10
	ldi R16,97
	xcall _Build_Master_write_message
	.dbline 2939
; 							boardtype,
; 							7,
; 							1,
; 							&data_buffer);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L292:
	.dbline 0 ; func end
	adiw R28,7
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l data_buffer 6 c
	.dbsym r b_enable 12 c
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e NLC_GetUserPresetParams _NLC_GetUserPresetParams fI
;      tempFloat -> y+6
;        tempInt -> R10,R11
;      boardtype -> R10
	.even
_NLC_GetUserPresetParams::
	st -y,R10
	st -y,R11
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 2947
; }
; /******************************************************************************/
; BOOL NLC_GetUserPresetParams(unsigned char boardtype) 
; 
; /*float *target_Ratio, long *upperLoudnessThresh_dB, long *lowerLoudnessThresh_dB,
; 	 					float *freezeWindow_dB, long *quietThreshold_dBEq, long *attack_msec, long *release_msec, 
; 						float *loudnessShaping, long *compressorThresh_dB, float *compressor_Ratio, long *target_level)*/
; {
	.dbline 2951
;    int tempInt;
;    float tempFloat;
; 
;  	Build_Master_write_message(GET_NLC_USERPRESET_PARAMS_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R10
	ldi R16,99
	xcall _Build_Master_write_message
	.dbline 2956
; 							boardtype,
; 							6,
; 							0,
; 						    (void *)0);
;     cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
	ldi R16,<L294
	ldi R17,>L294
	xcall _cprintf
	.dbline 2957
;     cprintf("reading from card : \n");
	ldi R16,<L295
	ldi R17,>L295
	xcall _cprintf
	.dbline 2959
; 
;  	if(Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	brne X67
	xjmp L296
X67:
X66:
	.dbline 2960
; 	{
	.dbline 2961
; 		tempFloat = *(float *)RETURN_DATA;
	ldi R30,<_spi_data+4
	ldi R31,>_spi_data+4
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 2963
; //		tempFloat *= 100;
; 		cprintf("Correction Ratio = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L299
	ldi R17,>L299
	xcall _cprintf
	.dbline 2965
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+4,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+4
	ldi R17,>_spi_data+4+4
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2966
; 		cprintf("Upper Threshold = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L302
	ldi R17,>L302
	xcall _cprintf
	.dbline 2968
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+8,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+8
	ldi R17,>_spi_data+4+8
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2969
; 		cprintf("Lower Threshold = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L305
	ldi R17,>L305
	xcall _cprintf
	.dbline 2971
; 
; 		tempFloat = *(float *)(RETURN_DATA+12);
	ldi R30,<_spi_data+4+12
	ldi R31,>_spi_data+4+12
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 2973
;         //tempFloat *= 2;
; 		cprintf("Dead Band = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L308
	ldi R17,>L308
	xcall _cprintf
	.dbline 2975
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+16,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+16
	ldi R17,>_spi_data+4+16
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2976
; 		cprintf("Noise Floor = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L311
	ldi R17,>L311
	xcall _cprintf
	.dbline 2978
; 
; 		tempInt = Bytes_to_Integer(RETURN_DATA+20,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+20
	ldi R17,>_spi_data+4+20
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2979
; 		cprintf("Attck/Rise = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L314
	ldi R17,>L314
	xcall _cprintf
	.dbline 2981
; 
; 		tempInt = Bytes_to_Integer(RETURN_DATA+24,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+24
	ldi R17,>_spi_data+4+24
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2982
; 		cprintf("Release/Fall = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L317
	ldi R17,>L317
	xcall _cprintf
	.dbline 2984
; 
; 		tempFloat = *(float *)(RETURN_DATA+28);
	ldi R30,<_spi_data+4+28
	ldi R31,>_spi_data+4+28
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 2986
; // 		tempFloat *= 100;
; 		cprintf("Frequency Shaping = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L320
	ldi R17,>L320
	xcall _cprintf
	.dbline 2988
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+32,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+32
	ldi R17,>_spi_data+4+32
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2989
; 		cprintf("Compressor Threshold = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L323
	ldi R17,>L323
	xcall _cprintf
	.dbline 2991
; 
; 		tempFloat = *(float *)(RETURN_DATA+36);
	ldi R30,<_spi_data+4+36
	ldi R31,>_spi_data+4+36
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 2993
; // 		tempFloat *= 100;
; 		cprintf("Frequency Shaping = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L320
	ldi R17,>L320
	xcall _cprintf
	.dbline 2995
; 
; 	 	tempInt =  Bytes_to_Integer(RETURN_DATA+40,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+40
	ldi R17,>_spi_data+4+40
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2996
; 		cprintf("Target Level = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L328
	ldi R17,>L328
	xcall _cprintf
	.dbline 2997
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L293
L296:
	.dbline 3000
; 	}
; 	
;    cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
	ldi R16,<L294
	ldi R17,>L294
	xcall _cprintf
	.dbline 3001
; 	return FALSE;							
	clr R16
	clr R17
	.dbline -2
L293:
	.dbline 0 ; func end
	adiw R28,10
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l tempFloat 6 D
	.dbsym r tempInt 10 I
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_NLC_AuxOutMode _Get_NLC_AuxOutMode fI
;           mode -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxOutMode::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3006
; }
; /******************************************************************************/
; /******************************************************************************/
; BOOL Get_NLC_AuxOutMode (unsigned char boardtype, unsigned char *mode)
; {
	.dbline 3007
;    Build_Master_write_message(SET_NLC_AUX_OUT_MODE_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,81
	xcall _Build_Master_write_message
	.dbline 3013
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L330
X68:
	.dbline 3014
;     {
	.dbline 3015
; 		*mode =  Bytes_to_Integer(RETURN_DATA,1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	.dbline 3016
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L329
L330:
	.dbline 3019
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L329:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r mode 10 pc
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Set_NLC_AuxOutMode _Set_NLC_AuxOutMode fI
;    data_buffer -> y+6
;           mode -> y+11
;      boardtype -> R10
	.even
_Set_NLC_AuxOutMode::
	st -y,r19
	st -y,r18
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 3023
; }
; /******************************************************************************/
; BOOL Set_NLC_AuxOutMode(unsigned char boardtype, unsigned long mode)
; {
	.dbline 3026
;    unsigned char data_buffer[4];
; 
;    data_buffer[0] = mode & 0xFF;
	ldi R24,255
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	and R2,R24
	and R3,R25
	and R4,R26
	and R5,R27
	std y+6,R2
	.dbline 3027
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 3028
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 3029
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 3031
; 
;    Build_Master_write_message(SET_NLC_AUX_OUT_MODE_OPCODE,
	movw R24,R28
	adiw R24,6
	std y+5,R25
	std y+4,R24
	ldi R24,4
	std y+2,R24
	ldi R24,10
	std y+0,R24
	mov R18,R10
	ldi R16,81
	xcall _Build_Master_write_message
	.dbline 3037
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L333:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l mode 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e Get_NLC_AuxInShortAvg _Get_NLC_AuxInShortAvg fI
;        shrtavg -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxInShortAvg::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3041
; }
; /******************************************************************************/
; BOOL Get_NLC_AuxInShortAvg (unsigned char boardtype, float *shrtavg)
; {
	.dbline 3042
;    Build_Master_write_message(GET_NLC_AUX_IN_SHORT_AVG_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,89
	xcall _Build_Master_write_message
	.dbline 3048
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L338
X69:
	.dbline 3049
;     {
	.dbline 3050
; 		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 3051
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L337
L338:
	.dbline 3054
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L337:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r shrtavg 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_AuxInTruePeak _Get_NLC_AuxInTruePeak fI
;       truepeak -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxInTruePeak::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3058
; }
; /******************************************************************************/
; BOOL Get_NLC_AuxInTruePeak (unsigned char boardtype, float *truepeak)
; {
	.dbline 3059
;    Build_Master_write_message(GET_NLC_AUX_IN_TRUE_PEAK_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,90
	xcall _Build_Master_write_message
	.dbline 3065
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L342
X70:
	.dbline 3066
;     {
	.dbline 3067
; 		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 3068
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L341
L342:
	.dbline 3071
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L341:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r truepeak 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_AuxOutShortAvg _Get_NLC_AuxOutShortAvg fI
;        shrtavg -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxOutShortAvg::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3075
; }
; /******************************************************************************/
; BOOL Get_NLC_AuxOutShortAvg (unsigned char boardtype, float *shrtavg)
; {
	.dbline 3076
;    Build_Master_write_message(GET_NLC_AUX_OUT_SHORT_AVG_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,91
	xcall _Build_Master_write_message
	.dbline 3082
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L346
X71:
	.dbline 3083
;     {
	.dbline 3084
; 		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 3085
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L345
L346:
	.dbline 3088
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L345:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r shrtavg 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_AuxOutTruePeak _Get_NLC_AuxOutTruePeak fI
;       truepeak -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxOutTruePeak::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3092
; }
; /******************************************************************************/
; BOOL Get_NLC_AuxOutTruePeak (unsigned char boardtype, float *truepeak)
; {
	.dbline 3093
;    Build_Master_write_message(GET_NLC_AUX_OUT_TRUE_PEAK_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,92
	xcall _Build_Master_write_message
	.dbline 3099
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L350
X72:
	.dbline 3100
;     {
	.dbline 3101
; 		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 3102
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L349
L350:
	.dbline 3105
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L349:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r truepeak 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_AuxOutCorrection _Get_NLC_AuxOutCorrection fI
;          ratio -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxOutCorrection::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3109
; }
; /******************************************************************************/
; BOOL Get_NLC_AuxOutCorrection (unsigned char boardtype, float *ratio)
; {
	.dbline 3110
;    Build_Master_write_message(GET_NLC_AUX_OUT_CORRECTION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,93
	xcall _Build_Master_write_message
	.dbline 3116
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L354
X73:
	.dbline 3117
;     {
	.dbline 3118
; 		*ratio =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 3119
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L353
L354:
	.dbline 3122
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L353:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r ratio 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_AuxOutCompression _Get_NLC_AuxOutCompression fI
;          ratio -> R10,R11
;      boardtype -> R12
	.even
_Get_NLC_AuxOutCompression::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,6
	.dbline -1
	.dbline 3126
; }
; /******************************************************************************/
; BOOL Get_NLC_AuxOutCompression (unsigned char boardtype, float *ratio)
; {
	.dbline 3127
;    Build_Master_write_message(GET_NLC_AUX_OUT_COMPRESSION_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R12
	ldi R16,94
	xcall _Build_Master_write_message
	.dbline 3133
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L358
X74:
	.dbline 3134
;     {
	.dbline 3135
; 		*ratio =  Bytes_to_Float(RETURN_DATA,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Float
	movw R30,R10
	std z+0,R16
	std z+1,R17
	std z+2,R18
	std z+3,R19
	.dbline 3136
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L357
L358:
	.dbline 3139
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L357:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset003C
	.dbsym r ratio 10 pD
	.dbsym r boardtype 12 c
	.dbend
	.dbfunc e Get_NLC_Status _Get_NLC_Status fI
;              i -> <dead>
;           temp -> y+6
;      boardtype -> R10
	.even
_Get_NLC_Status::
	st -y,R10
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 3144
; }
; /******************************************************************************/
; #ifdef DTS_NLC
; BOOL Get_NLC_Status (unsigned char boardtype)
; {
	.dbline 3145
;    float temp = 0;
	ldi R16,<L362
	ldi R17,>L362
	xcall elpm32
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 3146
;    Build_Master_write_message(GET_NLC_STATUS_OPCODE,
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	std y+2,R2
	ldi R24,6
	std y+0,R24
	mov R18,R10
	ldi R16,73
	xcall _Build_Master_write_message
	.dbline 3152
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	brne X76
	xjmp L363
X76:
X75:
	.dbline 3153
;     {
	.dbline 3157
;        int i;
; 	   
; 	   // 5.1 Input Short Avg
; 	   temp = *(float *)(&spi_data[20]);	
	ldi R30,<_spi_data+20
	ldi R31,>_spi_data+20
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3159
; 	   //cprintf ("offset 20 = %f\n", temp);
; 	   setNlcInShortAvg(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcInShortAvg
	.dbline 3162
; 	   	
; 	   // 5.1 Input True Peak
; 	   temp = *(float *)(&spi_data[24]);	
	ldi R30,<_spi_data+24
	ldi R31,>_spi_data+24
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3164
; //	   cprintf ("offset 24 = %f\n", temp);
; 	   setNlcInTruePeak(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcInTruePeak
	.dbline 3167
; 	   	
; 	   // 5.1 Output Short Avg
; 	   temp = *(float *)(&spi_data[28]);	
	ldi R30,<_spi_data+28
	ldi R31,>_spi_data+28
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3169
; //	   cprintf ("offset 28 = %f\n", temp);
; 	   setNlcOutShortAvg(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcOutShortAvg
	.dbline 3172
; 	   	
; 	   // 5.1 Output True Peak
; 	   temp = *(float *)(&spi_data[32]);	
	ldi R30,<_spi_data+32
	ldi R31,>_spi_data+32
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3174
; //	   cprintf ("offset 32 = %f\n", temp);
; 	   setNlcOutTruePeak(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcOutTruePeak
	.dbline 3177
; 	   	
; 	   // 5.1 Correction
; 	   temp = *(float *)(&spi_data[36]);	
	ldi R30,<_spi_data+36
	ldi R31,>_spi_data+36
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3179
; //	   cprintf ("offset 36 = %f\n", temp);
; 	   setNlcOutCorrection(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcOutCorrection
	.dbline 3182
; 	   	
; 	   // 5.1 Compression
; 	   temp = *(float *)(&spi_data[40]);	
	ldi R30,<_spi_data+40
	ldi R31,>_spi_data+40
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3184
; //	   cprintf ("offset 40 = %f\n", temp);
; 	   setNlcOutCompression(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcOutCompression
	.dbline 3187
; 	   	
; 	   // 2.0 Input Short Avg
; 	   temp = *(float *)(&spi_data[44]);	
	ldi R30,<_spi_data+44
	ldi R31,>_spi_data+44
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3189
; //	   cprintf ("offset 44 = %f\n", temp);
; 	   setNlcAuxInShortAvg(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcAuxInShortAvg
	.dbline 3192
; 	   	
; 	   // 2.0 Input True Peak
; 	   temp = *(float *)(&spi_data[48]);	
	ldi R30,<_spi_data+48
	ldi R31,>_spi_data+48
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3194
; //	   cprintf ("offset 48 = %f\n", temp);
; 	   setNlcAuxInTruePeak(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcAuxInTruePeak
	.dbline 3197
; 	   	
; 	   // 2.0 Output Short Avg
; 	   temp = *(float *)(&spi_data[52]);	
	ldi R30,<_spi_data+52
	ldi R31,>_spi_data+52
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3199
; //	   cprintf ("offset 52 = %f\n", temp);
; 	   setNlcAuxOutShortAvg(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcAuxOutShortAvg
	.dbline 3202
; 	   	
; 	   // 2.0 Output True Peak
; 	   temp = *(float *)(&spi_data[56]);	
	ldi R30,<_spi_data+56
	ldi R31,>_spi_data+56
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3204
; //	   cprintf ("offset 56 = %f\n", temp);
; 	   setNlcAuxOutTruePeak(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcAuxOutTruePeak
	.dbline 3207
; 	   	
; 	   // 2.0 Correction
; 	   temp = *(float *)(&spi_data[60]);	
	ldi R30,<_spi_data+60
	ldi R31,>_spi_data+60
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3209
; //	   cprintf ("offset 60 = %f\n", temp);
; 	   setNlcAuxOutCorrection(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcAuxOutCorrection
	.dbline 3212
; 	   
; 	   // 2.0 Compression	
; 	   temp = *(float *)(&spi_data[64]);	
	ldi R30,<_spi_data+64
	ldi R31,>_spi_data+64
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	std y+6,R2
	std y+7,R3
	std y+8,R4
	std y+9,R5
	.dbline 3214
; //	   cprintf ("offset 64 = %f\n", temp);
; 	   setNlcAuxOutCompression(temp);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	xcall _setNlcAuxOutCompression
	.dbline 3219
; 	   	
; 	   //for (i = 0; i < CMD_BUFFER_SIZE; i++)
; 	      //cprintf ("DATA[%d] = %X\n", i, spi_data[i]);    
; 	   
; 		return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L361
L363:
	.dbline 3222
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L361:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	ret
	.dbsym l i 7 I
	.dbsym l temp 6 D
	.dbsym r boardtype 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\dtsserial.c
_spi_data:
	.blkb 256
	.dbsym s spi_data _spi_data A[256:256]c
	.area lit(rom, con, rel)
L362:
	.word 0x0,0x0
L328:
	.byte 'T,'a,'r,'g,'e,'t,32,'L,'e,'v,'e,'l,32,61,32,37
	.byte 'd,10,0
L323:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'o,'r,32,'T,'h,'r,'e,'s
	.byte 'h,'o,'l,'d,32,61,32,37,'d,10,0
L320:
	.byte 'F,'r,'e,'q,'u,'e,'n,'c,'y,32,'S,'h,'a,'p,'i,'n
	.byte 'g,32,61,32,37,'f,10,0
L317:
	.byte 'R,'e,'l,'e,'a,'s,'e,47,'F,'a,'l,'l,32,61,32,37
	.byte 'd,10,0
L314:
	.byte 'A,'t,'t,'c,'k,47,'R,'i,'s,'e,32,61,32,37,'d,10
	.byte 0
L311:
	.byte 'N,'o,'i,'s,'e,32,'F,'l,'o,'o,'r,32,61,32,37,'d
	.byte 10,0
L308:
	.byte 'D,'e,'a,'d,32,'B,'a,'n,'d,32,61,32,37,'f,10,0
L305:
	.byte 'L,'o,'w,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 61,32,37,'d,10,0
L302:
	.byte 'U,'p,'p,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 61,32,37,'d,10,0
L299:
	.byte 'C,'o,'r,'r,'e,'c,'t,'i,'o,'n,32,'R,'a,'t,'i,'o
	.byte 32,61,32,37,'f,10,0
L295:
	.byte 'r,'e,'a,'d,'i,'n,'g,32,'f,'r,'o,'m,32,'c,'a,'r
	.byte 'd,32,58,32,10,0
L294:
	.byte 45,61,45,61,45,61,45,61,45,61,45,61,45,61,45,61
	.byte 45,61,45,61,45,10,0
L233:
	.word 0x0,0x4000
L221:
	.word 0x0,0x42c8
; }
; #endif
; /******************************************************************************/
; 
; 
; #endif
