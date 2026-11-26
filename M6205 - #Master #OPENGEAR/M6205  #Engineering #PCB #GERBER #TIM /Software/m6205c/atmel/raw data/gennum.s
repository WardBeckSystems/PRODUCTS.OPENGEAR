	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\gennum.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\gennum.c
_CD::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\gennum.c
	.dbsym e CD _CD c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\gennum.c
	.dbfunc e READ_GS1559_STATUS _READ_GS1559_STATUS fV
	.even
_READ_GS1559_STATUS::
	.dbline -1
	.dbline 91
; #include "common.h"
; #include "Dashboard1.h"
; 
; unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi;
; unsigned int gs1531_video_standard;
; unsigned char gs1559_video_standard;
; unsigned char gs1559_interlace_progressive;
; unsigned char gs1559_locked;
; unsigned char CD = NO;
;  
; void READ_GS1560_STATUS(void);
; void PROCESS_SDI_LOCK_STATUS(void);
; void PROCESS_HD_SD_CONTROL(void);
; void READ_GS1559_STATUS(void);
; void PROCESS_SDI_LOCK_STATUS(void);
; void PROCESS_HD_SD_CONTROL(void);
; void GS1531_WRITE(unsigned int address, unsigned int data);
; void GS1559_WRITE(unsigned int address, unsigned int data);
; unsigned char GS1559_READ(unsigned int address);
; unsigned char GS1531_READ(unsigned int address);
; void GS1531_READ_REGISTER(void);
; void GS1559_READ_REGISTER(void);
; void GS1559_WRITE_REGISTER(void);
; 
; #ifdef GS1560
; /******************************************************************/
; void READ_GS1560_STATUS(void)
; {
;  rc_byp = RC_BYP_mask & PINE;		
;  lock60 = lock60_mask & PIND;		
;  smpte =  SMPTE_mask & PING;		
;  sd_hd =  SD_HD_mask & PIND;		
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
;  if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	CD = 1;
; 	//SD_LED_ON;
; 	if (sd_hd != 0){
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
; 		}
; 	else{
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
; 		}
; 	}	 	  	 	   	  	  
;  else{
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	CD = 0;
; 	sdi_format = NO_LOCK;
; 	}	 
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
; 	PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	PORTG &= ~BIT20_10_mask;		//10 bit mode
; 	}
;  else{
; 	PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	}	
; }
; /******************************************************************/
; #endif
; 
; #ifdef GS1559
; /******************************************************************
; void READ_GS1559_STATUS(void)
; {
;  //rc_byp = (PINC & BIT3) >> 3;		
;  //lock59 = PINC & BIT0;		
;  //smpte =  (PINC & BIT4) >> 4;
;  smpte = (PINB & BIT7) >> 7;
;  sd_hd =  (PINB & BIT6) >> 1;	
;  //dvb_asi = (PINC & BIT5) >> 5;
; }
; /******************************************************************/
; void READ_GS1559_STATUS(void)
; {
	.dbline 95
;  //rc_byp = (PINC & BIT3) >> 3;		
;  //lock59 = PINC & BIT0;		
;  //smpte =  (PINC & BIT4) >> 4;
;  smpte = (PINB & BIT7) >> 7;
	in R24,0x3
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _smpte,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 103
;  //smpte = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
;  //sd_hd =  (PINC & BIT1) >> 1;
;  //sd_hd = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
;  //dvb_asi = (PINC & BIT5) >> 5;
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 105
;  //if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
;  if (smpte != NO_LOCK){
	lds R2,_smpte
	tst R2
	breq L4
X0:
	.dbline 105
	.dbline 109
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	CD = 1;
	ldi R24,1
	sts _CD,R24
	.dbline 111
; 	//SD_LED_ON;
; 	if (sd == YES){
	lds R24,_sd
	cpi R24,1
	brne L6
X1:
	.dbline 111
	.dbline 113
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	ldi R24,1
	sts _sdi_format,R24
	.dbline 114
; 		}
	xjmp L5
L6:
	.dbline 115
; 	else if (hd == YES){
	lds R24,_hd
	cpi R24,1
	brne L5
X2:
	.dbline 115
	.dbline 117
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 118
; 		}
	.dbline 124
; /*	else{
; 	    //SD_LED_OFF;
; 		//HD_LED_OFF;
; 		sdi_format = NO_LOCK;
; 		}*/
; 	}	 	  	 	   	  	  
	xjmp L5
L4:
	.dbline 125
;  else{
	.dbline 131
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	CD = 0;
	clr R2
	sts _CD,R2
	.dbline 132
; 	sdi_format = NO_LOCK;
	sts _sdi_format,R2
	.dbline 133
; 	}	 
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_HD_SD_CONTROL _PROCESS_HD_SD_CONTROL fV
	.even
_PROCESS_HD_SD_CONTROL::
	.dbline -1
	.dbline 137
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
	.dbline 139
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
	lds R2,_sd_hd
	tst R2
	breq L11
X3:
	.dbline 139
	.dbline 142
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
	nop
	.dbline 143
; 	}
	xjmp L12
