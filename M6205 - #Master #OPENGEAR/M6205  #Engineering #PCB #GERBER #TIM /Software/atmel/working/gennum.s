	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
_CD::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
	.dbsym e CD _CD c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
	.dbfunc e READ_GS1559_STATUS _READ_GS1559_STATUS fV
	.even
_READ_GS1559_STATUS::
	.dbline -1
	.dbline 80
; #include "common.h"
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
	.dbline 85
;  sd_hd =  (PINB & BIT6) >> 1;	
	in R24,0x3
	andi R24,64
	lsr R24
	sts _sd_hd,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 90
;  //dvb_asi = (PINC & BIT5) >> 5;
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 92
	lds R2,_smpte
	tst R2
	breq L3
X0:
	.dbline 92
;  //if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
;  if (smpte != NO_LOCK){
	.dbline 96
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	CD = 1;
	ldi R24,1
	sts _CD,R24
	.dbline 98
	lds R2,_sd_hd
	tst R2
	breq L5
X1:
	.dbline 98
; 	//SD_LED_ON;
; 	if (sd_hd != 0){
	.dbline 100
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	sts _sdi_format,R24
	.dbline 101
; 		}
	xjmp L4
L5:
	.dbline 102
; 	else{
	.dbline 104
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 105
; 		}
	.dbline 106
; 	}	 	  	 	   	  	  
	xjmp L4
L3:
	.dbline 107
	.dbline 113
	clr R2
	sts _CD,R2
	.dbline 114
	sts _sdi_format,R2
	.dbline 115
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_HD_SD_CONTROL _PROCESS_HD_SD_CONTROL fV
	.even
_PROCESS_HD_SD_CONTROL::
	.dbline -1
	.dbline 119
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
	.dbline 121
	lds R2,_sd_hd
	tst R2
	breq L8
X2:
	.dbline 121
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
	.dbline 124
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
	nop
	.dbline 125
; 	}
	xjmp L9
L8:
	.dbline 126
	.dbline 129
	nop
	.dbline 130
L9:
	.dbline -2
L7:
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
	st -y,R21
	.dbline -1
	.dbline 134
;  else{
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
; 	}	
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 137
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 139
	clr R20
	xjmp L14
L11:
	.dbline 139
;  
;  for (i=0;i<16;i++){ 	  			  
	.dbline 140
;  	 if ((address & BIT15) == 0)
	movw R24,R16
	andi R24,0
	andi R25,128
	cpi R24,0
	cpc R24,R25
	brne L15
X3:
	.dbline 141
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L16
L15:
	.dbline 143
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L16:
	.dbline 145
	lsl R16
	rol R17
	.dbline 147
	sbi 0x5,3
	.dbline 148
	cbi 0x5,3
	.dbline 149
L12:
	.dbline 139
	inc R20
L14:
	.dbline 139
	cpi R20,16
	brlo L11
X4:
	.dbline 151
	clr R20
	xjmp L20
L17:
	.dbline 151
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1559_CLOCK_HIGH;
;   	 GS1559_CLOCK_LOW;
;  	 }
;   
;   for (i=0;i<16;i++){ 	  			  
	.dbline 152
;  	 if ((data_out & BIT15) == 0)
	movw R24,R18
	andi R24,0
	andi R25,128
	cpi R24,0
	cpc R24,R25
	brne L21
X5:
	.dbline 153
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L22
L21:
	.dbline 155
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L22:
	.dbline 157
	lsl R18
	rol R19
	.dbline 159
	sbi 0x5,3
	.dbline 160
	cbi 0x5,3
	.dbline 161
L18:
	.dbline 151
	inc R20
L20:
	.dbline 151
	cpi R20,16
	brlo L17
X6:
	.dbline -2
L10:
	ld R21,y+
	ld R20,y+
	.dbline 0 ; func end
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
	xcall push_xgsety
	.dbline -1
	.dbline 165
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
; 
;   	 GS1559_CLOCK_HIGH;
;   	 GS1559_CLOCK_LOW;
;  	 }
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
	.dbline 168
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 170
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 172
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 174
	clr R22
	xjmp L27
L24:
	.dbline 174
