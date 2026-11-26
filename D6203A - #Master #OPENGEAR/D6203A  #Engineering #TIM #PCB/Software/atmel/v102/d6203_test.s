	.module d6203_test.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbsym e select1 _select1 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbsym e pselect1 _pselect1 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbsym e mod_address _mod_address c
_no_of_adc_resets::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbsym e no_of_adc_resets _no_of_adc_resets c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 41
; //ICC-AVR application builder : 3/4/2008 1:49:44 PM
; // Target : M128
; // Crystal: 8.0000Mhz
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "cs84xx.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; 
; void wait(int time);
; void REFRESH_LEDS(void);
; void port_init(void);
; void watchdog_init(void);
; void init_devices(void);
; unsigned char INVERT_DATA(unsigned char data);
; void NO_LOCK_CHIRP(void);
; void READ_DIP_SWITCHES(void);
; unsigned char MIRROR(unsigned char data);
; 
; unsigned char select1 = 0, pselect1 = 0;
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char dip_switches;
; 
; unsigned char mod_address = 0;
; 
; unsigned char chirp_on;
; unsigned int no_lock_counter;
; unsigned char Astatus_temp;
; 
; 
; #define MULTIPLIER		   1
; #define ADC_RESET_CONSTANT 5714   //1 cycle = 175us or 5714 cycles = 1 sec
; #define RESET_MAX 		  2
; unsigned char no_of_adc_resets = 0;
; 
; /***********************************************************/
; void port_init(void)
; {
	.dbline 42
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 43
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 45
;  
;  PORTB = 0x00;
	out 0x5,R2
	.dbline 46
;  DDRB  = 0xEC;
	ldi R24,236
	out 0x4,R24
	.dbline 48
;  
;  PORTC = 0x00; //m103 output only
	out 0x8,R2
	.dbline 49
;  DDRC  = 0x37;
	ldi R24,55
	out 0x7,R24
	.dbline 51
;  
;  PORTD = 0x00;
	out 0xb,R2
	.dbline 52
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 54
;  
;  PORTE = 0x00;
	out 0xe,R2
	.dbline 55
;  DDRE  = 0xFF;
	ldi R24,255
	out 0xd,R24
	.dbline 57
;  
;  PORTF = 0xFF;
	out 0x11,R24
	.dbline 58
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 60
;  
;  PORTG = 0x00;
	out 0x14,R2
	.dbline 61
;  DDRG  = 0x00;
	out 0x13,R2
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 67
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 68
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 69
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_devices _init_devices fV
	.even
_init_devices::
	.dbline -1
	.dbline 75
; }
; 
; /**********************************************************************/
; //call this routine to initialize all peripherals
; void init_devices(void)
; {
	.dbline 77
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 79
; // XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 80
;  port_init();
	xcall _port_init
	.dbline 81
;  watchdog_init();
	xcall _watchdog_init
	.dbline 82
;  adc_init();
	xcall _adc_init
	.dbline 84
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 85
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 86
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 87
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 89
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 90
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 91
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 92
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 94
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 98
; }
; /************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 101
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 103
; 
;  return i;
	mov R16,R10
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 109
; }  
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 111
;  //dip_switches = MIRROR(DIP_SWITCHES_PIN);
;  dip_switches = DIP_SWITCHES_PIN;
	in R2,0x0
	sts _dip_switches,R2
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MIRROR _MIRROR fc
;          data1 -> R20
;           data -> R16
	.even
_MIRROR::
	st -y,R20
	.dbline -1
	.dbline 116
;  
; }
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 119
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L9
X0:
	.dbline 120
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L10
L9:
	.dbline 122
;  else
;  	data1 |= BIT7;
	ori R20,128
L10:
	.dbline 124
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L11
X1:
	.dbline 125
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L12
L11:
	.dbline 127
;  else
;  	data1 |= BIT6;
	ori R20,64
L12:
	.dbline 129
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L13
X2:
	.dbline 130
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L14
L13:
	.dbline 132
;  else
;  	data1 |= BIT5;
	ori R20,32
L14:
	.dbline 134
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L15
X3:
	.dbline 135
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L16
L15:
	.dbline 137
;  else
;  	data1 |= BIT4;
	ori R20,16
L16:
	.dbline 139
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L17
X4:
	.dbline 140
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L18
L17:
	.dbline 142
;  else
;  	data1 |= BIT3;
	ori R20,8
L18:
	.dbline 144
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L19
X5:
	.dbline 145
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L20
L19:
	.dbline 147
;  else
;  	data1 |= BIT2;
	ori R20,4
L20:
	.dbline 149
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L21
X6:
	.dbline 150
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L22
L21:
	.dbline 152
;  else
;  	data1 |= BIT1;
	ori R20,2
L22:
	.dbline 154
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L23
X7:
	.dbline 155
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L24
L23:
	.dbline 157
;  else
;  	data1 |= BIT0;
	ori R20,1
L24:
	.dbline 159
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e main _main fV
;  ad_result_low -> R10,R11
; ad_result_high -> R14,R15
;  ad_result_sum -> y+0
;        samples -> R12,R13
;              i -> y+4
	.even
_main::
	sbiw R28,5
	.dbline -1
	.dbline 164
; }
; /*****************************************************/
; #define LOCK_CONSTANT	25
; void main(void)
; {
	.dbline 165
;  unsigned char i = 0;
	clr R0
	std y+4,R0
	.dbline 166
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 167
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R12
	clr R13
	.dbline 167
	clr R14
	clr R15
	.dbline 167
	ldi R24,1023
	ldi R25,3
	movw R10,R24
	.dbline 169
; 
;  init_devices();
	xcall _init_devices
	.dbline 170
;  CAN_RX;
	sbi 0xb,7
	.dbline 171
;  RESET_LOW;
	cbi 0x5,2
	.dbline 172
;  PORTE &= ~BIT0;
	cbi 0xe,0
	.dbline 173
;  da_disabled = YES;
	ldi R24,1
	sts _da_disabled,R24
	xjmp L27
L26:
	.dbline 175
;  
;  while (i<15){
	.dbline 176
;  	wait(50000);  //50ms of delay
	ldi R20,80
	ldi R21,195
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 177
; 	i++;
	ldd R0,y+4
	inc R0
	std y+4,R0
	.dbline 178
; 	}
L27:
	.dbline 175
	ldd R24,y+4
	cpi R24,15
	brlo L26
X8:
	xjmp L30
L29:
	.dbline 180
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 181
;   	   WDR();
	wdr
	.dbline 182
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 183
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L32
X9:
	.dbline 183
	.dbline 184
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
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
	.dbline 185
; 	   	  samples++;
	movw R24,R12
	adiw R24,1
	movw R12,R24
	.dbline 186
; 	   	  if (ad_result > ad_result_high)
	cp R14,R2
	cpc R15,R3
	brsh L34
X10:
	.dbline 187
; 	   	  	 ad_result_high = ad_result;
	movw R14,R2
L34:
	.dbline 188
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R10
	cpc R3,R11
	brsh L36
X11:
	.dbline 189
; 	   	  	 ad_result_low = ad_result;
	movw R10,R2
L36:
	.dbline 190
; 		  }
L32:
	.dbline 191
