	.module owserial.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
_offset::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
	.dbsym e offset _offset c
	.area lit(rom, con, rel)
_OWcrcTable::
	.word 0
	.word 94
	.word 188
	.word 226
	.word 97
	.word 63
	.word 221
	.word 131
	.word 194
	.word 156
	.word 126
	.word 32
	.word 163
	.word 253
	.word 31
	.word 65
	.word 157
	.word 195
	.word 33
	.word 127
	.word 252
	.word 162
	.word 64
	.word 30
	.word 95
	.word 1
	.word 227
	.word 189
	.word 62
	.word 96
	.word 130
	.word 220
	.word 35
	.word 125
	.word 159
	.word 193
	.word 66
	.word 28
	.word 254
	.word 160
	.word 225
	.word 191
	.word 93
	.word 3
	.word 128
	.word 222
	.word 60
	.word 98
	.word 190
	.word 224
	.word 2
	.word 92
	.word 223
	.word 129
	.word 99
	.word 61
	.word 124
	.word 34
	.word 192
	.word 158
	.word 29
	.word 67
	.word 161
	.word 255
	.word 70
	.word 24
	.word 250
	.word 164
	.word 39
	.word 121
	.word 155
	.word 197
	.word 132
	.word 218
	.word 56
	.word 102
	.word 229
	.word 187
	.word 89
	.word 7
	.word 219
	.word 133
	.word 103
	.word 57
	.word 186
	.word 228
	.word 6
	.word 88
	.word 25
	.word 71
	.word 165
	.word 251
	.word 120
	.word 38
	.word 196
	.word 154
	.word 101
	.word 59
	.word 217
	.word 135
	.word 4
	.word 90
	.word 184
	.word 230
	.word 167
	.word 249
	.word 27
	.word 69
	.word 198
	.word 152
	.word 122
	.word 36
	.word 248
	.word 166
	.word 68
	.word 26
	.word 153
	.word 199
	.word 37
	.word 123
	.word 58
	.word 100
	.word 134
	.word 216
	.word 91
	.word 5
	.word 231
	.word 185
	.word 140
	.word 210
	.word 48
	.word 110
	.word 237
	.word 179
	.word 81
	.word 15
	.word 78
	.word 16
	.word 242
	.word 172
	.word 47
	.word 113
	.word 147
	.word 205
	.word 17
	.word 79
	.word 173
	.word 243
	.word 112
	.word 46
	.word 204
	.word 146
	.word 211
	.word 141
	.word 111
	.word 49
	.word 178
	.word 236
	.word 14
	.word 80
	.word 175
	.word 241
	.word 19
	.word 77
	.word 206
	.word 144
	.word 114
	.word 44
	.word 109
	.word 51
	.word 209
	.word 143
	.word 12
	.word 82
	.word 176
	.word 238
	.word 50
	.word 108
	.word 142
	.word 208
	.word 83
	.word 13
	.word 239
	.word 177
	.word 240
	.word 174
	.word 76
	.word 18
	.word 145
	.word 207
	.word 45
	.word 115
	.word 202
	.word 148
	.word 118
	.word 40
	.word 171
	.word 245
	.word 23
	.word 73
	.word 8
	.word 86
	.word 180
	.word 234
	.word 105
	.word 55
	.word 213
	.word 139
	.word 87
	.word 9
	.word 235
	.word 181
	.word 54
	.word 104
	.word 138
	.word 212
	.word 149
	.word 203
	.word 41
	.word 119
	.word 244
	.word 170
	.word 72
	.word 22
	.word 233
	.word 183
	.word 85
	.word 11
	.word 136
	.word 214
	.word 52
	.word 106
	.word 43
	.word 117
	.word 151
	.word 201
	.word 74
	.word 20
	.word 246
	.word 168
	.word 116
	.word 42
	.word 200
	.word 150
	.word 21
	.word 75
	.word 169
	.word 247
	.word 182
	.word 232
	.word 10
	.word 84
	.word 215
	.word 137
	.word 107
	.word 53
	.dbsym e OWcrcTable _OWcrcTable A[512:256]kI
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
	.dbfunc e getOWMessageCrc _getOWMessageCrc fI
;           temp -> R22,R23
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R14,R15
;           data -> R12,R13
	.even