L11:
	.dbline 144
;  else{
	.dbline 147
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
	nop
	.dbline 148
; 	}	
L12:
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e GS1559_WRITE _GS1559_WRITE fV
;              i -> R20
;       data_out -> R18,R19
;        address -> R16,R17
	.even
_GS1559_WRITE::
	st -y,R20
	.dbline -1
	.dbline 152
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 155
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 157
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L17
L14:
	.dbline 157
	.dbline 158
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L18
X4:
	.dbline 159
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L19
L18:
	.dbline 161
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L19:
	.dbline 163
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 165
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 166
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 167
;  	 }
L15:
	.dbline 157
	inc R20
L17:
	.dbline 157
	cpi R20,16
	brlo L14
X5:
	.dbline 169
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L23
L20:
	.dbline 169
	.dbline 170
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L24
X6:
	.dbline 171
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L25
L24:
	.dbline 173
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L25:
	.dbline 175
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 177
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 178
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 179
;  	 }
L21:
	.dbline 169
	inc R20
L23:
	.dbline 169
	cpi R20,16
	brlo L20
X7:
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1559_READ _GS1559_READ fc
;        data_in -> R20
;              i -> R22
;        address -> R16,R17
	.even
_GS1559_READ::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 183
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
	.dbline 186
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 188
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 190
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 192
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L30
L27:
	.dbline 192
	.dbline 193
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L31
X8:
	.dbline 194
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L32
L31:
	.dbline 196
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L32:
	.dbline 198
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 200
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 201
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 202
;  	 }
L28:
	.dbline 192
	inc R22
L30:
	.dbline 192
	cpi R22,16
	brlo L27
X9:
	.dbline 204
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L36
L33:
	.dbline 204
	.dbline 205
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 207
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 209
;   
;   	 if ((GS1559_DATA_READ) == 0) 
	sbic 0x6,6
	rjmp L37
X10:
	.dbline 210
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L38
L37:
	.dbline 212
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L38:
	.dbline 214
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,3
	.dbline 216
;   
; 	 }
L34:
	.dbline 204
	inc R22
L36:
	.dbline 204
	cpi R22,16
	brlo L33
X11:
	.dbline 218
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L26:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1559_READ_REGISTER _GS1559_READ_REGISTER fV
;           temp -> R20,R21
	.even
_GS1559_READ_REGISTER::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 222
; }
; /******************************************************************/
; void GS1559_READ_REGISTER(void)
; {
	.dbline 225
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 227
;  
;  temp = GS1559_READ(1);
	ldi R16,1
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 229
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline 243
;  
; /* GS1559_CS_LOW;
;  
;  temp = GS1559_READ(0x000C);
;  
;  GS1559_CS_HIGH;
; 
;  GS1559_CS_LOW;
;  
;  temp = GS1559_READ(0x000D);
;  
;  GS1559_CS_HIGH;
; */
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 245
;  
;  temp = GS1559_READ(4);
	ldi R16,4
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 246
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R18,10
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,124
	xcall lsr16
	sts _gs1559_video_standard,R16
	.dbline 247
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
	ldi R18,9
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,2
	xcall lsr16
	sts _gs1559_interlace_progressive,R16
	.dbline 248
;  gs1559_locked = (temp & BIT8) >> 8;
	movw R24,R20
	andi R24,0
	andi R25,1
	mov R24,R25
	clr R25
	sts _gs1559_locked,R24
	.dbline 250
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r temp 20 i
	.dbend
	.dbfunc e GS1559_WRITE_REGISTER _GS1559_WRITE_REGISTER fV
	.even
_GS1559_WRITE_REGISTER::
	.dbline -1
	.dbline 255
;   
; }
; /******************************************************************/
; void GS1559_WRITE_REGISTER(void)
; {
	.dbline 256
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 258
;  
;  GS1559_WRITE(0x001A, 0x0000);
	clr R18
	clr R19
	ldi R16,26
	ldi R17,0
	xcall _GS1559_WRITE
	.dbline 260
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e GS1531_WRITE _GS1531_WRITE fV
;              i -> R20
;       data_out -> R18,R19
;        address -> R16,R17
	.even
_GS1531_WRITE::
	st -y,R20
	.dbline -1
	.dbline 268
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************/
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 271
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 273
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L45
L42:
	.dbline 273
	.dbline 274
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L46
X12:
	.dbline 275
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L47
L46:
	.dbline 277
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L47:
	.dbline 279
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 281
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 282
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 283
;  	 }
L43:
	.dbline 273
	inc R20
