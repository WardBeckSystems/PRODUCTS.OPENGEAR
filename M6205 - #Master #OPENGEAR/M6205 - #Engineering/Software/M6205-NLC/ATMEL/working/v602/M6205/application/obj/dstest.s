	.module dstest.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dstest.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dstest.c
_spi_tx_len:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dstest.c
	.dbsym s spi_tx_len _spi_tx_len c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dstest.c
	.dbfunc e wait2 _wait2 fV
;           time -> R16,R17
	.even
_wait2::
	.dbline -1
	.dbline 32
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "dstest.h"
; #include "bits.h"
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
; #define SER_Data_Out_1    PORTB |=  BIT2
; #define SER_Data_Out_0    PORTB &= ~BIT2
; 
; #define SER_Data_In		  PINC & BIT2 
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
	.dbline 34
;    while(time)
;    {
	.dbline 35
;       WDR();
	wdr
	.dbline 36
; 	  time--;
	subi R16,1
	sbci R17,0
	.dbline 37
;    }
L3:
	.dbline 33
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
	.dbline 41
; }	 
; /******************************************************************************/ 
; void initDtsSpi(void)
; {
	.dbline 42
;    SER_CS_H;
	sbi 0x5,0
	.dbline 43
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 44
;    SER_Data_Out_1;
	sbi 0x5,2
	.dbline -2
L5:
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
	.dbline 48
; }
; /******************************************************************************/ 
; static unsigned long Bytes_to_Integer(unsigned char * p, short bytecnt)
; {
	.dbline 49
; 	unsigned long returnval = 0,i;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+4,R20
	std y+5,R21
	std y+6,R22
	std y+7,R23
	.dbline 51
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
	xjmp L10
L7:
	.dbline 52
; 	{
	.dbline 53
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
	.dbline 54
; 	}
L8:
	.dbline 51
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
L10:
	.dbline 51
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
	xjmp L7
X2:
X1:
	.dbline 56
; 
; 	return returnval;
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	.dbline -2
L6:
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
	.dbline 60
; }
; /******************************************************************************/ 
; static float Bytes_to_Float(unsigned char * p, short bytecnt)
; {
	.dbline 63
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
	.dbline 65
; 
; 	return returnval;
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	.dbline -2
L11:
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
	.dbline 69
; }
; /******************************************************************************/ 
; void spi_selectChip(void)
; {
	.dbline 70
;    NOP();
	nop
	.dbline 71
;    NOP();
	nop
	.dbline 72
;    NOP();
	nop
	.dbline 73
;    NOP();
	nop
	.dbline 74
;    NOP();
	nop
	.dbline 75
;    NOP();
	nop
	.dbline 76
;    NOP();
	nop
	.dbline 77
;    NOP();
	nop
	.dbline 78
;    NOP();
	nop
	.dbline 79
;    NOP();
	nop
	.dbline 80
;    NOP();
	nop
	.dbline 81
;    NOP();
	nop
	.dbline 83
; 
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
	.dbline 94
;    NOP();
	nop
	.dbline 96
; 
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
	.dbline 107
;    NOP();
	nop
	.dbline 109
; 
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
	.dbline 120
;    NOP();
	nop
	.dbline 122
; 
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
	.dbline 133
;    NOP();
	nop
	.dbline 135
; 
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
	.dbline 146
;    NOP();
	nop
	.dbline 148
; 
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
	.dbline 159
;    NOP();
	nop
	.dbline 161
; 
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
	.dbline 172
;    NOP();
	nop
	.dbline 174
; 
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
	.dbline 185
;    NOP();
	nop
	.dbline 187
; 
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
	.dbline 198
;    NOP();
	nop
	.dbline 200
; 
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
	.dbline 211
;    NOP();
	nop
	.dbline 213
; 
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
	.dbline 224
;    NOP();
	nop
	.dbline 226
; 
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
	.dbline 237
;    NOP();
	nop
	.dbline 239
; 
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
	.dbline 250
;    NOP();
	nop
	.dbline 252
; 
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
	.dbline 263
;    NOP();
	nop
	.dbline 265
; 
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
	.dbline 276
;    NOP();
	nop
	.dbline 278
; 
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
	.dbline 289
;    NOP();
	nop
	.dbline 291
; 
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
	.dbline 302
;    NOP();
	nop
	.dbline 304
; 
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
	.dbline 315
;    NOP();
	nop
	.dbline 318
; 
;    //SER_CS_L; //Moved to read and write routines
;    SER_CLK_H;
	sbi 0x5,1
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_selectChip_fast _spi_selectChip_fast fV
	.even
_spi_selectChip_fast::
	.dbline -1
	.dbline 322
; }
; /******************************************************************************/ 
; void spi_selectChip_fast(void)
; {
	.dbline 324
; 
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
	.dbline 328
;    NOP();
	nop
	.dbline 329
;    NOP();
	nop
	.dbline 330
;    NOP();
	nop
	.dbline 331
;    NOP();
	nop
	.dbline 332
;    NOP();
	nop
	.dbline 333
;    NOP();
	nop
	.dbline 334
;    NOP();
	nop
	.dbline 335
;    NOP();
	nop
	.dbline 337
; 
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
	.dbline 348
;    NOP();
	nop
	.dbline 350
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
	.dbline 354
; }
; /******************************************************************************/ 
; void spi_unselectChip(void)
; {
	.dbline 356
; 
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
	.dbline 361
;    NOP();
	nop
	.dbline 362
;    NOP();
	nop
	.dbline 363
;    NOP();
	nop
	.dbline 364
;    NOP();
	nop
	.dbline 365
;    NOP();
	nop
	.dbline 366
;    NOP();
	nop
	.dbline 367
;    NOP();
	nop
	.dbline 369
; 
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
	.dbline 380
;    NOP();
	nop
	.dbline 382
; 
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
	.dbline 393
;    NOP();
	nop
	.dbline 395
; 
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
	.dbline 406
;    NOP();
	nop
	.dbline 408
; 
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
	.dbline 418
;    
;    NOP();
	nop
	.dbline 419
;    NOP();
	nop
	.dbline 420
;    NOP();
	nop
	.dbline 422
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 423
;    SER_CS_H;
	sbi 0x5,0
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e spi_unselectChip_fast _spi_unselectChip_fast fV
	.even
_spi_unselectChip_fast::
	.dbline -1
	.dbline 427
; }
; /******************************************************************************/ 
; void spi_unselectChip_fast(void)
; {
	.dbline 428
;    NOP();
	nop
	.dbline 429
;    NOP();
	nop
	.dbline 430
;    NOP();
	nop
	.dbline 431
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
	.dbline 441
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 442
;    SER_CS_H;
	sbi 0x5,0
	.dbline -2
L15:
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
	.dbline 446
; }
; /******************************************************************************/ 
; void spi_write(unsigned char b)
; {
	.dbline 449
;    unsigned char p;
;    
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 451
; 
;    if (b & BIT7)   //Data 7
	sbrs R16,7
	rjmp L17
X3:
	.dbline 452
;        p |= BIT2;
	ori R20,4
	xjmp L18
L17:
	.dbline 454
;    else 
;        p &= ~BIT2;
	andi R20,251
L18:
	.dbline 455
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 457
; 
;    p &= ~BIT0; //CS LOW
	andi R20,254
	.dbline 459
;    
;    NOP();
	nop
	.dbline 460
;    NOP();
	nop
	.dbline 461
;    NOP();
	nop
	.dbline 463
; 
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
	.dbline 469
;    NOP();
	nop
	.dbline 470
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
	.dbline 479
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 481
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 483
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 485
;    
;    if (b & BIT7)
	sbrs R16,7
	rjmp L19
X4:
	.dbline 486
;        p |= BIT2;
	ori R20,4
	xjmp L20
L19:
	.dbline 488
;    else 
;        p &= ~BIT2;
	andi R20,251
L20:
	.dbline 489
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 492
; 
; 
;    NOP();
	nop
	.dbline 493
;    NOP();
	nop
	.dbline 494
;    NOP();
	nop
	.dbline 495
;    NOP();
	nop
	.dbline 496
;    NOP();
	nop
	.dbline 497
;    NOP();
	nop
	.dbline 498
;    NOP();
	nop
	.dbline 499
;    NOP();
	nop
	.dbline 500
;    NOP();
	nop
	.dbline 501
;    NOP();
	nop
	.dbline 502
;    NOP();
	nop
	.dbline 503
;    NOP();
	nop
	.dbline 504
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
	.dbline 510
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 513
; 
; /////////////////////////////////////////////   	   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 515
; 
;    if (b & BIT6)   //Data 6
	sbrs R16,6
	rjmp L21
X5:
	.dbline 516
;        p |= BIT2;
	ori R20,4
	xjmp L22
L21:
	.dbline 518
;    else 
;        p &= ~BIT2;
	andi R20,251
L22:
	.dbline 519
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 521
; 
;    NOP();
	nop
	.dbline 522
;    NOP();
	nop
	.dbline 523
;    NOP();
	nop
	.dbline 524
;    NOP();
	nop
	.dbline 525
;    NOP();
	nop
	.dbline 526
;    NOP();
	nop
	.dbline 527
;    NOP();
	nop
	.dbline 528
;    NOP();
	nop
	.dbline 529
;    NOP();
	nop
	.dbline 530
;    NOP();
	nop
	.dbline 531
;    NOP();
	nop
	.dbline 532
;    NOP();
	nop
	.dbline 533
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
	.dbline 540
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 542
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 544
; 
;    if (b & BIT6)
	sbrs R16,6
	rjmp L23
X6:
	.dbline 545
;        p |= BIT2;
	ori R20,4
	xjmp L24
L23:
	.dbline 547
;    else 
;        p &= ~BIT2;
	andi R20,251
L24:
	.dbline 548
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 550
; 
;    NOP();
	nop
	.dbline 551
;    NOP();
	nop
	.dbline 552
;    NOP();
	nop
	.dbline 554
; 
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
	.dbline 565
;    NOP();
	nop
	.dbline 566
;    NOP();
	nop
	.dbline 567
;    NOP();
	nop
	.dbline 568
;    NOP();
	nop
	.dbline 572
; 
;    
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 574
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 576
; 
;    if (b & BIT5)   //Data 5
	sbrs R16,5
	rjmp L25
X7:
	.dbline 577
;        p |= BIT2;
	ori R20,4
	xjmp L26
L25:
	.dbline 579
;    else 
;        p &= ~BIT2;
	andi R20,251
L26:
	.dbline 580
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 582
; 
;    NOP();
	nop
	.dbline 583
;    NOP();
	nop
	.dbline 584
;    NOP();
	nop
	.dbline 586
; 
;    NOP();
	nop
	.dbline 587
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
	.dbline 599
;    NOP();
	nop
	.dbline 600
;    NOP();
	nop
	.dbline 603
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 605
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 607
; 
;    if (b & BIT5)
	sbrs R16,5
	rjmp L27
X8:
	.dbline 608
;        p |= BIT2;
	ori R20,4
	xjmp L28
L27:
	.dbline 610
;    else 
;        p &= ~BIT2;
	andi R20,251
L28:
	.dbline 611
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 613
; 
;    NOP();
	nop
	.dbline 614
;    NOP();
	nop
	.dbline 615
;    NOP();
	nop
	.dbline 617
; 
;    NOP();
	nop
	.dbline 618
;    NOP();
	nop
	.dbline 619
;    NOP();
	nop
	.dbline 620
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
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 637
; 
;    if (b & BIT4)   //Data 4
	sbrs R16,4
	rjmp L29
X9:
	.dbline 638
;        p |= BIT2;
	ori R20,4
	xjmp L30
L29:
	.dbline 640
;    else 
;        p &= ~BIT2;
	andi R20,251
L30:
	.dbline 641
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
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
	.dbline 650
;    NOP();
	nop
	.dbline 651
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
	.dbline 664
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 666
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 668
; 
;    if (b & BIT4)
	sbrs R16,4
	rjmp L31
X10:
	.dbline 669
;        p |= BIT2;
	ori R20,4
	xjmp L32
L31:
	.dbline 671
;    else 
;        p &= ~BIT2;
	andi R20,251
L32:
	.dbline 672
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 674
; 
;    NOP();
	nop
	.dbline 675
;    NOP();
	nop
	.dbline 676
;    NOP();
	nop
	.dbline 678
; 
;    NOP();
	nop
	.dbline 679
;    NOP();
	nop
	.dbline 680
;    NOP();
	nop
	.dbline 681
;    NOP();
	nop
	.dbline 682
;    NOP();
	nop
	.dbline 683
;    NOP();
	nop
	.dbline 684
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
	.dbline 695
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 697
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 699
; 
;    if (b & BIT3)   //Data 3
	sbrs R16,3
	rjmp L33
X11:
	.dbline 700
;        p |= BIT2;
	ori R20,4
	xjmp L34
L33:
	.dbline 702
;    else 
;        p &= ~BIT2;
	andi R20,251
L34:
	.dbline 703
;    p &= ~BIT1;	  //CLK LOW
	andi R20,253
	.dbline 705
;    
;    NOP();
	nop
	.dbline 706
;    NOP();
	nop
	.dbline 707
;    NOP();
	nop
	.dbline 709
; 
;    NOP();
	nop
	.dbline 710
;    NOP();
	nop
	.dbline 711
;    NOP();
	nop
	.dbline 712
;    NOP();
	nop
	.dbline 713
;    NOP();
	nop
	.dbline 714
;    NOP();
	nop
	.dbline 715
;    NOP();
	nop
	.dbline 716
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
	.dbline 726
; 
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 728
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 730
; 
;    if (b & BIT3)
	sbrs R16,3
	rjmp L35
X12:
	.dbline 731
;        p |= BIT2;
	ori R20,4
	xjmp L36
L35:
	.dbline 733
;    else 
;        p &= ~BIT2;
	andi R20,251
L36:
	.dbline 734
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 736
; 
;    NOP();
	nop
	.dbline 737
;    NOP();
	nop
	.dbline 738
;    NOP();
	nop
	.dbline 740
; 
;    NOP();
	nop
	.dbline 741
;    NOP();
	nop
	.dbline 742
;    NOP();
	nop
	.dbline 743
;    NOP();
	nop
	.dbline 744
;    NOP();
	nop
	.dbline 745
;    NOP();
	nop
	.dbline 746
;    NOP();
	nop
	.dbline 747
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
	.dbline 757
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 759
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 761
; 
;    if (b & BIT2)   //Data 2
	sbrs R16,2
	rjmp L37
X13:
	.dbline 762
;        p |= BIT2;
	ori R20,4
	xjmp L38
L37:
	.dbline 764
;    else 
;        p &= ~BIT2;
	andi R20,251
L38:
	.dbline 765
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 767
; 
;    NOP();
	nop
	.dbline 768
;    NOP();
	nop
	.dbline 769
;    NOP();
	nop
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
	.dbline 774
;    NOP();
	nop
	.dbline 775
;    NOP();
	nop
	.dbline 776
;    NOP();
	nop
	.dbline 777
;    NOP();
	nop
	.dbline 778
;    NOP();
	nop
	.dbline 779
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
	.dbline 788
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 790
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 792
; 
;    if (b & BIT2)
	sbrs R16,2
	rjmp L39
X14:
	.dbline 793
;        p |= BIT2;
	ori R20,4
	xjmp L40
L39:
	.dbline 795
;    else 
;        p &= ~BIT2;
	andi R20,251
L40:
	.dbline 796
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 798
; 
;    NOP();
	nop
	.dbline 799
;    NOP();
	nop
	.dbline 800
;    NOP();
	nop
	.dbline 802
; 
;    NOP();
	nop
	.dbline 803
;    NOP();
	nop
	.dbline 804
;    NOP();
	nop
	.dbline 805
;    NOP();
	nop
	.dbline 806
;    NOP();
	nop
	.dbline 807
;    NOP();
	nop
	.dbline 808
;    NOP();
	nop
	.dbline 809
;    NOP();
	nop
	.dbline 810
;    NOP();
	nop
	.dbline 811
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
	.dbline 819
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 821
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 823
; 
;    if (b & BIT1)   //Data 1
	sbrs R16,1
	rjmp L41
X15:
	.dbline 824
;        p |= BIT2;
	ori R20,4
	xjmp L42
L41:
	.dbline 826
;    else 
;        p &= ~BIT2;
	andi R20,251
L42:
	.dbline 827
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 829
; 
;    NOP();
	nop
	.dbline 830
;    NOP();
	nop
	.dbline 831
;    NOP();
	nop
	.dbline 833
; 
;    NOP();
	nop
	.dbline 834
;    NOP();
	nop
	.dbline 835
;    NOP();
	nop
	.dbline 836
;    NOP();
	nop
	.dbline 837
;    NOP();
	nop
	.dbline 838
;    NOP();
	nop
	.dbline 839
;    NOP();
	nop
	.dbline 840
;    NOP();
	nop
	.dbline 841
;    NOP();
	nop
	.dbline 842
;    NOP();
	nop
	.dbline 843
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
	.dbline 850
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 852
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 854
; 
;    if (b & BIT1)
	sbrs R16,1
	rjmp L43
X16:
	.dbline 855
;        p |= BIT2;
	ori R20,4
	xjmp L44
L43:
	.dbline 857
;    else 
;        p &= ~BIT2;
	andi R20,251
L44:
	.dbline 858
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 860
; 
;    NOP();
	nop
	.dbline 861
;    NOP();
	nop
	.dbline 862
;    NOP();
	nop
	.dbline 864
; 
;    NOP();
	nop
	.dbline 865
;    NOP();
	nop
	.dbline 866
;    NOP();
	nop
	.dbline 867
;    NOP();
	nop
	.dbline 868
;    NOP();
	nop
	.dbline 869
;    NOP();
	nop
	.dbline 870
;    NOP();
	nop
	.dbline 871
;    NOP();
	nop
	.dbline 872
;    NOP();
	nop
	.dbline 873
;    NOP();
	nop
	.dbline 874
;    NOP();
	nop
	.dbline 875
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
	.dbline 881
; 
;   
;    PORTB = p;
	out 0x5,R20
	.dbline 883
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 885
; 
;    if (b & BIT0)   //Data 0
	sbrs R16,0
	rjmp L45
X17:
	.dbline 886
;        p |= BIT2;
	ori R20,4
	xjmp L46
L45:
	.dbline 888
;    else 
;        p &= ~BIT2;
	andi R20,251
L46:
	.dbline 889
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 891
; 
;    NOP();
	nop
	.dbline 892
;    NOP();
	nop
	.dbline 893
;    NOP();
	nop
	.dbline 895
; 
;    NOP();
	nop
	.dbline 896
;    NOP();
	nop
	.dbline 897
;    NOP();
	nop
	.dbline 898
;    NOP();
	nop
	.dbline 899
;    NOP();
	nop
	.dbline 900
;    NOP();
	nop
	.dbline 901
;    NOP();
	nop
	.dbline 902
;    NOP();
	nop
	.dbline 903
;    NOP();
	nop
	.dbline 904
;    NOP();
	nop
	.dbline 905
;    NOP();
	nop
	.dbline 906
;    NOP();
	nop
	.dbline 907
;    NOP();
	nop
	.dbline 908
;    NOP();
	nop
	.dbline 909
;    NOP();
	nop
	.dbline 912
; 
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 914
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 916
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L47
X18:
	.dbline 917
;        p |= BIT2;
	ori R20,4
	xjmp L48
L47:
	.dbline 919
;    else 
;        p &= ~BIT2;
	andi R20,251
L48:
	.dbline 920
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 922
;  
;    NOP();
	nop
	.dbline 923
;    NOP();
	nop
	.dbline 924
;    NOP();
	nop
	.dbline 926
; 
;    NOP();
	nop
	.dbline 927
;    NOP();
	nop
	.dbline 928
;    NOP();
	nop
	.dbline 929
;    NOP();
	nop
	.dbline 930
;    NOP();
	nop
	.dbline 931
;    NOP();
	nop
	.dbline 932
;    NOP();
	nop
	.dbline 933
;    NOP();
	nop
	.dbline 934
;    NOP();
	nop
	.dbline 935
;    NOP();
	nop
	.dbline 936
;    NOP();
	nop
	.dbline 937
;    NOP();
	nop
	.dbline 938
;    NOP();
	nop
	.dbline 939
;    NOP();
	nop
	.dbline 940
;    NOP();
	nop
	.dbline 942
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 944
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 946
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L49
X19:
	.dbline 947
;        p |= BIT2;
	ori R20,4
	xjmp L50
L49:
	.dbline 949
;    else 
;        p |= BIT2;
	ori R20,4
L50:
	.dbline 950
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 952
;    
;    NOP();
	nop
	.dbline 953
;    NOP();
	nop
	.dbline 954
;    NOP();
	nop
	.dbline 956
; 
;    NOP();
	nop
	.dbline 957
;    NOP();
	nop
	.dbline 958
;    NOP();
	nop
	.dbline 959
;    NOP();
	nop
	.dbline 960
;    NOP();
	nop
	.dbline 961
;    NOP();
	nop
	.dbline 962
;    NOP();
	nop
	.dbline 963
;    NOP();
	nop
	.dbline 964
;    NOP();
	nop
	.dbline 965
;    NOP();
	nop
	.dbline 966
;    NOP();
	nop
	.dbline 967
;    NOP();
	nop
	.dbline 968
;    NOP();
	nop
	.dbline 969
;    NOP();
	nop
	.dbline 970
;    NOP();
	nop
	.dbline 972
; 
;    PORTB = p;
	out 0x5,R20
	.dbline -2
L16:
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
	.dbline 977
; /////////////////////////////////////////////   
; }
; /******************************************************************************/ 
; void spi_write_fast(unsigned char b)
; {
	.dbline 980
;    unsigned char p;
;    
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 982
; 
;    if (b & BIT7)   //Data 7
	sbrs R16,7
	rjmp L52
X20:
	.dbline 983
;        p |= BIT2;
	ori R20,4
	xjmp L53
L52:
	.dbline 985
;    else 
;        p &= ~BIT2;
	andi R20,251
L53:
	.dbline 986
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 988
; 
;    p &= ~BIT0; //CS LOW
	andi R20,254
	.dbline 990
;    
;    SER_CS_L;
	cbi 0x5,0
	.dbline 992
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 994
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 996
;    
;    if (b & BIT7)
	sbrs R16,7
	rjmp L54
X21:
	.dbline 997
;        p |= BIT2;
	ori R20,4
	xjmp L55
L54:
	.dbline 999
;    else 
;        p &= ~BIT2;
	andi R20,251
L55:
	.dbline 1000
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1002
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1005
; 
; /////////////////////////////////////////////   	   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1007
; 
;    if (b & BIT6)   //Data 6
	sbrs R16,6
	rjmp L56
X22:
	.dbline 1008
;        p |= BIT2;
	ori R20,4
	xjmp L57
L56:
	.dbline 1010
;    else 
;        p &= ~BIT2;
	andi R20,251
L57:
	.dbline 1011
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1013
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1015
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1017
; 
;    if (b & BIT6)
	sbrs R16,6
	rjmp L58
X23:
	.dbline 1018
;        p |= BIT2;
	ori R20,4
	xjmp L59
L58:
	.dbline 1020
;    else 
;        p &= ~BIT2;
	andi R20,251
L59:
	.dbline 1021
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1023
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1025
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1027
; 
;    if (b & BIT5)   //Data 5
	sbrs R16,5
	rjmp L60
X24:
	.dbline 1028
;        p |= BIT2;
	ori R20,4
	xjmp L61
L60:
	.dbline 1030
;    else 
;        p &= ~BIT2;
	andi R20,251
L61:
	.dbline 1031
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1033
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1035
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1037
; 
;    if (b & BIT5)
	sbrs R16,5
	rjmp L62
X25:
	.dbline 1038
;        p |= BIT2;
	ori R20,4
	xjmp L63
L62:
	.dbline 1040
;    else 
;        p &= ~BIT2;
	andi R20,251
L63:
	.dbline 1041
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1043
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1045
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1047
; 
;    if (b & BIT4)   //Data 4
	sbrs R16,4
	rjmp L64
X26:
	.dbline 1048
;        p |= BIT2;
	ori R20,4
	xjmp L65
L64:
	.dbline 1050
;    else 
;        p &= ~BIT2;
	andi R20,251
L65:
	.dbline 1051
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1053
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1055
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1057
; 
;    if (b & BIT4)
	sbrs R16,4
	rjmp L66
X27:
	.dbline 1058
;        p |= BIT2;
	ori R20,4
	xjmp L67
L66:
	.dbline 1060
;    else 
;        p &= ~BIT2;
	andi R20,251
L67:
	.dbline 1061
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1063
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1065
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1067
; 
;    if (b & BIT3)   //Data 3
	sbrs R16,3
	rjmp L68
X28:
	.dbline 1068
;        p |= BIT2;
	ori R20,4
	xjmp L69
L68:
	.dbline 1070
;    else 
;        p &= ~BIT2;
	andi R20,251
L69:
	.dbline 1071
;    p &= ~BIT1;	  //CLK LOW
	andi R20,253
	.dbline 1073
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1075
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1077
; 
;    if (b & BIT3)
	sbrs R16,3
	rjmp L70
X29:
	.dbline 1078
;        p |= BIT2;
	ori R20,4
	xjmp L71
L70:
	.dbline 1080
;    else 
;        p &= ~BIT2;
	andi R20,251
L71:
	.dbline 1081
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1083
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1085
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1087
; 
;    if (b & BIT2)   //Data 2
	sbrs R16,2
	rjmp L72
X30:
	.dbline 1088
;        p |= BIT2;
	ori R20,4
	xjmp L73
L72:
	.dbline 1090
;    else 
;        p &= ~BIT2;
	andi R20,251
L73:
	.dbline 1091
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1093
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1095
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1097
; 
;    if (b & BIT2)
	sbrs R16,2
	rjmp L74
X31:
	.dbline 1098
;        p |= BIT2;
	ori R20,4
	xjmp L75
L74:
	.dbline 1100
;    else 
;        p &= ~BIT2;
	andi R20,251
L75:
	.dbline 1101
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1103
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1105
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1107
; 
;    if (b & BIT1)   //Data 1
	sbrs R16,1
	rjmp L76
X32:
	.dbline 1108
;        p |= BIT2;
	ori R20,4
	xjmp L77
L76:
	.dbline 1110
;    else 
;        p &= ~BIT2;
	andi R20,251
L77:
	.dbline 1111
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1113
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1115
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1117
; 
;    if (b & BIT1)
	sbrs R16,1
	rjmp L78
X33:
	.dbline 1118
;        p |= BIT2;
	ori R20,4
	xjmp L79
L78:
	.dbline 1120
;    else 
;        p &= ~BIT2;
	andi R20,251
L79:
	.dbline 1121
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1123
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1125
; /////////////////////////////////////////////   
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1127
; 
;    if (b & BIT0)   //Data 0
	sbrs R16,0
	rjmp L80
X34:
	.dbline 1128
;        p |= BIT2;
	ori R20,4
	xjmp L81
L80:
	.dbline 1130
;    else 
;        p &= ~BIT2;
	andi R20,251
L81:
	.dbline 1131
;    p &= ~BIT1;	  //CLK LOW 
	andi R20,253
	.dbline 1133
; 
;    PORTB = p;
	out 0x5,R20
	.dbline 1135
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1137
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L82
X35:
	.dbline 1138
;        p |= BIT2;
	ori R20,4
	xjmp L83
L82:
	.dbline 1140
;    else 
;        p &= ~BIT2;
	andi R20,251
L83:
	.dbline 1141
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1143
;  
;    PORTB = p;
	out 0x5,R20
	.dbline 1145
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1147
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L84
X36:
	.dbline 1148
;        p |= BIT2;
	ori R20,4
	xjmp L85
L84:
	.dbline 1150
;    else 
;        p |= BIT2;
	ori R20,4
L85:
	.dbline 1151
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1153
;    
;    PORTB = p;
	out 0x5,R20
	.dbline 1155
; 
;    p = PINB & 0x07;
	in R20,0x3
	andi R20,7
	.dbline 1157
; 
;    if (b & BIT0)
	sbrs R16,0
	rjmp L86
X37:
	.dbline 1158
;        p |= BIT2;
	ori R20,4
	xjmp L87
L86:
	.dbline 1160
;    else 
;        p |= BIT2;
	ori R20,4
L87:
	.dbline 1161
;    p |= BIT1; //CLK HIGH
	ori R20,2
	.dbline 1163
;    
;    PORTB = p;
	out 0x5,R20
	.dbline -2
L51:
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
	.dbline 1168
; /////////////////////////////////////////////   
; }
; /******************************************************************************/ 
; void spi_read(unsigned short *b)
; {
	.dbline 1169
;    unsigned short t = 0;
	clr R20
	clr R21
	.dbline 1171
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 1173
; 
;    SER_CLK_L_FIRST;
	in R24,0x5
	andi R24,249
	out 0x5,R24
	.dbline 1175
; 
;    NOP();
	nop
	.dbline 1176
;    NOP();
	nop
	.dbline 1177
;    NOP();
	nop
	.dbline 1179
; 
;    NOP();
	nop
	.dbline 1180
;    NOP();
	nop
	.dbline 1181
;    NOP();
	nop
	.dbline 1182
;    NOP();
	nop
	.dbline 1183
;    NOP();
	nop
	.dbline 1184
;    NOP();
	nop
	.dbline 1185
;    NOP();
	nop
	.dbline 1186
;    NOP();
	nop
	.dbline 1187
;    NOP();
	nop
	.dbline 1188
;    NOP();
	nop
	.dbline 1189
;    NOP();
	nop
	.dbline 1190
;    NOP();
	nop
	.dbline 1191
;    NOP();
	nop
	.dbline 1192
;    NOP();
	nop
	.dbline 1193
;    NOP();
	nop
	.dbline 1196
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1198
; 
;    NOP();
	nop
	.dbline 1199
;    NOP();
	nop
	.dbline 1200
;    NOP();
	nop
	.dbline 1202
; 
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
	.dbline 1206
;    NOP();
	nop
	.dbline 1207
;    NOP();
	nop
	.dbline 1208
;    NOP();
	nop
	.dbline 1209
;    NOP();
	nop
	.dbline 1210
;    NOP();
	nop
	.dbline 1211
;    NOP();
	nop
	.dbline 1212
;    NOP();
	nop
	.dbline 1213
;    NOP();
	nop
	.dbline 1214
;    NOP();
	nop
	.dbline 1215
;    NOP();
	nop
	.dbline 1216
;    NOP();
	nop
	.dbline 1219
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L89
X38:
	.dbline 1220
;       t |= BIT7;
	ori R20,128
L89:
	.dbline 1222
; 	  
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1224
;    
;    NOP();
	nop
	.dbline 1225
;    NOP();
	nop
	.dbline 1226
;    NOP();
	nop
	.dbline 1228
; 
;    NOP();
	nop
	.dbline 1229
;    NOP();
	nop
	.dbline 1230
;    NOP();
	nop
	.dbline 1231
;    NOP();
	nop
	.dbline 1232
;    NOP();
	nop
	.dbline 1233
;    NOP();
	nop
	.dbline 1234
;    NOP();
	nop
	.dbline 1235
;    NOP();
	nop
	.dbline 1236
;    NOP();
	nop
	.dbline 1237
;    NOP();
	nop
	.dbline 1238
;    NOP();
	nop
	.dbline 1239
;    NOP();
	nop
	.dbline 1240
;    NOP();
	nop
	.dbline 1241
;    NOP();
	nop
	.dbline 1242
;    NOP();
	nop
	.dbline 1245
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1247
; 
;    NOP();
	nop
	.dbline 1248
;    NOP();
	nop
	.dbline 1249
;    NOP();
	nop
	.dbline 1251
; 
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
	.dbline 1255
;    NOP();
	nop
	.dbline 1256
;    NOP();
	nop
	.dbline 1257
;    NOP();
	nop
	.dbline 1258
;    NOP();
	nop
	.dbline 1259
;    NOP();
	nop
	.dbline 1260
;    NOP();
	nop
	.dbline 1261
;    NOP();
	nop
	.dbline 1262
;    NOP();
	nop
	.dbline 1263
;    NOP();
	nop
	.dbline 1264
;    NOP();
	nop
	.dbline 1265
;    NOP();
	nop
	.dbline 1269
; 
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L91
X39:
	.dbline 1270
;       t |= BIT6;
	ori R20,64
L91:
	.dbline 1272
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1274
;    
;    NOP();
	nop
	.dbline 1275
;    NOP();
	nop
	.dbline 1276
;    NOP();
	nop
	.dbline 1278
; 
;    NOP();
	nop
	.dbline 1279
;    NOP();
	nop
	.dbline 1280
;    NOP();
	nop
	.dbline 1281
;    NOP();
	nop
	.dbline 1282
;    NOP();
	nop
	.dbline 1283
;    NOP();
	nop
	.dbline 1284
;    NOP();
	nop
	.dbline 1285
;    NOP();
	nop
	.dbline 1286
;    NOP();
	nop
	.dbline 1287
;    NOP();
	nop
	.dbline 1288
;    NOP();
	nop
	.dbline 1289
;    NOP();
	nop
	.dbline 1290
;    NOP();
	nop
	.dbline 1291
;    NOP();
	nop
	.dbline 1292
;    NOP();
	nop
	.dbline 1295
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1297
; 
;    NOP();
	nop
	.dbline 1298
;    NOP();
	nop
	.dbline 1299
;    NOP();
	nop
	.dbline 1301
; 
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
	.dbline 1305
;    NOP();
	nop
	.dbline 1306
;    NOP();
	nop
	.dbline 1307
;    NOP();
	nop
	.dbline 1308
;    NOP();
	nop
	.dbline 1309
;    NOP();
	nop
	.dbline 1310
;    NOP();
	nop
	.dbline 1311
;    NOP();
	nop
	.dbline 1312
;    NOP();
	nop
	.dbline 1313
;    NOP();
	nop
	.dbline 1314
;    NOP();
	nop
	.dbline 1315
;    NOP();
	nop
	.dbline 1318
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L93
X40:
	.dbline 1319
;       t |= BIT5;
	ori R20,32
L93:
	.dbline 1321
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1323
;    
;    NOP();
	nop
	.dbline 1324
;    NOP();
	nop
	.dbline 1325
;    NOP();
	nop
	.dbline 1327
; 
;    NOP();
	nop
	.dbline 1328
;    NOP();
	nop
	.dbline 1329
;    NOP();
	nop
	.dbline 1330
;    NOP();
	nop
	.dbline 1331
;    NOP();
	nop
	.dbline 1332
;    NOP();
	nop
	.dbline 1333
;    NOP();
	nop
	.dbline 1334
;    NOP();
	nop
	.dbline 1335
;    NOP();
	nop
	.dbline 1336
;    NOP();
	nop
	.dbline 1337
;    NOP();
	nop
	.dbline 1338
;    NOP();
	nop
	.dbline 1339
;    NOP();
	nop
	.dbline 1340
;    NOP();
	nop
	.dbline 1341
;    NOP();
	nop
	.dbline 1344
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1346
; 
;    NOP();
	nop
	.dbline 1347
;    NOP();
	nop
	.dbline 1348
;    NOP();
	nop
	.dbline 1350
; 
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
	.dbline 1354
;    NOP();
	nop
	.dbline 1355
;    NOP();
	nop
	.dbline 1356
;    NOP();
	nop
	.dbline 1357
;    NOP();
	nop
	.dbline 1358
;    NOP();
	nop
	.dbline 1359
;    NOP();
	nop
	.dbline 1360
;    NOP();
	nop
	.dbline 1361
;    NOP();
	nop
	.dbline 1362
;    NOP();
	nop
	.dbline 1363
;    NOP();
	nop
	.dbline 1364
;    NOP();
	nop
	.dbline 1367
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L95
X41:
	.dbline 1368
;       t |= BIT4;
	ori R20,16
L95:
	.dbline 1370
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1372
;    
;    NOP();
	nop
	.dbline 1373
;    NOP();
	nop
	.dbline 1374
;    NOP();
	nop
	.dbline 1376
; 
;    NOP();
	nop
	.dbline 1377
;    NOP();
	nop
	.dbline 1378
;    NOP();
	nop
	.dbline 1379
;    NOP();
	nop
	.dbline 1380
;    NOP();
	nop
	.dbline 1381
;    NOP();
	nop
	.dbline 1382
;    NOP();
	nop
	.dbline 1383
;    NOP();
	nop
	.dbline 1384
;    NOP();
	nop
	.dbline 1385
;    NOP();
	nop
	.dbline 1386
;    NOP();
	nop
	.dbline 1387
;    NOP();
	nop
	.dbline 1388
;    NOP();
	nop
	.dbline 1389
;    NOP();
	nop
	.dbline 1390
;    NOP();
	nop
	.dbline 1393
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1395
; 
;    NOP();
	nop
	.dbline 1396
;    NOP();
	nop
	.dbline 1397
;    NOP();
	nop
	.dbline 1399
; 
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
	.dbline 1403
;    NOP();
	nop
	.dbline 1404
;    NOP();
	nop
	.dbline 1405
;    NOP();
	nop
	.dbline 1406
;    NOP();
	nop
	.dbline 1407
;    NOP();
	nop
	.dbline 1408
;    NOP();
	nop
	.dbline 1409
;    NOP();
	nop
	.dbline 1410
;    NOP();
	nop
	.dbline 1411
;    NOP();
	nop
	.dbline 1412
;    NOP();
	nop
	.dbline 1413
;    NOP();
	nop
	.dbline 1416
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L97
X42:
	.dbline 1417
;       t |= BIT3;
	ori R20,8
L97:
	.dbline 1419
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1421
;    
;    NOP();
	nop
	.dbline 1422
;    NOP();
	nop
	.dbline 1423
;    NOP();
	nop
	.dbline 1425
; 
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
	.dbline 1429
;    NOP();
	nop
	.dbline 1430
;    NOP();
	nop
	.dbline 1431
;    NOP();
	nop
	.dbline 1432
;    NOP();
	nop
	.dbline 1433
;    NOP();
	nop
	.dbline 1434
;    NOP();
	nop
	.dbline 1435
;    NOP();
	nop
	.dbline 1436
;    NOP();
	nop
	.dbline 1437
;    NOP();
	nop
	.dbline 1438
;    NOP();
	nop
	.dbline 1439
;    NOP();
	nop
	.dbline 1442
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1444
; 
;    NOP();
	nop
	.dbline 1445
;    NOP();
	nop
	.dbline 1446
;    NOP();
	nop
	.dbline 1448
; 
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
	.dbline 1453
;    NOP();
	nop
	.dbline 1454
;    NOP();
	nop
	.dbline 1455
;    NOP();
	nop
	.dbline 1456
;    NOP();
	nop
	.dbline 1457
;    NOP();
	nop
	.dbline 1458
;    NOP();
	nop
	.dbline 1459
;    NOP();
	nop
	.dbline 1460
;    NOP();
	nop
	.dbline 1461
;    NOP();
	nop
	.dbline 1462
;    NOP();
	nop
	.dbline 1465
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L99
X43:
	.dbline 1466
;       t |= BIT2;
	ori R20,4
L99:
	.dbline 1468
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1470
;    
;    NOP();
	nop
	.dbline 1471
;    NOP();
	nop
	.dbline 1472
;    NOP();
	nop
	.dbline 1474
; 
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
	.dbline 1481
;    NOP();
	nop
	.dbline 1482
;    NOP();
	nop
	.dbline 1483
;    NOP();
	nop
	.dbline 1484
;    NOP();
	nop
	.dbline 1485
;    NOP();
	nop
	.dbline 1486
;    NOP();
	nop
	.dbline 1487
;    NOP();
	nop
	.dbline 1488
;    NOP();
	nop
	.dbline 1491
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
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
	.dbline 1497
; 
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
	.dbline 1505
;    NOP();
	nop
	.dbline 1506
;    NOP();
	nop
	.dbline 1507
;    NOP();
	nop
	.dbline 1508
;    NOP();
	nop
	.dbline 1509
;    NOP();
	nop
	.dbline 1510
;    NOP();
	nop
	.dbline 1511
;    NOP();
	nop
	.dbline 1514
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L101
X44:
	.dbline 1515
;       t |= BIT1;
	ori R20,2
L101:
	.dbline 1517
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1519
;    
;    NOP();
	nop
	.dbline 1520
;    NOP();
	nop
	.dbline 1521
;    NOP();
	nop
	.dbline 1523
; 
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
	.dbline 1532
;    NOP();
	nop
	.dbline 1533
;    NOP();
	nop
	.dbline 1534
;    NOP();
	nop
	.dbline 1535
;    NOP();
	nop
	.dbline 1536
;    NOP();
	nop
	.dbline 1537
;    NOP();
	nop
	.dbline 1540
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1542
; 
;    NOP();
	nop
	.dbline 1543
;    NOP();
	nop
	.dbline 1544
;    NOP();
	nop
	.dbline 1546
; 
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
	.dbline 1556
;    NOP();
	nop
	.dbline 1557
;    NOP();
	nop
	.dbline 1558
;    NOP();
	nop
	.dbline 1559
;    NOP();
	nop
	.dbline 1560
;    NOP();
	nop
	.dbline 1563
; 
; 
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L103
X45:
	.dbline 1564
;       t |= BIT0;
	ori R20,1
L103:
	.dbline 1566
;    
;    SER_Data_Out_1;
	sbi 0x5,2
	.dbline 1568
; 
; 	*b = t;
	movw R30,R16
	std z+1,R21
	std z+0,R20
	.dbline -2
L88:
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
	.dbline 1572
; }
; /******************************************************************************/ 
; void spi_read_fast(unsigned short *b)
; {
	.dbline 1573
;    unsigned short t = 0;
	clr R20
	clr R21
	.dbline 1575
; 
;    SER_CS_L;
	cbi 0x5,0
	.dbline 1577
; 
;    SER_CLK_L_FIRST;
	in R24,0x5
	andi R24,249
	out 0x5,R24
	.dbline 1579
; 
;    NOP();
	nop
	.dbline 1580
;    NOP();
	nop
	.dbline 1581
;    NOP();
	nop
	.dbline 1583
; 
;    NOP();
	nop
	.dbline 1584
;    NOP();
	nop
	.dbline 1585
;    NOP();
	nop
	.dbline 1588
; 
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1590
; 
;    NOP();
	nop
	.dbline 1591
;    NOP();
	nop
	.dbline 1592
;    NOP();
	nop
	.dbline 1594
; 
;    NOP();
	nop
	.dbline 1595
;    NOP();
	nop
	.dbline 1596
;    NOP();
	nop
	.dbline 1598
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1600
; 
;    if (SER_Data_In) //data7
	sbis 0x6,2
	rjmp L106
X46:
	.dbline 1601
;       t |= BIT7;
	ori R20,128
L106:
	.dbline 1604
; 	  
;    
;    NOP();
	nop
	.dbline 1605
;    NOP();
	nop
	.dbline 1606
;    NOP();
	nop
	.dbline 1608
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1610
; 
;    NOP();
	nop
	.dbline 1611
;    NOP();
	nop
	.dbline 1612
;    NOP();
	nop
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
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1620
;    
;    if (SER_Data_In) //Data 6
	sbis 0x6,2
	rjmp L108
X47:
	.dbline 1621
;       t |= BIT6;
	ori R20,64
L108:
	.dbline 1623
; 
;    NOP();
	nop
	.dbline 1624
;    NOP();
	nop
	.dbline 1625
;    NOP();
	nop
	.dbline 1627
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1629
; 
;    NOP();
	nop
	.dbline 1630
;    NOP();
	nop
	.dbline 1631
;    NOP();
	nop
	.dbline 1633
; 
;    NOP();
	nop
	.dbline 1634
;    NOP();
	nop
	.dbline 1635
;    NOP();
	nop
	.dbline 1637
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1639
;    
;    if (SER_Data_In) //Data 5
	sbis 0x6,2
	rjmp L110
X48:
	.dbline 1640
;       t |= BIT5;
	ori R20,32
L110:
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
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1648
; 
;    NOP();
	nop
	.dbline 1649
;    NOP();
	nop
	.dbline 1650
;    NOP();
	nop
	.dbline 1652
; 
;    NOP();
	nop
	.dbline 1653
;    NOP();
	nop
	.dbline 1654
;    NOP();
	nop
	.dbline 1656
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1658
;    
;    if (SER_Data_In) //Data 4
	sbis 0x6,2
	rjmp L112
X49:
	.dbline 1659
;       t |= BIT4;
	ori R20,16
L112:
	.dbline 1661
; 
;    NOP();
	nop
	.dbline 1662
;    NOP();
	nop
	.dbline 1663
;    NOP();
	nop
	.dbline 1665
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1667
; 
;    NOP();
	nop
	.dbline 1668
;    NOP();
	nop
	.dbline 1669
;    NOP();
	nop
	.dbline 1671
; 
;    NOP();
	nop
	.dbline 1672
;    NOP();
	nop
	.dbline 1673
;    NOP();
	nop
	.dbline 1675
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1677
;    
;    if (SER_Data_In) //Data 3
	sbis 0x6,2
	rjmp L114
X50:
	.dbline 1678
;       t |= BIT3;
	ori R20,8
L114:
	.dbline 1680
; 
;    NOP();
	nop
	.dbline 1681
;    NOP();
	nop
	.dbline 1682
;    NOP();
	nop
	.dbline 1684
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1686
; 
;    NOP();
	nop
	.dbline 1687
;    NOP();
	nop
	.dbline 1688
;    NOP();
	nop
	.dbline 1690
; 
;    NOP();
	nop
	.dbline 1691
;    NOP();
	nop
	.dbline 1692
;    NOP();
	nop
	.dbline 1694
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1696
;    
;    if (SER_Data_In) //Data 2
	sbis 0x6,2
	rjmp L116
X51:
	.dbline 1697
;       t |= BIT2;
	ori R20,4
L116:
	.dbline 1699
; 
;    NOP();
	nop
	.dbline 1700
;    NOP();
	nop
	.dbline 1701
;    NOP();
	nop
	.dbline 1703
; 
;    SER_CLK_H;
	sbi 0x5,1
	.dbline 1705
; 
;    NOP();
	nop
	.dbline 1706
;    NOP();
	nop
	.dbline 1707
;    NOP();
	nop
	.dbline 1709
; 
;    NOP();
	nop
	.dbline 1710
;    NOP();
	nop
	.dbline 1711
;    NOP();
	nop
	.dbline 1713
; 
;    SER_CLK_L;
	cbi 0x5,1
	.dbline 1715
;    
;    if (SER_Data_In) //Data 1
	sbis 0x6,2
	rjmp L118
X52:
	.dbline 1716
;       t |= BIT1;
	ori R20,2
L118:
	.dbline 1718
; 
;    NOP();
	nop
	.dbline 1719
;    NOP();
	nop
	.dbline 1720
;    NOP();
	nop
	.dbline 1722
; 
;    SER_CLK_H;
	sbi 0x5,1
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
	.dbline 1728
; 
;    NOP();
	nop
	.dbline 1729
;    NOP();
	nop
	.dbline 1730
;    NOP();
	nop
	.dbline 1732
; 
;    SER_Data_Out_1;
	sbi 0x5,2
	.dbline 1734
; 
;    if (SER_Data_In) //Data 0
	sbis 0x6,2
	rjmp L120
X53:
	.dbline 1735
;       t |= BIT0;
	ori R20,1
L120:
	.dbline 1737
; 
; 	*b = t;
	movw R30,R16
	std z+1,R21
	std z+0,R20
	.dbline -2
L105:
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
	.dbline 1741
; }
; /******************************************************************************/ 
; void spi_drv_writebytes(unsigned char *buff, unsigned short len)
; {
	.dbline 1742
; 	unsigned short i, d=0;
	clr R10
	clr R11
	.dbline 1744
; 
; 	for(i=0;i<len;i++)
	clr R20
	clr R21
	xjmp L126
L123:
	.dbline 1745
; 	{
	.dbline 1746
; 		WDR();
	wdr
	.dbline 1748
; #ifdef SLOW_COM		
; 		spi_selectChip();
	xcall _spi_selectChip
	.dbline 1749
; 		spi_write(buff[i]);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R16,z+0
	xcall _spi_write
	.dbline 1750
; 		spi_unselectChip();
	xcall _spi_unselectChip
	.dbline 1758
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
	.dbline 1759
; 	}
L124:
	.dbline 1744
	subi R20,255  ; offset = 1
	sbci R21,255
L126:
	.dbline 1744
	cp R20,R14
	cpc R21,R15
	brlo L123
X54:
	.dbline 1760
; 	i=0;
	clr R20
	clr R21
	.dbline -2
L122:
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
	.dbline 1764
; }
; /******************************************************************************/ 
; void spi_drv_readbytes(unsigned char *buff, unsigned short len)
; {
	.dbline 1766
; 	unsigned short i, d;
; 	unsigned short dummy_data = 0x00;
	clr R14
	clr R15
	.dbline 1776
; 	
; 	//FIX:Read the first dummy byte - by some reason the Master does not read the first byte sent by the Slave.
; /*
; 	WDR();
; 	spi_selectChip();
; 	spi_read(&d);
; 	spi_unselectChip();
; */	
; 	
; 	for(i=0;i<len;i++)
	clr R20
	clr R21
	xjmp L131
L128:
	.dbline 1777
; 	{
	.dbline 1778
; 		WDR();
	wdr
	.dbline 1780
; #ifdef SLOW_COM
; 		spi_selectChip();
	xcall _spi_selectChip
	.dbline 1781
; 		spi_read(&d);
	movw R16,R28
	xcall _spi_read
	.dbline 1782
; 		spi_unselectChip();
	xcall _spi_unselectChip
	.dbline 1789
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
	.dbline 1790
; 	}
L129:
	.dbline 1776
	subi R20,255  ; offset = 1
	sbci R21,255
L131:
	.dbline 1776
	cp R20,R12
	cpc R21,R13
	brlo L128
X55:
	.dbline 1791
;     i = i++;
	movw R2,R20
	subi R20,255  ; offset = 1
	sbci R21,255
	movw R20,R2
	.dbline -2
L127:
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
	.dbline 1795
; }
; /******************************************************************************/ 
; static BOOL Master_Transfer (void)
; {
	.dbline 1796
;     BOOL valid = FALSE;
	clr R20
	clr R21
	.dbline 1798
;     unsigned char boardtype;
; 	int i=0;
	.dbline 1804
; #ifdef FAST_COM
; 	int timeout = 256;
; #endif
; 
; #ifdef SLOW_COM
;     int timeout = 1024;
	ldi R22,1024
	ldi R23,4
	.dbline 1813
; #endif		
; /*    wait2(5000);
;     wait2(5000);
;     wait2(5000);
;     wait2(5000);
;     wait2(5000);
;     wait2(5000); */
; 
;     spi_drv_writebytes(spi_data, CMD_BUFFER_SIZE);
	ldi R18,256
	ldi R19,1
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _spi_drv_writebytes
	.dbline 1814
;     boardtype = spi_data[2];
	lds R10,_spi_data+2
	.dbline 1820
;     
; #ifdef FAST_COM
; 	wait2(5000);
; #endif
; #ifdef SLOW_COM	
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	.dbline 1821
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	.dbline 1822
; 	wait2(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait2
	xjmp L135
L134:
	.dbline 1826
; #endif
; 	
; 	while(1)
; 	{
	.dbline 1827
; 	 	spi_drv_readbytes(&spi_data[0], 1);
	ldi R18,1
	ldi R19,0
	ldi R16,<_spi_data
	ldi R17,>_spi_data
	xcall _spi_drv_readbytes
	.dbline 1828
; 		if(spi_data[0] == SLASH_CHAR)
	lds R24,_spi_data
	cpi R24,47
	brne L137
X56:
	.dbline 1829
; 			break;
	xjmp L136
L137:
	.dbline 1831
; 			
; 		if(spi_data[0] == CARRIAGE_RETURN)
	lds R24,_spi_data
	cpi R24,13
	brne L139
X57:
	.dbline 1832
; 			return FALSE;
	clr R16
	clr R17
	xjmp L132
L139:
	.dbline 1834
; 			
; 		if(--timeout == 0)
	movw R24,R22
	sbiw R24,1
	movw R22,R24
	cpi R22,0
	cpc R22,R23
	brne L141
X58:
	.dbline 1835
; 			return FALSE;
	clr R16
	clr R17
	xjmp L132
L141:
	.dbline 1837
; 			
; 		WDR();
	wdr
	.dbline 1838
; 	}
L135:
	.dbline 1825
	xjmp L134
L136:
	.dbline 1840
; 	
; 	spi_drv_readbytes(&spi_data[1], CMD_BUFFER_SIZE-1);
	ldi R18,255
	ldi R19,0
	ldi R16,<_spi_data+1
	ldi R17,>_spi_data+1
	xcall _spi_drv_readbytes
	.dbline 1843
; 
; //   	if(boardtype == spi_data[2])
;    		valid = TRUE;
	ldi R20,1
	ldi R21,0
	.dbline 1845
; 
;     return valid;
	movw R16,R20
	.dbline -2
L132:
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
	.dbline 1849
; }
; /******************************************************************************/ 
; unsigned char CalcCheckSum(unsigned char *binary_buf, int size)
; {
	.dbline 1850
; 	long acc = 0xAA;			/* Prime the accumulator */
	ldi R20,170
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1851
; 	for( ; size>0; size -= 1)		/* Accumulate the sum */
	xjmp L148
L145:
	.dbline 1852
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
L146:
	.dbline 1851
	subi R18,1
	sbci R19,0
L148:
	.dbline 1851
	clr R2
	clr R3
	cp R2,R18
	cpc R3,R19
	brlt L145
X59:
	xjmp L150
L149:
	.dbline 1855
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
L150:
	.dbline 1854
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
	brlt L149
X60:
	.dbline 1857
; 
; 	return  ~(unsigned char)acc;	/* Return the sum */
	mov R16,R2
	com R16
	.dbline -2
L144:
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
	.dbline 1865
; }
; /******************************************************************************/ 
; void Build_Master_write_message (unsigned char opcode, //opcode for the command
; 							  unsigned char n_boardtype,	//board type
;                               unsigned char msg_length,	//length of the completed packet.
;                               unsigned char data_length,	//length of the cmd_data buffer
;                               unsigned char *cmd_data)		//command specific data
; {
	.dbline 1869
; 
;     int i;
; 
;     for (i=0; i<CMD_BUFFER_SIZE; i++)
	clr R20
	clr R21
L153:
	.dbline 1870
; 	   spi_data[i] = 0x00;
	ldi R24,<_spi_data
	ldi R25,>_spi_data
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
L154:
	.dbline 1869
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 1869
	cpi R20,0
	ldi R30,1
	cpc R21,R30
	brlt L153
X61:
	.dbline 1872
; 	    
; 	spi_data[0] = SLASH_CHAR;
	ldi R24,47
	sts _spi_data,R24
	.dbline 1873
;     spi_data[1] = MSG_HDR;
	ldi R24,240
	sts _spi_data+1,R24
	.dbline 1874
;     spi_data[2] = n_boardtype;
	sts _spi_data+2,R14
	.dbline 1876
; 		
; 	spi_data[3] = opcode;
	sts _spi_data+3,R12
	.dbline 1878
; 
; 	for (i=0;i<data_length; i++)
	clr R20
	clr R21
	xjmp L163
L160:
	.dbline 1879
;     {
	.dbline 1880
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
	.dbline 1881
;     }
L161:
	.dbline 1878
	subi R20,255  ; offset = 1
	sbci R21,255
L163:
	.dbline 1878
	ldd R2,y+10
	clr R3
	cp R20,R2
	cpc R21,R3
	brlt L160
X62:
	.dbline 1882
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
	.dbline 1883
; 	spi_data[msg_length-1] = CARRIAGE_RETURN;
	ldi R24,<_spi_data-1
	ldi R25,>_spi_data-1
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,13
	std z+0,R24
	.dbline 1884
; 	spi_tx_len = msg_length;
	sts _spi_tx_len,R10
	.dbline -2
L152:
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
	.dbline 1889
; }
; 
; /******************************************************************************/
; BOOL Get_ModelNumber (unsigned char boardtype, unsigned short* modnum)
; {
	.dbline 1890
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
	.dbline 1896
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L168
X63:
	.dbline 1897
;     {
	.dbline 1898
; 		*modnum =  Bytes_to_Integer(RETURN_DATA,2);
	ldi R18,2
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+1,R17
	std z+0,R16
	.dbline 1899
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L167
L168:
	.dbline 1902
;     } 
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L167:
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
	.dbline 1906
; }
; /******************************************************************************/
; BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum)
; {
	.dbline 1907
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
	.dbline 1913
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L172
X64:
	.dbline 1914
;     {
	.dbline 1915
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
	.dbline 1916
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L171
L172:
	.dbline 1919
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L171:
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
	.dbline 1923
; }
; /******************************************************************************/
; BOOL Get_HardwareREV (unsigned char boardtype, unsigned int* hardrev)
; {
	.dbline 1924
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
	.dbline 1930
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L176
X65:
	.dbline 1931
;     {
	.dbline 1932
; 		*hardrev =  Bytes_to_Integer(RETURN_DATA,2);
	ldi R18,2
	ldi R19,0
	ldi R16,<_spi_data+4
	ldi R17,>_spi_data+4
	xcall _Bytes_to_Integer
	movw R30,R10
	std z+1,R17
	std z+0,R16
	.dbline 1933
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L175
L176:
	.dbline 1936
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L175:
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
	.dbline 1940
; }
; /******************************************************************************/
; BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev)
; {
	.dbline 1941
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
	.dbline 1947
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L180
X66:
	.dbline 1948
;     {
	.dbline 1949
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
	.dbline 1950
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L179
L180:
	.dbline 1953
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L179:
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
	.dbline 1957
; }
; /******************************************************************************/
; BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg)
; {
	.dbline 1958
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
	.dbline 1964
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L184
X67:
	.dbline 1965
;     {
	.dbline 1966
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
	.dbline 1967
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L183
L184:
	.dbline 1970
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L183:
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
	.dbline 1974
; }
; /******************************************************************************/
; BOOL Set_OutputMode (unsigned char boardtype, unsigned long output)
; {
	.dbline 1984
; 	unsigned char data_buffer[4];
; 
; /*	if (output == 0)
; 	   data_buffer[0] = 0;
; 	else if (output == 1)
; 	   data_buffer[0] = 5;
; 	else if (output == 2)
; 	   data_buffer[0] = 7; */
; 	   
; 	data_buffer[0] = output;      
	ldd R2,y+11
	ldd R3,y+12
	ldd R4,y+13
	ldd R5,y+14
	std y+6,R2
	.dbline 1985
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 1986
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 1987
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 1989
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
	.dbline 1995
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L187:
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
	.dbline 1999
; }
; /******************************************************************************/
; BOOL Get_OutputMode (unsigned char boardtype, unsigned long* output)
; {
	.dbline 2000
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
	.dbline 2006
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L192
X68:
	.dbline 2007
;     {
	.dbline 2008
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
	.dbline 2009
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L191
L192:
	.dbline 2012
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L191:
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
	.dbline 2016
; }
; /******************************************************************************/
; BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe)
; {
	.dbline 2019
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
	.dbline 2020
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2021
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2022
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2024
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
	.dbline 2030
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L195:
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
	.dbline 2034
; }
; /******************************************************************************/
; BOOL Get_LfeMode (unsigned char boardtype, float* lfe)
; {
	.dbline 2035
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
	.dbline 2041
;                 	  		boardtype,
;                             6,
;                             0,
;                             (void *)0);
; 
;     if (Master_Transfer())
	xcall _Master_Transfer
	cpi R16,0
	cpc R16,R17
	breq L200
X69:
	.dbline 2042
;     {
	.dbline 2043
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
	.dbline 2044
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L199
L200:
	.dbline 2047
;     }
; 
;     return FALSE;
	clr R16
	clr R17
	.dbline -2
L199:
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
	.dbline 2051
; }
; /******************************************************************************/
; BOOL Set_MMR_UM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
; {
	.dbline 2054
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
	brne L204
X70:
	.dbline 2055
; 	   data_buffer[0] = 0;
	clr R2
	std y+6,R2
	xjmp L205
L204:
	.dbline 2056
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
	brne L206
X71:
	.dbline 2057
; 	   data_buffer[0] = 60;   
	ldi R24,60
	std y+6,R24
	xjmp L207
L206:
	.dbline 2058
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
	brne L208
X72:
	.dbline 2059
; 	   data_buffer[0] = 80;   
	ldi R24,80
	std y+6,R24
	xjmp L209
L208:
	.dbline 2060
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
	brne L210
X73:
	.dbline 2061
; 	   data_buffer[0] = 100;   
	ldi R24,100
	std y+6,R24
	xjmp L211
L210:
	.dbline 2062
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
	brne L212
X74:
	.dbline 2063
; 	   data_buffer[0] = 120;   
	ldi R24,120
	std y+6,R24
	xjmp L213
L212:
	.dbline 2064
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
	brne L214
X75:
	.dbline 2065
; 	   data_buffer[0] = 140;   
	ldi R24,140
	std y+6,R24
L214:
L213:
L211:
L209:
L207:
L205:
	.dbline 2066
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2067
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2068
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2070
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
	.dbline 2076
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L203:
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
	.dbline 2080
; }
; /******************************************************************************/
; BOOL Set_MMR_DM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
; {
	.dbline 2083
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
	brne L220
X76:
	.dbline 2084
; 	   data_buffer[0] = 0;
	clr R2
	std y+6,R2
	xjmp L221
L220:
	.dbline 2085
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
	brne L222
X77:
	.dbline 2086
; 	   data_buffer[0] = 60;   
	ldi R24,60
	std y+6,R24
	xjmp L223
L222:
	.dbline 2087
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
	brne L224
X78:
	.dbline 2088
; 	   data_buffer[0] = 80;   
	ldi R24,80
	std y+6,R24
	xjmp L225
L224:
	.dbline 2089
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
	brne L226
X79:
	.dbline 2090
; 	   data_buffer[0] = 100;   
	ldi R24,100
	std y+6,R24
	xjmp L227
L226:
	.dbline 2091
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
	brne L228
X80:
	.dbline 2092
; 	   data_buffer[0] = 120;   
	ldi R24,120
	std y+6,R24
	xjmp L229
L228:
	.dbline 2093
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
	brne L230
X81:
	.dbline 2094
; 	   data_buffer[0] = 140;   
	ldi R24,140
	std y+6,R24
L230:
L229:
L227:
L225:
L223:
L221:
	.dbline 2095
; 	data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2096
; 	data_buffer[2] = 0;
	std y+8,R2
	.dbline 2097
; 	data_buffer[3] = 0;
	std y+9,R2
	.dbline 2099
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
	.dbline 2105
; 							boardtype,
; 							10,
; 							4,
; 							&data_buffer[0]);
; 
; 	return Master_Transfer();
	xcall _Master_Transfer
	.dbline -2
L219:
	.dbline 0 ; func end
	adiw R28,10
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data_buffer 6 A[4:4]c
	.dbsym l lfe_cuttoff 11 l
	.dbsym r boardtype 10 c
	.dbend
	.dbfunc e isDtsSpiReady _isDtsSpiReady fc
	.even
_isDtsSpiReady::
	.dbline -1
	.dbline 2109
; }
; /******************************************************************************/
; char isDtsSpiReady(void)
; {
	.dbline 2110
;    if (SER_Data_In)
	sbis 0x6,2
	rjmp L236
X82:
	.dbline 2111
;       return 1;
	ldi R16,1
	xjmp L235
L236:
	.dbline 2113
;    else
;       return 0; 
	clr R16
	.dbline -2
L235:
	.dbline 0 ; func end
	ret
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
	.dbline 2117
; }
; /******************************************************************************/
; BOOL Set_InputSource(unsigned char boardtype, unsigned long input_source)
; {
	.dbline 2120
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
	.dbline 2121
;    data_buffer[1] = 0;
	clr R2
	std y+7,R2
	.dbline 2122
;    data_buffer[2] = 0;
	std y+8,R2
	.dbline 2123
;    data_buffer[3] = 0;
	std y+9,R2
	.dbline 2125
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
	.dbline 2131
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
	.dbline 2135
; }
; /******************************************************************************/
; BOOL Get_MMR_Mode(unsigned char boardtype, unsigned long* mode)
; {
	.dbline 2136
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
	.dbline 2142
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
	.dbline 2143
;     {
	.dbline 2144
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
	.dbline 2145
;         return TRUE;
	ldi R16,1
	ldi R17,0
	xjmp L242
L243:
	.dbline 2148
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
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dstest.c
_spi_data:
	.blkb 256
	.dbsym s spi_data _spi_data A[256:256]c
; }