_getOWMessageCrc::
	xcall push_xgsetF0FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 118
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
; #define DELAY_OFFSET	  DELAY_8MHZ_OFFSET
; #define ONE_WIRE_BUFFER   9
; #define RSENSE			  174	
; #define RSENSE_MULTIPLIER 10000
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
; int getOWMessageCrc(int* data, int length, int crc);
; 
; int ConvertVoltageAD(void);
; int ConvertVoltageVD(void);
; int ConvertVoltageInit(void);
; int ConvertTemperature(void);
; int ConvertCurrent(void);
; int ConvertOffset(void);
; 
; void tickDelayL(int tick); // Implementation is platform specific
; void tickDelay(int tick); // Implementation is platform specific
; void tickDelayC(char tick); // Implementation is platform specific
; 
; int ConvertTemperature2Ascii(int raw_data, char* result);
; int ConvertVoltage2Ascii(int raw_data, char* result);
; int ConvertCurrent2Ascii(int raw_data, char* result);
; 
; 
; // from common.c
; 
; extern unsigned char ISOLATE_ONES_DIGIT(int raw_data);
; extern unsigned char ISOLATE_TENS_DIGIT(int raw_data);
; extern unsigned char ISOLATE_HUNDREDS_DIGIT(int raw_data);
; 
; /** Compute the CRC for a byte - private inline version */
; #define OWupdateCrc(data, crc) (OWcrcTable [(crc ^ data) & 0xff])
; 
; // Table used for computing the CRC
; // Generator Polynomial is x(8)+x(5)+x(4)+1
; const int OWcrcTable[] =
; {0x00, 0x5E, 0xBC, 0xE2, 0x61, 0x3F, 0xDD, 0x83,
;  0xC2, 0x9C, 0x7E, 0x20, 0xA3, 0xFD, 0x1F, 0x41,
;  0x9D, 0xC3, 0x21, 0x7F, 0xFC, 0xA2, 0x40, 0x1E, 
;  0x5F, 0x01, 0xE3, 0xBD, 0x3E, 0x60, 0x82, 0xDC,
;  0x23, 0x7D, 0x9F, 0xC1, 0x42, 0x1C, 0xFE, 0xA0, 
;  0xE1, 0xBF, 0x5D, 0x03, 0x80, 0xDE, 0x3C, 0x62,
;  0xBE, 0xE0, 0x02, 0x5C, 0xDF, 0x81, 0x63, 0x3D,
;  0x7C, 0x22, 0xC0, 0x9E, 0x1D, 0x43, 0xA1, 0xFF,
;  0x46, 0x18, 0xFA, 0xA4, 0x27, 0x79, 0x9B, 0xC5, 
;  0x84, 0xDA, 0x38, 0x66, 0xE5, 0xBB, 0x59, 0x07,
;  0xDB, 0x85, 0x67, 0x39, 0xBA, 0xE4, 0x06, 0x58, 
;  0x19, 0x47, 0xA5, 0xFB, 0x78, 0x26, 0xC4, 0x9A,
;  0x65, 0x3B, 0xD9, 0x87, 0x04, 0x5A, 0xB8, 0xE6, 
;  0xA7, 0xF9, 0x1B, 0x45, 0xC6, 0x98, 0x7A, 0x24,
;  0xF8, 0xA6, 0x44, 0x1A, 0x99, 0xC7, 0x25, 0x7B,
;  0x3A, 0x64, 0x86, 0xD8, 0x5B, 0x05, 0xE7, 0xB9,
;  0x8C, 0xD2, 0x30, 0x6E, 0xED, 0xB3, 0x51, 0x0F,
;  0x4E, 0x10, 0xF2, 0xAC, 0x2F, 0x71, 0x93, 0xCD,
;  0x11, 0x4F, 0xAD, 0xF3, 0x70, 0x2E, 0xCC, 0x92,
;  0xD3, 0x8D, 0x6F, 0x31, 0xB2, 0xEC, 0x0E, 0x50,
;  0xAF, 0xF1, 0x13, 0x4D, 0xCE, 0x90, 0x72, 0x2C,
;  0x6D, 0x33, 0xD1, 0x8F, 0x0C, 0x52, 0xB0, 0xEE,
;  0x32, 0x6C, 0x8E, 0xD0, 0x53, 0x0D, 0xEF, 0xB1,
;  0xF0, 0xAE, 0x4C, 0x12, 0x91, 0xCF, 0x2D, 0x73,
;  0xCA, 0x94, 0x76, 0x28, 0xAB, 0xF5, 0x17, 0x49,
;  0x08, 0x56, 0xB4, 0xEA, 0x69, 0x37, 0xD5, 0x8B,
;  0x57, 0x09, 0xEB, 0xB5, 0x36, 0x68, 0x8A, 0xD4,
;  0x95, 0xCB, 0x29, 0x77, 0xF4, 0xAA, 0x48, 0x16,
;  0xE9, 0xB7, 0x55, 0x0B, 0x88, 0xD6, 0x34, 0x6A,
;  0x2B, 0x75, 0x97, 0xC9, 0x4A, 0x14, 0xF6, 0xA8,
;  0x74, 0x2A, 0xC8, 0x96, 0x15, 0x4B, 0xA9, 0xF7,
;  0xB6, 0xE8, 0x0A, 0x54, 0xD7, 0x89, 0x6B, 0x35};
; 
; /************************************************************
; * Compute the CRC for a message (array of bytes).
; * @param data - byte array to process
; * @param length - number of bytes to process
; * @param crc - the starting crc value
; * @return - the updated crc value
; */
; int getOWMessageCrc(int* data, int length, int crc)
; {
	.dbline 122
;  int ix;
;  int temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L7
L4:
	.dbline 122
	.dbline 123
;  	 crc = OWupdateCrc(data[ix], crc);
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldd R3,z+1
	movw R18,R10
	eor R18,R2
	eor R19,R3
	andi R19,0
	ldi R16,2
	ldi R17,0
	xcall empy16s
	movw R30,R16
	ldi R24,<_OWcrcTable
	ldi R25,>_OWcrcTable
	add R30,R24
	adc R31,R25
	lpm R10,Z+
	lpm R11,Z
	.dbline 124
; 	 temp = data[ix];
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	ldd R23,z+1
	.dbline 125
; 	 }
L5:
	.dbline 122
	subi R20,255  ; offset = 1
	sbci R21,255
L7:
	.dbline 122
	cp R20,R14
	cpc R21,R15
	brlt L4
X0:
	.dbline 127
; 	  
;  return crc;
	movw R16,R10
	.dbline -2
L3:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r temp 22 I
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 14 I
	.dbsym r data 12 pI
	.dbend
	.dbfunc e psu_serial_init _psu_serial_init fV
	.even
_psu_serial_init::
	.dbline -1
	.dbline 134
