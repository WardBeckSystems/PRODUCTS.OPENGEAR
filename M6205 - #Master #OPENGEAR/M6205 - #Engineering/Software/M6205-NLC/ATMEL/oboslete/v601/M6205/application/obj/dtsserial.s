	.module dtsserial.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\v601\M6205\application\dtsserial.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\v601\M6205\application\dtsserial.c
_spi_tx_len:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\v601\M6205\application\dtsserial.c
	.dbsym s spi_tx_len _spi_tx_len c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\v601\M6205\application\dtsserial.c
	.dbfunc e wait2 _wait2 fV
;           time -> R16,R17
	.even
_wait2::
	.dbline -1
	.dbline 34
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
; static unsigned char spi_data[CMD_BUFFER_SIZE];
; static unsigned char spi_tx_len = 0;
; #define RETURN_DATA &spi_data[4]
; 
; //#defien FAST_COM
; #define SLOW_COM
; 
; void wait2(int time)
; {
	xjmp L3
L2:
	.dbline 36
;    while(time)
;    {
	.dbline 37
;       WDR();
	wdr
	.dbline 38
; 	  time--;
	subi R16,1
	sbci R17,0
	.dbline 39
;    }
L3:
	.dbline 35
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
	.dbline 44
; }	 
; /******************************************************************************/ 
; /** make sure all the lines are high */
; void initDtsSpi(void)
; {
	.dbline 45
;    SER_CS_H;
	sbi 0x5,0
	.dbline 46
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 47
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
	.dbline 52
; }
; /******************************************************************************/
; /** check if dts board is ready for communication */
; char isDtsSpiReady(void)
; {
	.dbline 53
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L7
X1:
	.dbline 54
;       return 1;
	ldi R16,1
	xjmp L6
L7:
	.dbline 56
;    else
;       return 0; 
	clr R16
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
	.dbline 60
; }
; /******************************************************************************/ 
; static unsigned long Bytes_to_Integer(unsigned char * p, short bytecnt)
; {
	.dbline 61
; 	unsigned long returnval = 0,i;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+4,R20
	std y+5,R21
	std y+6,R22
	std y+7,R23
	.dbline 63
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
	xjmp L13
L10:
	.dbline 64
; 	{
	.dbline 65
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
	.dbline 66
; 	}
L11:
	.dbline 63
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
L13:
	.dbline 63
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
	brsh X3
	xjmp L10
X3:
X2:
	.dbline 68
; 
; 	return returnval;
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	.dbline -2
L9:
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
	.dbline 72
; }
; /******************************************************************************/ 
; static float Bytes_to_Float(unsigned char * p, short bytecnt)
; {
	.dbline 75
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
	.dbline 77
; 
; 	return returnval;
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	.dbline -2
L14:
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
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_selectChip_fast _spi_selectChip_fast fV
	.even
_spi_selectChip_fast::
	.dbline -1
	.dbline 334
; }
; /******************************************************************************/ 
; void spi_selectChip_fast(void)
; {
	.dbline 336
; 
;    NOP();
	nop
	.dbline 337
;    NOP();
	nop
	.dbline 338
;    NOP();
	nop
	.dbline 339
;    NOP();
	nop
	.dbline 340
;    NOP();
	nop
	.dbline 341
;    NOP();
	nop
	.dbline 342
;    NOP();
	nop
	.dbline 343
;    NOP();
	nop
	.dbline 344
;    NOP();
	nop
	.dbline 345
;    NOP();
	nop
	.dbline 346
;    NOP();
	nop
	.dbline 347
;    NOP();
	nop
	.dbline 349
; 
;    NOP();
	nop
	.dbline 350
;    NOP();
	nop
	.dbline 351
;    NOP();
	nop
	.dbline 352
;    NOP();
	nop
	.dbline 353
;    NOP();
	nop
	.dbline 354
;    NOP();
	nop
	.dbline 355
;    NOP();
	nop
	.dbline 356
;    NOP();
	nop
	.dbline 357
;    NOP();
	nop
	.dbline 358
;    NOP();
	nop
	.dbline 359
;    NOP();
	nop
	.dbline 360
;    NOP();
	nop
	.dbline 362
;    //SER_CS_L; //Moved to read and write routines
;    SER_CLK_H;
	sbi 0x5,1
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_unselectChip _spi_unselectChip fV
	.even
_spi_unselectChip::
	.dbline -1
	.dbline 366
; }
; /******************************************************************************/ 
; void spi_unselectChip(void)
; {
	.dbline 368
; 
;    NOP();
	nop
	.dbline 369
;    NOP();
	nop
	.dbline 370
;    NOP();
	nop
	.dbline 371
;    NOP();
	nop
	.dbline 372
;    NOP();
	nop
	.dbline 373
;    NOP();
	nop
	.dbline 374
;    NOP();
	nop
	.dbline 375
;    NOP();
	nop
	.dbline 376
;    NOP();
	nop
	.dbline 377
;    NOP();
	nop
	.dbline 378
;    NOP();
	nop
	.dbline 379
;    NOP();
	nop
	.dbline 381
; 
;    NOP();
	nop
	.dbline 382
;    NOP();
	nop
	.dbline 383
;    NOP();
	nop
	.dbline 384
;    NOP();
	nop
	.dbline 385
;    NOP();
	nop
	.dbline 386
;    NOP();
	nop
	.dbline 387
;    NOP();
	nop
	.dbline 388
;    NOP();
	nop
	.dbline 389
;    NOP();
	nop
	.dbline 390
;    NOP();
	nop
	.dbline 391
;    NOP();
	nop
	.dbline 392
;    NOP();
	nop
	.dbline 394
; 
;    NOP();
	nop
	.dbline 395
;    NOP();
	nop
	.dbline 396
;    NOP();
	nop
	.dbline 397
;    NOP();
	nop
	.dbline 398
;    NOP();
	nop
	.dbline 399
;    NOP();
	nop
	.dbline 400
;    NOP();
	nop
	.dbline 401
;    NOP();
	nop
	.dbline 402
;    NOP();
	nop
	.dbline 403
;    NOP();
	nop
	.dbline 404
;    NOP();
	nop
	.dbline 405
;    NOP();
	nop
	.dbline 407
; 
;    NOP();
	nop
	.dbline 408
;    NOP();
	nop
	.dbline 409
;    NOP();
	nop
	.dbline 410
;    NOP();
	nop
	.dbline 411
;    NOP();
	nop
	.dbline 412
;    NOP();
	nop
	.dbline 413
;    NOP();
	nop
	.dbline 414
;    NOP();
	nop
	.dbline 415
;    NOP();
	nop
	.dbline 416
;    NOP();
	nop
	.dbline 417
;    NOP();
	nop
	.dbline 418
;    NOP();
	nop
	.dbline 420
; 
;    NOP();
	nop
	.dbline 421
;    NOP();
	nop
	.dbline 422
;    NOP();
	nop
	.dbline 423
;    NOP();
	nop
	.dbline 424
;    NOP();
	nop
	.dbline 425
;    NOP();
	nop
	.dbline 426
;    NOP();
	nop
	.dbline 427
;    NOP();
	nop
	.dbline 428
;    NOP();
	nop
	.dbline 430
;    
;    NOP();
	nop
	.dbline 431
;    NOP();
	nop
	.dbline 432
;    NOP();
	nop
	.dbline 434
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 435
;    SER_CS_H;
	sbi 0x5,0
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_unselectChip_fast _spi_unselectChip_fast fV
	.even
_spi_unselectChip_fast::
	.dbline -1
	.dbline 439
; }
; /******************************************************************************/ 
; void spi_unselectChip_fast(void)
; {
	.dbline 440
;    NOP();
	nop
	.dbline 441
;    NOP();
	nop
	.dbline 442
;    NOP();
	nop
	.dbline 443
;    NOP();
	nop
	.dbline 444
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
	.dbline 453
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 454
;    SER_CS_H;
	sbi 0x5,0
	.dbline -2
L18:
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
	.dbline 458
; }
; /******************************************************************************/ 
; void spi_write(unsigned char b)
; {
	.dbline 461
;    unsigned char p;
;    
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 463
; 
;    if (b & BIT7)   //Data 7
	sbrs R16,7
	rjmp L20
X4:
	.dbline 464
;        p |= BIT2;
	ori R20,4
	xjmp L21
L20:
	.dbline 466
;    else 
;        p &= ~BIT2;
	andi R20,251
L21:
	.dbline 467
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 469
; 
;    p &= ~BIT0; //CS LOW
	andi R20,254
	.dbline 471
;    
;    NOP();
	nop
	.dbline 472
;    NOP();
	nop
	.dbline 473
;    NOP();
	nop
	.dbline 475
; 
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
	.dbline 482
;    NOP();
	nop
	.dbline 483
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
	.dbline 491
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 493
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 495
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 497
;    
;    if (b & BIT7)
	sbrs R16,7
	rjmp L22
X5:
	.dbline 498
;        p |= BIT2;
	ori R20,4
	xjmp L23
L22:
	.dbline 500
;    else 
;        p &= ~BIT2;
	andi R20,251
L23:
	.dbline 501
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 504
; 
; 
;    NOP();
	nop
	.dbline 505
;    NOP();
	nop
	.dbline 506
;    NOP();
	nop
	.dbline 507
;    NOP();
	nop
	.dbline 508
;    NOP();
	nop
	.dbline 509
;    NOP();
	nop
	.dbline 510
;    NOP();
	nop
	.dbline 511
;    NOP();
	nop
	.dbline 512
;    NOP();
	nop
	.dbline 513
;    NOP();
	nop
	.dbline 514
;    NOP();
	nop
	.dbline 515
;    NOP();
	nop
	.dbline 516
;    NOP();
	nop
	.dbline 517
;    NOP();
	nop
	.dbline 518
;    NOP();
	nop
	.dbline 519
;    NOP();
	nop
	.dbline 522
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 525
; 
; /////////////////////////////////////////////   	   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 527
; 
;    if (b & BIT6)   //Data 6
	sbrs R16,6
	rjmp L24
X6:
	.dbline 528
;        p |= BIT2;
	ori R20,4
	xjmp L25
L24:
	.dbline 530
;    else 
;        p &= ~BIT2;
	andi R20,251
L25:
	.dbline 531
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 533
; 
;    NOP();
	nop
	.dbline 534
;    NOP();
	nop
	.dbline 535
;    NOP();
	nop
	.dbline 536
;    NOP();
	nop
	.dbline 537
;    NOP();
	nop
	.dbline 538
;    NOP();
	nop
	.dbline 539
;    NOP();
	nop
	.dbline 540
;    NOP();
	nop
	.dbline 541
;    NOP();
	nop
	.dbline 542
;    NOP();
	nop
	.dbline 543
;    NOP();
	nop
	.dbline 544
;    NOP();
	nop
	.dbline 545
;    NOP();
	nop
	.dbline 546
;    NOP();
	nop
	.dbline 547
;    NOP();
	nop
	.dbline 548
;    NOP();
	nop
	.dbline 549
;    NOP();
	nop
	.dbline 550
;    NOP();
	nop
	.dbline 552
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 554
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 556
; 
;    if (b & BIT6)
	sbrs R16,6
	rjmp L26
X7:
	.dbline 557
;        p |= BIT2;
	ori R20,4
	xjmp L27
L26:
	.dbline 559
;    else 
;        p &= ~BIT2;
	andi R20,251
L27:
	.dbline 560
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 562
; 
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
;    NOP();
	nop
	.dbline 567
;    NOP();
	nop
	.dbline 568
;    NOP();
	nop
	.dbline 569
;    NOP();
	nop
	.dbline 570
;    NOP();
	nop
	.dbline 571
;    NOP();
	nop
	.dbline 572
;    NOP();
	nop
	.dbline 573
;    NOP();
	nop
	.dbline 574
;    NOP();
	nop
	.dbline 575
;    NOP();
	nop
	.dbline 576
;    NOP();
	nop
	.dbline 577
;    NOP();
	nop
	.dbline 578
;    NOP();
	nop
	.dbline 579
;    NOP();
	nop
	.dbline 580
;    NOP();
	nop
	.dbline 584
; 
;    
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 586
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 588
; 
;    if (b & BIT5)   //Data 5
	sbrs R16,5
	rjmp L28
X8:
	.dbline 589
;        p |= BIT2;
	ori R20,4
	xjmp L29
L28:
	.dbline 591
;    else 
;        p &= ~BIT2;
	andi R20,251
L29:
	.dbline 592
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 594
; 
;    NOP();
	nop
	.dbline 595
;    NOP();
	nop
	.dbline 596
;    NOP();
	nop
	.dbline 598
; 
;    NOP();
	nop
	.dbline 599
;    NOP();
	nop
	.dbline 600
;    NOP();
	nop
	.dbline 601
;    NOP();
	nop
	.dbline 602
;    NOP();
	nop
	.dbline 603
;    NOP();
	nop
	.dbline 604
;    NOP();
	nop
	.dbline 605
;    NOP();
	nop
	.dbline 606
;    NOP();
	nop
	.dbline 607
;    NOP();
	nop
	.dbline 608
;    NOP();
	nop
	.dbline 609
;    NOP();
	nop
	.dbline 610
;    NOP();
	nop
	.dbline 611
;    NOP();
	nop
	.dbline 612
;    NOP();
	nop
	.dbline 615
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 617
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 619
; 
;    if (b & BIT5)
	sbrs R16,5
	rjmp L30
X9:
	.dbline 620
;        p |= BIT2;
	ori R20,4
	xjmp L31
L30:
	.dbline 622
;    else 
;        p &= ~BIT2;
	andi R20,251
L31:
	.dbline 623
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 625
; 
;    NOP();
	nop
	.dbline 626
;    NOP();
	nop
	.dbline 627
;    NOP();
	nop
	.dbline 629
; 
;    NOP();
	nop
	.dbline 630
;    NOP();
	nop
	.dbline 631
;    NOP();
	nop
	.dbline 632
;    NOP();
	nop
	.dbline 633
;    NOP();
	nop
	.dbline 634
;    NOP();
	nop
	.dbline 635
;    NOP();
	nop
	.dbline 636
;    NOP();
	nop
	.dbline 637
;    NOP();
	nop
	.dbline 638
;    NOP();
	nop
	.dbline 639
;    NOP();
	nop
	.dbline 640
;    NOP();
	nop
	.dbline 641
;    NOP();
	nop
	.dbline 642
;    NOP();
	nop
	.dbline 643
;    NOP();
	nop
	.dbline 645
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 647
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 649
; 
;    if (b & BIT4)   //Data 4
	sbrs R16,4
	rjmp L32
X10:
	.dbline 650
;        p |= BIT2;
	ori R20,4
	xjmp L33
L32:
	.dbline 652
;    else 
;        p &= ~BIT2;
	andi R20,251
L33:
	.dbline 653
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 655
; 
;    NOP();
	nop
	.dbline 656
;    NOP();
	nop
	.dbline 657
;    NOP();
	nop
	.dbline 659
; 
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
	.dbline 663
;    NOP();
	nop
	.dbline 664
;    NOP();
	nop
	.dbline 665
;    NOP();
	nop
	.dbline 666
;    NOP();
	nop
	.dbline 667
;    NOP();
	nop
	.dbline 668
;    NOP();
	nop
	.dbline 669
;    NOP();
	nop
	.dbline 670
;    NOP();
	nop
	.dbline 671
;    NOP();
	nop
	.dbline 672
;    NOP();
	nop
	.dbline 673
;    NOP();
	nop
	.dbline 676
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 678
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 680
; 
;    if (b & BIT4)
	sbrs R16,4
	rjmp L34
X11:
	.dbline 681
;        p |= BIT2;
	ori R20,4
	xjmp L35
L34:
	.dbline 683
;    else 
;        p &= ~BIT2;
	andi R20,251
L35:
	.dbline 684
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 686
; 
;    NOP();
	nop
	.dbline 687
;    NOP();
	nop
	.dbline 688
;    NOP();
	nop
	.dbline 690
; 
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
	.dbline 696
;    NOP();
	nop
	.dbline 697
;    NOP();
	nop
	.dbline 698
;    NOP();
	nop
	.dbline 699
;    NOP();
	nop
	.dbline 700
;    NOP();
	nop
	.dbline 701
;    NOP();
	nop
	.dbline 702
;    NOP();
	nop
	.dbline 703
;    NOP();
	nop
	.dbline 704
;    NOP();
	nop
	.dbline 707
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 709
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 711
; 
;    if (b & BIT3)   //Data 3
	sbrs R16,3
	rjmp L36
X12:
	.dbline 712
;        p |= BIT2;
	ori R20,4
	xjmp L37
L36:
	.dbline 714
;    else 
;        p &= ~BIT2;
	andi R20,251
L37:
	.dbline 715
;    p &= ~BIT1;	  //CLK LOW
	andi R20,253
	.dbline 717
;    
;    NOP();
	nop
	.dbline 718
;    NOP();
	nop
	.dbline 719
;    NOP();
	nop
	.dbline 721
; 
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
	.dbline 728
;    NOP();
	nop
	.dbline 729
;    NOP();
	nop
	.dbline 730
;    NOP();
	nop
	.dbline 731
;    NOP();
	nop
	.dbline 732
;    NOP();
	nop
	.dbline 733
;    NOP();
	nop
	.dbline 734
;    NOP();
	nop
	.dbline 735
;    NOP();
	nop
	.dbline 738
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 740
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 742
; 
;    if (b & BIT3)
	sbrs R16,3
	rjmp L38
X13:
	.dbline 743
;        p |= BIT2;
	ori R20,4
	xjmp L39
L38:
	.dbline 745
;    else 
;        p &= ~BIT2;
	andi R20,251
L39:
	.dbline 746
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 748
; 
;    NOP();
	nop
	.dbline 749
;    NOP();
	nop
	.dbline 750
;    NOP();
	nop
	.dbline 752
; 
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
	.dbline 759
;    NOP();
	nop
	.dbline 760
;    NOP();
	nop
	.dbline 761
;    NOP();
	nop
	.dbline 762
;    NOP();
	nop
	.dbline 763
;    NOP();
	nop
	.dbline 764
;    NOP();
	nop
	.dbline 765
;    NOP();
	nop
	.dbline 766
;    NOP();
	nop
	.dbline 769
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 771
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 773
; 
;    if (b & BIT2)   //Data 2
	sbrs R16,2
	rjmp L40
X14:
	.dbline 774
;        p |= BIT2;
	ori R20,4
	xjmp L41
L40:
	.dbline 776
;    else 
;        p &= ~BIT2;
	andi R20,251
L41:
	.dbline 777
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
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
	.dbline 783
; 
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
	.dbline 791
;    NOP();
	nop
	.dbline 792
;    NOP();
	nop
	.dbline 793
;    NOP();
	nop
	.dbline 794
;    NOP();
	nop
	.dbline 795
;    NOP();
	nop
	.dbline 796
;    NOP();
	nop
	.dbline 797
;    NOP();
	nop
	.dbline 800
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 802
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 804
; 
;    if (b & BIT2)
	sbrs R16,2
	rjmp L42
X15:
	.dbline 805
;        p |= BIT2;
	ori R20,4
	xjmp L43
L42:
	.dbline 807
;    else 
;        p &= ~BIT2;
	andi R20,251
L43:
	.dbline 808
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 810
; 
;    NOP();
	nop
	.dbline 811
;    NOP();
	nop
	.dbline 812
;    NOP();
	nop
	.dbline 814
; 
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
	.dbline 823
;    NOP();
	nop
	.dbline 824
;    NOP();
	nop
	.dbline 825
;    NOP();
	nop
	.dbline 826
;    NOP();
	nop
	.dbline 827
;    NOP();
	nop
	.dbline 828
;    NOP();
	nop
	.dbline 831
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 833
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 835
; 
;    if (b & BIT1)   //Data 1
	sbrs R16,1
	rjmp L44
X16:
	.dbline 836
;        p |= BIT2;
	ori R20,4
	xjmp L45
L44:
	.dbline 838
;    else 
;        p &= ~BIT2;
	andi R20,251
L45:
	.dbline 839
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 841
; 
;    NOP();
	nop
	.dbline 842
;    NOP();
	nop
	.dbline 843
;    NOP();
	nop
	.dbline 845
; 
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
	.dbline 855
;    NOP();
	nop
	.dbline 856
;    NOP();
	nop
	.dbline 857
;    NOP();
	nop
	.dbline 858
;    NOP();
	nop
	.dbline 859
;    NOP();
	nop
	.dbline 862
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 864
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 866
; 
;    if (b & BIT1)
	sbrs R16,1
	rjmp L46
X17:
	.dbline 867
;        p |= BIT2;
	ori R20,4
	xjmp L47
L46:
	.dbline 869
;    else 
;        p &= ~BIT2;
	andi R20,251
L47:
	.dbline 870
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 872
; 
;    NOP();
	nop
	.dbline 873
;    NOP();
	nop
	.dbline 874
;    NOP();
	nop
	.dbline 876
; 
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
	.dbline 887
;    NOP();
	nop
	.dbline 888
;    NOP();
	nop
	.dbline 889
;    NOP();
	nop
	.dbline 890
;    NOP();
	nop
	.dbline 893
; 
;   
;    PORTB = p;
	out 0x5,R20
	.dbline 895
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 897
; 
;    if (b & BIT0)   //Data 0
	sbrs R16,0
	rjmp L48
X18:
	.dbline 898
;        p |= BIT2;
	ori R20,4
	xjmp L49
L48:
	.dbline 900
;    else 
;        p &= ~BIT2;
	andi R20,251
L49:
	.dbline 901
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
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
	.dbline 919
;    NOP();
	nop
	.dbline 920
;    NOP();
	nop
	.dbline 921
;    NOP();
	nop
	.dbline 924
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 926
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 928
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L50
X19:
	.dbline 929
;        p |= BIT2;
	ori R20,4
	xjmp L51
L50:
	.dbline 931
;    else 
;        p &= ~BIT2;
	andi R20,251
L51:
	.dbline 932
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 934
;  
;    NOP();
	nop
	.dbline 935
;    NOP();
	nop
	.dbline 936
;    NOP();
	nop
	.dbline 938
; 
;    NOP();
	nop
	.dbline 939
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
	.dbline 951
;    NOP();
	nop
	.dbline 952
;    NOP();
	nop
	.dbline 954
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 956
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 958
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L52
X20:
	.dbline 959
;        p |= BIT2;
	ori R20,4
	xjmp L53
L52:
	.dbline 961
;    else 
;        p |= BIT2;
	ori R20,4
L53:
	.dbline 962
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 964
;    
;    NOP();
	nop
	.dbline 965
;    NOP();
	nop
	.dbline 966
;    NOP();
	nop
	.dbline 968
; 
;    NOP();
	nop
	.dbline 969
;    NOP();
	nop
	.dbline 970
;    NOP();
	nop
	.dbline 971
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
	.dbline 984
; 
;    PORTB = p;
	out 0x5,R20
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r p 20 c
	.dbsym r b 16 c
	.dbend
	.dbfunc e spi_write_fast _spi_write_fast fV
;              p -> R20
;              b -> R16
	.even
_spi_write_fast::
	st -y,R20
	.dbline -1
	.dbline 989
; /////////////////////////////////////////////   
; }
; /******************************************************************************/ 
; void spi_write_fast(unsigned char b)
; {
	.dbline 992
;    unsigned char p;
;    
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 994
; 
;    if (b & BIT7)   //Data 7
	sbrs R16,7
	rjmp L55
X21:
	.dbline 995
;        p |= BIT2;
	ori R20,4
	xjmp L56
L55:
	.dbline 997
;    else 
;        p &= ~BIT2;
	andi R20,251
L56:
	.dbline 998
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1000
; 
;    p &= ~BIT0; //CS LOW
	andi R20,254
	.dbline 1002
;    
;    SER_CS_L;
	cbi 0x5,0
	.dbline 1004
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1006
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1008
;    
;    if (b & BIT7)
	sbrs R16,7
	rjmp L57
X22:
	.dbline 1009
;        p |= BIT2;
	ori R20,4
	xjmp L58
L57:
	.dbline 1011
;    else 
;        p &= ~BIT2;
	andi R20,251
L58:
	.dbline 1012
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1014
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1017
; 
; /////////////////////////////////////////////   	   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1019
; 
;    if (b & BIT6)   //Data 6
	sbrs R16,6
	rjmp L59
X23:
	.dbline 1020
;        p |= BIT2;
	ori R20,4
	xjmp L60
L59:
	.dbline 1022
;    else 
;        p &= ~BIT2;
	andi R20,251
L60:
	.dbline 1023
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1025
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1027
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1029
; 
;    if (b & BIT6)
	sbrs R16,6
	rjmp L61
X24:
	.dbline 1030
;        p |= BIT2;
	ori R20,4
	xjmp L62
L61:
	.dbline 1032
;    else 
;        p &= ~BIT2;
	andi R20,251
L62:
	.dbline 1033
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1035
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1037
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1039
; 
;    if (b & BIT5)   //Data 5
	sbrs R16,5
	rjmp L63
X25:
	.dbline 1040
;        p |= BIT2;
	ori R20,4
	xjmp L64
L63:
	.dbline 1042
;    else 
;        p &= ~BIT2;
	andi R20,251
L64:
	.dbline 1043
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1045
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1047
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1049
; 
;    if (b & BIT5)
	sbrs R16,5
	rjmp L65
X26:
	.dbline 1050
;        p |= BIT2;
	ori R20,4
	xjmp L66
L65:
	.dbline 1052
;    else 
;        p &= ~BIT2;
	andi R20,251
L66:
	.dbline 1053
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1055
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1057
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1059
; 
;    if (b & BIT4)   //Data 4
	sbrs R16,4
	rjmp L67
X27:
	.dbline 1060
;        p |= BIT2;
	ori R20,4
	xjmp L68
L67:
	.dbline 1062
;    else 
;        p &= ~BIT2;
	andi R20,251
L68:
	.dbline 1063
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1065
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1067
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1069
; 
;    if (b & BIT4)
	sbrs R16,4
	rjmp L69
X28:
	.dbline 1070
;        p |= BIT2;
	ori R20,4
	xjmp L70
L69:
	.dbline 1072
;    else 
;        p &= ~BIT2;
	andi R20,251
L70:
	.dbline 1073
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1075
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1077
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1079
; 
;    if (b & BIT3)   //Data 3
	sbrs R16,3
	rjmp L71
X29:
	.dbline 1080
;        p |= BIT2;
	ori R20,4
	xjmp L72
L71:
	.dbline 1082
;    else 
;        p &= ~BIT2;
	andi R20,251
L72:
	.dbline 1083
;    p &= ~BIT1;	  //CLK LOW
	andi R20,253
	.dbline 1085
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1087
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1089
; 
;    if (b & BIT3)
	sbrs R16,3
	rjmp L73
X30:
	.dbline 1090
;        p |= BIT2;
	ori R20,4
	xjmp L74
L73:
	.dbline 1092
;    else 
;        p &= ~BIT2;
	andi R20,251
L74:
	.dbline 1093
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1095
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1097
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1099
; 
;    if (b & BIT2)   //Data 2
	sbrs R16,2
	rjmp L75
X31:
	.dbline 1100
;        p |= BIT2;
	ori R20,4
	xjmp L76
L75:
	.dbline 1102
;    else 
;        p &= ~BIT2;
	andi R20,251
L76:
	.dbline 1103
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1105
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1107
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1109
; 
;    if (b & BIT2)
	sbrs R16,2
	rjmp L77
X32:
	.dbline 1110
;        p |= BIT2;
	ori R20,4
	xjmp L78
L77:
	.dbline 1112
;    else 
;        p &= ~BIT2;
	andi R20,251
L78:
	.dbline 1113
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1115
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1117
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1119
; 
;    if (b & BIT1)   //Data 1
	sbrs R16,1
	rjmp L79
X33:
	.dbline 1120
;        p |= BIT2;
	ori R20,4
	xjmp L80
L79:
	.dbline 1122
;    else 
;        p &= ~BIT2;
	andi R20,251
L80:
	.dbline 1123
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1125
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1127
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1129
; 
;    if (b & BIT1)
	sbrs R16,1
	rjmp L81
X34:
	.dbline 1130
;        p |= BIT2;
	ori R20,4
	xjmp L82
L81:
	.dbline 1132
;    else 
;        p &= ~BIT2;
	andi R20,251
L82:
	.dbline 1133
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1135
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1137
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1139
; 
;    if (b & BIT0)   //Data 0
	sbrs R16,0
	rjmp L83
X35:
	.dbline 1140
;        p |= BIT2;
	ori R20,4
	xjmp L84
L83:
	.dbline 1142
;    else 
;        p &= ~BIT2;
	andi R20,251
L84:
	.dbline 1143
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1145
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1147
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1149
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L85
X36:
	.dbline 1150
;        p |= BIT2;
	ori R20,4
	xjmp L86
L85:
	.dbline 1152
;    else 
;        p &= ~BIT2;
	andi R20,251
L86:
	.dbline 1153
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1155
;  
;    PORTB = p;
	out 0x5,R20
	.dbline 1157
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1159
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L87
X37:
	.dbline 1160
;        p |= BIT2;
	ori R20,4
	xjmp L88
L87:
	.dbline 1162
;    else 
;        p |= BIT2;
	ori R20,4
L88:
	.dbline 1163
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1165
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1167
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1169
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L89
X38:
	.dbline 1170
;        p |= BIT2;
	ori R20,4
	xjmp L90
L89:
	.dbline 1172
;    else 
;        p |= BIT2;
	ori R20,4
L90:
	.dbline 1173
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1175
;    
;    PORTB = p;
	out 0x5,R20
	.dbline -2
L54:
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
	.dbline 1180
; /////////////////////////////////////////////   
; }
; /******************************************************************************/ 
; void spi_read(unsigned short *b)
; {
	.dbline 1181
;    unsigned short t = 0;
	clr R20
	clr R21
	.dbline 1183
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 1185
; 
;    SER_CLK_L_FIRST;
	in R24,0x5
	andi R24,249
	out 0x5,R24
	.dbline 1187
; 
;    NOP();
	nop
	.dbline 1188
;    NOP();
	nop
	.dbline 1189
;    NOP();
	nop
	.dbline 1191
; 
;    NOP();
	nop
	.dbline 1192
;    NOP();
	nop
	.dbline 1193
;    NOP();
	nop
	.dbline 1194
;    NOP();
	nop
	.dbline 1195
;    NOP();
	nop
	.dbline 1196
;    NOP();
	nop
	.dbline 1197
;    NOP();
	nop
	.dbline 1198
;    NOP();
	nop
	.dbline 1199
;    NOP();
	nop
	.dbline 1200
;    NOP();
	nop
	.dbline 1201
;    NOP();
	nop
	.dbline 1202
;    NOP();
	nop
	.dbline 1203
;    NOP();
	nop
	.dbline 1204
;    NOP();
	nop
	.dbline 1205
;    NOP();
	nop
	.dbline 1208
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1210
; 
;    NOP();
	nop
	.dbline 1211
;    NOP();
	nop
	.dbline 1212
;    NOP();
	nop
	.dbline 1214
; 
;    NOP();
	nop
	.dbline 1215
;    NOP();
	nop
	.dbline 1216
;    NOP();
	nop
	.dbline 1217
;    NOP();
	nop
	.dbline 1218
;    NOP();
	nop
	.dbline 1219
;    NOP();
	nop
	.dbline 1220
;    NOP();
	nop
	.dbline 1221
;    NOP();
	nop
	.dbline 1222
;    NOP();
	nop
	.dbline 1223
;    NOP();
	nop
	.dbline 1224
;    NOP();
	nop
	.dbline 1225
;    NOP();
	nop
	.dbline 1226
;    NOP();
	nop
	.dbline 1227
;    NOP();
	nop
	.dbline 1228
;    NOP();
	nop
	.dbline 1231
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L92
X39:
	.dbline 1232
;       t |= BIT7;
	ori R20,128
L92:
	.dbline 1234
; 	  
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1236
;    
;    NOP();
	nop
	.dbline 1237
;    NOP();
	nop
	.dbline 1238
;    NOP();
	nop
	.dbline 1240
; 
;    NOP();
	nop
	.dbline 1241
;    NOP();
	nop
	.dbline 1242
;    NOP();
	nop
	.dbline 1243
;    NOP();
	nop
	.dbline 1244
;    NOP();
	nop
	.dbline 1245
;    NOP();
	nop
	.dbline 1246
;    NOP();
	nop
	.dbline 1247
;    NOP();
	nop
	.dbline 1248
;    NOP();
	nop
	.dbline 1249
;    NOP();
	nop
	.dbline 1250
;    NOP();
	nop
	.dbline 1251
;    NOP();
	nop
	.dbline 1252
;    NOP();
	nop
	.dbline 1253
;    NOP();
	nop
	.dbline 1254
;    NOP();
	nop
	.dbline 1257
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1259
; 
;    NOP();
	nop
	.dbline 1260
;    NOP();
	nop
	.dbline 1261
;    NOP();
	nop
	.dbline 1263
; 
;    NOP();
	nop
	.dbline 1264
;    NOP();
	nop
	.dbline 1265
;    NOP();
	nop
	.dbline 1266
;    NOP();
	nop
	.dbline 1267
;    NOP();
	nop
	.dbline 1268
;    NOP();
	nop
	.dbline 1269
;    NOP();
	nop
	.dbline 1270
;    NOP();
	nop
	.dbline 1271
;    NOP();
	nop
	.dbline 1272
;    NOP();
	nop
	.dbline 1273
;    NOP();
	nop
	.dbline 1274
;    NOP();
	nop
	.dbline 1275
;    NOP();
	nop
	.dbline 1276
;    NOP();
	nop
	.dbline 1277
;    NOP();
	nop
	.dbline 1281
; 
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L94
X40:
	.dbline 1282
;       t |= BIT6;
	ori R20,64
L94:
	.dbline 1284
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1286
;    
;    NOP();
	nop
	.dbline 1287
;    NOP();
	nop
	.dbline 1288
;    NOP();
	nop
	.dbline 1290
; 
;    NOP();
	nop
	.dbline 1291
;    NOP();
	nop
	.dbline 1292
;    NOP();
	nop
	.dbline 1293
;    NOP();
	nop
	.dbline 1294
;    NOP();
	nop
	.dbline 1295
;    NOP();
	nop
	.dbline 1296
;    NOP();
	nop
	.dbline 1297
;    NOP();
	nop
	.dbline 1298
;    NOP();
	nop
	.dbline 1299
;    NOP();
	nop
	.dbline 1300
;    NOP();
	nop
	.dbline 1301
;    NOP();
	nop
	.dbline 1302
;    NOP();
	nop
	.dbline 1303
;    NOP();
	nop
	.dbline 1304
;    NOP();
	nop
	.dbline 1307
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1309
; 
;    NOP();
	nop
	.dbline 1310
;    NOP();
	nop
	.dbline 1311
;    NOP();
	nop
	.dbline 1313
; 
;    NOP();
	nop
	.dbline 1314
;    NOP();
	nop
	.dbline 1315
;    NOP();
	nop
	.dbline 1316
;    NOP();
	nop
	.dbline 1317
;    NOP();
	nop
	.dbline 1318
;    NOP();
	nop
	.dbline 1319
;    NOP();
	nop
	.dbline 1320
;    NOP();
	nop
	.dbline 1321
;    NOP();
	nop
	.dbline 1322
;    NOP();
	nop
	.dbline 1323
;    NOP();
	nop
	.dbline 1324
;    NOP();
	nop
	.dbline 1325
;    NOP();
	nop
	.dbline 1326
;    NOP();
	nop
	.dbline 1327
;    NOP();
	nop
	.dbline 1330
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L96
X41:
	.dbline 1331
;       t |= BIT5;
	ori R20,32
L96:
	.dbline 1333
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1335
;    
;    NOP();
	nop
	.dbline 1336
;    NOP();
	nop
	.dbline 1337
;    NOP();
	nop
	.dbline 1339
; 
;    NOP();
	nop
	.dbline 1340
;    NOP();
	nop
	.dbline 1341
;    NOP();
	nop
	.dbline 1342
;    NOP();
	nop
	.dbline 1343
;    NOP();
	nop
	.dbline 1344
;    NOP();
	nop
	.dbline 1345
;    NOP();
	nop
	.dbline 1346
;    NOP();
	nop
	.dbline 1347
;    NOP();
	nop
	.dbline 1348
;    NOP();
	nop
	.dbline 1349
;    NOP();
	nop
	.dbline 1350
;    NOP();
	nop
	.dbline 1351
;    NOP();
	nop
	.dbline 1352
;    NOP();
	nop
	.dbline 1353
;    NOP();
	nop
	.dbline 1356
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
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
	.dbline 1365
;    NOP();
	nop
	.dbline 1366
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
	.dbline 1379
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L98
X42:
	.dbline 1380
;       t |= BIT4;
	ori R20,16
L98:
	.dbline 1382
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1384
;    
;    NOP();
	nop
	.dbline 1385
;    NOP();
	nop
	.dbline 1386
;    NOP();
	nop
	.dbline 1388
; 
;    NOP();
	nop
	.dbline 1389
;    NOP();
	nop
	.dbline 1390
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
	.dbline 1402
;    NOP();
	nop
	.dbline 1405
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1407
; 
;    NOP();
	nop
	.dbline 1408
;    NOP();
	nop
	.dbline 1409
;    NOP();
	nop
	.dbline 1411
; 
;    NOP();
	nop
	.dbline 1412
;    NOP();
	nop
	.dbline 1413
;    NOP();
	nop
	.dbline 1414
;    NOP();
	nop
	.dbline 1415
;    NOP();
	nop
	.dbline 1416
;    NOP();
	nop
	.dbline 1417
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
	.dbline 1428
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L100
X43:
	.dbline 1429
;       t |= BIT3;
	ori R20,8
L100:
	.dbline 1431
; 
;    SER_CLK_L;
	cbi 0x5,1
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
	.dbline 1440
;    NOP();
	nop
	.dbline 1441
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
	.dbline 1454
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1456
; 
;    NOP();
	nop
	.dbline 1457
;    NOP();
	nop
	.dbline 1458
;    NOP();
	nop
	.dbline 1460
; 
;    NOP();
	nop
	.dbline 1461
;    NOP();
	nop
	.dbline 1462
;    NOP();
	nop
	.dbline 1463
;    NOP();
	nop
	.dbline 1464
;    NOP();
	nop
	.dbline 1465
;    NOP();
	nop
	.dbline 1466
;    NOP();
	nop
	.dbline 1467
;    NOP();
	nop
	.dbline 1468
;    NOP();
	nop
	.dbline 1469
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
	.dbline 1477
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L102
X44:
	.dbline 1478
;       t |= BIT2;
	ori R20,4
L102:
	.dbline 1480
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1482
;    
;    NOP();
	nop
	.dbline 1483
;    NOP();
	nop
	.dbline 1484
;    NOP();
	nop
	.dbline 1486
; 
;    NOP();
	nop
	.dbline 1487
;    NOP();
	nop
	.dbline 1488
;    NOP();
	nop
	.dbline 1489
;    NOP();
	nop
	.dbline 1490
;    NOP();
	nop
	.dbline 1491
;    NOP();
	nop
	.dbline 1492
;    NOP();
	nop
	.dbline 1493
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
	.dbline 1503
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1505
; 
;    NOP();
	nop
	.dbline 1506
;    NOP();
	nop
	.dbline 1507
;    NOP();
	nop
	.dbline 1509
; 
;    NOP();
	nop
	.dbline 1510
;    NOP();
	nop
	.dbline 1511
;    NOP();
	nop
	.dbline 1512
;    NOP();
	nop
	.dbline 1513
;    NOP();
	nop
	.dbline 1514
;    NOP();
	nop
	.dbline 1515
;    NOP();
	nop
	.dbline 1516
;    NOP();
	nop
	.dbline 1517
;    NOP();
	nop
	.dbline 1518
;    NOP();
	nop
	.dbline 1519
;    NOP();
	nop
	.dbline 1520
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
	.dbline 1526
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L104
X45:
	.dbline 1527
;       t |= BIT1;
	ori R20,2
L104:
	.dbline 1529
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1531
;    
;    NOP();
	nop
	.dbline 1532
;    NOP();
	nop
	.dbline 1533
;    NOP();
	nop
	.dbline 1535
; 
;    NOP();
	nop
	.dbline 1536
;    NOP();
	nop
	.dbline 1537
;    NOP();
	nop
	.dbline 1538
;    NOP();
	nop
	.dbline 1539
;    NOP();
	nop
	.dbline 1540
;    NOP();
	nop
	.dbline 1541
;    NOP();
	nop
	.dbline 1542
;    NOP();
	nop
	.dbline 1543
;    NOP();
	nop
	.dbline 1544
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
	.dbline 1552
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1554
; 
;    NOP();
	nop
	.dbline 1555
;    NOP();
	nop
	.dbline 1556
;    NOP();
	nop
	.dbline 1558
; 
;    NOP();
	nop
	.dbline 1559
;    NOP();
	nop
	.dbline 1560
;    NOP();
	nop
	.dbline 1561
;    NOP();
	nop
	.dbline 1562
;    NOP();
	nop
	.dbline 1563
;    NOP();
	nop
	.dbline 1564
;    NOP();
	nop
	.dbline 1565
;    NOP();
	nop
	.dbline 1566
;    NOP();
	nop
	.dbline 1567
;    NOP();
	nop
	.dbline 1568
;    NOP();
	nop
	.dbline 1569
;    NOP();
	nop
	.dbline 1570
;    NOP();
	nop
	.dbline 1571
;    NOP();
	nop
	.dbline 1572
;    NOP();
	nop
	.dbline 1575
; 
; 
;    if (SER_DATA_IN)
	sbis 0x6,2
	rjmp L106
X46:
	.dbline 1576
;       t |= BIT0;
	ori R20,1
L106:
	.dbline 1578
;    
;    SER_DATA_OUT_1;
	sbi 0x5,2
	.dbline 1580
; 
; 	*b = t;
	movw R30,R16
	std z+1,R21
	std z+0,R20
	.dbline -2
L91:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r t 20 s
	.dbsym r b 16 ps
	.dbend
	.dbfunc e spi_read_fast _spi_read_fast fV
;              t -> R20,R21
;              b -> R16,R17
	.even
_spi_read_fast::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 1584
; }
; /******************************************************************************/ 
; void spi_read_fast(unsigned short *b)
; {
	.dbline 1585
;    unsigned short t = 0;
	clr R20
	clr R21
	.dbline 1587
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 1589
; 
;    SER_CLK_L_FIRST;
	in R24,0x5
	andi R24,249
	out 0x5,R24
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
	.dbline 1600
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1602
; 
;    NOP();
	nop
	.dbline 1603
;    NOP();
	nop
	.dbline 1604
;    NOP();
	nop
	.dbline 1606
; 
;    NOP();
	nop
	.dbline 1607
;    NOP();
	nop
	.dbline 1608
;    NOP();
	nop
	.dbline 1610
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1612
; 
;    if (SER_DATA_IN) //data7
	sbis 0x6,2
	rjmp L109
X47:
	.dbline 1613
;       t |= BIT7;
	ori R20,128
L109:
	.dbline 1616
; 	  
;    
;    NOP();
	nop
	.dbline 1617
;    NOP();
	nop
	.dbline 1618
;    NOP();
	nop
	.dbline 1620
; 
;    SER_CLK_H;
	sbi 0x5,1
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
	.dbline 1626
; 
;    NOP();
	nop
	.dbline 1627
;    NOP();
	nop
	.dbline 1628
;    NOP();
	nop
	.dbline 1630
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1632
;    
;    if (SER_DATA_IN) //Data 6
	sbis 0x6,2
	rjmp L111
X48:
	.dbline 1633
;       t |= BIT6;
	ori R20,64
L111:
	.dbline 1635
; 
;    NOP();
	nop
	.dbline 1636
;    NOP();
	nop
	.dbline 1637
;    NOP();
	nop
	.dbline 1639
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1641
; 
;    NOP();
	nop
	.dbline 1642
;    NOP();
	nop
	.dbline 1643
;    NOP();
	nop
	.dbline 1645
; 
;    NOP();
	nop
	.dbline 1646
;    NOP();
	nop
	.dbline 1647
;    NOP();
	nop
	.dbline 1649
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1651
;    
;    if (SER_DATA_IN) //Data 5
	sbis 0x6,2
	rjmp L113
X49:
	.dbline 1652
;       t |= BIT5;
	ori R20,32
L113:
	.dbline 1654
; 
;    NOP();
	nop
	.dbline 1655
;    NOP();
	nop
	.dbline 1656
;    NOP();
	nop
	.dbline 1658
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1660
; 
;    NOP();
	nop
	.dbline 1661
;    NOP();
	nop
	.dbline 1662
;    NOP();
	nop
	.dbline 1664
; 
;    NOP();
	nop
	.dbline 1665
;    NOP();
	nop
	.dbline 1666
;    NOP();
	nop
	.dbline 1668
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1670
;    
;    if (SER_DATA_IN) //Data 4
	sbis 0x6,2
	rjmp L115
X50:
	.dbline 1671
;       t |= BIT4;
	ori R20,16
L115:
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
	.dbline 1677
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1679
; 
;    NOP();
	nop
	.dbline 1680
;    NOP();
	nop
	.dbline 1681
;    NOP();
	nop
	.dbline 1683
; 
;    NOP();
	nop
	.dbline 1684
;    NOP();
	nop
	.dbline 1685
;    NOP();
	nop
	.dbline 1687
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1689
;    
;    if (SER_DATA_IN) //Data 3
	sbis 0x6,2
	rjmp L117
X51:
	.dbline 1690
;       t |= BIT3;
	ori R20,8
L117:
	.dbline 1692
; 
;    NOP();
	nop
	.dbline 1693
;    NOP();
	nop
	.dbline 1694
;    NOP();
	nop
	.dbline 1696
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1698
; 
;    NOP();
	nop
	.dbline 1699
;    NOP();
	nop
	.dbline 1700
;    NOP();
	nop
	.dbline 1702
; 
;    NOP();
	nop
	.dbline 1703
;    NOP();
	nop
	.dbline 1704
;    NOP();
	nop
	.dbline 1706
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1708
;    
;    if (SER_DATA_IN) //Data 2
	sbis 0x6,2
	rjmp L119
X52:
	.dbline 1709
;       t |= BIT2;
	ori R20,4
L119:
	.dbline 1711
; 
;    NOP();
	nop
	.dbline 1712
;    NOP();
	nop
	.dbline 1713
;    NOP();
	nop
	.dbline 1715
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1717
; 
;    NOP();
	nop
	.dbline 1718
;    NOP();
	nop
	.dbline 1719
;    NOP();
	nop
	.dbline 1721
; 
;    NOP();
	nop
	.dbline 1722
;    NOP();
	nop
	.dbline 1723
;    NOP();
	nop
	.dbline 1725
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1727
;    
;    if (SER_DATA_IN) //Data 1
	sbis 0x6,2
	rjmp L121
X53:
	.dbline 1728
;       t |= BIT1;
	ori R20,2
L121:
	.dbline 1730
; 
;    NOP();
	nop
	.dbline 1731
;    NOP();
	nop
	.dbline 1732
;    NOP();
	nop
	.dbline 1734
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1736
; 
;    NOP();
	nop
	.dbline 1737
;    NOP();
	nop
	.dbline 1738
;    NOP();
	nop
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
;    SER_DATA_OUT_1;
	sbi 0x5,2
	.dbline 1746
; 
;    if (SER_DATA_IN) //Data 0
	sbis 0x6,2
	rjmp L123
X54:
	.dbline 1747
;       t |= BIT0;
	ori R20,1
L123:
	.dbline 1749
; 
; 	*b = t;
	movw R30,R16
	std z+1,R21
	std z+0,R20
	.dbline -2
L108:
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
	.dbline 1753
; }
; /******************************************************************************/ 
; void spi_drv_writebytes(unsigned char *buff, unsigned short len)
; {
	.dbline 1754
; 	unsigned short i, d=0;
	clr R10
	clr R11
	.dbline 1756
; 
; 	for(i=0;i<len;i++)
	clr R20
	clr R21
	xjmp L129
L126:
	.dbline 1757
; 	{
	.dbline 1758
; 		WDR();
	wdr
	.dbline 1760
; #ifdef SLOW_COM		
; 		spi_selectChip();
	xcall _spi_selectChip
	.dbline 1761
; 		spi_write(buff[i]);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	xcall _spi_write
	.dbline 1762
; 		spi_unselectChip();
	xcall _spi_unselectChip
	.dbline 1770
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
	.dbline 1771
; 	}
L127:
	.dbline 1756
	subi R20,255  ; offset = 1
	sbci R21,255
L129:
	.dbline 1756
	cp R20,R14
	cpc R21,R15
	brlo L126
X55:
	.dbline 1772
; 	i=0;
	clr R20
	clr R21
	.dbline -2
L125:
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
	.dbline 1776
; }
; /******************************************************************************/ 
; void spi_drv_readbytes(unsigned char *buff, unsigned short len)
; {
	.dbline 1778
; 	unsigned short i, d;
; 	unsigned short dummy_data = 0x00;
	clr R14
	clr R15
	.dbline 1780
; 	
; 	for(i=0;i<len;i++)
	clr R20
	clr R21
	xjmp L134
L131:
	.dbline 1781
; 	{
	.dbline 1782
; 		WDR();
	wdr
	.dbline 1784
; #ifdef SLOW_COM
; 		spi_selectChip();
	xcall _spi_selectChip
	.dbline 1785
; 		spi_read(&d);
	movw R16,R28
	xcall _spi_read
	.dbline 1786
; 		spi_unselectChip();
	xcall _spi_unselectChip
	.dbline 1793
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
	.dbline 1794
; 	}
L132:
	.dbline 1780
	subi R20,255  ; offset = 1
	sbci R21,255
L134:
	.dbline 1780
	cp R20,R12
	cpc R21,R13
	brlo L131
X56:
	.dbline 1795
;     i = i++;
	movw R2,R20
	subi R20,255  ; offset = 1
	sbci R21,255
	movw R20,R2
	.dbline -2
L130:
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
	.dbline 1799
; }
; /******************************************************************************/ 
; static BOOL Master_Transfer (void)
; {
	.dbline 1800
;     BOOL valid = FALSE;
	clr R20
	clr R21
	.dbline 1802
;     unsigned char boardtype;
; 	int i=0;
	.dbline 1808
; #ifdef FAST_COM
; 	int timeout = 256;
; #endif
; 
; #ifdef SLOW_COM
;     int timeout = 1024;
	ldi R22,1024
	ldi R23,4
	.dbline 1811
; #endif		
; 
;     spi_drv_writebytes(spi_data, CMD_BUFFER_SIZE);
	ldi R18,256
	ldi R19,1
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _spi_drv_writebytes
	.dbline 1812
;     boardtype = spi_data[2];
	lds R10,_spi_data+2
	.dbline 1818
;     
; #ifdef FAST_COM
; 	wait2(5000);
; #endif
; #ifdef SLOW_COM	
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	.dbline 1819
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	.dbline 1820
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	xjmp L138
L137:
	.dbline 1824
; #endif
; 	
; 	while(1)
; 	{
	.dbline 1825
; 	 	spi_drv_readbytes(&spi_data[0], 1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _spi_drv_readbytes
	.dbline 1826
; 		if(spi_data[0] == SLASH_CHAR)
	lds R24,_spi_data
	cpi R24,47
	brne L140
X57:
	.dbline 1827
; 			break;
	xjmp L139
L140:
	.dbline 1829
; 			
; 		if(spi_data[0] == CARRIAGE_RETURN)
	lds R24,_spi_data
	cpi R24,13
	brne L142
X58:
	.dbline 1830
; 			return FALSE;
	clr R16
	clr R17
	xjmp L135
L142:
	.dbline 1832
; 			
; 		if(--timeout == 0)
	movw R24,R22
	sbiw R24,1
	movw R22,R24
	cpi R22,0
	cpc R22,R23
	brne L144
X59:
	.dbline 1833
; 			return FALSE;
	clr R16
	clr R17
	xjmp L135
L144:
	.dbline 1835
; 			
; 		WDR();
	wdr
	.dbline 1836
; 	}
L138:
	.dbline 1823
	xjmp L137
L139:
	.dbline 1838
; 	
; 	spi_drv_readbytes(&spi_data[1], CMD_BUFFER_SIZE-1);
	ldi R18,255
	ldi R19,0
	ldi R16,<_spi_data+1
	ldi R17,>_spi_data+1
	xcall _spi_drv_readbytes
	.dbline 1840
; 
; 	valid = TRUE;
	ldi R20,1
	ldi R21,0
	.dbline 1842
; 
;     return valid;
	movw R16,R20
	.dbline -2
L135:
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
	.dbline 1846
; }
; /******************************************************************************/ 
; unsigned char CalcCheckSum(unsigned char *binary_buf, int size)
; {
	.dbline 1847
; 	long acc = 0xAA;			/* Prime the accumulator */
	ldi R20,170
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1848
; 	for( ; size>0; size -= 1)		/* Accumulate the sum */
	xjmp L151
L148:
	.dbline 1849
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
L149:
	.dbline 1848
	subi R18,1
	sbci R19,0
L151:
	.dbline 1848
	clr R2
	clr R3
	cp R2,R18
	cpc R3,R19
	brlt L148
X60:
	xjmp L153
L152:
	.dbline 1852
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
L153:
	.dbline 1851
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
	brlt L152
X61:
	.dbline 1854
; 
; 	return  ~(unsigned char)acc;	/* Return the sum */
	mov R16,R2
	com R16
	.dbline -2
L147:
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
	.dbline 1862
; }
; /******************************************************************************/ 
; void Build_Master_write_message (unsigned char opcode, //opcode for the command
; 							  unsigned char n_boardtype,	//board type
;                               unsigned char msg_length,	//length of the completed packet.
;                               unsigned char data_length,	//length of the cmd_data buffer
;                               unsigned char *cmd_data)		//command specific data
; {
	.dbline 1866
; 
;     int i;
; 
;     for (i=0; i<CMD_BUFFER_SIZE; i++)
	clr R20
	clr R21
L156:
	.dbline 1867
; 	   spi_data[i] = 0x00;
	ldi R24,<_spi_data
	ldi R25,>_spi_data
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
L157:
	.dbline 1866
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 1866
	cpi R20,0
	ldi R30,1
	cpc R21,R30
	brlt L156
X62:
	.dbline 1869
; 	    
; 	spi_data[0] = SLASH_CHAR;
	ldi R24,47
	sts _spi_data,R24
	.dbline 1870
;     spi_data[1] = MSG_HDR;
	ldi R24,240
	sts _spi_data+1,R24
	.dbline 1871
;     spi_data[2] = n_boardtype;
	sts _spi_data+2,R14
	.dbline 1873
; 		
; 	spi_data[3] = opcode;
	sts _spi_data+3,R12
	.dbline 1875
; 
; 	for (i=0;i<data_length; i++)
	clr R20
	clr R21
	xjmp L166
L163:
	.dbline 1876
;     {
	.dbline 1877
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
	.dbline 1878
;     }
L164:
	.dbline 1875
	subi R20,255  ; offset = 1
	sbci R21,255
L166:
	.dbline 1875
	ldd R2,y+10
	clr R3
	cp R20,R2
	cpc R21,R3
	brlt L163
X63:
	.dbline 1879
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
	.dbline 1880
; 	spi_data[msg_length-1] = CARRIAGE_RETURN;
	ldi R24,<_spi_data-1
	ldi R25,>_spi_data-1
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,13
	std z+0,R24
	.dbline 1881
; 	spi_tx_len = msg_length;
	sts _spi_tx_len,R10
	.dbline -2
L155:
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
	.dbline 1886
; }
; 
; /******************************************************************************/
; BOOL Get_ModelNumber (unsigned char boardtype, unsigned short* modnum)
; {
	.dbline 1887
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
	.dbline 1893
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L171
X64:
	.dbline 1894
;     {
	.dbline 1895
; 		*modnum =  Bytes_to_Integer(RETURN_DATA,2);
	ldi R18,2
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+1,R17
	std z+0,R16
	.dbline 1896
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L170
L171:
	.dbline 1899
;     } 
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L170:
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
	.dbline 1903
; }
; /******************************************************************************/
; BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum)
; {
	.dbline 1904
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
	.dbline 1910
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L175
X65:
	.dbline 1911
;     {
	.dbline 1912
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
	.dbline 1913
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L174
L175:
	.dbline 1916
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L174:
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
	.dbline 1920
; }
; /******************************************************************************/
; BOOL Get_HardwareREV (unsigned char boardtype, unsigned int* hardrev)
; {
	.dbline 1921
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
	.dbline 1927
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L179
X66:
	.dbline 1928
;     {
	.dbline 1929
; 		*hardrev =  Bytes_to_Integer(RETURN_DATA,2);
	ldi R18,2
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+1,R17
	std z+0,R16
	.dbline 1930
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L178
L179:
	.dbline 1933
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L178:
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
	.dbline 1937
; }
; /******************************************************************************/
; BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev)
; {
	.dbline 1938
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
	.dbline 1944
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L183
X67:
	.dbline 1945
;     {
	.dbline 1946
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
	.dbline 1947
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L182
L183:
	.dbline 1950
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L182:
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
	.dbline 1954
; }
; /******************************************************************************/
; BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg)
; {
	.dbline 1955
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
	.dbline 1961
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L187
X68:
	.dbline 1962
;     {
	.dbline 1963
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
	.dbline 1964
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L186
L187:
	.dbline 1967
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L186:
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
	.dbline 1971
; }
; /******************************************************************************/
; BOOL Set_OutputMode (unsigned char boardtype, unsigned long output)
; {
	.dbline 1974
; 	unsigned char data_buffer[4];
; 
; 	data_buffer[0] = output;      
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	std y+6,R2
	.dbline 1975
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 1976
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 1977
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 1979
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
	.dbline 1985
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L190:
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
	.dbline 1989
; }
; /******************************************************************************/
; BOOL Get_OutputMode (unsigned char boardtype, unsigned long* output)
; {
	.dbline 1990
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
	.dbline 1996
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L195
X69:
	.dbline 1997
;     {
	.dbline 1998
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
	.dbline 1999
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L194
L195:
	.dbline 2002
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L194:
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
	.dbline 2006
; }
; /******************************************************************************/
; BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe)
; {
	.dbline 2009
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
	.dbline 2010
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2011
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2012
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2014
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
	.dbline 2020
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L198:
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
	.dbline 2024
; }
; /******************************************************************************/
; BOOL Get_LfeMode (unsigned char boardtype, float* lfe)
; {
	.dbline 2025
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
	.dbline 2031
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L203
X70:
	.dbline 2032
;     {
	.dbline 2033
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
	.dbline 2034
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L202
L203:
	.dbline 2037
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L202:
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
	.dbline 2041
; }
; /******************************************************************************/
; BOOL Set_MMR_UM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
; {
	.dbline 2044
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
	brne L207
X71:
	.dbline 2045
; 	   data_buffer[0] = 0;
	clr R2
	std y+6,R2
	xjmp L208
L207:
	.dbline 2046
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
	brne L209
X72:
	.dbline 2047
; 	   data_buffer[0] = 60;   
	ldi R24,60
	std y+6,R24
	xjmp L210
L209:
	.dbline 2048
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
	brne L211
X73:
	.dbline 2049
; 	   data_buffer[0] = 80;   
	ldi R24,80
	std y+6,R24
	xjmp L212
L211:
	.dbline 2050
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
	brne L213
X74:
	.dbline 2051
; 	   data_buffer[0] = 100;   
	ldi R24,100
	std y+6,R24
	xjmp L214
L213:
	.dbline 2052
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
	brne L215
X75:
	.dbline 2053
; 	   data_buffer[0] = 120;   
	ldi R24,120
	std y+6,R24
	xjmp L216
L215:
	.dbline 2054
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
	brne L217
X76:
	.dbline 2055
; 	   data_buffer[0] = 140;   
	ldi R24,140
	std y+6,R24
L217:
L216:
L214:
L212:
L210:
L208:
	.dbline 2056
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2057
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2058
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2060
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
	.dbline 2066
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L206:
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
	.dbline 2070
; }
; /******************************************************************************/
; BOOL Set_MMR_DM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
; {
	.dbline 2073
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
	brne L223
X77:
	.dbline 2074
; 	   data_buffer[0] = 0;
	clr R2
	std y+6,R2
	xjmp L224
L223:
	.dbline 2075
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
	brne L225
X78:
	.dbline 2076
; 	   data_buffer[0] = 60;   
	ldi R24,60
	std y+6,R24
	xjmp L226
L225:
	.dbline 2077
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
	brne L227
X79:
	.dbline 2078
; 	   data_buffer[0] = 80;   
	ldi R24,80
	std y+6,R24
	xjmp L228
L227:
	.dbline 2079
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
	brne L229
X80:
	.dbline 2080
; 	   data_buffer[0] = 100;   
	ldi R24,100
	std y+6,R24
	xjmp L230
L229:
	.dbline 2081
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
	brne L231
X81:
	.dbline 2082
; 	   data_buffer[0] = 120;   
	ldi R24,120
	std y+6,R24
	xjmp L232
L231:
	.dbline 2083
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
	brne L233
X82:
	.dbline 2084
; 	   data_buffer[0] = 140;   
	ldi R24,140
	std y+6,R24
L233:
L232:
L230:
L228:
L226:
L224:
	.dbline 2085
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2086
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2087
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2089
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
	.dbline 2095
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L222:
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
	.dbline 2099
; }
; /******************************************************************************/
; BOOL Set_InputSource(unsigned char boardtype, unsigned long input_source)
; {
	.dbline 2102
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
	.dbline 2103
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2104
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2105
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2107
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
	.dbline 2113
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L238:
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
	.dbline 2117
; }
; /******************************************************************************/
; BOOL Get_MMR_Mode(unsigned char boardtype, unsigned long* mode)
; {
	.dbline 2118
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
	.dbline 2124
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L243
X83:
	.dbline 2125
;     {
	.dbline 2126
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
	.dbline 2127
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L242
L243:
	.dbline 2130
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L242:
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
	.dbline 2134
; }
; /******************************************************************************/
; BOOL Set_NLC_Preset(unsigned char boardtype, unsigned long preset)
; {
	.dbline 2137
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
	.dbline 2138
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2139
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2140
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2142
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
	.dbline 2148
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L246:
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
	.dbline 2152
; }
; /******************************************************************************/
; BOOL Set_NLC_OutMode(unsigned char boardtype, unsigned long mode)
; {
	.dbline 2155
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
	.dbline 2156
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2157
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2158
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2160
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
	.dbline 2166
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L250:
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
	.dbline 2170
; }
; /******************************************************************************/
; BOOL Get_NLC_TargetLevel (unsigned char boardtype, unsigned char preset, unsigned long* target)
; {
	.dbline 2173
;    unsigned char data_buffer[4];
;    
;    data_buffer[0] = preset;
	std y+6,R14
	.dbline 2174
;    data_buffer[1] = 0x00;
	clr R2
	std y+7,R2
	.dbline 2175
;    data_buffer[2] = 0x00;
	std y+8,R2
	.dbline 2176
;    data_buffer[3] = 0x00;
	std y+9,R2
	.dbline 2178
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
	.dbline 2184
;                 	  		boardtype,
;                             10,
;                             4,
;                             &data_buffer[0]);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L258
X84:
	.dbline 2185
;     {
	.dbline 2186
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
	.dbline 2187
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
	.dbline 2188
; 		return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L254
L258:
	.dbline 2191
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L254:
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
	.dbline 2195
; }
; /******************************************************************************/
; BOOL Set_NLC_TargetLevel(unsigned char boardtype, unsigned char preset, long target)
; {
	.dbline 2198
;    unsigned char data_buffer[8];
;    
;    data_buffer[0] = preset;
	std y+6,R12
	.dbline 2199
;    data_buffer[1] = 0x00;
	clr R2
	std y+7,R2
	.dbline 2200
;    data_buffer[2] = 0x00;
	std y+8,R2
	.dbline 2201
;    data_buffer[3] = 0x00;
	std y+9,R2
	.dbline 2203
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
	.dbline 2205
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
	.dbline 2206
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
	.dbline 2207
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
	.dbline 2208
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
	.dbline 2225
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
	.dbline 2231
; 							boardtype,
; 							14,
; 							8,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L262:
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
	.dbline 2235
; }
; /******************************************************************************/
; BOOL Get_NLC_Preset (unsigned char boardtype, unsigned char *preset)
; {
	.dbline 2236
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
	.dbline 2242
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L271
X85:
	.dbline 2243
;     {
	.dbline 2244
; 		*preset =  Bytes_to_Integer(RETURN_DATA,1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	.dbline 2245
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L270
L271:
	.dbline 2248
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L270:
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
	.dbline 2252
; }
; /******************************************************************************/
; BOOL Get_NLC_OutMode (unsigned char boardtype, unsigned char *mode)
; {
	.dbline 2253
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
	.dbline 2259
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L275
X86:
	.dbline 2260
;     {
	.dbline 2261
; 		*mode =  Bytes_to_Integer(RETURN_DATA,1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	.dbline 2262
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L274
L275:
	.dbline 2265
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L274:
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
	.dbline 2400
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
	.dbline 2408
;    unsigned char data_buffer[44];
;    int tempInt;
;    float tempFloat;
;    int i;
;    unsigned char *pf;
;    
;    //1st 4 bytes - Correction Ratio
;    tempFloat = getNlcUserCorrectionRatio();
	xcall _getNlcUserCorrectionRatio
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2409
;    tempFloat /= 100;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L279
	ldi R17,>L279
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
	.dbline 2410
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2411
;    data_buffer[0] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+6,R2
	.dbline 2412
;    data_buffer[1] = pf[1];
	ldd R2,z+1
	std y+7,R2
	.dbline 2413
;    data_buffer[2] = pf[2];
	ldd R2,z+2
	std y+8,R2
	.dbline 2414
;    data_buffer[3] = pf[3];
	ldd R2,z+3
	std y+9,R2
	.dbline 2417
; 	  
;    //2nd 4 bytes - Upper Threshold
;    tempInt = getNlcUserUpperThreshold();
	xcall _getNlcUserUpperThreshold
	movw R22,R16
	.dbline 2418
;    data_buffer[4] = tempInt;
	std y+10,R22
	.dbline 2419
;    data_buffer[5] = 0;
	clr R2
	std y+11,R2
	.dbline 2420
;    data_buffer[6] = 0;
	std y+12,R2
	.dbline 2421
;    data_buffer[7] = 0;
	std y+13,R2
	.dbline 2424
;    
;    //3rd 4 bytes - Lower Threshold
;    tempInt = getNlcUserLowerThreshold();
	xcall _getNlcUserLowerThreshold
	movw R12,R16
	movw R22,R12
	.dbline 2425
;    data_buffer[8] = tempInt;
	std y+14,R22
	.dbline 2426
;    data_buffer[9] = 0;
	clr R2
	std y+15,R2
	.dbline 2427
;    data_buffer[10] = 0;
	std y+16,R2
	.dbline 2428
;    data_buffer[11] = 0;
	std y+17,R2
	.dbline 2431
;    
;    //4th 4 bytes - Dead Band
;    tempFloat = getNlcUserDeadBand();
	xcall _getNlcUserDeadBand
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2432
;    tempFloat /= 2;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L291
	ldi R17,>L291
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
	.dbline 2433
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2434
;    data_buffer[12] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+18,R2
	.dbline 2435
;    data_buffer[13] = pf[1];
	ldd R2,z+1
	std y+19,R2
	.dbline 2436
;    data_buffer[14] = pf[2];
	ldd R2,z+2
	std y+20,R2
	.dbline 2437
;    data_buffer[15] = pf[3];
	ldd R2,z+3
	std y+21,R2
	.dbline 2440
;    
;    //5th 4 bytes - Noise Floor
;    tempInt = getNlcUserNoiseFloor();
	xcall _getNlcUserNoiseFloor
	movw R12,R16
	movw R22,R12
	.dbline 2441
;    tempInt -= 80;
	subi R22,80
	sbci R23,0
	.dbline 2442
;    data_buffer[16] = tempInt;
	std y+22,R22
	.dbline 2443
;    data_buffer[17] = 0xFF;
	ldi R24,255
	std y+23,R24
	.dbline 2444
;    data_buffer[18] = 0xFF;
	std y+24,R24
	.dbline 2445
;    data_buffer[19] = 0xFF;
	std y+25,R24
	.dbline 2448
;    
;    //6th 4 bytes - Attack/Rise
;    tempInt = getNlcUserAttackRise();
	xcall _getNlcUserAttackRise
	movw R12,R16
	movw R22,R12
	.dbline 2449
;    data_buffer[20] = tempInt;
	std y+26,R22
	.dbline 2450
;    data_buffer[21] = 0;
	clr R2
	std y+27,R2
	.dbline 2451
;    data_buffer[22] = 0;
	std y+28,R2
	.dbline 2452
;    data_buffer[23] = 0;
	std y+29,R2
	.dbline 2455
;    
;    //7th 4 bytes - Release/Fall
;    tempInt = getNlcUserReleaseFall();
	xcall _getNlcUserReleaseFall
	movw R12,R16
	movw R22,R12
	.dbline 2456
;    data_buffer[24] = (tempInt & 0x00FF);
	movw R24,R22
	andi R25,0
	std y+30,R24
	.dbline 2457
;    data_buffer[25] = (tempInt & 0xFF00) >> 8;
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std y+31,R2
	.dbline 2458
;    data_buffer[26] = 0;
	clr R2
	std y+32,R2
	.dbline 2459
;    data_buffer[27] = 0;
	std y+33,R2
	.dbline 2462
;    
;    //8th 4 bytes - Frequency Shaping
;    tempFloat = getNlcUserFrequencyShaping();
	xcall _getNlcUserFrequencyShaping
	xcall int2fp
	std y+50,R16
	std y+51,R17
	std y+52,R18
	std y+53,R19
	.dbline 2463
;    tempFloat /= 100;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L279
	ldi R17,>L279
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
	.dbline 2464
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2465
;    data_buffer[28] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+34,R2
	.dbline 2466
;    data_buffer[29] = pf[1];
	ldd R2,z+1
	std y+35,R2
	.dbline 2467
;    data_buffer[30] = pf[2];
	ldd R2,z+2
	std y+36,R2
	.dbline 2468
;    data_buffer[31] = pf[3];
	ldd R2,z+3
	std y+37,R2
	.dbline 2471
;    
;    //9th 4 bytes - Compressor Threshold
;    tempInt = getNlcUserCompressorThreshold();
	xcall _getNlcUserCompressorThreshold
	movw R12,R16
	movw R22,R12
	.dbline 2472
;    data_buffer[32] = tempInt;
	std y+38,R22
	.dbline 2473
;    data_buffer[33] = 0;
	clr R2
	std y+39,R2
	.dbline 2474
;    data_buffer[34] = 0;
	std y+40,R2
	.dbline 2475
;    data_buffer[35] = 0;
	std y+41,R2
	.dbline 2478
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
	.dbline 2479
;    tempFloat /= 100;
	ldd R2,y+50
	ldd R3,y+51
	ldd R4,y+52
	ldd R5,y+53
	ldi R16,<L279
	ldi R17,>L279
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
	.dbline 2480
;    pf = (unsigned char *)&tempFloat;
	movw R20,R28
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 2481
;    data_buffer[36] = pf[0];
	movw R30,R20
	ldd R2,z+0
	std y+42,R2
	.dbline 2482
;    data_buffer[37] = pf[1];
	ldd R2,z+1
	std y+43,R2
	.dbline 2483
;    data_buffer[38] = pf[2];
	ldd R2,z+2
	std y+44,R2
	.dbline 2484
;    data_buffer[39] = pf[3];
	adiw R30,3
	ldd R2,z+0
	std y+45,R2
	.dbline 2487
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
	.dbline 2488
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
	.dbline 2489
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
	.dbline 2490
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
	.dbline 2491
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
	.dbline 2508
; 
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
	.dbline 2514
; 							boardtype,
; 							50,
; 							44,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	movw R10,R16
	.dbline -2
L278:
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
	.dbline 2519
; }
; #endif
; /******************************************************************************/
; BOOL Set_EnableFinalLimitter(unsigned char boardtype, unsigned char b_enable)
; {
	.dbline 2522
;    unsigned char data_buffer;
; 
;    data_buffer = b_enable;
	std y+6,R12
	.dbline 2524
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
	.dbline 2530
; 							boardtype,
; 							7,
; 							1,
; 							&data_buffer);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L324:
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
	.dbline 2534
; }
; /******************************************************************************/
; BOOL Get_NLC_InShortAvg (unsigned char boardtype, float *shrtavg)
; {
	.dbline 2535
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
	.dbline 2541
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L326
X87:
	.dbline 2542
;     {
	.dbline 2543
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
	.dbline 2544
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L325
L326:
	.dbline 2547
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L325:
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
	.dbline 2551
; }
; /******************************************************************************/
; BOOL Get_NLC_InTruePeak (unsigned char boardtype, float *truepeak)
; {
	.dbline 2552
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
	.dbline 2558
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
X88:
	.dbline 2559
;     {
	.dbline 2560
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
	.dbline 2561
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L329
L330:
	.dbline 2564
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
	.dbline 2568
; }
; /******************************************************************************/
; BOOL Get_NLC_OutShortAvg (unsigned char boardtype, float *shrtavg)
; {
	.dbline 2569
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
	.dbline 2575
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L334
X89:
	.dbline 2576
;     {
	.dbline 2577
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
	.dbline 2578
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L333
L334:
	.dbline 2581
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L333:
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
	.dbline 2585
; }
; /******************************************************************************/
; BOOL Get_NLC_OutTruePeak (unsigned char boardtype, float *truepeak)
; {
	.dbline 2586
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
	.dbline 2592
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
X90:
	.dbline 2593
;     {
	.dbline 2594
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
	.dbline 2595
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L337
L338:
	.dbline 2598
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
	.dbline 2603
; }
; /******************************************************************************/
; /******************************************************************************/
; BOOL Get_NLC_OutCorrection (unsigned char boardtype, float *ratio)
; {
	.dbline 2604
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
	.dbline 2610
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
X91:
	.dbline 2611
;     {
	.dbline 2612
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
	.dbline 2613
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L341
L342:
	.dbline 2616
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
	.dbline 2620
; }
; /******************************************************************************/
; BOOL Get_NLC_OutCompression (unsigned char boardtype, float *ratio)
; {
	.dbline 2621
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
	.dbline 2627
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
X92:
	.dbline 2628
;     {
	.dbline 2629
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
	.dbline 2630
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L345
L346:
	.dbline 2633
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
	.dbline 2637
; }
; /******************************************************************************/
; BOOL Set_OutputLimiter(unsigned char boardtype, unsigned long limiter)
; {
	.dbline 2640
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
	.dbline 2642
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
	.dbline 2648
; 							boardtype,
; 							7,
; 							1,
; 							&data_buffer);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L349:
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
	.dbline 2652
; }
; /******************************************************************************/
; BOOL Set_MM_EnableMultiFinalLimiter(unsigned char boardtype, unsigned char b_enable)
; {
	.dbline 2655
;  	unsigned char data_buffer;
; 
; 	data_buffer = b_enable;
	std y+6,R12
	.dbline 2657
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
	.dbline 2663
; 							boardtype,
; 							7,
; 							1,
; 							&data_buffer);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L350:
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
	.dbline 2671
; }
; /******************************************************************************/
; BOOL NLC_GetUserPresetParams(unsigned char boardtype) 
; 
; /*float *target_Ratio, long *upperLoudnessThresh_dB, long *lowerLoudnessThresh_dB,
; 	 					float *freezeWindow_dB, long *quietThreshold_dBEq, long *attack_msec, long *release_msec, 
; 						float *loudnessShaping, long *compressorThresh_dB, float *compressor_Ratio, long *target_level)*/
; {
	.dbline 2675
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
	.dbline 2680
; 							boardtype,
; 							6,
; 							0,
; 						    (void *)0);
; 	if(Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	brne X94
	xjmp L352
X94:
X93:
	.dbline 2681
; 	{
	.dbline 2682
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
	.dbline 2683
; 		tempFloat *= 100;
	ldi R16,<L279
	ldi R17,>L279
	xcall elpm32
	movw R24,R28
	adiw R24,6
	st -y,R25
	st -y,R24
	xcall fpmule1
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 2684
; 		cprintf("Correction Ratio = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L355
	ldi R17,>L355
	xcall _cprintf
	.dbline 2686
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+4,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+4
	ldi R17,>_spi_data+4+4
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2687
; 		cprintf("Upper Threshold = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L358
	ldi R17,>L358
	xcall _cprintf
	.dbline 2689
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+8,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+8
	ldi R17,>_spi_data+4+8
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2690
; 		cprintf("Lower Threshold = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L361
	ldi R17,>L361
	xcall _cprintf
	.dbline 2692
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
	.dbline 2693
;         tempFloat *= 2;
	ldi R16,<L291
	ldi R17,>L291
	xcall elpm32
	movw R24,R28
	adiw R24,6
	st -y,R25
	st -y,R24
	xcall fpmule1
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 2694
; 		cprintf("Dead Band = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L364
	ldi R17,>L364
	xcall _cprintf
	.dbline 2696
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+16,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+16
	ldi R17,>_spi_data+4+16
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2697
; 		cprintf("Noise Floor = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L367
	ldi R17,>L367
	xcall _cprintf
	.dbline 2699
; 
; 		tempInt = Bytes_to_Integer(RETURN_DATA+20,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+20
	ldi R17,>_spi_data+4+20
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2700
; 		cprintf("Attck/Rise = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L370
	ldi R17,>L370
	xcall _cprintf
	.dbline 2702
; 
; 		tempInt = Bytes_to_Integer(RETURN_DATA+24,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+24
	ldi R17,>_spi_data+4+24
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2703
; 		cprintf("Release/Fall = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L373
	ldi R17,>L373
	xcall _cprintf
	.dbline 2705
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
	.dbline 2706
;  		tempFloat *= 100;
	ldi R16,<L279
	ldi R17,>L279
	xcall elpm32
	movw R24,R28
	adiw R24,6
	st -y,R25
	st -y,R24
	xcall fpmule1
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 2707
; 		cprintf("Frequency Shaping = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L376
	ldi R17,>L376
	xcall _cprintf
	.dbline 2709
; 		
; 		tempInt = Bytes_to_Integer(RETURN_DATA+32,4);
	ldi R18,4
	ldi R19,0
	ldi R16,<_spi_data+4+32
	ldi R17,>_spi_data+4+32
	xcall _Bytes_to_Integer
	movw R10,R16
	.dbline 2710
; 		cprintf("Compressor Threshold = %d\n",tempInt);
	movw R18,R10
	ldi R16,<L379
	ldi R17,>L379
	xcall _cprintf
	.dbline 2712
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
	.dbline 2713
;  		tempFloat *= 100;
	ldi R16,<L279
	ldi R17,>L279
	xcall elpm32
	movw R24,R28
	adiw R24,6
	st -y,R25
	st -y,R24
	xcall fpmule1
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 2714
; 		cprintf("Frequency Shaping = %f\n",tempFloat);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,<L376
	ldi R17,>L376
	xcall _cprintf
	.dbline 2717
; 
; //	 	*target_level =  Bytes_to_Integer(RETURN_DATA+40,4);
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L351
L352:
	.dbline 2720
; 	}
; 	
; 	return FALSE;							
	clr R16
	clr R17
	.dbline -2
L351:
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
	.dbline 2725
; }
; /******************************************************************************/
; /******************************************************************************/
; BOOL Get_NLC_AuxOutMode (unsigned char boardtype, unsigned char *mode)
; {
	.dbline 2726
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
	.dbline 2732
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L383
X95:
	.dbline 2733
;     {
	.dbline 2734
; 		*mode =  Bytes_to_Integer(RETURN_DATA,1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+0,R16
	.dbline 2735
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L382
L383:
	.dbline 2738
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L382:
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
	.dbline 2742
; }
; /******************************************************************************/
; BOOL Set_NLC_AuxOutMode(unsigned char boardtype, unsigned long mode)
; {
	.dbline 2745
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
	.dbline 2746
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2747
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2748
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2750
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
	.dbline 2756
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
;    return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L386:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l mode 11 l
	.dbsym r boardtype 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\v601\M6205\application\dtsserial.c
_spi_data:
	.blkb 256
	.dbsym s spi_data _spi_data A[256:256]c
	.area lit(rom, con, rel)
L379:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'o,'r,32,'T,'h,'r,'e,'s
	.byte 'h,'o,'l,'d,32,61,32,37,'d,10,0
L376:
	.byte 'F,'r,'e,'q,'u,'e,'n,'c,'y,32,'S,'h,'a,'p,'i,'n
	.byte 'g,32,61,32,37,'f,10,0
L373:
	.byte 'R,'e,'l,'e,'a,'s,'e,47,'F,'a,'l,'l,32,61,32,37
	.byte 'd,10,0
L370:
	.byte 'A,'t,'t,'c,'k,47,'R,'i,'s,'e,32,61,32,37,'d,10
	.byte 0
L367:
	.byte 'N,'o,'i,'s,'e,32,'F,'l,'o,'o,'r,32,61,32,37,'d
	.byte 10,0
L364:
	.byte 'D,'e,'a,'d,32,'B,'a,'n,'d,32,61,32,37,'f,10,0
L361:
	.byte 'L,'o,'w,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 61,32,37,'d,10,0
L358:
	.byte 'U,'p,'p,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 61,32,37,'d,10,0
L355:
	.byte 'C,'o,'r,'r,'e,'c,'t,'i,'o,'n,32,'R,'a,'t,'i,'o
	.byte 32,61,32,37,'f,10,0
L291:
	.word 0x0,0x4000
L279:
	.word 0x0,0x42c8
; }
; /******************************************************************************/
; 
; 
