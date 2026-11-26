	.module psu_serial.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\psu_serial.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\psu_serial.c
_offset::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\psu_serial.c
	.dbsym e offset _offset c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\psu_serial.c
	.dbfunc e psu_serial_init _psu_serial_init fV
	.even
_psu_serial_init::
	.dbline -1
	.dbline 43
; //psu_serial.c
; //portg,2 to do the serial comm
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "psuserial.h"
; 
; #define OUTPORTADDRESS	 PORTG
; #define INPORTADDRESS	 PING
; #define BITADDRESS	 	 BIT2
; 
; #define DELAY_OFFSET	 DELAY_8MHZ_OFFSET
; 
; // 'tick' values
; int A,B,C,D,E,F,G,H,I,J;
; unsigned char offset = DELAY_OFFSET;
; 
; void psu_serial_init(void);
; // send 'databyte' to 'port'
; int output(unsigned char port, unsigned char pin, int databyte);
; // read byte from 'port'
; int input(unsigned char port, unsigned char pin);
; // Pause for exactly 'tick' number of ticks = 0.25us
; void tickDelay(int tick); // Implementation is platform specific
; int OWOverdriveSkip(unsigned char *data, int data_len);
; void SetSpeed(int standard);
; int OWTouchReset(void);
; void OWWriteBit(int bit);
; int OWReadBit(void);
; void OWWriteByte(int data);
; int OWReadByte(void);
; int OWTouchByte(int data);
; void OWBlock(unsigned char *data, int data_len);
; int ConvertVoltage(void);
; 
; /**************************************************************
; 				SUBROUTINES
; /**************************************************************/
; void psu_serial_init(void)
; {
	.dbline 44
;  DDRG |= BIT2;  // make it an output
	sbi 0x13,2
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e output_pin_init _output_pin_init fV
	.even
_output_pin_init::
	.dbline -1
	.dbline 47
; }
; void output_pin_init(void)
; {
	.dbline 48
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
	.dbline 51
; }
; void input_pin_init(void)
; {
	.dbline 52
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
	.dbline 56
; }
; /***********************************/
; void tickDelay(int tick)
; {
	xjmp L8
L7:
	.dbline 57
;  	while(tick){
	.dbline 58
; 		WDR();
	wdr
	.dbline 59
; 		NOP();
	nop
	.dbline 60
; 		NOP();
	nop
	.dbline 61
; 		tick--;
	subi R16,1
	sbci R17,0
	.dbline 62
; 		}
L8:
	.dbline 57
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
	.dbfunc e output _output fI
;              i -> R20
;       databyte -> R10,R11
;            pin -> R12
;           port -> R14
	.even
_output::
	xcall push_xgset30FC
	mov R12,R18
	mov R14,R16
	ldd R10,y+8
	ldd R11,y+9
	.dbline -1
	.dbline 66
; }
; /***********************************/
; int output(unsigned char port, unsigned char pin, int databyte)
; {
	.dbline 69
;  unsigned char i;
;  
;  output_pin_init();
	xcall _output_pin_init
	.dbline 71
;  
;  for (i=0; i<SIZE_OF_BYTE; i++){
	clr R20
	xjmp L14
L11:
	.dbline 71
	.dbline 72
;  	 if ((databyte & BIT0) == 0)
	sbrc R10,0
	rjmp L15
X1:
	.dbline 73
; 	 	port &= ~pin;
	mov R2,R12
	com R2
	and R14,R2
	xjmp L16
L15:
	.dbline 75
; 	 else
; 	 	port |= pin;
	or R14,R12
L16:
	.dbline 77
; 	 
; 	 databyte = databyte >> 1;
	asr R11
	ror R10
	.dbline 78
; 	 }
L12:
	.dbline 71
	inc R20
L14:
	.dbline 71
	cpi R20,8
	brlo L11
X2:
	.dbline 80
; 	
;  input_pin_init();
	xcall _input_pin_init
	.dbline 82
;   
;  return 0;
	clr R16
	clr R17
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r i 20 c
	.dbsym r databyte 10 I
	.dbsym r pin 12 c
	.dbsym r port 14 c
	.dbend
	.dbfunc e input _input fI
;              i -> R22
;         result -> R20,R21
;            pin -> R18
;           port -> R16
	.even
_input::
	xcall push_xgsetF000
	.dbline -1
	.dbline 86
; }
; /***********************************/
; int input(unsigned char port, unsigned char pin)
; {
	.dbline 90
;  unsigned char i;
;  unsigned int result;
;   
;  for (i=0; i<SIZE_OF_INT; i++){
	clr R22
	xjmp L21
L18:
	.dbline 90
	.dbline 91
;    result = result >> 1;
	lsr R21
	ror R20
	.dbline 92
;    if ((port & pin) == 0)
	mov R2,R16
	and R2,R18
	brne L22
X3:
	.dbline 93
; 	result &= ~BIT15;
	andi R21,127
	xjmp L23
L22:
	.dbline 95
;    else
; 	result |= BIT15;
	ori R21,128
L23:
	.dbline 96
;    }
L19:
	.dbline 90
	inc R22
L21:
	.dbline 90
	cpi R22,16
	brlo L18
X4:
	.dbline 98
; 	 
;  return result;
	movw R16,R20
	.dbline -2
L17:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r i 22 c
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
	.dbline 105
; }
; 	 
; //-----------------------------------------------------------------------------
; // Set the 1-Wire timing to 'standard' (standard=1) or 'overdrive' (standard=0).
; //
; void SetSpeed(int standard)
; {
	.dbline 108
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
	.dbline 108
	.dbline 110
;  	// Standard Speed
;  	A = 6 * offset;  //6 us
	lds R2,_offset
	ldi R24,6
	mul R24,R2
	sts _A+1,R1
	sts _A,R0
	.dbline 111
; 	B = 64 * offset;	//64
	ldi R24,64
	mul R24,R2
	sts _B+1,R1
	sts _B,R0
	.dbline 112
; 	C = 60 * offset; //60
	ldi R24,60
	mul R24,R2
	sts _C+1,R1
	sts _C,R0
	.dbline 113
; 	D = 10 * offset; //10
	ldi R24,10
	mul R24,R2
	sts _D+1,R1
	sts _D,R0
	.dbline 114
; 	E = 9 * offset;  //9
	ldi R24,9
	mul R24,R2
	sts _E+1,R1
	sts _E,R0
	.dbline 115
; 	F = 55 * offset;	//55
	ldi R24,55
	mul R24,R2
	sts _F+1,R1
	sts _F,R0
	.dbline 116
; 	G = 0;
	clr R2
	clr R3
	sts _G+1,R3
	sts _G,R2
	.dbline 117
;  	H = 480 * offset; //480
	lds R18,_offset
	clr R19
	ldi R16,480
	ldi R17,1
	xcall empy16s
	sts _H+1,R17
	sts _H,R16
	.dbline 118
; 	I = 70 * offset;  //70
	lds R2,_offset
	ldi R24,70
	mul R24,R2
	sts _I+1,R1
	sts _I,R0
	.dbline 119
; 	J = 410 * offset; //410
	mov R18,R2
	clr R19
	ldi R16,410
	ldi R17,1
	xcall empy16s
	sts _J+1,R17
	sts _J,R16
	.dbline 120
; 	}
	xjmp L26