; }
; 
; /**************************************************************
; 				SUBROUTINES
; /**************************************************************/
; void psu_serial_init(void)
; {
	.dbline 135
;  DDRG |= BIT2;  // make it an output
	sbi 0x13,2
	.dbline 137
;  // set the speed to 'standard'
;  SetSpeed(1);
	ldi R16,1
	ldi R17,0
	xcall _SetSpeed
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e output_pin_init _output_pin_init fV
	.even
_output_pin_init::
	.dbline -1
	.dbline 140
; }
; void output_pin_init(void)
; {
	.dbline 141
;  DDRG |= BIT2;  // make it an output
	sbi 0x13,2
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e input_pin_init _input_pin_init fV
	.even
_input_pin_init::
	.dbline -1
	.dbline 144
; }
; void input_pin_init(void)
; {
	.dbline 145
;  DDRG &= ~BIT2;  // make it an input
	cbi 0x13,2
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e tickDelay _tickDelay fV
;           tick -> R16,R17
	.even
_tickDelay::
	.dbline -1
	.dbline 149
; }
; /***********************************/
; void tickDelay(int tick)
; {
	xjmp L13
L12:
	.dbline 150
;  	while(tick){
	.dbline 151
; 		WDR();
	wdr
	.dbline 154
; 		//NOP();
; 		//NOP();
; 		tick--;
	subi R16,1
	sbci R17,0
	.dbline 155
; 		}
L13:
	.dbline 150
	cpi R16,0
	cpc R16,R17
	brne L12
X1:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r tick 16 I
	.dbend
	.dbfunc e tickDelayL _tickDelayL fV
;           tick -> R16,R17
	.even
_tickDelayL::
	.dbline -1
	.dbline 159
; }
; /***********************************/
; void tickDelayL(int tick)
; {
	xjmp L17
L16:
	.dbline 160
;  	while(tick){
	.dbline 161
; 		WDR();
	wdr
	.dbline 162
; 		NOP();
	nop
	.dbline 163
; 		NOP();
	nop
	.dbline 164
; 		tick--;
	subi R16,1
	sbci R17,0
	.dbline 165
; 		}
L17:
	.dbline 160
	cpi R16,0
	cpc R16,R17
	brne L16
X2:
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbsym r tick 16 I
	.dbend
	.dbfunc e tickDelayC _tickDelayC fV
;           tick -> R16
	.even
_tickDelayC::
	.dbline -1
	.dbline 169
; }
; /***********************************/
; void tickDelayC(char tick)
; {
	xjmp L21
L20:
	.dbline 170
;  	while(tick){
	.dbline 171
; 		WDR();
	wdr
	.dbline 174
; 		//NOP();
; 		//NOP();
; 		tick--;
	dec R16
	.dbline 175
; 		}
L21:
	.dbline 170
	tst R16
	brne L20
X3:
	.dbline -2
L19:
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
	.dbline 179
; }
; /***********************************/
; int output(unsigned char port, unsigned char pin, int databyte)
; {
	.dbline 182
;  unsigned char i;
;   
;  if (databyte != 0)
	ldd R0,y+0
	ldd R1,y+1
	tst R0
	brne X4
	tst R1
	breq L24
X4:
	.dbline 183
;  	port &= ~pin;  //the pin is an input - releases the bus
	mov R2,R18
	com R2
	and R16,R2
	xjmp L25
L24:
	.dbline 185
;  else
;  	port |= pin;   //the pin is an output - drives the DQ low
	or R16,R18
L25:
	.dbline 187
; 	  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L23:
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
	.dbline 191
; }
; /***********************************/
; int input(unsigned char port, unsigned char pin)
; {
	.dbline 193
;  unsigned char i;
;  unsigned int result = 0;
	clr R20
	clr R21
	.dbline 197
;   
;  //PORTG &= ~BIT0;
;  
;  if ((port & pin) == 0)
	mov R2,R16
	and R2,R18
	brne L27
X5:
	.dbline 198
;  	result &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 200
;  else
;  	result |= BIT0;
	ori R20,1
L28:
	.dbline 202
;   
;  return result;
	movw R16,R20
	.dbline -2
L26:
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
	.dbline 209
; }
; 	 
; //-----------------------------------------------------------------------------
; // Set the 1-Wire timing to 'standard' (standard=1) or 'overdrive' (standard=0).
; //
; void SetSpeed(int standard)
; {
	.dbline 212
;  // Adjust tick values depending on speed
;  // 8 MHz clock
;  if (standard){
	tst R10
	brne X6
	tst R11
	brne X7
	xjmp L30
X7:
X6:
	.dbline 212
	.dbline 214
;  	// Standard Speed
;  	A = 4 * offset;    //6 us
	lds R2,_offset
	ldi R24,4
	mul R24,R2
	sts _A+1,R1
	sts _A,R0
	.dbline 215
; 	B = 68 * offset;   //64
	ldi R24,68
	mul R24,R2
	sts _B+1,R1
	sts _B,R0
	.dbline 216
; 	C = 76 * offset;   //70
	ldi R24,76
	mul R24,R2
	sts _C+1,R1
	sts _C,R0
	.dbline 217
; 	D = 8 * offset;    //10
	ldi R24,8
	mul R24,R2
	sts _D+1,R1
	sts _D,R0
	.dbline 218
; 	E = 3 * offset;    //10
	ldi R24,3
	mul R24,R2
	sts _E+1,R1
	sts _E,R0
	.dbline 219
; 	F = 48 * offset;   //55
	ldi R24,48
	mul R24,R2
	sts _F+1,R1
	sts _F,R0
	.dbline 220
; 	G = 0;
	clr R2
	clr R3
	sts _G+1,R3
	sts _G,R2
	.dbline 221
;  	H = 425 * offset;  //480
	lds R18,_offset
	clr R19
	ldi R16,425
	ldi R17,1
	xcall empy16s
	sts _H+1,R17
	sts _H,R16
	.dbline 222
; 	I = 75 * offset;   //70
	lds R2,_offset
	ldi R24,75
	mul R24,R2
	sts _I+1,R1
	sts _I,R0
	.dbline 223
; 	J = 360 * offset;  //410
	mov R18,R2
	clr R19
	ldi R16,360
	ldi R17,1
	xcall empy16s
	sts _J+1,R17
	sts _J,R16
	.dbline 224
; 	}
	xjmp L31
L30:
	.dbline 225
;  else{
	.dbline 227
; 	// Overdrive Speed
; 	A = 1.5 * offset;
	ldi R16,<L32
	ldi R17,>L32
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
	.dbline 228
; 	B = 7.5 * offset;
	ldi R16,<L33
	ldi R17,>L33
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
	.dbline 229
; 	C = 7.5 * offset;
	ldi R16,<L33
	ldi R17,>L33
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
	.dbline 230
; 	D = 2.5 * offset;
	ldi R16,<L34
	ldi R17,>L34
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
	.dbline 231
; 	E = 0.75 * offset;
	ldi R16,<L35
	ldi R17,>L35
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
	.dbline 232
; 	F = 7 * offset;
	lds R2,_offset
	ldi R24,7
	mul R24,R2
	sts _F+1,R1
	sts _F,R0
	.dbline 233
; 	G = 2.5 * offset;
	ldi R16,<L34
	ldi R17,>L34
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
	.dbline 234
; 	H = 70 * offset;
	lds R2,_offset
	ldi R24,70
	mul R24,R2
	sts _H+1,R1
	sts _H,R0
	.dbline 235
; 	I = 8.5 * offset;
	ldi R16,<L36
	ldi R17,>L36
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
	.dbline 236
; 	J = 40 * offset;
	lds R2,_offset
	ldi R24,40
	mul R24,R2
	sts _J+1,R1
	sts _J,R0
	.dbline 237
; 	}
L31:
	.dbline -2
L29:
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
	.dbline -1
	.dbline 245
; }
; //-----------------------------------------------------------------------------
; // Generate a 1-Wire reset, return 1 if no presence detect was found,
; // return 0 otherwise.
; // (NOTE: Does not handle alarm presence from DS2404/DS1994)
; //
; int OWTouchReset(void)
; {
	.dbline 253
;  
;  int result;
;  
;  //output_pin_init();
;  
;  //tickDelay(G);  // 0us
;  //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
;  OUTPORTADDRESS |= BITADDRESS;
	sbi 0x13,2
	.dbline 254
;  tickDelayL(H); // 480us
	lds R16,_H
	lds R17,_H+1
	xcall _tickDelayL
	.dbline 256
;  //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
;  OUTPORTADDRESS &= ~BITADDRESS;
	cbi 0x13,2
	.dbline 260
;  
;  //input_pin_init();
;   
;  tickDelay(I); // 70us
	lds R16,_I
	lds R17,_I+1
	xcall _tickDelay
	.dbline 261
;  result = input(INPORTADDRESS, BITADDRESS); // Sample for presence pulse from slave
	ldi R18,4
	in R16,0x12
	xcall _input
	movw R10,R16
	.dbline 262
;  tickDelayL(J); // 410us Complete the reset sequence recovery
	lds R16,_J
	lds R17,_J+1
	xcall _tickDelayL
	.dbline 264
;  
;  return result; // Return sample presence pulse result
	movw R16,R10
	.dbline -2
L37:
	.dbline 0 ; func end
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
	.dbline -1
	.dbline 270
; }
; //-----------------------------------------------------------------------------
; // Send a 1-Wire write bit. Provide 10us recovery time.
; //
; void OWWriteBit(int bit)
; {
	.dbline 271
;  if (bit){
	tst R10
	brne X8
	tst R11
	breq L39
X8:
	.dbline 271
	.dbline 276
;    //output_pin_init();
;    
;    // Write '1' bit - make the pin an input
;    //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
;    OUTPORTADDRESS |= BITADDRESS;
	sbi 0x13,2
	.dbline 277
;    tickDelay(A); // 6us
	lds R16,_A
	lds R17,_A+1
	xcall _tickDelay
	.dbline 279
;    //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
;    OUTPORTADDRESS &= ~BITADDRESS;
	cbi 0x13,2
	.dbline 280
;    tickDelay(B); // 64us - Complete the time slot and 10us recovery
	lds R16,_B
	lds R17,_B+1
	xcall _tickDelay
	.dbline 282
;    
;    }
	xjmp L40
L39:
	.dbline 284
;  
;  else{
	.dbline 289
;    //output_pin_init();
;  
;    // Write '0' bit - make the pin an output
;    //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
;    OUTPORTADDRESS |= BITADDRESS;
	sbi 0x13,2
	.dbline 290
;    tickDelay(C); // 70us
	lds R16,_C
	lds R17,_C+1
	xcall _tickDelay
	.dbline 292
;    //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
;    OUTPORTADDRESS &= ~BITADDRESS;
	cbi 0x13,2
	.dbline 293
;    tickDelay(D); // 10us
	lds R16,_D
	lds R17,_D+1
	xcall _tickDelay
	.dbline 295
;    
;    }
L40:
	.dbline -2
L38:
	.dbline 0 ; func end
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
	.dbline -1
	.dbline 301
; }
; //-----------------------------------------------------------------------------
; // Read a bit from the 1-Wire bus and return it. Provide 10us recovery time.
; //
; int OWReadBit(void)
; {
	.dbline 308
; 
;  int result;
; 
;  //output_pin_init();	 //1.4us
; 
;  //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
;  OUTPORTADDRESS |= BITADDRESS;
	sbi 0x13,2
	.dbline 310
;  //tickDelayC(A); // 5us
;  NOP();
	nop
	.dbline 311
;  NOP();
	nop
	.dbline 312
;  NOP();
	nop
	.dbline 313
;  NOP();
	nop
	.dbline 314
;  NOP();
	nop
	.dbline 315
;  NOP();
	nop
	.dbline 316
;  NOP();
	nop
	.dbline 317
;  NOP();
	nop
	.dbline 318
;  NOP();
	nop
	.dbline 319
;  NOP();
	nop
	.dbline 320
;  NOP();
	nop
	.dbline 321
;  NOP();
	nop
	.dbline 324
;  
;  //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
;  OUTPORTADDRESS &= ~BITADDRESS;
	cbi 0x13,2
	.dbline 325
;  tickDelayC(E); // 10us
	lds R16,_E
	xcall _tickDelayC
	.dbline 328
;  
;  //input_pin_init();	 //1.4us
;  result = input(INPORTADDRESS, BITADDRESS); // 
	ldi R18,4
	in R16,0x12
	xcall _input
	movw R10,R16
	.dbline 329
;  tickDelay(F); // 60us - Complete the time slot and 10us recovery
	lds R16,_F
	lds R17,_F+1
	xcall _tickDelay
	.dbline 331
;  
;  return result;
	movw R16,R10
	.dbline -2
L41:
	.dbline 0 ; func end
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
	.dbline 337
; }
; //-----------------------------------------------------------------------------
; // Write 1-Wire data byte
; //
; void OWWriteByte(int data)
; {
	.dbline 341
;  int loop;
;  
;  // Loop to write each bit in the byte, LS-bit first
;  for (loop = 0; loop < 8; loop++){
	clr R20
	clr R21
L43:
	.dbline 341
	.dbline 342
;  	OWWriteBit(data & 0x01);
	movw R16,R22
	andi R16,1
	andi R17,0
	xcall _OWWriteBit
	.dbline 345
; 	
; 	// shift the data byte for the next bit
; 	data >>= 1;
	asr R23
	ror R22
	.dbline 346
; 	}
L44:
	.dbline 341
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 341
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L43
X9:
	.dbline -2
L42:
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
	.dbline 352
; }
; //-----------------------------------------------------------------------------
; // Read 1-Wire data byte and return it
; //
; int OWReadByte(void)
; {
	.dbline 354
; 
;  int loop, result=0;
	clr R20
	clr R21
	.dbline 356
;  
;  for (loop = 0; loop < 8; loop++){
	clr R22
	clr R23
L48:
	.dbline 356
	.dbline 358
;  	 // shift the result to get it ready for the next bit
;  	 result >>= 1;
	asr R21
	ror R20
	.dbline 361
;  	 
; 	 // if result is one, then set MS bit
;  	 if (OWReadBit())
	xcall _OWReadBit
	cpi R16,0
	cpc R16,R17
	breq L52
X10:
	.dbline 362
;  	 	result |= 0x80;
	ori R20,128
L52:
	.dbline 363
;      }
L49:
	.dbline 356
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 356
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlt L48
X11:
	.dbline 365
; 	 
;  return result;
	movw R16,R20
	.dbline -2
L47:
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
	.dbline 371
; }
; //-----------------------------------------------------------------------------
; // Write a 1-Wire data byte and return the sampled result.
; //
; int OWTouchByte(int data)
; {
	.dbline 373
; 
;  int loop, result=0;
	clr R20
	clr R21
	.dbline 375
; 
;  for (loop = 0; loop < 8; loop++){
	clr R22
	clr R23
L55:
	.dbline 375
	.dbline 377
;  	 // shift the result to get it ready for the next bit
; 	 result >>= 1;
	asr R21
	ror R20
	.dbline 380
; 	 
; 	 // If sending a '1' then read a bit else write a '0'
; 	 if (data & 0x01){
	sbrs R10,0
	rjmp L59
X12:
	.dbline 380
	.dbline 381
; 	 	if (OWReadBit())
	xcall _OWReadBit
	cpi R16,0
	cpc R16,R17
	breq L60
X13:
	.dbline 382
; 		   result |= 0x80;
	ori R20,128
	.dbline 383
;         }
	xjmp L60
L59:
	.dbline 385
;      else
; 	   OWWriteBit(0);
	clr R16
	clr R17
	xcall _OWWriteBit
L60:
	.dbline 388
; 
;      // shift the data byte for the next bit
; 	 data >>= 1;
	asr R11
	ror R10
	.dbline 389
; 	 }
L56:
	.dbline 375
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 375
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlt L55
X14:
	.dbline 392
; 
; 	 
; return result;
	movw R16,R20
	.dbline -2
L54:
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
	.dbline 399
; }
; //-----------------------------------------------------------------------------
; // Write a block 1-Wire data bytes and return the sampled result in the same
; // buffer.
; //
; void OWBlock(unsigned char *data, int data_len)
; {
	.dbline 402
; 
;  int loop;
;  for (loop = 0; loop < data_len; loop++){
	clr R20
	clr R21
	xjmp L67
L64:
	.dbline 402
	.dbline 403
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
	.dbline 404
; 	 }
L65:
	.dbline 402
	subi R20,255  ; offset = 1
	sbci R21,255
L67:
	.dbline 402
	cp R20,R10
	cpc R21,R11
	brlt L64
X15:
	.dbline -2
L63:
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
	.dbline 431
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
	.dbline 433
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L69
X16:
	.dbline 434
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L68
L69:
	.dbline 436
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 439
;  //tickDelay(6);
;  
;  OWWriteByte(0xB4); // convert voltage
	ldi R16,180
	ldi R17,0
	xcall _OWWriteByte
	.dbline 444
;  
;  //if (OWTouchReset()) // Reset the 1-Wire bus
;  //	return 0; // Return if no devices found
;  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L68:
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
	sbiw R28,18
	.dbline -1
	.dbline 478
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
	.dbline 479
;  int result = 0, temp =0;
	clr R10
	clr R11
	.dbline 479
	clr R12
	clr R13
	.dbline 480
;  char i = 0;
	clr R20
	.dbline 486
;  int one_wire_buffer[ONE_WIRE_BUFFER];
; 
;    
;  //while ((one_wire_buffer[0] & BIT6) != 0){
; 
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L72
X17:
	.dbline 487
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L71
L72:
	.dbline 490
;  
;  //OWWriteByte(0xF0); // Search ROM command to select single device
;  OWWriteByte(0x33); // Read ROM command to select single device
	ldi R16,51
	ldi R17,0
	xcall _OWWriteByte
	xjmp L75
L74:
	.dbline 492
;  
;   while (i<ONE_WIRE_BUFFER){
	.dbline 493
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
	.dbline 494
; 	i++;
	inc R20
	.dbline 495
; 	}
L75:
	.dbline 492
	cpi R20,9
	brlo L74
X18:
	.dbline 497
;   
;   i = 0;
	clr R20
	xjmp L78
L77:
	.dbline 498
;   while (i<ONE_WIRE_BUFFER){
	.dbline 499
;    	 WDR();
	wdr
	.dbline 500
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
	.dbline 501
;    	 i++;
	inc R20
	.dbline 502
;    	 }
L78:
	.dbline 498
	cpi R20,9
	brlo L77
X19:
	.dbline 505
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L80
X20:
	.dbline 506
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L71
L80:
	.dbline 510
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L71:
	.dbline 0 ; func end
	adiw R28,18
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 0 A[18:9]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertVoltageAD _ConvertVoltageAD fI
;           temp -> R12,R13
;         result -> R10,R11
; one_wire_buffer -> y+2
;              i -> R20
	.even
_ConvertVoltageAD::
	xcall push_xgset303C
	sbiw R28,20
	.dbline -1
	.dbline 514
; }
; //-----------------------------------------------------------------------------
; int ConvertVoltageAD(void)
; {
	.dbline 515
;  int result = 0, temp =0;
	clr R10
	clr R11
	.dbline 515
	clr R12
	clr R13
	.dbline 516
;  char i = 0;
	clr R20
	.dbline 523
;  int one_wire_buffer[ONE_WIRE_BUFFER];
; 
;    
;  //while ((one_wire_buffer[0] & BIT6) != 0){
; 
;   // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L83
X21:
	.dbline 524
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L82
L83:
	.dbline 526
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 528
;  
;  OWWriteByte(0x4E); // Write Memory
	ldi R16,78
	ldi R17,0
	xcall _OWWriteByte
	.dbline 529
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 531
; 
;  OWWriteByte(0x01); // A/D for configuration for AD input
	ldi R16,1
	ldi R17,0
	xcall _OWWriteByte
	.dbline 534
;   
;  
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L85
X22:
	.dbline 535
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L82
L85:
	.dbline 537
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 540
;  //tickDelay(1);
;  
;  OWWriteByte(0xB4); // convert voltage
	ldi R16,180
	ldi R17,0
	xcall _OWWriteByte
	.dbline 543
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L87
X23:
	.dbline 544
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L82
L87:
	.dbline 546
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 548
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 549
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 552
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L89
X24:
	.dbline 553
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L82
L89:
	.dbline 555
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 557
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 558
;  OWWriteByte(0x00); // 
	clr R16
	clr R17
	xcall _OWWriteByte
	xjmp L92
L91:
	.dbline 560
; 
;  while (i<ONE_WIRE_BUFFER){
	.dbline 561
;  	one_wire_buffer[i] = BIT6;
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldi R24,64
	ldi R25,0
	std z+1,R25
	std z+0,R24
	.dbline 562
; 	i++;
	inc R20
	.dbline 563
; 	}
L92:
	.dbline 560
	cpi R20,9
	brlo L91
X25:
	.dbline 565
;   
;  i = 0;
	clr R20
	xjmp L95
L94:
	.dbline 566
;  while (i<ONE_WIRE_BUFFER){
	.dbline 567
;    	 WDR();
	wdr
	.dbline 568
; 	 one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 569
;  	 i++;
	inc R20
	.dbline 570
; 	 }
L95:
	.dbline 566
	cpi R20,9
	brlo L94
X26:
	.dbline 572
;  
;  if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getOWMessageCrc
	movw R12,R16
	ldd R2,y+18
	ldd R3,y+19
	cp R16,R2
	cpc R17,R3
	brne L97
X27:
	.dbline 572
	.dbline 573
;  	if ((one_wire_buffer[0] & BIT6) == 0){ //if A/D bit is 0 voltage is good
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,6
	rjmp L100
X28:
	.dbline 573
	.dbline 574
;  	   result = one_wire_buffer[4];
	ldd R10,y+10
	ldd R11,y+11
	.dbline 575
; 	   result = (result << 8) | one_wire_buffer[3];
	ldd R2,y+8
	ldd R3,y+9
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 576
; 	   }
L100:
	.dbline 577
;     }
L97:
	.dbline 580