; 	   }
L30:
	.dbline 180
	ldi R24,99
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L29
X12:
	.dbline 193
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R12
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 194
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 195
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 197
;    
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 199
;  
;  wait(30000);
	ldi R16,30000
	ldi R17,117
	xcall _wait
	.dbline 200
;  wait(30000);
	ldi R16,30000
	ldi R17,117
	xcall _wait
	.dbline 201
;  wait(30000);
	ldi R16,30000
	ldi R17,117
	xcall _wait
	.dbline 202
;  wait(30000);
	ldi R16,30000
	ldi R17,117
	xcall _wait
	.dbline 203
;  wait(30000);  //150 ms delay
	ldi R16,30000
	ldi R17,117
	xcall _wait
	.dbline 205
;   
;  init_CS8416();
	xcall _init_CS8416
	.dbline 207
;  
;  reference_sel = INTERNAL_REF;
	ldi R24,3
	sts _reference_sel,R24
	.dbline 208
;  reference = INTERNAL_REF;
	sts _reference,R24
	.dbline 209
;  sample_rate = SR_48;
	ldi R24,2
	sts _sample_rate,R24
	.dbline 210
;  ALTERA_write();
	xcall _ALTERA_write
	.dbline 211
;  initial_write = NO;
	clr R2
	sts _initial_write,R2
	.dbline 213