L45:
	.dbline 273
	cpi R20,16
	brlo L42
X13:
	.dbline 285
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L51
L48:
	.dbline 285
	.dbline 286
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L52
X14:
	.dbline 287
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L53
L52:
	.dbline 289
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L53:
	.dbline 291
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 293
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 294
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 295
;  	 }
L49:
	.dbline 285
	inc R20
L51:
	.dbline 285
	cpi R20,16
	brlo L48
X15:
	.dbline -2
L41:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ _GS1531_READ fc
;        data_in -> R20
;              i -> R22
;        address -> R16,R17
	.even
_GS1531_READ::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 299
; }	 
; /*****************************************************************/
; unsigned char GS1531_READ(unsigned int address)
; {
	.dbline 302
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 304
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 306
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 308
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L58
L55:
	.dbline 308
	.dbline 309
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L59
X16:
	.dbline 310
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L60
L59:
	.dbline 312
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L60:
	.dbline 314
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 316
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 317
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 318
;  	 }
L56:
	.dbline 308
	inc R22
L58:
	.dbline 308
	cpi R22,16
	brlo L55
X17:
	.dbline 320
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L64
L61:
	.dbline 320
	.dbline 321
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 323
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 325
;   
;   	 if ((GS1531_DATA_READ) == 0) 
	sbic 0x3,6
	rjmp L65
X18:
	.dbline 326
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L66
L65:
	.dbline 328
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L66:
	.dbline 330
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,3
	.dbline 332
;   
; 	 }
L62:
	.dbline 320
	inc R22
L64:
	.dbline 320
	cpi R22,16
	brlo L61
X19:
	.dbline 334
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L54:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ_REGISTER _GS1531_READ_REGISTER fV
	.even
_GS1531_READ_REGISTER::
	.dbline -1
	.dbline 339
; }
; 
; /******************************************************************/
; void GS1531_READ_REGISTER(void)
; {
	.dbline 340
;  GS1531_CS_LOW;
	cbi 0x5,5
	.dbline 342
;  
;  gs1531_video_standard = (GS1531_READ(4) & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R16,4
	ldi R17,0
	xcall _GS1531_READ
	ldi R18,10
	ldi R19,0
	clr R17
	andi R16,0
	andi R17,124
	xcall asr16
	sts _gs1531_video_standard+1,R17
	sts _gs1531_video_standard,R16
	.dbline 344
;  
;  GS1531_CS_HIGH;
	sbi 0x5,5
	.dbline -2
L67:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\gennum.c
_dvb_asi::
	.blkb 1
	.dbsym e dvb_asi _dvb_asi c
_gs1559_locked::
	.blkb 1
	.dbsym e gs1559_locked _gs1559_locked c
_gs1559_interlace_progressive::
	.blkb 1
	.dbsym e gs1559_interlace_progressive _gs1559_interlace_progressive c
_gs1559_video_standard::
	.blkb 1
	.dbsym e gs1559_video_standard _gs1559_video_standard c
_gs1531_video_standard::
	.blkb 2
	.dbsym e gs1531_video_standard _gs1531_video_standard i
_lock59::
	.blkb 1
	.dbsym e lock59 _lock59 c
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
_sd_hd::
	.blkb 1
	.dbsym e sd_hd _sd_hd c
_smpte::
	.blkb 1
	.dbsym e smpte _smpte c
_rc_byp::
	.blkb 1
	.dbsym e rc_byp _rc_byp c
; }
; 
; #endif
;  