; 	
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L104
X29:
	.dbline 581
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L82
L104:
	.dbline 585
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L82:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 2 A[18:9]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertVoltageVD _ConvertVoltageVD fI
;           temp -> R12,R13
;         result -> R10,R11
; one_wire_buffer -> y+2
;              i -> R20
	.even
_ConvertVoltageVD::
	xcall push_xgset303C
	sbiw R28,20
	.dbline -1
	.dbline 589
; }
; //-----------------------------------------------------------------------------
; int ConvertVoltageVD(void)
; {
	.dbline 590
;  int result = 0, temp =0;
	clr R10
	clr R11
	.dbline 590
	clr R12
	clr R13
	.dbline 591
;  char i = 0;
	clr R20
	.dbline 598
;  int one_wire_buffer[ONE_WIRE_BUFFER];
; 
;    
;  //while ((one_wire_buffer[0] & BIT6) != 0){
; 
;   // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L107
X30:
	.dbline 599
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L106
L107:
	.dbline 601
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 603
;  
;  OWWriteByte(0x4E); // Write Memory
	ldi R16,78
	ldi R17,0
	xcall _OWWriteByte
	.dbline 604
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 606
; 
;  OWWriteByte(0x09); // A/D for configuration for AD input
	ldi R16,9
	ldi R17,0
	xcall _OWWriteByte
	.dbline 609
;   
;  
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L109
X31:
	.dbline 610
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L106
L109:
	.dbline 612
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 615
;  //tickDelay(1);
;  
;  OWWriteByte(0xB4); // convert voltage
	ldi R16,180
	ldi R17,0
	xcall _OWWriteByte
	.dbline 618
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L111
X32:
	.dbline 619
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L106
L111:
	.dbline 621
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 623
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 624
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 627
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L113
X33:
	.dbline 628
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L106
L113:
	.dbline 630
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 632
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 633
;  OWWriteByte(0x00); // 
	clr R16
	clr R17
	xcall _OWWriteByte
	xjmp L116
L115:
	.dbline 635
; 
;  while (i<ONE_WIRE_BUFFER){
	.dbline 636
;  	one_wire_buffer[i] = BIT6;
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldi R24,64
	ldi R25,0
	std z+1,R25
	std z+0,R24
	.dbline 637
; 	i++;
	inc R20
	.dbline 638
; 	}
L116:
	.dbline 635
	cpi R20,9
	brlo L115
X34:
	.dbline 640
;   
;  i = 0;
	clr R20
	xjmp L119
L118:
	.dbline 641
;  while (i<ONE_WIRE_BUFFER){
	.dbline 642
;    	 WDR();
	wdr
	.dbline 643
; 	 one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 644
;  	 i++;
	inc R20
	.dbline 645
; 	 }
L119:
	.dbline 641
	cpi R20,9
	brlo L118
X35:
	.dbline 647
;  
;  if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getOWMessageCrc
	movw R12,R16
	ldd R2,y+18
	ldd R3,y+19
	cp R16,R2
	cpc R17,R3
	brne L121
X36:
	.dbline 647
	.dbline 648
;  	if ((one_wire_buffer[0] & BIT6) == 0){ //if A/D bit is 0 voltage is good
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,6
	rjmp L124
X37:
	.dbline 648
	.dbline 649
;  	   result = one_wire_buffer[4];
	ldd R10,y+10
	ldd R11,y+11
	.dbline 650
; 	   result = (result << 8) | one_wire_buffer[3];
	ldd R2,y+8
	ldd R3,y+9
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 651
; 	   }
L124:
	.dbline 652
;     }
L121:
	.dbline 655
