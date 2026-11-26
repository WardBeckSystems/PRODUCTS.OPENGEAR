	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\gennum.c
	.dbfunc e READ_GS1559_STATUS _READ_GS1559_STATUS fV
	.even
_READ_GS1559_STATUS::
	.dbline -1
	.dbline 92
; #include "common.h"
; #include "Dashboard1.h"
; 
; //unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi, psmpte;
; //unsigned int gs1531_video_standard;
; //unsigned char gs1559_video_standard;
; //unsigned char gs1559_interlace_progressive;
; //unsigned char gs1559_locked;
; //unsigned char CD = NO;
; unsigned char sdi_format, smpte, psmpte;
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
; /******************************************************************
; void READ_GS1560_STATUS(void)
; {
;  rc_byp = RC_BYP_mask & PINE;		
;  lock60 = lock60_mask & PIND;		
;  smpte =  SMPTE_mask & PING;		
;  sd_hd =  SD_HD_mask & PIND;		
; }
; /******************************************************************
; void PROCESS_SDI_LOCK_STATUS(void)
; {
;  if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; //	CD = 1;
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
; 	//CD = 0;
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
	.dbline 96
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
	.dbline 104
;  //smpte = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
;  //sd_hd =  (PINC & BIT1) >> 1;
;  //sd_hd = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
;  //dvb_asi = (PINC & BIT5) >> 5;
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 106
;  //if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
;  if (smpte != NO_LOCK){
	lds R2,_smpte
	tst R2
	breq L4
X0:
	.dbline 106
	.dbline 112
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; //	CD = 1;
; 	//SD_LED_ON;
; 	if (sd == YES){
	lds R24,_sd
	cpi R24,1
	brne L6
X1:
	.dbline 112
	.dbline 114
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	ldi R24,1
	sts _sdi_format,R24
	.dbline 115
; 		}
	xjmp L5
L6:
	.dbline 116
; 	else if (hd == YES){
	lds R24,_hd
	cpi R24,1
	brne L5
X2:
	.dbline 116
	.dbline 118
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 119
; 		}
	.dbline 125
; /*	else{
; 	    //SD_LED_OFF;
; 		//HD_LED_OFF;
; 		sdi_format = NO_LOCK;
; 		}*/
; 	}	 	  	 	   	  	  
	xjmp L5
L4:
	.dbline 126
;  else{
	.dbline 133
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	//CD = 0;
; 	sdi_format = NO_LOCK;
	clr R2
	sts _sdi_format,R2
	.dbline 134
; 	}	 
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\gennum.c
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
_psmpte::
	.blkb 1
	.dbsym e psmpte _psmpte c
_smpte::
	.blkb 1
	.dbsym e smpte _smpte c
; }
; /******************************************************************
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
; /*******************************************************************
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
; /*****************************************************************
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
; /******************************************************************
; void GS1559_READ_REGISTER(void)
; {
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
;  
;  temp = GS1559_READ(1);
;  
;  GS1559_CS_HIGH;
;  
;  GS1559_CS_LOW;
;  
;  temp = GS1559_READ(4);
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
;  gs1559_locked = (temp & BIT8) >> 8;
;  
;  GS1559_CS_HIGH;
;   
; }
; /******************************************************************
; void GS1559_WRITE_REGISTER(void)
; {
;  GS1559_CS_LOW;
;  
;  GS1559_WRITE(0x001A, 0x0000);
;  
;  GS1559_CS_HIGH;
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
;  
;  for (i=0;i<16;i++){ 	  			  
;  	 if ((address & BIT15) == 0)
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1531_CLOCK_HIGH;
;   	 GS1531_CLOCK_LOW;
;  	 }
;   
;   for (i=0;i<16;i++){ 	  			  
;  	 if ((data_out & BIT15) == 0)
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
; 
;   	 GS1531_CLOCK_HIGH;
;   	 GS1531_CLOCK_LOW;
;  	 }
; }	 
; /*****************************************************************
; unsigned char GS1531_READ(unsigned int address)
; {
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
;  
;  address |= BIT15;			 // read bit = 1
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
;  
;  for (i=0;i<16;i++){ 	  			  
;  	 if ((address & BIT15) == 0)
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
;   
;   	 address = address << 1;	 	// left shift 1 place
; 
;   	 GS1531_CLOCK_HIGH;
;   	 GS1531_CLOCK_LOW;
;  	 }
; 
;  for (i=0;i<16;i++){
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
;   
;   	 if ((GS1531_DATA_READ) == 0) 
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
;   
; 	 }
; 	 
;  return data_in;
; }
; 
; /******************************************************************
; void GS1531_READ_REGISTER(void)
; {
;  GS1531_CS_LOW;
;  
;  gs1531_video_standard = (GS1531_READ(4) & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
;  
;  GS1531_CS_HIGH;
; }
; */
; #endif
;  