;  
;  RESET_HIGH;
	sbi 0x5,2
	.dbline 214
;  PORTE |= BIT0;
	sbi 0xe,0
	xjmp L39
L38:
	.dbline 216
;  
;  while (i<15){
	.dbline 217
;  	wait(50000);  //50ms of delay
	ldi R20,80
	ldi R21,195
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 218
; 	i++;
	ldd R0,y+4
	inc R0
	std y+4,R0
	.dbline 219
; 	}
L39:
	.dbline 216
	ldd R24,y+4
	cpi R24,15
	brlo L38
X13:
	.dbline 221
; 
;  RESET_LOW;
	cbi 0x5,2
	.dbline 222
;  PORTE &= ~BIT0;
	cbi 0xe,0
	.dbline 224
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 225
;  dip_switches = MIRROR(dip_switches);
	lds R16,_dip_switches
	xcall _MIRROR
	sts _dip_switches,R16
	.dbline 226
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	sbrs R16,6
	rjmp L41
X14:
	.dbline 226
	.dbline 227
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 228
; 	}
	xjmp L42
L41:
	.dbline 230
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L42:
	.dbline 232
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L43
X15:
	.dbline 232
	.dbline 233
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 235
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L44
L43:
	.dbline 237
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L44:
	.dbline 247
;  
;  
;  
; /* wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);  //45 ms of delay thus far
;  */
;  RESET_HIGH;
	sbi 0x5,2
	.dbline 263
;  
; /* while (counter != 0){
;  	WDR();
; 	AD_CONVERTER_SETUP();
; 	slot_address = ADDRESS_TABLE(ad_result);
; 		
; 	if (slot_address != pslot_address)
; 	   counter = COUNTER_CONSTANT;
; 	pslot_address = slot_address;
; 	}
; 
;  mod_address = moduleAddress(slot_address);*/
;  
;  //PORTB |= BIT7;   // turn on bit 7 reset
;  //PORTB |= BIT6;   // turn on bit 6 vcal
;  DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 264
;  CAN_setup();
	xcall _CAN_setup
	.dbline 266
;  
;  if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L45
X16:
	.dbline 267
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L46
L45:
	.dbline 268
;  else{
	.dbline 269
;   	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 270
; 	dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	mov R12,R16
	sts _dip_switches,R12
	.dbline 272
;  
;     reference = 0;
	clr R2
	sts _reference,R2
	.dbline 273
;     if ((dip_switches & BIT6) != 0)
	sbrs R16,6
	rjmp L47
X17:
	.dbline 274
;  	   reference += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _reference,R24
L47:
	.dbline 275
;     if ((dip_switches & BIT7) != 0)
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L49
X18:
	.dbline 276
;        reference += 2;
	lds R24,_reference
	subi R24,254    ; addi 2
	sts _reference,R24
L49:
	.dbline 278
; 	
;     sample_rate = 0;
	clr R2
	sts _sample_rate,R2
	.dbline 279
;     if ((dip_switches & BIT3) != 0)
	lds R2,_dip_switches
	sbrs R2,3
	rjmp L51
X19:
	.dbline 280
;  	   sample_rate += 1;
	lds R24,_sample_rate
	subi R24,255    ; addi 1
	sts _sample_rate,R24
L51:
	.dbline 281
;     if ((dip_switches & BIT4) != 0)
	lds R2,_dip_switches
	sbrs R2,4
	rjmp L53
X20:
	.dbline 282
;  	   sample_rate += 2;
	lds R24,_sample_rate
	subi R24,254    ; addi 2
	sts _sample_rate,R24
L53:
	.dbline 283
;     if ((dip_switches & BIT5) != 0)
	lds R2,_dip_switches
	sbrs R2,5
	rjmp L55
X21:
	.dbline 284
;        sample_rate += 4;
	lds R24,_sample_rate
	subi R24,252    ; addi 4
	sts _sample_rate,R24
L55:
	.dbline 286
;  
;     if (sample_rate > 4)
	ldi R24,4
	lds R2,_sample_rate
	cp R24,R2
	brsh L57
X22:
	.dbline 287
;  	   sample_rate = 4;
	sts _sample_rate,R24
L57:
	.dbline 288
;     }
L46:
	.dbline 291