; 	
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L128
X38:
	.dbline 656
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L106
L128:
	.dbline 660
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L106:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 2 A[18:9]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertTemperature _ConvertTemperature fI
;           temp -> R12,R13
;         result -> R10,R11
; one_wire_buffer -> y+2
;              i -> R20
	.even
_ConvertTemperature::
	xcall push_xgset303C
	sbiw R28,20
	.dbline -1
	.dbline 665
; }
; 
; //-----------------------------------------------------------------------------
; int ConvertTemperature(void)
; {
	.dbline 666
;  int result = 0, temp = 0;
	clr R10
	clr R11
	.dbline 666
	clr R12
	clr R13
	.dbline 667
;  char i = 0;
	clr R20
	.dbline 671
;  int one_wire_buffer[ONE_WIRE_BUFFER];
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L131
X39:
	.dbline 672
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L130
L131:
	.dbline 674
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 676
; 
;  OWWriteByte(0x44); // convert temperature
	ldi R16,68
	ldi R17,0
	xcall _OWWriteByte
	.dbline 679
;   
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L133
X40:
	.dbline 680
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L130
L133:
	.dbline 682
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 684
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 685
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 688
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L135
X41:
	.dbline 689
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L130
L135:
	.dbline 691
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 693
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 694
;  OWWriteByte(0x00); // 
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 696
; 
;  i = 0;
	clr R20
	xjmp L138
L137:
	.dbline 697
;  while (i<ONE_WIRE_BUFFER){
	.dbline 698
;  	WDR();
	wdr
	.dbline 699
; 	one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 700
;  	i++;
	inc R20
	.dbline 701
; 	}
L138:
	.dbline 697
	cpi R20,9
	brlo L137
X42:
	.dbline 703
;  
;  if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getOWMessageCrc
	movw R12,R16
	ldd R2,y+18
	ldd R3,y+19
	cp R16,R2
	cpc R17,R3
	brne L140
X43:
	.dbline 703
	.dbline 704
;  	if ((one_wire_buffer[0] & BIT4) == 0){ //if TB bit is 0 temperature is good
	ldd R2,y+2
	ldd R3,y+3
	sbrc R2,4
	rjmp L143
X44:
	.dbline 704
	.dbline 705
;  	   result = one_wire_buffer[2];
	ldd R10,y+6
	ldd R11,y+7
	.dbline 706
; 	   result = (result << 8) | one_wire_buffer[1];
	ldd R2,y+4
	ldd R3,y+5
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 707
; 	   }
L143:
	.dbline 708
;  	}
L140:
	.dbline 711