;  
;  for (i=0;i<16;i++){ 	  			  
	.dbline 175
;  	 if ((address & BIT15) == 0)
	movw R24,R16
	andi R24,0
	andi R25,128
	cpi R24,0
	cpc R24,R25
	brne L28
X7:
	.dbline 176
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L29
L28:
	.dbline 178
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L29:
	.dbline 180
	lsl R16
	rol R17
	.dbline 182
	sbi 0x5,3
	.dbline 183
	cbi 0x5,3
	.dbline 184
L25:
	.dbline 174
	inc R22
L27:
	.dbline 174
	cpi R22,16
	brlo L24
X8:
	.dbline 186
	clr R22
	xjmp L33
L30:
	.dbline 186
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1559_CLOCK_HIGH;
;   	 GS1559_CLOCK_LOW;
;  	 }
; 
;  for (i=0;i<16;i++){
	.dbline 187
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 189
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 191
;   
;   	 if ((GS1559_DATA_READ) == 0) 
	in R24,0x6
	andi R24,64
	brne L34
X9:
	.dbline 192
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L35
L34:
	.dbline 194
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L35:
	.dbline 196
	cbi 0x5,3
	.dbline 198
L31:
	.dbline 186
	inc R22
L33:
	.dbline 186
	cpi R22,16
	brlo L30
X10:
	.dbline 200
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
;   
; 	 }
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L23:
	xcall pop_xgsety
	.dbline 0 ; func end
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
	.dbline 204