;    
;  //RESET_HIGH;
;  da_disabled = NO;
	clr R2
	sts _da_disabled,R2
	.dbline 293
;  
;  CAN_TX;
	cbi 0xb,7
	xjmp L60
L59:
	.dbline 295
;  
;  while(1){
	.dbline 297
;  	//PORTA |= 0x80;   // turn on bit 7 
;  	WDR();
	wdr
	.dbline 299
; 	
; 	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 301
;  	
; 	Astatus_temp = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R12,R16
	sts _Astatus_temp,R12
	.dbline 302
; 	Astatus = INVERT_DATA(Astatus_temp) & BIT0;
	xcall _INVERT_DATA
	mov R12,R16
	mov R24,R12
	andi R24,1
	sts _Astatus,R24
	.dbline 304
; 	
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 306
; 	
; 	if (reference_sel != preference_sel){
	lds R2,_preference_sel
	lds R3,_reference_sel
	cp R3,R2
	breq L62
X23:
	.dbline 306
	.dbline 307
;  	   preference_sel = reference_sel;
	mov R2,R3
	sts _preference_sel,R2
	.dbline 308
; 	   reset_adc = YES;
	ldi R24,1
	sts _reset_adc,R24
	.dbline 309
; 	   no_of_adc_resets = 0;
	clr R2
	sts _no_of_adc_resets,R2
	.dbline 310
; 	   }
L62:
	.dbline 312
;  	
; 	if ((ALTERA1 & (BIT1|BIT0)) != pALTERA1){
	lds R2,_pALTERA1
	lds R24,_ALTERA1
	andi R24,3
	cp R24,R2
	breq L64
X24:
	.dbline 312
	.dbline 313
; 	   pALTERA1 = ALTERA1 & (BIT1|BIT0);
	lds R24,_ALTERA1
	andi R24,3
	sts _pALTERA1,R24
	.dbline 314
; 	   reset_adc = YES;
	ldi R24,1
	sts _reset_adc,R24
	.dbline 315
; 	   no_of_adc_resets = 0;
	clr R2
	sts _no_of_adc_resets,R2
	.dbline 316
; 	   }
L64:
	.dbline 318
; 
; 	if (reset_adc == YES){
	lds R24,_reset_adc
	cpi R24,1
	brne L66
X25:
	.dbline 318
	.dbline 319
; 	   if ((reference_sel == preference_sel) && (sample_rate == psample_rate)){// && ((ALTERA1 & (BIT1|BIT0)) == pALTERA1)){
	lds R2,_preference_sel
	lds R3,_reference_sel
	cp R3,R2
	brne L68
X26:
	lds R2,_psample_rate
	lds R3,_sample_rate
	cp R3,R2
	brne L68
X27:
	.dbline 319
	.dbline 320
; 	      if (reset_count >= ADC_RESET_CONSTANT){
	lds R24,_reset_count
	lds R25,_reset_count+1
	cpi R24,82
	ldi R30,22
	cpc R25,R30
	brlo L70
X28:
	.dbline 320
	.dbline 321
; 		  	 reset_adc = NO;
	clr R2
	sts _reset_adc,R2
	.dbline 322
; 			 reset_count = 0;
	clr R3
	sts _reset_count+1,R3
	sts _reset_count,R2
	.dbline 323
; 			 no_of_adc_resets++;
	lds R24,_no_of_adc_resets
	subi R24,255    ; addi 1
	sts _no_of_adc_resets,R24
	.dbline 324
; 			 }
	xjmp L71
L70:
	.dbline 325
; 		  else{
	.dbline 326
; 		     reset_count++;
	lds R24,_reset_count
	lds R25,_reset_count+1
	adiw R24,1
	sts _reset_count+1,R25
	sts _reset_count,R24
	.dbline 327
; 			 reset_adc = YES;
	ldi R24,1
	sts _reset_adc,R24
	.dbline 328
; 	   		 }
L71:
	.dbline 329
; 		  }
L68:
	.dbline 330
; 	   }
L66:
	.dbline 333
;     
; 		   
; 	NO_LOCK_CHIRP();
	xcall _NO_LOCK_CHIRP
	.dbline 334
; 	REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 336
;   	
; 	WDR();
	wdr
	.dbline 338
; 				
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 340
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L72
X29:
	.dbline 340
	.dbline 341
; 	    save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 342
; 	    SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 343
; 	    }
L72:
	.dbline 345