; 	
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L147
X45:
	.dbline 712
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L130
L147:
	.dbline 716
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L130:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 2 A[18:9]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertCurrent _ConvertCurrent fI
;           temp -> R12,R13
;         result -> R10,R11
; one_wire_buffer -> y+2
;              i -> R20
	.even
_ConvertCurrent::
	xcall push_xgset303C
	sbiw R28,20
	.dbline -1
	.dbline 721
; }
; 
; //-----------------------------------------------------------------------------
; int ConvertCurrent(void)
; {
	.dbline 722
;  int result = 0, temp = 0;
	clr R10
	clr R11
	.dbline 722
	clr R12
	clr R13
	.dbline 723
;  char i = 0;
	clr R20
	.dbline 727
;  int one_wire_buffer[ONE_WIRE_BUFFER];
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L150
X46:
	.dbline 728
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L149
L150:
	.dbline 730
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 732
; 
;  OWWriteByte(0x44); // convert temperature
	ldi R16,68
	ldi R17,0
	xcall _OWWriteByte
	.dbline 735
;   
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L152
X47:
	.dbline 736
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L149
L152:
	.dbline 738
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 740
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 741
;  OWWriteByte(0x00); // page 0 for configuration and status
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 744
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L154
X48:
	.dbline 745
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L149
L154:
	.dbline 747
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 749
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 750
;  OWWriteByte(0x00); // 
	clr R16
	clr R17
	xcall _OWWriteByte
	.dbline 752
; 
;  i = 0;
	clr R20
	xjmp L157
L156:
	.dbline 753
;  while (i<ONE_WIRE_BUFFER){
	.dbline 754
;  	WDR();
	wdr
	.dbline 755
; 	one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 756
;  	i++;
	inc R20
	.dbline 757
; 	}
L157:
	.dbline 753
	cpi R20,9
	brlo L156
X49:
	.dbline 759
;  
;  if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getOWMessageCrc
	movw R12,R16
	ldd R2,y+18
	ldd R3,y+19
	cp R16,R2
	cpc R17,R3
	brne L159
X50:
	.dbline 759
	.dbline 760
;  	result = one_wire_buffer[6];
	ldd R10,y+14
	ldd R11,y+15
	.dbline 761
;  	result = (result << 8) | one_wire_buffer[5];
	ldd R2,y+12
	ldd R3,y+13
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 762
;  	}
L159:
	.dbline 765
