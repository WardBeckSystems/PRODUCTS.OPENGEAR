	.module D6201A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\D6201A.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 59
; // D6201A.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "D6201A.h"
; #include "common.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; 
; #define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
; #define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
; #define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
; #define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
; #define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
; #define MODE6				 6	// INVALID ERROR
; 
; 
; unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
; 
; void PROCESS_MODES(void);
; 
; // PUSHBUTTON SUBROUTINES
; 
; void PROCESS_EQ_PUSHBUTTONS(void);
; void TRANSLATE_EQ_PUSHBUTTONS(void);
; unsigned char READ_SWITCHES(void);
; void TRANSLATE_SWITCHES(unsigned char data);
; void DEBOUNCE_PUSHBUTTONS(void);
; 
; 
; //extern unsigned char mode;
; extern unsigned char pb_release, pb_counter;
; extern unsigned char pushbuttons, pb, eq_refresh;
; extern unsigned char eq1_active, eq2_active;
; extern unsigned char eq_pushbuttons;
; extern unsigned char select1, select2;
; 
; extern void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; extern void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; 
; 
; void ALTERA_RESET(unsigned int delay);//proto power up reset
; void ALTERA_write(void);//shift bits into altera
; void ALTERA_read(void);//shift 120 bits out store in altera1-18
; unsigned char read_data(void);//read byte from altera , used by altera read
; unsigned char read_data1(void);//read byte from altera , used by altera read
; unsigned char read_data2(void);//read byte from altera , used by altera read
; void write_data(unsigned char data_out);
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 60
;    if (select1 == OUTPUT1){
	lds R2,_select1
	tst R2
	brne L2
X0:
	.dbline 60
	.dbline 61
;    	  if (eq1_active == NO)
	lds R2,_eq1_active
	tst R2
	brne L4
X1:
	.dbline 62
; 	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	xjmp L5
L4:
	.dbline 63
; 	  else if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L6
X2:
	.dbline 64
; 	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write1
L6:
L5:
	.dbline 65
; 	  }
L2:
	.dbline 66
;    if (select1 == OUTPUT2){
	lds R24,_select1
	cpi R24,1
	brne L8
X3:
	.dbline 66
	.dbline 67
; 	  if (eq2_active == NO)
	lds R2,_eq2_active
	tst R2
	brne L10
X4:
	.dbline 68
; 	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	xjmp L11
L10:
	.dbline 69
; 	  else if (eq2_active == YES)
	lds R24,_eq2_active
	cpi R24,1
	brne L12
X5:
	.dbline 70
; 	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write2
L12:
L11:
	.dbline 71
; 	  }
L8:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_EQ_PUSHBUTTONS _PROCESS_EQ_PUSHBUTTONS fV
	.even
_PROCESS_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 75
; }
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 76
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 77
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 78
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 79
;  TRANSLATE_EQ_PUSHBUTTONS();
	xcall _TRANSLATE_EQ_PUSHBUTTONS
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SWITCHES _READ_SWITCHES fc
;       data_out -> R16
	.even
_READ_SWITCHES::
	.dbline -1
	.dbline 83
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 84
;  unsigned char data_out = 0;
	clr R16
	.dbline 86
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L16
X6:
	.dbline 87
;  	data_out |= BIT0;
	ori R16,1
	xjmp L17
L16:
	.dbline 89
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L17:
	.dbline 91
; 	
;  if ((EQ2_SWITCH) == 0)
	sbic 0xc,6
	rjmp L18
X7:
	.dbline 92
;  	data_out |= BIT1;
	ori R16,2
	xjmp L19
L18:
	.dbline 94
;  else 
;  	data_out &= ~BIT1;
	andi R16,253
L19:
	.dbline 96
; 
;  return data_out;
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e TRANSLATE_SWITCHES _TRANSLATE_SWITCHES fV
;           data -> R16
	.even
_TRANSLATE_SWITCHES::
	.dbline -1
	.dbline 100
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 102
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	mov R24,R16
	andi R24,3
	breq L21
X8:
	.dbline 102
	.dbline 103
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L22
X9:
	lds R2,_pb
	tst R2
	brne L22
X10:
	.dbline 103
	.dbline 104
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 105
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 106
; 		   }
	.dbline 107
; 	}
	xjmp L22
L21:
	.dbline 109
; 		
; 	else{
	.dbline 110
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L25
X11:
	.dbline 110
	.dbline 111
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 112
; 		   }
L25:
	.dbline 113
; 	}
L22:
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e DEBOUNCE_PUSHBUTTONS _DEBOUNCE_PUSHBUTTONS fV
	.even
