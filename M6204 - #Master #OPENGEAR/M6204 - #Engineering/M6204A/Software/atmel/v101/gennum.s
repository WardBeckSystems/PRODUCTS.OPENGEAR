	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\gennum.c
	.dbfunc e READ_GS1559_STATUS _READ_GS1559_STATUS fV
	.even
_READ_GS1559_STATUS::
	.dbline -1
	.dbline 83
; #include "common.h"
; #include "gennum.h"
; #include "altera.h"
; 
; //unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi;
; unsigned int gs1531_video_standard;
; unsigned char gs1559_video_standard;
; unsigned char gs1559_interlace_progressive;
; unsigned char gs1559_locked;
; unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, psmpte, dvb_asi;
; unsigned char lock31;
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
; 	ERROR_LED_OFF;
; 	CD = 1;
; 	SD_LED_ON;
; 	if (sd_hd != 0){
; 	 	HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
; 		}
; 	else{
; 	 	HD_LED_ON;
; 		sdi_format = HD_FORMAT;
; 		}
; 	}	 	  	 	   	  	  
;  else{
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	ERROR_LED_ON;
; 	SD_LED_OFF;
; 	HD_LED_OFF;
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
; /******************************************************************/
; void READ_GS1559_STATUS(void)
; {
	.dbline 84
;  rc_byp = (ALTERA_BUFFER_in[0] & BIT3) >> 3;		
	lds R24,_ALTERA_BUFFER_in
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _rc_byp,R24
	.dbline 85
;  lock59 = (ALTERA_BUFFER_in[0] & BIT6) >> 6;		
	lds R24,_ALTERA_BUFFER_in
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock59,R24
	.dbline 86
;  smpte =  (ALTERA_BUFFER_in[0] & BIT2) >> 2;		
	lds R24,_ALTERA_BUFFER_in
	andi R24,4
	lsr R24
	lsr R24
	sts _smpte,R24
	.dbline 87
;  sd_hd =  (ALTERA_BUFFER_in[0] & BIT7) >> 7;	
	lds R24,_ALTERA_BUFFER_in
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _sd_hd,R24
	.dbline 88
;  dvb_asi = (ALTERA_BUFFER_in[0] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _dvb_asi,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 92
; }
; /***************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 94
;  //if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
;  if (smpte != NO_LOCK){
	lds R2,_smpte
	tst R2
	breq L5
X0:
	.dbline 94
	.dbline 100
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	//CD = 1;
; 	//SD_LED_ON;
; 	if (sd == YES){
	lds R24,_sd
	cpi R24,1
	brne L7
X1:
	.dbline 100
	.dbline 102
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	ldi R24,1
	sts _sdi_format,R24
	.dbline 103
; 		}
	xjmp L6
L7:
	.dbline 104
; 	else if (hd == YES){
	lds R24,_hd
	cpi R24,1
	brne L6
X2:
	.dbline 104
	.dbline 106
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 107
; 		}
	.dbline 113
; /*	else{
; 	    //SD_LED_OFF;
; 		//HD_LED_OFF;
; 		sdi_format = NO_LOCK;
; 		}*/
; 	}	 	  	 	   	  	  
	xjmp L6
L5:
	.dbline 114
;  else{
	.dbline 121
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	//CD = 0;
; 	sdi_format = NO_LOCK;
	clr R2
	sts _sdi_format,R2
	.dbline 122
; 	}	 
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_HD_SD_CONTROL _PROCESS_HD_SD_CONTROL fV
	.even
_PROCESS_HD_SD_CONTROL::
	.dbline -1
	.dbline 126
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
	.dbline 128
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
	lds R2,_sd_hd
	tst R2
	breq L12
X3:
	.dbline 128
	.dbline 131
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
	nop
	.dbline 132
; 	}
	xjmp L13
L12:
	.dbline 133
;  else{
	.dbline 136
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
	nop
	.dbline 137
; 	}	
L13:
	.dbline -2
L11:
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
	.dbline 141
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 144
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 146
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L18
L15:
	.dbline 146
	.dbline 147
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L19
X4:
	.dbline 148
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L20
L19:
	.dbline 150
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L20:
	.dbline 152
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 154
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 155
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 156
;  	 }
L16:
	.dbline 146
	inc R20
L18:
	.dbline 146
	cpi R20,16
	brlo L15
X5:
	.dbline 158
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L24
L21:
	.dbline 158
	.dbline 159
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L25
X6:
	.dbline 160
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L26
L25:
	.dbline 162
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L26:
	.dbline 164
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 166
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 167
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 168
;  	 }
L22:
	.dbline 158
	inc R20
L24:
	.dbline 158
	cpi R20,16
	brlo L21
X7:
	.dbline -2