L25:
	.dbline 121
;  else{
	.dbline 123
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
	.dbline 124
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
	.dbline 125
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
	.dbline 126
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
	.dbline 127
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
	.dbline 128
; 	F = 7 * offset;
	lds R2,_offset
	ldi R24,7
	mul R24,R2
	sts _F+1,R1
	sts _F,R0
	.dbline 129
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
	.dbline 130
; 	H = 70 * offset;
	lds R2,_offset
	ldi R24,70
	mul R24,R2
	sts _H+1,R1
	sts _H,R0
	.dbline 131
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
	.dbline 132
; 	J = 40 * offset;
	lds R2,_offset
	ldi R24,40
	mul R24,R2
	sts _J+1,R1
	sts _J,R0
	.dbline 133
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
;         result -> R20,R21
	.even
_OWTouchReset::
	st -y,R20
	st -y,R21
	sbiw R28,2
	.dbline -1
	.dbline 141
; }
; //-----------------------------------------------------------------------------
; // Generate a 1-Wire reset, return 1 if no presence detect was found,
; // return 0 otherwise.
; // (NOTE: Does not handle alarm presence from DS2404/DS1994)
; //
; int OWTouchReset(void)
; {
	.dbline 145
;  
;  int result;
; 
;  tickDelay(G);
	lds R16,_G
	lds R17,_G+1
	xcall _tickDelay
	.dbline 146
;  output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 147
;  tickDelay(H);
	lds R16,_H
	lds R17,_H+1
	xcall _tickDelay
	.dbline 148
;  output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 150
;  
;  PORTG |= BIT0;
	sbi 0x14,0
	.dbline 151
;  tickDelay(I);
	lds R16,_I
	lds R17,_I+1
	xcall _tickDelay
	.dbline 152
;  PORTG &= ~BIT0;
	cbi 0x14,0
	.dbline 154
;  
;  result = input(INPORTADDRESS, BITADDRESS) & 0x01; // Sample for presence pulse from slave
	ldi R18,4
	in R16,0x12
	xcall _input
	movw R20,R16
	andi R20,1
	andi R21,0
	.dbline 155
;  tickDelay(J); // Complete the reset sequence recovery
	lds R16,_J
	lds R17,_J+1
	xcall _tickDelay
	.dbline 157
;  
;  return result; // Return sample presence pulse result
	movw R16,R20
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,2
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r result 20 I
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
	.dbline 163
; }
; //-----------------------------------------------------------------------------
; // Send a 1-Wire write bit. Provide 10us recovery time.
; //
; void OWWriteBit(int bit)
; {
	.dbline 164
;  if (bit){
	tst R10
	brne X7
	tst R11
	breq L34
X7:
	.dbline 164
	.dbline 166
;    // Write '1' bit
;    output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 167
;    tickDelay(A);
	lds R16,_A
	lds R17,_A+1
	xcall _tickDelay
	.dbline 168
;    output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 169
;    tickDelay(B); // Complete the time slot and 10us recovery
	lds R16,_B
	lds R17,_B+1
	xcall _tickDelay
	.dbline 170
;    }
	xjmp L35
L34:
	.dbline 172
;  
;  else{
	.dbline 174
;    // Write '0' bit
;    output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 175
;    tickDelay(C);
	lds R16,_C
	lds R17,_C+1
	xcall _tickDelay
	.dbline 176
;    output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 177
;    tickDelay(D);
	lds R16,_D
	lds R17,_D+1
	xcall _tickDelay
	.dbline 178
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
	.dbline 184
; }
; //-----------------------------------------------------------------------------
; // Read a bit from the 1-Wire bus and return it. Provide 10us recovery time.
; //
; int OWReadBit(void)
; {
	.dbline 188
; 
;  int result;
; 
;  output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 189
;  tickDelay(A);
	lds R16,_A
	lds R17,_A+1
	xcall _tickDelay
	.dbline 190
;  output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,4
	in R16,0x14
	xcall _output
	.dbline 191
;  tickDelay(E);
	lds R16,_E
	lds R17,_E+1
	xcall _tickDelay
	.dbline 192
;  result = input(INPORTADDRESS, BITADDRESS); // 
	ldi R18,4
	in R16,0x12
	xcall _input
	movw R10,R16
	.dbline 193
;  tickDelay(F); // Complete the time slot and 10us recovery
	lds R16,_F
	lds R17,_F+1
	xcall _tickDelay
	.dbline 195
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
	.dbline 201
; }
; //-----------------------------------------------------------------------------
; // Write 1-Wire data byte
; //
; void OWWriteByte(int data)
; {
	.dbline 205
;  int loop;
;  
;  // Loop to write each bit in the byte, LS-bit first
;  for (loop = 0; loop < 8; loop++){
	clr R20
	clr R21
L38:
	.dbline 205
	.dbline 206
;  	OWWriteBit(data & 0x01);
	movw R16,R22
	andi R16,1
	andi R17,0
	xcall _OWWriteBit
	.dbline 209
; 	
; 	// shift the data byte for the next bit
; 	data >>= 1;
	asr R23
	ror R22
	.dbline 210
; 	}
L39:
	.dbline 205
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 205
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
	.dbline 216
; }
; //-----------------------------------------------------------------------------
; // Read 1-Wire data byte and return it
; //
; int OWReadByte(void)
; {
	.dbline 218
; 
;  int loop, result=0;
	clr R20
	clr R21
	.dbline 220
;  
;  for (loop = 0; loop < 8; loop++){
	clr R22
	clr R23
L43:
	.dbline 220
	.dbline 222
;  	 // shift the result to get it ready for the next bit
;  	 result >>= 1;
	asr R21
	ror R20
	.dbline 225
;  	 
; 	 // if result is one, then set MS bit
;  	 if (OWReadBit())
	xcall _OWReadBit
	cpi R16,0
	cpc R16,R17
	breq L47
X9:
	.dbline 226
;  	 	result |= 0x80;
	ori R20,128
L47:
	.dbline 227
;      }
L44:
	.dbline 220
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 220
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlt L43
X10:
	.dbline 229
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
	.dbline 235
; }
; //-----------------------------------------------------------------------------
; // Write a 1-Wire data byte and return the sampled result.
; //
; int OWTouchByte(int data)
; {
	.dbline 237
; 
;  int loop, result=0;
	clr R20
	clr R21
	.dbline 239
; 
;  for (loop = 0; loop < 8; loop++){
	clr R22
	clr R23
L50:
	.dbline 239
	.dbline 241
;  	 // shift the result to get it ready for the next bit
; 	 result >>= 1;
	asr R21
	ror R20
	.dbline 244
; 	 
; 	 // If sending a '1' then read a bit else write a '0'
; 	 if (data & 0x01){
	sbrs R10,0
	rjmp L54
X11:
	.dbline 244
	.dbline 245
; 	 	if (OWReadBit())
	xcall _OWReadBit
	cpi R16,0
	cpc R16,R17
	breq L55
X12:
	.dbline 246
; 		   result |= 0x80;
	ori R20,128
	.dbline 247
;         }
	xjmp L55
L54:
	.dbline 249
;      else
; 	   OWWriteBit(0);
	clr R16
	clr R17
	xcall _OWWriteBit
L55:
	.dbline 252
; 
;      // shift the data byte for the next bit
; 	 data >>= 1;
	asr R11
	ror R10
	.dbline 253
; 	 }
L51:
	.dbline 239
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 239
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlt L50
X13:
	.dbline 255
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
	.dbline 262
; }
; //-----------------------------------------------------------------------------
; // Write a block 1-Wire data bytes and return the sampled result in the same
; // buffer.
; //
; void OWBlock(unsigned char *data, int data_len)
; {
	.dbline 265
; 
;  int loop;
;  for (loop = 0; loop < data_len; loop++){
	clr R20
	clr R21
	xjmp L62
L59:
	.dbline 265
	.dbline 266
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
	.dbline 267
; 	 }
L60:
	.dbline 265
	subi R20,255  ; offset = 1
	sbci R21,255
L62:
	.dbline 265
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
	.dbfunc e OWOverdriveSkip _OWOverdriveSkip fI
;       data_len -> R10,R11
;           data -> R12,R13
	.even
_OWOverdriveSkip::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 274
; }
; //-----------------------------------------------------------------------------
; // Set all devices on 1-Wire to overdrive speed. Return '1' if at least one
; // overdrive capable device is detected.
; //
; int OWOverdriveSkip(unsigned char *data, int data_len)
; {
	.dbline 276
;  // set the speed to 'standard'
;  SetSpeed(1);
	ldi R16,1
	ldi R17,0
	xcall _SetSpeed
	.dbline 279
; 
;  // reset all devices
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L64
X15:
	.dbline 280
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L63
L64:
	.dbline 283
; 
;  // overdrive skip command
;  OWWriteByte(0x3C);
	ldi R16,60
	ldi R17,0
	xcall _OWWriteByte
	.dbline 286
; 
;  // set the speed to 'overdrive'
;  SetSpeed(0);
	clr R16
	clr R17
	xcall _SetSpeed
	.dbline 289
;  
;  // do a 1-Wire reset in 'overdrive' and return presence result
;  return OWTouchReset();
	xcall _OWTouchReset
	.dbline -2
L63:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r data_len 10 I
	.dbsym r data 12 pc
	.dbend
	.dbfunc e ConvertVoltage _ConvertVoltage fI
;              i -> <dead>
;         result -> R10,R11
;           temp -> R12
	.even
_ConvertVoltage::
	xcall push_xgset003C
	.dbline -1
	.dbline 293
; }
; //-----------------------------------------------------------------------------
; int ConvertVoltage(void)
; {
	.dbline 294
;  int i, result = 0;
	clr R10
	clr R11
	.dbline 295
;  char temp =0;
	clr R12
	.dbline 298
;  
;  // set the speed to 'standard'
;  SetSpeed(1);
	ldi R16,1
	ldi R17,0
	xcall _SetSpeed
	.dbline 301
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L67
X16:
	.dbline 302
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L66
L67:
	.dbline 304
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 306
; 
;  OWWriteByte(0xB4); // convert voltage
	ldi R16,180
	ldi R17,0
	xcall _OWWriteByte
	.dbline 308
;  
;  OWWriteByte(0x00); // page 0
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 309
;  OWWriteByte(0x00); // byte 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 311
;  
;  temp = OWReadByte();
	xcall _OWReadByte
	mov R12,R16
	xjmp L70
L69:
	.dbline 314
;  
;  while ((temp & BIT6) != 0) //if A/D bit is 0 voltage is good
;  	WDR();
	wdr
L70:
	.dbline 313
	sbrc R12,6
	rjmp L69
X17:
	.dbline 316
; 
;  NOP();
	nop
	.dbline 320
;  
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L66:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym l i 1 I
	.dbsym r result 10 I
	.dbsym r temp 12 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\psu_serial.c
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
; 
; }