; 		
;     if (sample_rate != psample_rate){
	lds R2,_psample_rate
	lds R3,_sample_rate
	cp R3,R2
	breq L74
X30:
	.dbline 345
	.dbline 346
;  	   sample_rate_change = YES;
	ldi R24,1
	sts _sample_rate_change,R24
	.dbline 347
; 	   psample_rate = sample_rate;
	mov R2,R3
	sts _psample_rate,R2
	.dbline 348
; 	   if (reference_sel == INTERNAL_REF){
	lds R24,_reference_sel
	cpi R24,3
	brne L76
X31:
	.dbline 348
	.dbline 349
; 	   	  reset_adc = YES;
	ldi R24,1
	sts _reset_adc,R24
	.dbline 350
; 		  no_of_adc_resets = 0;
	clr R2
	sts _no_of_adc_resets,R2
	.dbline 351
; 	   	  }
L76:
	.dbline 352
; 	   }
L74:
	.dbline 354
; 	
; 	if (Astatus != pAstatus){
	lds R2,_pAstatus
	lds R3,_Astatus
	cp R3,R2
	breq L78
X32:
	.dbline 354
	.dbline 355
;  	   Astatus_change = YES;
	ldi R24,1
	sts _Astatus_change,R24
	.dbline 356
; 	   pAstatus = Astatus;
	mov R2,R3
	sts _pAstatus,R2
	.dbline 357
; 	   lock_status_changed = YES;
	sts _lock_status_changed,R24
	.dbline 358
; 	   }
L78:
	.dbline 360
; 	
; 	if (lock_status_changed == YES){
	lds R24,_lock_status_changed
	cpi R24,1
	brne L80
X33:
	.dbline 360
	.dbline 361
; 	   if (Astatus != NO_LOCK){
	lds R2,_Astatus
	tst R2
	breq L82
X34:
	.dbline 361
	.dbline 362
; 	   	  if (clocks_stable_count >= LOCK_CONSTANT){
	lds R24,_clocks_stable_count
	lds R25,_clocks_stable_count+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L84
X35:
	.dbline 362
	.dbline 363
; 		   	 clocks_stable = YES;
	ldi R24,1
	sts _clocks_stable,R24
	.dbline 364
; 			 lock_status_changed = NO;
	clr R2
	sts _lock_status_changed,R2
	.dbline 365
; 			 }
	xjmp L81
L84:
	.dbline 366
; 		  else{
	.dbline 367
; 		     clocks_stable_count++;
	lds R24,_clocks_stable_count
	lds R25,_clocks_stable_count+1
	adiw R24,1
	sts _clocks_stable_count+1,R25
	sts _clocks_stable_count,R24
	.dbline 368
; 			 clocks_stable = NO;
	clr R2
	sts _clocks_stable,R2
	.dbline 369
; 	   		 }
	.dbline 370
; 		  }
	xjmp L81
L82:
	.dbline 371
; 	   else{
	.dbline 372
; 	      clocks_stable = NO;
	clr R2
	sts _clocks_stable,R2
	.dbline 373
; 		  clocks_stable_count = NO;
	clr R3
	sts _clocks_stable_count+1,R3
	sts _clocks_stable_count,R2
	.dbline 374
; 		  }
	.dbline 375
; 	   }
	xjmp L81
L80:
	.dbline 376
; 	else{
	.dbline 377
; 	   clocks_stable_count = 0;
	clr R2
	clr R3
	sts _clocks_stable_count+1,R3
	sts _clocks_stable_count,R2
	.dbline 378
; 	   }
L81:
	.dbline 382