L14:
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
	.dbline 172
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
	.dbline 175
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 177
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 179
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 181
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L31
L28:
	.dbline 181
	.dbline 182
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L32
X8:
	.dbline 183
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L33
L32:
	.dbline 185
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L33:
	.dbline 187
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 189
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 190
;   	 GS1559_CLOCK_LOW;
	cbi 0x5,3
	.dbline 191
;  	 }
L29:
	.dbline 181
	inc R22
L31:
	.dbline 181
	cpi R22,16
	brlo L28
X9:
	.dbline 193
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L37
L34:
	.dbline 193
	.dbline 194
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 196
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 198
;   
;   	 if ((GS1559_DATA_READ) == 0) 
	sbic 0x6,6
	rjmp L38
X10:
	.dbline 199
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L39
L38:
	.dbline 201
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L39:
	.dbline 203
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,3
	.dbline 205
;   
; 	 }
L35:
	.dbline 193
	inc R22
L37:
	.dbline 193
	cpi R22,16
	brlo L34
X11:
	.dbline 207
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L27:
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
	.dbline 211
; }
; /******************************************************************/
; void GS1559_READ_REGISTER(void)
; {
	.dbline 214
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 216
;  
;  temp = GS1559_READ(1);
	ldi R16,1
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 218
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline 232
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
	.dbline 234
;  
;  temp = GS1559_READ(4);
	ldi R16,4
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 235
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R18,10
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,124
	xcall lsr16
	sts _gs1559_video_standard,R16
	.dbline 236
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
	ldi R18,9
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,2
	xcall lsr16
	sts _gs1559_interlace_progressive,R16
	.dbline 237
;  gs1559_locked = (temp & BIT8) >> 8;
	movw R24,R20
	andi R24,0
	andi R25,1
	mov R24,R25
	clr R25
	sts _gs1559_locked,R24
	.dbline 239
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L40:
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
	.dbline 244
;   
; }
; /******************************************************************/
; void GS1559_WRITE_REGISTER(void)
; {
	.dbline 245
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 247
;  
;  GS1559_WRITE(0x001A, 0x0000);
	clr R18
	clr R19
	ldi R16,26
	ldi R17,0
	xcall _GS1559_WRITE
	.dbline 249
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L41:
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
	.dbline 257
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************/
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 260
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 262
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L46
L43:
	.dbline 262
	.dbline 263
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L47
X12:
	.dbline 264
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L48
L47:
	.dbline 266
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L48:
	.dbline 268
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 270
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 271
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 272
;  	 }
L44:
	.dbline 262
	inc R20
L46:
	.dbline 262
	cpi R20,16
	brlo L43
X13:
	.dbline 274
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L52
L49:
	.dbline 274
	.dbline 275
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L53
X14:
	.dbline 276
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L54
L53:
	.dbline 278
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L54:
	.dbline 280
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 282
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 283
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 284
;  	 }
L50:
	.dbline 274
	inc R20
L52:
	.dbline 274
	cpi R20,16
	brlo L49
X15:
	.dbline -2
L42:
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
	.dbline 288
; }	 
; /*****************************************************************/
; unsigned char GS1531_READ(unsigned int address)
; {
	.dbline 291
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 293
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 295
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 297
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L59
L56:
	.dbline 297
	.dbline 298
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L60
X16:
	.dbline 299
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L61
L60:
	.dbline 301
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L61:
	.dbline 303
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 305
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x5,3
	.dbline 306
;   	 GS1531_CLOCK_LOW;
	cbi 0x5,3
	.dbline 307
;  	 }
L57:
	.dbline 297
	inc R22
L59:
	.dbline 297
	cpi R22,16
	brlo L56
X17:
	.dbline 309
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L65
L62:
	.dbline 309
	.dbline 310
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 312
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 314
;   
;   	 if ((GS1531_DATA_READ) == 0) 
	sbic 0x3,6
	rjmp L66
X18:
	.dbline 315
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L67
L66:
	.dbline 317
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L67:
	.dbline 319
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,3
	.dbline 321
;   
; 	 }
L63:
	.dbline 309
	inc R22
L65:
	.dbline 309
	cpi R22,16
	brlo L62
X19:
	.dbline 323
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L55:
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
	.dbline 328
; }
; 
; /******************************************************************/
; void GS1531_READ_REGISTER(void)
; {
	.dbline 329
;  GS1531_CS_LOW;
	cbi 0x5,5
	.dbline 331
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
	.dbline 333
;  
;  GS1531_CS_HIGH;
	sbi 0x5,5
	.dbline -2
L68:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\gennum.c
_dvb_asi::
	.blkb 1
	.dbsym e dvb_asi _dvb_asi c
_psmpte::
	.blkb 1
	.dbsym e psmpte _psmpte c
_lock31::
	.blkb 1
	.dbsym e lock31 _lock31 c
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
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
_lock59::
	.blkb 1
	.dbsym e lock59 _lock59 c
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