_DEBOUNCE_PUSHBUTTONS::
	.dbline -1
	.dbline 117
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 118
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L28
X12:
	.dbline 118
	.dbline 119
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L30
X13:
	.dbline 120
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L31
L30:
	.dbline 121
; 	else{
	.dbline 122
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 123
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 124
; 		pb = NO;
	sts _pb,R2
	.dbline 125
; 		}
L31:
	.dbline 126
; 	}
L28:
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_EQ_PUSHBUTTONS _TRANSLATE_EQ_PUSHBUTTONS fV
	.even
_TRANSLATE_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 130
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 131
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L33
X14:
	.dbline 131
	.dbline 132
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 134
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L35
X15:
	.dbline 135
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L35:
	.dbline 136
; 	if ((eq_pushbuttons & BIT1) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,1
	rjmp L37
X16:
	.dbline 137
; 	   eq2_active = eq2_active ^ BIT0;
	ldi R24,1
	lds R2,_eq2_active
	eor R2,R24
	sts _eq2_active,R2
L37:
	.dbline 138
; 	}
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 142
; }	
; /*************************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 144
;  
;  PORTC |= altera_reset;	   	 // altera in reset
	sbi 0x8,0
	xjmp L41
L40:
	.dbline 146
;  
;  while (delay != 0){
	.dbline 147
;   WDR();
	wdr
	.dbline 148
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 149
;   }
L41:
	.dbline 146
	cpi R16,0
	cpc R16,R17
	brne L40
X17:
	.dbline 151
;  
;   PORTC &= ~altera_reset;	// altera out of reset
	cbi 0x8,0
	.dbline -2
L39:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc e ALTERA_write _ALTERA_write fV
;     data_upper -> R12
;     data_lower -> R10
	.even
_ALTERA_write::
	xcall push_xgset003C
	.dbline -1
	.dbline 156
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 159
;  unsigned char data_upper, data_lower;
;  
;  data_lower = select1 | (select2 << 1);
	lds R2,_select2
	lsl R2
	lds R10,_select1
	or R10,R2
	.dbline 162
;  
;  
;  write_data(data_upper);
	mov R16,R12
	xcall _write_data
	.dbline 163
;  write_data(data_lower);
	mov R16,R10
	xcall _write_data
	.dbline 165
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 166
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 167
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L43:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r data_upper 12 c
	.dbsym r data_lower 10 c
	.dbend
	.dbfunc e write_data _write_data fV
;              i -> R20
;       data_out -> R16
	.even
_write_data::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 172
; }
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 175
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x5,7
	.dbline 177
;  
;  for (i=0;i<8;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L48
L45:
	.dbline 178
;  {
	.dbline 179
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L49
X18:
	.dbline 180
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x5,5
	xjmp L50
L49:
	.dbline 182
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x5,5
L50:
	.dbline 184
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 186
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x5,7
	.dbline 187
;   ALTERA_CLOCK_LOW;
	cbi 0x5,7
	.dbline 188
;  }
L46:
	.dbline 177
	inc R20
L48:
	.dbline 177
	cpi R20,8
	brlo L45
X19:
	.dbline -2
L44:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e ALTERA_read _ALTERA_read fV
	.even
_ALTERA_read::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 214
; }
; /******************************************************************/
;  // call this routine to reads the ALTERA data
;  // 18 BYTES of data
;  // ALTERA 1-6 are for the first group of audio
;  
;  // ALTERA 1-4 are audio sample counts
;  // ALTERA 5 
;  // ALTERA 6 is alignment check
;  
;  // ALTERA 7-12 are for the second group of audio
;  
;  // ALTERA 7-10 are audio sample counts
;  // ALTERA 11 
;  // ALTERA 12 is alignment check
;  
;  // ALTERA 13-18 aux
;  
;  // ALTERA 13 is the DIP SWITCH settings
;  // ALTERA 14-16 
;  // ALTERA 17 
;  // ALTERA 18 is alignment check
;  
;  
; void ALTERA_read(void)
; {
	.dbline 215
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 216
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 217
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 219
;  
;  ALTERA1 = read_data();
	xcall _read_data
	sts _ALTERA1,R16
	.dbline 220
;  ALTERA2 = read_data();
	xcall _read_data
	sts _ALTERA2,R16
	.dbline 221
;  ALTERA3 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 222
;  ALTERA4 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 223
;  ALTERA5 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA5,R10
	.dbline 224
;  ALTERA6 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA6,R10
	.dbline 226
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 227
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 228
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 230
;  
;  ALTERA7 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA7,R10
	.dbline 231
;  ALTERA8 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA8,R10
	.dbline 232
;  ALTERA9 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA9,R10
	.dbline 233
;  ALTERA10 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA10,R10
	.dbline 234
;  ALTERA11 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA11,R10
	.dbline 235
;  ALTERA12 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA12,R10
	.dbline 237
;  
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 238
;  STROBE_READ_HIGH;
	sbi 0x2,1
	.dbline 239
;  STROBE_READ_LOW;
	cbi 0x2,1
	.dbline 241
;  
;  ALTERA13 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA13,R10
	.dbline 242
;  ALTERA14 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA14,R10
	.dbline 243
;  ALTERA15 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA15,R10
	.dbline 244
;  ALTERA16 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA16,R10
	.dbline 245
;  ALTERA17 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA17,R10
	.dbline 246
;  ALTERA18 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA18,R10
	.dbline -2
L51:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e read_data _read_data fc
;              i -> R18
;        data_in -> R16
	.even
_read_data::
	.dbline -1
	.dbline 252
;  
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 255
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 256
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 258
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L56
L53:
	.dbline 259
;  {
	.dbline 260
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 261
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 263
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 265
;   
;   if ((DATA_READ) == 0) 
	sbic 0x0,6
	rjmp L57
X20:
	.dbline 266
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L58
L57:
	.dbline 268
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L58:
	.dbline 269
;  }
L54:
	.dbline 258
	inc R18
L56:
	.dbline 258
	cpi R18,8
	brlo L53
X21:
	.dbline 270
;  return data_in;
	.dbline -2
L52:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e read_data1 _read_data1 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data1::
	.dbline -1
	.dbline 275
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 278
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 279
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 281
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L63
L60:
	.dbline 282
;  {
	.dbline 283
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 284
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 286
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 288
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x6,4
	rjmp L64
X22:
	.dbline 289
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L65
L64:
	.dbline 291
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L65:
	.dbline 292
;  }
L61:
	.dbline 281
	inc R18
L63:
	.dbline 281
	cpi R18,8
	brlo L60
X23:
	.dbline 293
;  return data_in;
	.dbline -2
L59:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e read_data2 _read_data2 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data2::
	.dbline -1
	.dbline 298
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 301
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x5,7
	.dbline 302
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 304
;  
;  for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L70
L67:
	.dbline 305
;  {
	.dbline 306
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x5,7
	.dbline 307
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x5,7
	.dbline 309
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 311
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x6,3
	rjmp L71
X24:
	.dbline 312
;   	 data_in &= ~0x01;	  	 // read 0 for data
	andi R16,254
	xjmp L72
L71:
	.dbline 314
;   else
;   	 data_in |= 0x01;	  	 // read 1 for data
	ori R16,1
L72:
	.dbline 315
;  }
L68:
	.dbline 304
	inc R18
L70:
	.dbline 304
	cpi R18,8
	brlo L67
X25:
	.dbline 316
;  return data_in;
	.dbline -2
L66:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\D6201A.c
_ALTERA18::
	.blkb 1
	.dbsym e ALTERA18 _ALTERA18 c
_ALTERA17::
	.blkb 1
	.dbsym e ALTERA17 _ALTERA17 c
_ALTERA16::
	.blkb 1
	.dbsym e ALTERA16 _ALTERA16 c
_ALTERA15::
	.blkb 1
	.dbsym e ALTERA15 _ALTERA15 c
_ALTERA14::
	.blkb 1
	.dbsym e ALTERA14 _ALTERA14 c
_ALTERA13::
	.blkb 1
	.dbsym e ALTERA13 _ALTERA13 c
_ALTERA12::
	.blkb 1
	.dbsym e ALTERA12 _ALTERA12 c
_ALTERA11::
	.blkb 1
	.dbsym e ALTERA11 _ALTERA11 c
_ALTERA10::
	.blkb 1
	.dbsym e ALTERA10 _ALTERA10 c
_ALTERA9::
	.blkb 1
	.dbsym e ALTERA9 _ALTERA9 c
_ALTERA8::
	.blkb 1
	.dbsym e ALTERA8 _ALTERA8 c
_ALTERA7::
	.blkb 1
	.dbsym e ALTERA7 _ALTERA7 c
_ALTERA6::
	.blkb 1
	.dbsym e ALTERA6 _ALTERA6 c
_ALTERA5::
	.blkb 1
	.dbsym e ALTERA5 _ALTERA5 c
_ALTERA4::
	.blkb 1
	.dbsym e ALTERA4 _ALTERA4 c
_ALTERA3::
	.blkb 1
	.dbsym e ALTERA3 _ALTERA3 c
_ALTERA2::
	.blkb 1
	.dbsym e ALTERA2 _ALTERA2 c
_ALTERA1::
	.blkb 1
	.dbsym e ALTERA1 _ALTERA1 c
; }
; 
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