; 	
; 	//clocks_stable = YES;
; 	  
; 	if (reset_adc == YES)
	lds R24,_reset_adc
	cpi R24,1
	brne L86
X36:
	.dbline 383
; 	   RESET_LOW;
	cbi 0x5,2
	xjmp L87
L86:
	.dbline 385
; 	else
; 	   RESET_HIGH;
	sbi 0x5,2
L87:
	.dbline 387
; 	 
; 	if ((reset_adc == NO) && (no_of_adc_resets < RESET_MAX)){
	lds R2,_reset_adc
	tst R2
	brne L88
X37:
	lds R24,_no_of_adc_resets
	cpi R24,2
	brsh L88
X38:
	.dbline 387
	.dbline 389
; 	   // wait 100 ms
; 	   i = 0;
	clr R0
	std y+4,R0
	xjmp L91
L90:
	.dbline 390
; 	   while (i<2){
	.dbline 391
;  	   	  wait(50000);  //50ms of delay
	ldi R20,80
	ldi R21,195
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 392
; 	   	  i++;
	ldd R0,y+4
	inc R0
	std y+4,R0
	.dbline 393
; 	   	  }
L91:
	.dbline 390
	ldd R24,y+4
	cpi R24,2
	brlo L90
X39:
	.dbline 396
;        
; 	   //lock_status_changed = YES;
; 	   reset_adc = YES;
	ldi R24,1
	sts _reset_adc,R24
	.dbline 397
; 	   }
L88:
	.dbline 399
;  
; 	}
L60:
	.dbline 295
	xjmp L59
X40:
	.dbline -2