;   
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L164
X51:
	.dbline 766
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L149
L164:
	.dbline 770
; 
;  
; 
;  return result;
	movw R16,R10
	.dbline -2
L149:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 2 A[18:9]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertOffset _ConvertOffset fI
;           temp -> R12,R13
;         result -> R10,R11
; one_wire_buffer -> y+2
;              i -> R20
	.even
_ConvertOffset::
	xcall push_xgset303C
	sbiw R28,20
	.dbline -1
	.dbline 774
; }
; //-----------------------------------------------------------------------------
; int ConvertOffset(void)
; {
	.dbline 775
;  int result = 0, temp = 0;
	clr R10
	clr R11
	.dbline 775
	clr R12
	clr R13
	.dbline 776
;  char i = 0;
	clr R20
	.dbline 780
;  int one_wire_buffer[ONE_WIRE_BUFFER];
; 
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L167
X52:
	.dbline 781
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L166
L167:
	.dbline 783
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 785
; 
;  OWWriteByte(0x44); // convert temperature
	ldi R16,68
	ldi R17,0
	xcall _OWWriteByte
	.dbline 788
;   
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	cpi R16,0
	cpc R16,R17
	breq L169
X53:
	.dbline 789
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L166
L169:
	.dbline 791
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 793
;  
;  OWWriteByte(0xB8); // Recall Memory
	ldi R16,184
	ldi R17,0
	xcall _OWWriteByte
	.dbline 794
;  OWWriteByte(0x01); // page 1 for configuration and status
	ldi R16,1
	ldi R17,0
	xcall _OWWriteByte
	.dbline 797
;  
;  // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L171
X54:
	.dbline 798
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L166
L171:
	.dbline 800
;  
;  OWWriteByte(0xCC); // Send Skip ROM command to select single device
	ldi R16,204
	ldi R17,0
	xcall _OWWriteByte
	.dbline 802
;  
;  OWWriteByte(0xBE); // Read Scratchpad
	ldi R16,190
	ldi R17,0
	xcall _OWWriteByte
	.dbline 803
;  OWWriteByte(0x01); // 
	ldi R16,1
	ldi R17,0
	xcall _OWWriteByte
	.dbline 805
; 
;  i = 0;
	clr R20
	xjmp L174
L173:
	.dbline 806
;  while (i<ONE_WIRE_BUFFER){
	.dbline 807
;  	WDR();
	wdr
	.dbline 808
; 	one_wire_buffer[i] = OWReadByte();
	xcall _OWReadByte
	movw R12,R16
	ldi R24,2
	mul R24,R20
	movw R30,R0
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R13
	std z+0,R12
	.dbline 809
;  	i++;
	inc R20
	.dbline 810
; 	}
L174:
	.dbline 806
	cpi R20,9
	brlo L173
X55:
	.dbline 812
;  
;  if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,8
	ldi R19,0
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getOWMessageCrc
	movw R12,R16
	ldd R2,y+18
	ldd R3,y+19
	cp R16,R2
	cpc R17,R3
	brne L176
X56:
	.dbline 812
	.dbline 813
;  	result = one_wire_buffer[6];
	ldd R10,y+14
	ldd R11,y+15
	.dbline 814
;  	result = (result << 8) | one_wire_buffer[5];
	ldd R2,y+12
	ldd R3,y+13
	movw R4,R10
	mov R5,R4
	clr R4
	or R4,R2
	or R5,R3
	movw R10,R4
	.dbline 815
;  	}
L176:
	.dbline 818
;  
;   // select the device
;  if (OWTouchReset()) // Reset the 1-Wire bus
	xcall _OWTouchReset
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L181
X57:
	.dbline 819
;  	return 0; // Return if no devices found
	clr R16
	clr R17
	xjmp L166
L181:
	.dbline 821
; 
;  return result;
	movw R16,R10
	.dbline -2
L166:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgset303C
	.dbsym r temp 12 I
	.dbsym r result 10 I
	.dbsym l one_wire_buffer 2 A[18:9]I
	.dbsym r i 20 c
	.dbend
	.dbfunc e ConvertTemperature2Ascii _ConvertTemperature2Ascii fI
;          temp2 -> <dead>
;          temp1 -> <dead>
;           temp -> R22,R23
;         result -> R20,R21
;       raw_data -> R22,R23
	.even