; #include "common.h"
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
;  //rc_byp = (PINC & BIT3) >> 3;		
;  //lock59 = PINC & BIT0;		
;  //smpte =  (PINC & BIT4) >> 4;
;  smpte = (PINB & BIT7) >> 7;
;  sd_hd =  (PINB & BIT6) >> 1;	
;  //dvb_asi = (PINC & BIT5) >> 5;
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
;  //if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
;  if (smpte != NO_LOCK){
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
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
; 	}
;  else{
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
; 	}	
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
;  
;  for (i=0;i<16;i++){ 	  			  
;  	 if ((address & BIT15) == 0)
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1559_CLOCK_HIGH;
;   	 GS1559_CLOCK_LOW;
;  	 }
;   
;   for (i=0;i<16;i++){ 	  			  
;  	 if ((data_out & BIT15) == 0)
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
; 
;   	 GS1559_CLOCK_HIGH;
;   	 GS1559_CLOCK_LOW;
;  	 }
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
;  
;  address |= BIT15;			 // read bit = 1
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
;  
;  for (i=0;i<16;i++){ 	  			  
;  	 if ((address & BIT15) == 0)
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1559_CLOCK_HIGH;
;   	 GS1559_CLOCK_LOW;
;  	 }
; 
;  for (i=0;i<16;i++){
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
;   
;   	 if ((GS1559_DATA_READ) == 0) 
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
;   
; 	 }
; 	 
;  return data_in;
; }
; /******************************************************************/
; void GS1559_READ_REGISTER(void)
; {
	.dbline 207
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 209
;  
;  temp = GS1559_READ(1);
	ldi R16,1
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 211
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline 225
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
	.dbline 227
;  
;  temp = GS1559_READ(4);
	ldi R16,4
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 228
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R18,10
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,124
	xcall lsr16
	sts _gs1559_video_standard,R16
	.dbline 229
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
	ldi R18,9
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,2
	xcall lsr16
	sts _gs1559_interlace_progressive,R16
	.dbline 230
;  gs1559_locked = (temp & BIT8) >> 8;
	movw R24,R20
	andi R24,0
	andi R25,1
	mov R24,R25
	clr R25
	sts _gs1559_locked,R24
	.dbline 232
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L36:
	ld R21,y+
	ld R20,y+
	.dbline 0 ; func end
	ret
	.dbsym r temp 20 i
	.dbend
	.dbfunc e GS1559_WRITE_REGISTER _GS1559_WRITE_REGISTER fV
	.even
_GS1559_WRITE_REGISTER::
	.dbline -1
	.dbline 237
;   
; }
; /******************************************************************/
; void GS1559_WRITE_REGISTER(void)
; {
	.dbline 238
;  GS1559_CS_LOW;
	cbi 0x5,4
	.dbline 240
;  
;  GS1559_WRITE(0x001A, 0x0000);
	clr R18
	clr R19
	ldi R16,26
	ldi R17,0
	xcall _GS1559_WRITE
	.dbline 242
;  
;  GS1559_CS_HIGH;
	sbi 0x5,4
	.dbline -2
L37:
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
	st -y,R21
	.dbline -1
	.dbline 250
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************/
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 253
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 255
	clr R20
	xjmp L42
L39:
	.dbline 255
;  
;  for (i=0;i<16;i++){ 	  			  
	.dbline 256
;  	 if ((address & BIT15) == 0)
	movw R24,R16
	andi R24,0
	andi R25,128
	cpi R24,0
	cpc R24,R25
	brne L43
X11:
	.dbline 257
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L44
L43:
	.dbline 259
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L44:
	.dbline 261
	lsl R16
	rol R17
	.dbline 263
	sbi 0x5,3
	.dbline 264
	cbi 0x5,3
	.dbline 265
L40:
	.dbline 255
	inc R20
L42:
	.dbline 255
	cpi R20,16
	brlo L39
X12:
	.dbline 267
	clr R20
	xjmp L48
L45:
	.dbline 267
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1531_CLOCK_HIGH;
;   	 GS1531_CLOCK_LOW;
;  	 }
;   
;   for (i=0;i<16;i++){ 	  			  
	.dbline 268
;  	 if ((data_out & BIT15) == 0)
	movw R24,R18
	andi R24,0
	andi R25,128
	cpi R24,0
	cpc R24,R25
	brne L49
X13:
	.dbline 269
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L50
L49:
	.dbline 271
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L50:
	.dbline 273
	lsl R18
	rol R19
	.dbline 275
	sbi 0x5,3
	.dbline 276
	cbi 0x5,3
	.dbline 277
L46:
	.dbline 267
	inc R20
L48:
	.dbline 267
	cpi R20,16
	brlo L45
X14:
	.dbline -2
L38:
	ld R21,y+
	ld R20,y+
	.dbline 0 ; func end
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
	xcall push_xgsety
	.dbline -1
	.dbline 281
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
; 
;   	 GS1531_CLOCK_HIGH;
;   	 GS1531_CLOCK_LOW;
;  	 }
; }	 
; /*****************************************************************/
; unsigned char GS1531_READ(unsigned int address)
; {
	.dbline 284
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 286
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 288
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x5,3
	.dbline 290
	clr R22
	xjmp L55
L52:
	.dbline 290
;  
;  for (i=0;i<16;i++){ 	  			  
	.dbline 291
;  	 if ((address & BIT15) == 0)
	movw R24,R16
	andi R24,0
	andi R25,128
	cpi R24,0
	cpc R24,R25
	brne L56
X15:
	.dbline 292
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x8,7
	xjmp L57
L56:
	.dbline 294
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x8,7
L57:
	.dbline 296
	lsl R16
	rol R17
	.dbline 298
	sbi 0x5,3
	.dbline 299
	cbi 0x5,3
	.dbline 300
L53:
	.dbline 290
	inc R22
L55:
	.dbline 290
	cpi R22,16
	brlo L52
X16:
	.dbline 302
	clr R22
	xjmp L61
L58:
	.dbline 302
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1531_CLOCK_HIGH;
;   	 GS1531_CLOCK_LOW;
;  	 }
; 
;  for (i=0;i<16;i++){
	.dbline 303
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,3
	.dbline 305
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 307
;   
;   	 if ((GS1531_DATA_READ) == 0) 
	in R24,0x3
	andi R24,64
	brne L62
X17:
	.dbline 308
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L63
L62:
	.dbline 310
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L63:
	.dbline 312
	cbi 0x5,3
	.dbline 314
L59:
	.dbline 302
	inc R22
L61:
	.dbline 302
	cpi R22,16
	brlo L58
X18:
	.dbline 316
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
;   
; 	 }
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L51:
	xcall pop_xgsety
	.dbline 0 ; func end
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ_REGISTER _GS1531_READ_REGISTER fV
	.even
_GS1531_READ_REGISTER::
	.dbline -1
	.dbline 321
; }
; 
; /******************************************************************/
; void GS1531_READ_REGISTER(void)
; {
	.dbline 322
;  GS1531_CS_LOW;
	cbi 0x5,5
	.dbline 324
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
	.dbline 326
;  
;  GS1531_CS_HIGH;
	sbi 0x5,5
	.dbline -2
L64:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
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