L25:
	.dbline 0 ; func end
	adiw R28,5
	ret
	.dbsym r ad_result_low 10 I
	.dbsym r ad_result_high 14 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 12 I
	.dbsym l i 4 c
	.dbend
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 403
; }
; /*********************************************************/
; void wait(int time)
; {
	xjmp L95
L94:
	.dbline 404
; 	while(time){
	.dbline 405
; 		WDR();
	wdr
	.dbline 406
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 407
; 		}
L95:
	.dbline 404
	cpi R16,0
	cpc R16,R17
	brne L94
X41:
	.dbline -2
L93:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 412
; 			  
; }	 
; /******************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 413
;  if (reference == INTERNAL_REF){
	lds R24,_reference
	cpi R24,3
	brne L98
X42:
	.dbline 413
	.dbline 414
;  	REF1_LED_OFF;
	cbi 0xe,2
	.dbline 415
; 	REF2_LED_OFF;
	cbi 0xe,3
	.dbline 416
; 	INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 417
; 	EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 418
; 	}
	xjmp L99
L98:
	.dbline 419
;  else if (reference == EXTERNAL_REF){
	lds R24,_reference
	cpi R24,2
	brne L100
X43:
	.dbline 419
	.dbline 420
;  	REF1_LED_OFF;
	cbi 0xe,2
	.dbline 421
; 	REF2_LED_OFF;
	cbi 0xe,3
	.dbline 422
; 	if (Astatus != 0){
	lds R2,_Astatus
	tst R2
	breq L102
X44:
	.dbline 422
	.dbline 423
; 	   EXTERNAL_LED_ON;
	sbi 0xe,4
	.dbline 424
; 	   INTERNAL_LED_OFF;
	cbi 0xe,5
	.dbline 425
; 	   }
	xjmp L101
L102:
	.dbline 426
;     else{ 
	.dbline 427
; 	   INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 428
; 	   if (chirp_on)
	lds R2,_chirp_on
	tst R2
	breq L104
X45:
	.dbline 429
; 	   	  EXTERNAL_LED_ON;
	sbi 0xe,4
	xjmp L101
L104:
	.dbline 431
; 	   else
; 	      EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 432
; 	   } 	   
	.dbline 433
; 	}
	xjmp L101
L100:
	.dbline 434
;  else if (reference == REFERENCE_1){
	lds R2,_reference
	tst R2
	brne L106
X46:
	.dbline 434
	.dbline 435
;  	REF2_LED_OFF;
	cbi 0xe,3
	.dbline 436
; 	EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 438
; 	
; 	if (Astatus != 0){
	lds R2,_Astatus
	tst R2
	breq L108
X47:
	.dbline 438
	.dbline 439
; 	   REF1_LED_ON;
	sbi 0xe,2
	.dbline 440
; 	   INTERNAL_LED_OFF;
	cbi 0xe,5
	.dbline 441
; 	   }
	xjmp L107
L108:
	.dbline 442
;     else{ 
	.dbline 443
; 	   INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 444
; 	   if (chirp_on)
	lds R2,_chirp_on
	tst R2
	breq L110
X48:
	.dbline 445
; 	   	  REF1_LED_ON;
	sbi 0xe,2
	xjmp L107
L110:
	.dbline 447
; 	   else
; 	      REF1_LED_OFF;
	cbi 0xe,2
	.dbline 448
; 	   } 	   
	.dbline 449
; 	}
	xjmp L107
L106:
	.dbline 450
;  else if (reference == REFERENCE_2){
	lds R24,_reference
	cpi R24,1
	brne L112
X49:
	.dbline 450
	.dbline 451
;  	REF1_LED_OFF;
	cbi 0xe,2
	.dbline 452
; 	EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 453
; 	if (Astatus != 0){
	lds R2,_Astatus
	tst R2
	breq L114
X50:
	.dbline 453
	.dbline 454
; 	   REF2_LED_ON;
	sbi 0xe,3
	.dbline 455
; 	   INTERNAL_LED_OFF;
	cbi 0xe,5
	.dbline 456
; 	   }
	xjmp L115
L114:
	.dbline 457
;     else{ 
	.dbline 458
; 	   INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 459
; 	   if (chirp_on)
	lds R2,_chirp_on
	tst R2
	breq L116
X51:
	.dbline 460
; 	   	  REF2_LED_ON;
	sbi 0xe,3
	xjmp L117
L116:
	.dbline 462
; 	   else
; 	      REF2_LED_OFF;
	cbi 0xe,3
L117:
	.dbline 463
; 	   } 	   
L115:
	.dbline 464
; 	}
L112:
L107:
L101:
L99:
	.dbline 467
;  
;  //if ((ALTERA1 & BIT4) != 0)
;  if (reset_adc == YES)
	lds R24,_reset_adc
	cpi R24,1
	brne L118
X52:
	.dbline 468
;  	CAL_LED_ON;
	sbi 0xe,6
	xjmp L119
L118:
	.dbline 470
;  else
;     CAL_LED_OFF;
	cbi 0xe,6
L119:
	.dbline -2
L97:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e NO_LOCK_CHIRP _NO_LOCK_CHIRP fV
	.even
_NO_LOCK_CHIRP::
	.dbline -1
	.dbline 475
; 	
; }
; /*************************************************************************/
; void NO_LOCK_CHIRP(void)
; {
	.dbline 476
;  if (!no_lock_counter){
	lds R2,_no_lock_counter
	lds R3,_no_lock_counter+1
	tst R2
	brne L121
	tst R3
	brne L121
X53:
	.dbline 476
	.dbline 477
;   	if (chirp_on){
	lds R2,_chirp_on
	tst R2
	breq L123
X54:
	.dbline 477
	.dbline 478
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	ldi R24,7000
	ldi R25,27
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 479
; 	   chirp_on = NO;
	clr R2
	sts _chirp_on,R2
	.dbline 480
; 	   }
	xjmp L122
L123:
	.dbline 481
; 	else{
	.dbline 482
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	ldi R24,1000
	ldi R25,3
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 483
; 	   chirp_on = YES;
	ldi R24,1
	sts _chirp_on,R24
	.dbline 484
; 	   }
	.dbline 485
; 	}
	xjmp L122
L121:
	.dbline 487
;  else
;  	no_lock_counter--;
	lds R24,_no_lock_counter
	lds R25,_no_lock_counter+1
	sbiw R24,1
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
L122:
	.dbline -2
L120:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\d6203_test.c
_Astatus_temp::
	.blkb 1
	.dbsym e Astatus_temp _Astatus_temp c
_no_lock_counter::
	.blkb 2
	.dbsym e no_lock_counter _no_lock_counter i
_chirp_on::
	.blkb 1
	.dbsym e chirp_on _chirp_on c
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
; }