_ConvertTemperature2Ascii::
	xcall push_xgsetF000
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 828
; }
; 
; 
; //---------------------------------------------------------------------------
; // The resulting data will be in (C).
; int ConvertTemperature2Ascii(int raw_data, char* result)
; {
	.dbline 831
;  int temp, temp1, temp2;
;  
;  if ((raw_data & BIT15) == 0)
	sbrc R23,7
	rjmp L184
X58:
	.dbline 832
;  	*result = PLUS;
	ldi R24,43
	movw R30,R20
	std z+0,R24
	xjmp L185
L184:
	.dbline 834
;  else
;  	*result = DASH;
	ldi R24,45
	movw R30,R20
	std z+0,R24
L185:
	.dbline 836
; 	
;  temp = raw_data & 0xFF00;
	andi R22,0
	.dbline 837
;  temp = temp >> 8;
	mov R22,R23
	clr R23
	sbrc R22,7
	com R23
	.dbline 838
;  temp &= ~BIT7;
	andi R22,127
	.dbline 840
;  
;  *(result+1) = 0x30 + ISOLATE_HUNDREDS_DIGIT(temp);
	movw R16,R22
	xcall _ISOLATE_HUNDREDS_DIGIT
	mov R24,R16
	subi R24,208    ; addi 48
	movw R30,R20
	std z+1,R24
	.dbline 841
;  *(result+2) = 0x30 + ISOLATE_TENS_DIGIT(temp);
	movw R16,R22
	xcall _ISOLATE_TENS_DIGIT
	mov R24,R16
	subi R24,208    ; addi 48
	movw R30,R20
	std z+2,R24
	.dbline 842
;  *(result+3) = 0x30 + ISOLATE_ONES_DIGIT(temp);
	movw R16,R22
	xcall _ISOLATE_ONES_DIGIT
	mov R22,R16
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R20
	std z+3,R24
	.dbline 848
;  
;  //temp = raw_data & (BIT7 | BIT6 | BIT5 | BIT4 | BIT3);
;  //temp = temp >> 3;
;  //*(result+4) = temp;
;  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L183:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym l temp2 1 I
	.dbsym l temp1 1 I
	.dbsym r temp 22 I
	.dbsym r result 20 pc
	.dbsym r raw_data 22 I
	.dbend
	.dbfunc e ConvertVoltage2Ascii _ConvertVoltage2Ascii fI
;           temp -> R10,R11
;         result -> R20,R21
;       raw_data -> R12,R13
	.even
_ConvertVoltage2Ascii::
	xcall push_xgsetF03C
	movw R20,R18
	movw R12,R16
	.dbline -1
	.dbline 853
; }
; //---------------------------------------------------------------------------
; // The resulting data will be in (mV).
; int ConvertVoltage2Ascii(int raw_data, char* result)
; {
	.dbline 856
;   int temp;
;   
;  temp = ISOLATE_HUNDREDS_DIGIT(raw_data);
	movw R16,R12
	xcall _ISOLATE_HUNDREDS_DIGIT
	mov R10,R16
	clr R11
	.dbline 857
;  *(result+3) = 0x30 + ISOLATE_TENS_DIGIT(raw_data);
	movw R16,R12
	xcall _ISOLATE_TENS_DIGIT
	mov R24,R16
	subi R24,208    ; addi 48
	movw R30,R20
	std z+3,R24
	.dbline 858
;  *(result+4) = 0x30 + ISOLATE_ONES_DIGIT(raw_data);
	movw R16,R12
	xcall _ISOLATE_ONES_DIGIT
	mov R22,R16
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R20
	std z+4,R24
	.dbline 859
;  *(result+0) = 0x30 + ISOLATE_HUNDREDS_DIGIT(temp);
	movw R16,R10
	xcall _ISOLATE_HUNDREDS_DIGIT
	mov R22,R16
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R20
	std z+0,R24
	.dbline 860
;  *(result+1) = 0x30 + ISOLATE_TENS_DIGIT(temp);
	movw R16,R10
	xcall _ISOLATE_TENS_DIGIT
	mov R22,R16
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R20
	std z+1,R24
	.dbline 861
;  *(result+2) = 0x30 + ISOLATE_ONES_DIGIT(temp);
	movw R16,R10
	xcall _ISOLATE_ONES_DIGIT
	mov R22,R16
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R20
	std z+2,R24
	.dbline 863
;  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L186:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r temp 10 I
	.dbsym r result 20 pc
	.dbsym r raw_data 12 I
	.dbend
	.dbfunc e ConvertCurrent2Ascii _ConvertCurrent2Ascii fI
;          temp1 -> y+12
;        product -> y+8
;        divisor -> y+4
;          itemp -> R12,R13
;           temp -> y+0
;         result -> R10,R11
;       raw_data -> R14,R15
	.even
_ConvertCurrent2Ascii::
	xcall push_xgsetF0FC
	movw R10,R18
	movw R14,R16
	sbiw R28,16
	.dbline -1
	.dbline 868
; }
; //---------------------------------------------------------------------------
; // The resulting data will be in (mA).
; int ConvertCurrent2Ascii(int raw_data, char* result)
; {
	.dbline 874
;  unsigned long temp, temp1;
;  unsigned long divisor;
;  unsigned long product;
;  unsigned int itemp;
;  
;  if (raw_data < 0)
	movw R24,R14
	cpi R24,0
	ldi R30,0
	cpc R25,R30
	brge L188
X59:
	.dbline 875
;  	raw_data = 0;
	clr R14
	clr R15
L188:
	.dbline 877
; 	
;  itemp = (unsigned int)(raw_data);
	movw R12,R14
	.dbline 879
;  
;  temp = 4096 * RSENSE;  
	ldi R20,0
	ldi R21,224
	ldi R22,10
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 880
;  divisor = temp/RSENSE_MULTIPLIER;
	ldi R20,16
	ldi R21,39
	ldi R22,0
	ldi R23,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall div32u
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 883
;  //divisor = 4096;
;   
;  product = (itemp*100);
	ldi R16,100
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R2,R16
	clr R4
	clr R5
	std y+8,R2
	std y+9,R3
	std y+10,R4
	std y+11,R5
	.dbline 886
;  //product = itemp;
;   
;  temp = product/divisor;
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	ldd R16,y+8
	ldd R17,y+9
	ldd R18,y+10
	ldd R19,y+11
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32u
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 887
;  temp = temp*10;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	ldi R20,10
	ldi R21,0
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32u
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 889
;  
;  raw_data = (int)(temp);
	ldd R14,y+0
	ldd R15,y+1
	.dbline 891
;   
;  itemp = ISOLATE_HUNDREDS_DIGIT(raw_data);
	movw R16,R14
	xcall _ISOLATE_HUNDREDS_DIGIT
	mov R12,R16
	clr R13
	.dbline 892
;  *(result+2) = 0x30 + ISOLATE_TENS_DIGIT(raw_data);
	movw R16,R14
	xcall _ISOLATE_TENS_DIGIT
	mov R24,R16
	subi R24,208    ; addi 48
	movw R30,R10
	std z+2,R24
	.dbline 893
;  *(result+3) = 0x30 + ISOLATE_ONES_DIGIT(raw_data);
	movw R16,R14
	xcall _ISOLATE_ONES_DIGIT
	mov R14,R16
	mov R24,R14
	subi R24,208    ; addi 48
	movw R30,R10
	std z+3,R24
	.dbline 894
;  *(result+0) = 0x30 + ISOLATE_TENS_DIGIT(itemp);  //thousands
	movw R16,R12
	xcall _ISOLATE_TENS_DIGIT
	mov R14,R16
	mov R24,R14
	subi R24,208    ; addi 48
	movw R30,R10
	std z+0,R24
	.dbline 895
;  *(result+1) = 0x30 + ISOLATE_ONES_DIGIT(itemp);  //hundreds
	movw R16,R12
	xcall _ISOLATE_ONES_DIGIT
	mov R12,R16
	mov R24,R12
	subi R24,208    ; addi 48
	movw R30,R10
	std z+1,R24
	.dbline 897
;  
;  return 0;
	clr R16
	clr R17
	.dbline -2
L187:
	.dbline 0 ; func end
	adiw R28,16
	xjmp pop_xgsetF0FC
	.dbsym l temp1 12 l
	.dbsym l product 8 l
	.dbsym l divisor 4 l
	.dbsym r itemp 12 i
	.dbsym l temp 0 l
	.dbsym r result 10 pc
	.dbsym r raw_data 14 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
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
L36:
	.word 0x0,0x4108
L35:
	.word 0x0,0x3f40
L34:
	.word 0x0,0x4020
L33:
	.word 0x0,0x40f0
L32:
	.word 0x0,0x3fc0
; }
; 	
; 
;  
