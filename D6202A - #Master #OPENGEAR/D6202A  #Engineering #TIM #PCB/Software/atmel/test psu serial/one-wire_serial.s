	.module one-wire_serial.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\one-wire_serial.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\one-wire_serial.c
_offset::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\one-wire_serial.c
	.dbsym e offset _offset c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\one-wire_serial.c
	.dbfunc e psu_serial_init _psu_serial_init fV
	.even
_psu_serial_init::
	.dbline -1
	.dbline 57
; //one-wire_serial.c
; //portg,2 to do the serial comm
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "owserial.h"
; 
; //#define OUTPORTADDRESS	 PORTG
; #define OUTPORTADDRESS	 DDRG
; #define INPORTADDRESS	 PING
; #define BITADDRESS	 	 BIT2
; #define PIN_LOCATION	 2
; 
; #define DELAY_OFFSET	 DELAY_8MHZ_OFFSET
; 
; // 'tick' values
; int A,B,C,D,E,F,G,H,I,J;
; unsigned char offset = DELAY_OFFSET;
; 
; 
; void psu_serial_init(void);
; // send 'databyte' to 'port'
; int output(unsigned char port, unsigned char pin, int databyte);
; // read byte from 'port'
; int input(unsigned char port, unsigned char pin);
; // Pause for exactly 'tick' number of ticks = 0.125us
; //int OWOverdriveSkip(unsigned char *data, int data_len);
; void SetSpeed(int standard);
; 
; void OWWriteBit(int bit);
; void OWWriteByte(int data);
; 
; int OWReadBit(void);
; int OWReadByte(void);
; 
; int OWTouchReset(void);
; int OWTouchByte(int data);
; 
; void OWBlock(unsigned char *data, int data_len);
; 
; int ConvertVoltage(void);
; int ConvertVoltageInit(void);
; int ConvertTemperature(void);
; int ROMInit(void);
; 
; void tickDelayL(int tick); // Implementation is platform specific
; void tickDelay(int tick); // Implementation is platform specific
; void tickDelayC(char tick); // Implementation is platform specific
; 
; /**************************************************************
; 				SUBROUTINES
; /**************************************************************/
; void psu_serial_init(void)
; {
	.dbline 58
;  DDRG |= BIT2;  // make it an output
	sbi 0x13,2
	.dbline 60
;  // set the speed to 'standard'
;  SetSpeed(1);
	ldi R16,1
	ldi R17,0
	xcall _SetSpeed
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e output_pin_init _output_pin_init fV
	.even
_output_pin_init::
	.dbline -1
	.dbline 63
; }
; void output_pin_init(void)
; {
	.dbline 64
;  DDRG |= BIT2;  // make it an output
	sbi 0x13,2
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e input_pin_init _input_pin_init fV
	.even
_input_pin_init::
	.dbline -1
	.dbline 67
; }
; void input_pin_init(void)
; {
	.dbline 68
;  DDRG &= ~BIT2;  // make it an input
	cbi 0x13,2
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e tickDelay _tickDelay fV
;           tick -> R16,R17
	.even
_tickDelay::
	.dbline -1
	.dbline 72
; }
; /***********************************/
; void tickDelay(int tick)
; {
	xjmp L8
L7:
	.dbline 73
;  	while(tick){
	.dbline 74
; 		WDR();
	wdr
	.dbline 77
; 		//NOP();
; 		//NOP();
; 		tick--;
	subi R16,1
	sbci R17,0
	.dbline 78
; 		}
L8:
	.dbline 73
	cpi R16,0
	cpc R16,R17
	brne L7
X0:
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r tick 16 I
	.dbend
	.dbfunc e tickDelayL _tickDelayL fV
;           tick -> R16,R17
	.even
_tickDelayL::
	.dbline -1
	.dbline 82
; }
; /***********************************/
; void tickDelayL(int tick)
; {
	xjmp L12
L11:
	.dbline 83
;  	while(tick){
	.dbline 84
; 		WDR();
	wdr
	.dbline 85
; 		NOP();
	nop
	.dbline 86
; 		NOP();
	nop
	.dbline 87
; 		tick--;
	subi R16,1
	sbci R17,0
	.dbline 88
; 		}
L12:
	.dbline 83
	cpi R16,0
	cpc R16,R17
	brne L11
X1:
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbsym r tick 16 I
	.dbend
	.dbfunc e tickDelayC _tickDelayC fV
;           tick -> R16
	.even
_tickDelayC::
	.dbline -1
	.dbline 92
; }
; /***********************************/
; void tickDelayC(char tick)
; {
	xjmp L16
L15:
	.dbline 93
;  	while(tick){
	.dbline 94
; 		WDR();
	wdr
	.dbline 97
; 		//NOP();
; 		//NOP();
; 		tick--;
	dec R16
	.dbline 98
; 		}
L16:
	.dbline 93
	tst R16
	brne L15
X2:
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r tick 16 c
	.dbend
	.dbfunc e output _output fI
;              i -> <dead>
;       databyte -> y+0
;            pin -> R18
;           port -> R16
	.even
_output::
	.dbline -1
	.dbline 102
; }
; /***********************************/
; int output(unsigned char port, unsigned char pin, int databyte)
; {
	.dbline 105
;  unsigned char i;
;   
;  if (databyte != 0)
	ldd R0,y+0
	ldd R1,y+1
	tst R0
	brne X3
	tst R1
	breq L19
X3:
	.dbline 106
;  	port &= ~pin;  //the pin is an input - resulting in high
	mov R2,R18
	com R2
	and R16,R2
	xjmp L20
L19:
	.dbline 108
;  else
;  	port |= pin;   //the pin is an output - resulting in low
	or R16,R18
L20:
	.dbline 110
; 	  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbsym l i 1 c
	.dbsym l databyte 0 I
	.dbsym r pin 18 c
	.dbsym r port 16 c
	.dbend
	.dbfunc e input _input fI
;              i -> <dead>
;         result -> R20,R21
;            pin -> R18
;           port -> R16
	.even
_input::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 114
; }
; /***********************************/
; int input(unsigned char port, unsigned char pin)
; {
	.dbline 116
;  unsigned char i;
;  unsigned int result = 0;
	clr R20
	clr R21
	.dbline 120
;   
;  //PORTG &= ~BIT0;
;  
;  if ((port & pin) == 0)
	mov R2,R16
	and R2,R18
	brne L22
X4:
	.dbline 121
;  	result &= ~BIT0;
	andi R20,254
	xjmp L23
L22:
	.dbline 123
;  else
;  	result |= BIT0;
	ori R20,1
L23:
	.dbline 125
;   
;  return result;
	movw R16,R20
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym l i 1 c
	.dbsym r result 20 i
	.dbsym r pin 18 c
	.dbsym r port 16 c
	.dbend
	.dbfunc e SetSpeed _SetSpeed fV
;       standard -> R10,R11
	.even
_SetSpeed::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 132
; }
; 	 
; //-----------------------------------------------------------------------------
; // Set the 1-Wire timing to 'standard' (standard=1) or 'overdrive' (standard=0).
; //
; void SetSpeed(int standard)
; {
	.dbline 135
;  // Adjust tick values depending on speed
;  // 8 MHz clock
;  if (standard){
	tst R10
	brne X5
	tst R11
	brne X6
	xjmp L25
X6:
X5:
	.dbline 135
	.dbline 137
;  	// Standard Speed
;  	A = 4 * offset;    //6 us
	lds R2,_offset
	ldi R24,4
	mul R24,R2
	sts _A+1,R1
	sts _A,R0
	.dbline 138
; 	B = 68 * offset;   //64
	ldi R24,68
	mul R24,R2
	sts _B+1,R1
	sts _B,R0
	.dbline 139
; 	C = 76 * offset;   //70
	ldi R24,76
	mul R24,R2
	sts _C+1,R1
	sts _C,R0
	.dbline 140
; 	D = 8 * offset;    //10
	ldi R24,8
	mul R24,R2
	sts _D+1,R1
	sts _D,R0
	.dbline 141
; 	E = 3 * offset;    //10
	ldi R24,3
	mul R24,R2
	sts _E+1,R1
	sts _E,R0
	.dbline 142
; 	F = 48 * offset;   //55
	ldi R24,48
	mul R24,R2
	sts _F+1,R1
	sts _F,R0
	.dbline 143
; 	G = 0;
	clr R2
	clr R3
	sts _G+1,R3
	sts _G,R2
	.dbline 144
;  	H = 425 * offset;  //480
	lds R18,_offset
	clr R19
	ldi R16,425
	ldi R17,1
	xcall empy16s
	sts _H+1,R17
	sts _H,R16
	.dbline 145
; 	I = 75 * offset;   //70
	lds R2,_offset
	ldi R24,75
	mul R24,R2
	sts _I+1,R1
	sts _I,R0
	.dbline 146
; 	J = 360 * offset;  //410
	mov R18,R2
	clr R19
	ldi R16,360
	ldi R17,1
	xcall empy16s
	sts _J+1,R17
	sts _J,R16
	.dbline 147
; 	}
	xjmp L26
L25:
	.dbline 148
;  else{
	.dbline 150
; 	// Overdrive Speed
; 	A = 1.5 * offset;
	ldi R16,<L27
	ldi R17,>L27
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _A+1,R17
	sts _A,R16
	.dbline 151
; 	B = 7.5 * offset;
	ldi R16,<L28
	ldi R17,>L28
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _B+1,R17
	sts _B,R16
	.dbline 152
; 	C = 7.5 * offset;
	ldi R16,<L28
	ldi R17,>L28
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _C+1,R17
	sts _C,R16
	.dbline 153
; 	D = 2.5 * offset;
	ldi R16,<L29
	ldi R17,>L29
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _D+1,R17
	sts _D,R16
	.dbline 154
; 	E = 0.75 * offset;
	ldi R16,<L30
	ldi R17,>L30
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _E+1,R17
	sts _E,R16
	.dbline 155
; 	F = 7 * offset;
	lds R2,_offset
	ldi R24,7
	mul R24,R2
	sts _F+1,R1
	sts _F,R0
	.dbline 156
; 	G = 2.5 * offset;
	ldi R16,<L29
	ldi R17,>L29
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _G+1,R17
	sts _G,R16
	.dbline 157
; 	H = 70 * offset;
	lds R2,_offset
	ldi R24,70
	mul R24,R2
	sts _H+1,R1
	sts _H,R0
	.dbline 158
; 	I = 8.5 * offset;
	ldi R16,<L31
	ldi R17,>L31
	xcall lpm32
	movw R2,R16
	movw R4,R18
	lds R16,_offset
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	xcall fpint
	sts _I+1,R17
	sts _I,R16
	.dbline 159
; 	J = 40 * offset;
	lds R2,_offset
	ldi R24,40
	mul R24,R2
	sts _J+1,R1
	sts _J,R0
	.dbline 160
; 	}
L26:
	.dbline -2
L24:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r standard 10 I
	.dbend
	.dbfunc e OWTouchReset _OWTouchReset fI
;         result -> R10,R11
	.even
_OWTouchReset::
	st -y,R10
	st -y,R11
	sbiw R28,2
	.dbline -1
	.dbline 168
; }
; //-----------------------------------------------------------------------------
; // Generate a 1-Wire reset, return 1 if no presence detect was found,
; // return 0 otherwise.
; // (NOTE: Does not handle alarm presence from DS2404/DS1994)
; //
; int OWTouchReset(void)
; {
	.dbline 172
;  
;  int result;
;  
;  output_pin_init();
	xcall _output_pin_init
	.dbline 175
;  
;  //tickDelay(G);  // 0us
;  output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 176
;  tickDelayL(H); // 480us
	lds R16,_H
	lds R17,_H+1
	xcall _tickDelayL
	.dbline 177
;  output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 179
;  
;  input_pin_init();
	xcall _input_pin_init
	.dbline 181
;   
;  tickDelay(I); // 70us
	lds R16,_I
	lds R17,_I+1
	xcall _tickDelay
	.dbline 182
;  result = input(INPORTADDRESS, BITADDRESS); // Sample for presence pulse from slave
	ldi R18,4
	in R16,0x12
	xcall _input
	movw R10,R16
	.dbline 183
;  PORTG |= BIT0;
	sbi 0x14,0
	.dbline 184
;  tickDelayL(J); // 410us Complete the reset sequence recovery
	lds R16,_J
	lds R17,_J+1
	xcall _tickDelayL
	.dbline 185
;  PORTG &= ~BIT0;
	cbi 0x14,0
	.dbline 187
;  
;  return result; // Return sample presence pulse result
	movw R16,R10
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r result 10 I
	.dbend
	.dbfunc e OWWriteBit _OWWriteBit fV
;            bit -> R10,R11
	.even
_OWWriteBit::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 193
; }
; //-----------------------------------------------------------------------------
; // Send a 1-Wire write bit. Provide 10us recovery time.
; //
; void OWWriteBit(int bit)
; {
	.dbline 194
;  if (bit){
	tst R10
	brne X7
	tst R11
	breq L34
X7:
	.dbline 194
	.dbline 195
;    output_pin_init();
	xcall _output_pin_init
	.dbline 198
;    
;    // Write '1' bit - make the pin an input
;    output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 199
;    tickDelay(A); // 6us
	lds R16,_A
	lds R17,_A+1
	xcall _tickDelay
	.dbline 200
;    output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 201
;    tickDelay(B); // 64us - Complete the time slot and 10us recovery
	lds R16,_B
	lds R17,_B+1
	xcall _tickDelay
	.dbline 203
;    
;    }
	xjmp L35
L34:
	.dbline 205
;  
;  else{
	.dbline 206
;    output_pin_init();
	xcall _output_pin_init
	.dbline 209
;  
;    // Write '0' bit - make the pin an output
;    output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 210
;    tickDelay(C); // 70us
	lds R16,_C
	lds R17,_C+1
	xcall _tickDelay
	.dbline 211
;    output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 212
;    tickDelay(D); // 10us
	lds R16,_D
	lds R17,_D+1
	xcall _tickDelay
	.dbline 214
;    
;    }
L35:
	.dbline -2
L33:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r bit 10 I
	.dbend
	.dbfunc e OWReadBit _OWReadBit fI
;         result -> R10,R11
	.even
_OWReadBit::
	st -y,R10
	st -y,R11
	sbiw R28,2
	.dbline -1
	.dbline 220
; }
; //-----------------------------------------------------------------------------
; // Read a bit from the 1-Wire bus and return it. Provide 10us recovery time.
; //
; int OWReadBit(void)
; {
	.dbline 224
; 
;  int result;
; 
;  output_pin_init();	 //1.4us
	xcall _output_pin_init
	.dbline 226
; 
;  output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 228
;  //tickDelayC(A); // 5us
;  NOP();
	nop
	.dbline 229
;  NOP();
	nop
	.dbline 230
;  NOP();
	nop
	.dbline 231
;  NOP();
	nop
	.dbline 232
;  NOP();
	nop
	.dbline 233
;  NOP();
	nop
	.dbline 234
;  NOP();
	nop
	.dbline 235
;  NOP();
	nop
	.dbline 236
;  NOP();
	nop
	.dbline 237
;  NOP();
	nop
	.dbline 238
;  NOP();
	nop
	.dbline 239
;  NOP();
	nop
	.dbline 241
;  
;  output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x13
	xcall _output
	.dbline 242
;  tickDelayC(E); // 10us
	lds R16,_E
	xcall _tickDelayC
	.dbline 244
;  
;  input_pin_init();	 //1.4us
	xcall _input_pin_init
	.dbline 245
;  result = input(INPORTADDRESS, BITADDRESS); // 
	ldi R18,4
	in R16,0x12
	xcall _input
	movw R10,R16
	.dbline 246
;  tickDelay(F); // 60us - Complete the time slot and 10us recovery
	lds R16,_F
	lds R17,_F+1
	xcall _tickDelay
	.dbline 248
;  
;  return result;
	movw R16,R10
	.dbline -2
L36:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r result 10 I
	.dbend
	.dbfunc e OWWriteByte _OWWriteByte fV
;           loop -> R20,R21
;           data -> R22,R23
	.even
_OWWriteByte::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 254
; }
; //-----------------------------------------------------------------------------
; // Write 1-Wire data byte
; //
; void OWWriteByte(int data)
; {
	.dbline 258
;  int loop;
;  
;  // Loop to write each bit in the byte, LS-bit first
;  for (loop = 0; loop < 8; loop++){
	clr R20
	clr R21
L38:
	.dbline 258
	.dbline 259
;  	OWWriteBit(data & 0x01);
	movw R16,R22
	andi R16,1
	andi R17,0
	xcall _OWWriteBit
	.dbline 262
; 	
; 	// shift the data byte for the next bit
; 	data >>= 1;
	asr R23
	ror R22
	.dbline 263
; 	}
L39:
	.dbline 258
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 258
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L38
X8:
	.dbline -2
L37:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r loop 20 I
	.dbsym r data 22 I
	.dbend
	.dbfunc e OWReadByte _OWReadByte fI
;         result -> R20,R21
;           loop -> R22,R23
	.even
_OWReadByte::
	xcall push_xgsetF000
	.dbline -1
	.dbline 269
; }
; //-----------------------------------------------------------------------------
; // Read 1-Wire data byte and return it
; //
; int OWReadByte(void)
; {
	.dbline 271
; 
;  int loop, result=0;
	clr R20
	clr R21
	.dbline 273
;  
;  for (loop = 0; loop < 8; loop++){
	clr R22
	clr R23
L43:
	.dbline 273
	.dbline 275
;  	 // shift the result to get it ready for the next bit
;  	 result >>= 1;
	asr R21
	ror R20
	.dbline 278
;  	 
; 	 // if result is one, then set MS bit
;  	 if (OWReadBit())
	xcall _OWReadBit
	cpi R16,0
	cpc R16,R17
	breq L47
X9:
	.dbline 279
;  	 	result |= 0x80;
	ori R20,128
L47:
	.dbline 280
;      }
L44:
	.dbline 273
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 273
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlt L43
X10:
	.dbline 282
; 	 
;  return result;
	movw R16,R20
	.dbline -2
L42:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r result 20 I
	.dbsym r loop 22 I
	.dbend
	.dbfunc e OWTouchByte _OWTouchByte fI
;         result -> R20,R21
;           loop -> R22,R23
;           data -> R10,R11
	.even
_OWTouchByte::
	xcall push_xgsetF00C
	movw R10,R16
	.dbline -1
	.dbline 288
; }
; //-----------------------------------------------------------------------------
; // Write a 1-Wire data byte and return the sampled result.
; //
; int OWTouchByte(int data)
; {
	.dbline 290
; 
;  int loop, result=0;
	clr R20
	clr R21
	.dbline 292
; 
;  for (loop = 0; loop < 8; loop++){
	clr R22
	clr R23
L50:
	.dbline 292
	.dbline 294
;  	 // shift the result to get it ready for the next bit
; 	 result >>= 1;
	asr R21
	ror R20
	.dbline 297
; 	 
; 	 // If sending a '1' then read a bit else write a '0'
; 	 if (data & 0x01){
	sbrs R10,0
	rjmp L54
X11:
	.dbline 297
	.dbline 298
; 	 	if (OWReadBit())
	xcall _OWReadBit
	cpi R16,0
	cpc R16,R17
	breq L55
X12:
	.dbline 299
; 		   result |= 0x80;
	ori R20,128
	.dbline 300
;         }
	xjmp L55
L54:
	.dbline 302
;      else
; 	   OWWriteBit(0);
	clr R16
	clr R17
	xcall _OWWriteBit
L55:
	.dbline 305
; 
;      // shift the data byte for the next bit
; 	 data >>= 1;
	asr R11
	ror R10
	.dbline 306
; 	 }
L51:
	.dbline 292
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 292
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlt L50
X13:
	.dbline 309
; 
; 	 
; return result;
	movw R16,R20
	.dbline -2
L49:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r result 20 I
	.dbsym r loop 22 I
	.dbsym r data 10 I
	.dbend
	.dbfunc e OWBlock _OWBlock fV
;           loop -> R20,R21
;       data_len -> R10,R11
;           data -> R12,R13
	.even
_OWBlock::
	xcall push_xgset303C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 316
; }
; //-----------------------------------------------------------------------------
; // Write a block 1-Wire data bytes and return the sampled result in the same
; // buffer.
; //
; void OWBlock(unsigned char *data, int data_len)
; {
	.dbline 319
; 
;  int loop;
;  for (loop = 0; loop < data_len; loop++){
	clr R20
	clr R21
	xjmp L62
L59:
	.dbline 319
	.dbline 320
;  	 data[loop] = OWTouchByte(data[loop]);
	movw R2,R20
	add R2,R12
	adc R3,R13
	movw R30,R2
	ldd R16,z+0
	clr R17
	push R30
	push R31
	xcall _OWTouchByte
	pop R31
	pop R30
	std z+0,R16
	.dbline 321
; 	 }
L60:
	.dbline 319
	subi R20,255  ; offset = 1
	sbci R21,255
L62:
	.dbline 319
	cp R20,R10
	cpc R21,R11
	brlt L59
X14:
	.dbline -2
L58:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r loop 20 I
	.dbsym r data_len 10 I
	.dbsym r data 12 pc
	.dbend
	.dbfunc e ConvertVoltageInit _ConvertVoltageInit fI
	.even
_ConvertVoltageInit::
	.dbline -1
	.dbline 348
; }
; //-----------------------------------------------------------------------------
; // Set all devices on 1-Wire to overdrive speed. Return '1' if at least one
; // overdrive capable device is detected.
; /*
; int OWOverdriveSkip(unsigned char *data, int data_len)
; {
;  // set the speed to 'standard'
;  SetSpeed(1);
; 
;  // reset all devices
;  if (OWTouchReset()) // Reset the 1-Wire bus
;  	return 0; // Return if no devices found
; 
;  // overdrive skip command
;  OWWriteByte(0x3C);
; 
;  // set the speed to 'overdrive'
;  SetSpeed(0);
;  
;  // do a 1-Wire reset in 'overdrive' and return presence result
;  return OWTouchReset();
; }
; */
; //-----------------------------------------------------------------------------
; int ConvertVoltageInit(void)
; {
	.dbline 350
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L64
X15:
	.dbline 351
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L63
L64:
	.dbline 353
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 356
;  //tickDelay(6);
;  
;  OWWriteByte(0xB4); // convert voltage
	ldi R16,180
	ldi R17,0
	xcall _OWWriteByte
	.dbline 361
;  
;  //if (OWTouchReset()) // Reset the 1-Wire bus
;  //	return 0; // Return if no devices found
;  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L63:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ROMInit _ROMInit fI
;           temp -> R12,R13
;         result -> R10,R11
; one_wire_buffer -> y+0
;              i -> R20
	.even
_ROMInit::
	xcall push_xgset303C
	sbiw R28,20
	.dbline -1
	.dbline 395
;  
; }
; /*-----------------------------------------------------------------------------
; int ROMInit(void)
; {
;  int result = 0, temp1 =0, temp2=0;
;  char i = 0;
;  int one_wire_buffer[10];
; 
;    
;  //while ((one_wire_buffer[0] & BIT6) != 0){
; 
;  if (OWTouchReset()) // Reset the 1-Wire bus
;  	return 0; // Return if no devices found
;  
;  OWWriteByte(0x55); // Match ROM command to select single device
;  i = 0;
;  while (i<64){
;    	 WDR();
;    	 temp1 = OWReadBit();
;    	 i++;
;    	 }
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
;  	return 0; // Return if no devices found
; 
;  
; 
;  return result;
; }
; /*******************************************************************/
; int ROMInit(void)
; {
	.dbline 396
;  int result = 0, temp =0;
	clr R10
	clr R11
	.dbline 396
	clr R12
	clr R13
	.dbline 397
;  char i = 0;
	clr R20
	.dbline 403
;  int one_wire_buffer[10];
; 
;    
;  //while ((one_wire_buffer[0] & BIT6) != 0){
; 
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L67
X16:
	.dbline 404
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L66
L67:
	.dbline 407
;  
;  //OWWriteByte(0xF0); // Search ROM command to select single device
;  OWWriteByte(0x33); // Read ROM command to select single device
	ldi R16,51
	ldi R17,0
	xcall _OWWriteByte
	xjmp L70
L69:
	.dbline 409
;  
;   while (i<10){
	.dbline 410
;  	one_wire_buffer[i] = BIT6;
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	add R30,R24
	adc R31,R25
	ldi R24,64
	ldi R25,0
	std z+1,R25
	std z+0,R24
	.dbline 411
; 	i++;
	inc R20
	.dbline 412
; 	}
L70:
	.dbline 409
	cpi R20,10
	brlo L69
X17:
	.dbline 414
;   
;   i = 0;
	clr R20
	xjmp L73
L72:
	.dbline 415
;   while (i<10){
	.dbline 416
;    	 WDR();
	wdr
	.dbline 417
;    	 one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	add R30,R24
	adc R31,R25
	std z+1,R17
	std z+0,R16
	.dbline 418
;    	 i++;
	inc R20
	.dbline 419
;    	 }
L73:
	.dbline 415
	cpi R20,10
	brlo L72
X18:
	.dbline 422
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L75
X19:
	.dbline 423
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L66
L75:
	.dbline 427
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L66:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 0 A[20:10]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertVoltage _ConvertVoltage fI
;         result -> R10,R11
;           temp -> R20,R21
; one_wire_buffer -> y+0
;              i -> R22
	.even
_ConvertVoltage::
	xcall push_xgsetF03C
	sbiw R28,20
	.dbline -1
	.dbline 431
; }
; //-----------------------------------------------------------------------------
; int ConvertVoltage(void)
; {
	.dbline 432
;  int result = 0, temp =0;
	clr R10
	clr R11
	.dbline 432
	clr R20
	clr R21
	.dbline 433
;  char i = 0;
	clr R22
	.dbline 439
;  int one_wire_buffer[10];
; 
;    
;  //while ((one_wire_buffer[0] & BIT6) != 0){
; 
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L78
X20:
	.dbline 440
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L77
L78:
	.dbline 442
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 445
;  //tickDelay(1);
;  
;  OWWriteByte(0x44); // convert temperature
	ldi R16,68
	ldi R17,0
	xcall _OWWriteByte
	.dbline 447
;  
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L80
X21:
	.dbline 448
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L77
L80:
	.dbline 450
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 453
;  //tickDelay(1);
;  
;  OWWriteByte(0xB4); // convert voltage
	ldi R16,180
	ldi R17,0
	xcall _OWWriteByte
	.dbline 456
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L82
X22:
	.dbline 457
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L77
L82:
	.dbline 459
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 461
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 462
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 465
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L84
X23:
	.dbline 466
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L77
L84:
	.dbline 468
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 470
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 471
;  OWWriteByte(0x00); // 
	clr R16
	clr R17
	xcall _OWWriteByte
	xjmp L87
L86:
	.dbline 477
; 
; // PORTG |= BIT0;
;  //tickDelayL(3500); // 4ms
;  //PORTG &= ~BIT0;
;  
;  while (i<10){
	.dbline 478
;  	one_wire_buffer[i] = BIT6;
	ldi R24,2
	mul R24,R22
	movw R30,R0
	movw R24,R28
	add R30,R24
	adc R31,R25
	ldi R24,64
	ldi R25,0
	std z+1,R25
	std z+0,R24
	.dbline 479
; 	i++;
	inc R22
	.dbline 480
; 	}
L87:
	.dbline 477
	cpi R22,10
	brlo L86
X24:
	xjmp L90
L89:
	.dbline 482
;   
;  while ((OWReadByte() & BIT6) != 0){
	.dbline 483
;  	   temp = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	movw R20,R12
	.dbline 484
; 	   WDR();
	wdr
	.dbline 485
; 	   }
L90:
	.dbline 482
	xcall _OWReadByte
	movw R12,R16
	sbrc R16,6
	rjmp L89
X25:
	.dbline 488
; 	   
; // while ((one_wire_buffer[0] & BIT6) != 0){
; 	   i = 0;
	clr R22
	xjmp L93
L92:
	.dbline 489
;  	   while (i<10){
	.dbline 490
;  	   	 WDR();
	wdr
	.dbline 491
; 	   	 one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R22
	movw R30,R0
	movw R24,R28
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 492
;  	   	 i++;
	inc R22
	.dbline 493
; 	   	 }
L93:
	.dbline 489
	cpi R22,10
	brlo L92
X26:
	.dbline 496
; //	   }
; 	   
;  temp = one_wire_buffer[0] & BIT6;
	ldd R20,y+0
	ldd R21,y+1
	andi R20,64
	andi R21,0
	.dbline 498
;  
;  if ((one_wire_buffer[0] & BIT6) == 0){ //if A/D bit is 0 voltage is good
	ldd R2,y+0
	ldd R3,y+1
	sbrc R2,6
	rjmp L95
X27:
	.dbline 498
	.dbline 499
;  	result = one_wire_buffer[4];
	ldd R10,y+8
	ldd R11,y+9
	.dbline 500
; 	result = (result << 8) | one_wire_buffer[3];
	ldd R2,y+6
	ldd R3,y+7
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 501
; 	}
L95:
	.dbline 502
;  if ((one_wire_buffer[0] & BIT4) == 0){ //if A/D bit is 0 temperature is good
	ldd R2,y+0
	ldd R3,y+1
	sbrc R2,4
	rjmp L99
X28:
	.dbline 502
	.dbline 503
;  	result = one_wire_buffer[2];
	ldd R10,y+4
	ldd R11,y+5
	.dbline 504
; 	result = (result << 8) | one_wire_buffer[1];
	ldd R2,y+2
	ldd R3,y+3
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 505
; 	}
L99:
	.dbline 508
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L103
X29:
	.dbline 509
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L77
L103:
	.dbline 513
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L77:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgsetF03C
	.dbsym r result 10 I
	.dbsym r temp 20 I
	.dbsym l one_wire_buffer 0 A[20:10]I
	.dbsym r i 22 c
	.dbend
	.dbfunc e ConvertTemperature _ConvertTemperature fI
;           temp -> R20,R21
;         result -> R10,R11
; one_wire_buffer -> y+0
;              i -> R22
	.even
_ConvertTemperature::
	xcall push_xgsetF03C
	sbiw R28,20
	.dbline -1
	.dbline 517
; }
; //-----------------------------------------------------------------------------
; int ConvertTemperature(void)
; {
	.dbline 518
;  int result = 0, temp = 0;
	clr R10
	clr R11
	.dbline 518
	clr R20
	clr R21
	.dbline 519
;  char i = 0;
	clr R22
	.dbline 523
;  int one_wire_buffer[10];
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L106
X30:
	.dbline 524
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L105
L106:
	.dbline 526
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 528
; 
;  OWWriteByte(0x44); // convert temperature
	ldi R16,68
	ldi R17,0
	xcall _OWWriteByte
	.dbline 531
;   
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L108
X31:
	.dbline 532
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L105
L108:
	.dbline 534
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 536
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 537
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 540
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L110
X32:
	.dbline 541
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L105
L110:
	.dbline 543
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 545
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 546
;  OWWriteByte(0x00); // 
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 548
; 
;  i = 0;
	clr R22
	xjmp L113
L112:
	.dbline 549
;  while (i<10){
	.dbline 550
;  	WDR();
	wdr
	.dbline 551
; 	one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R22
	movw R30,R0
	movw R24,R28
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 552
;  	i++;
	inc R22
	.dbline 553
; 	}
L113:
	.dbline 549
	cpi R22,10
	brlo L112
X33:
	.dbline 555
;  
;  temp = one_wire_buffer[0] & BIT4;
	ldd R20,y+0
	ldd R21,y+1
	andi R20,16
	andi R21,0
	.dbline 557
;  
;  if ((one_wire_buffer[0] & BIT4) == 0){ //if TB bit is 0 temperature is good
	ldd R2,y+0
	ldd R3,y+1
	sbrc R2,4
	rjmp L115
X34:
	.dbline 557
	.dbline 558
;  	result = one_wire_buffer[2];
	ldd R10,y+4
	ldd R11,y+5
	.dbline 559
; 	result = (result << 8) | one_wire_buffer[1];
	ldd R2,y+2
	ldd R3,y+3
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 560
; 	}
L115:
	.dbline 563
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L119
X35:
	.dbline 564
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L105
L119:
	.dbline 568
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L105:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgsetF03C
	.dbsym r temp 20 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 0 A[20:10]I
	.dbsym r i 22 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\one-wire_serial.c
_J::
	.blkb 2
	.dbsym e J _J I
_I::
	.blkb 2
	.dbsym e I _I I
_H::
	.blkb 2
	.dbsym e H _H I
_G::
	.blkb 2
	.dbsym e G _G I
_F::
	.blkb 2
	.dbsym e F _F I
_E::
	.blkb 2
	.dbsym e E _E I
_D::
	.blkb 2
	.dbsym e D _D I
_C::
	.blkb 2
	.dbsym e C _C I
_B::
	.blkb 2
	.dbsym e B _B I
_A::
	.blkb 2
	.dbsym e A _A I
	.area lit(rom, con, rel)
L31:
	.word 0x0,0x4108
L30:
	.word 0x0,0x3f40
L29:
	.word 0x0,0x4020
L28:
	.word 0x0,0x40f0
L27:
	.word 0x0,0x3fc0
; }
