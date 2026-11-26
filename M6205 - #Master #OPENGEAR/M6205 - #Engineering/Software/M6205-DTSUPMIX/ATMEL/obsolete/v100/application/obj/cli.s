	.module cli.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\cli.c
	.area lit(rom, con, rel)
_menuItems::
	.word PL_showAdc
	.word L1
	.word L2
	.dbstruct 0 6 sMenuItem
	.dbfield 0 handler pfV
	.dbfield 2 name pkc
	.dbfield 4 description pkc
	.dbend
	.dbsym e menuItems _menuItems A[6:1]kS[sMenuItem]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\cli.c
	.dbfunc e showVersion _showVersion fV
;            rev -> y+34
;           name -> y+2
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_showVersion::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,3  ; offset = 66
	.dbline -1
	.dbline 123
; /*******************************************************************************
;  * FILENAME:
;  *    cli.c
;  *
;  * PROJECT:
;  *    openGear CAN demo
;  *
;  * FILE DESCRIPTION:
;  *    Command-line interface.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (18 August 2010)
;  *        Created.
;  *
;  ******************************************************************************/
; 
; #include <stdio.h>
; #include <string.h>
; #include <stdlib.h>
; 
; #include "cli.h"
; 
; #include "altspi.h"
; #include "cs8416.h"
; #include "gs2962.h"
; #include "gs2970.h"
; #include "leds.h"
; #include "portcli.h"
; #include "sigstat.h"
; #include "util.h"
; #include "boardtype.h"
; 
; #include "common/adclib.h"
; #include "common/checkarg.h"
; #include "common/command.h"
; #include "common/hexio.h"
; #include "common/product.h"
; #include "common/stackchk.h"
; 
; // maximum number of registers to read
; #define MAX_BYTES  256
; #define MAX_WORDS  128
; 
; #define ALT_REG_COUNT 64               // number of registers in fpga
; #define DES_REG_COUNT 64               // number of registers in GS2970
; #define SER_REG_COUNT 64               // number of registers in GS2962
; #define AES_REG_COUNT 32               // number of registers in CS8416
; 
; /**********************************************/
; /* static declaration of menu functions    */
; /**********************************************/
; // local avr functions
; static void showAdc(int argc, char* argv[]);
; // altera fpga access
; static void cmdAltRead(int argc, char* argv[]);
; static void cmdAltWrite(int argc, char* argv[]);
; static void cmdAltDump(int argc, char* argv[]);
; // GS2970 deserializer access
; static void cmdDesRead(int argc, char* argv[]);
; static void cmdDesWrite(int argc, char* argv[]);
; static void cmdDesDump(int argc, char* argv[]);
; static void cmdDesVid(int argc, char* argv[]);
; // GS2962 serializer access
; static void cmdSerRead(int argc, char* argv[]);
; static void cmdSerWrite(int argc, char* argv[]);
; static void cmdSerDump(int argc, char* argv[]);
; static void cmdSerVid(int argc, char* argv[]);
; // CS8416 audio access
; static void cmdAes1Read(int argc, char* argv[]);
; static void cmdAes1Write(int argc, char* argv[]);
; static void cmdAes1Dump(int argc, char* argv[]);
; static void cmdAes2Read(int argc, char* argv[]);
; static void cmdAes2Write(int argc, char* argv[]);
; static void cmdAes2Dump(int argc, char* argv[]);
; 
; static void appRun(int argc, char* argv[]);
; static void appPause(int argc, char* argv[]);
; static void appLoop(int argc, char* argv[]);
; 
; // structure for holding menu info
; const MenuItem menuItems[] =
; {
;    { &showAdc,      "adc",    "sample the ADC" },
; #ifdef CLI_AVAILABLE
;    { &cliRWPort,    "port",   "read or write an I/O port" },
;    { &cliAllPorts,  "ports",  "read value (and direction) for all I/O ports" },
;    { &cliRWPin,     "pin",    "read or write an I/O pin" },
;    { &cmdAltRead,   "altr",   "read one or more registers from the FPGA" },
;    { &cmdAltWrite,  "altw",   "write one or more registers to the FPGA" },
;    { &cmdAltDump,   "altd",   "display all registers from the FPGA" },
;    { &cmdDesRead,   "desr",   "read one or more registers from the GS2970" },
;    { &cmdDesWrite,  "desw",   "write one or more registers to the GS2970" },
;    { &cmdDesDump,   "desd",   "display a register bank from the GS2970" },
;    { &cmdDesVid,    "desv",   "display the GS2970 primary video registers" },
;    { &cmdSerRead,   "serr",   "read one or more registers from the GS2962" },
;    { &cmdSerWrite,  "serw",   "write one or more registers to the GS2962" },
;    { &cmdSerDump,   "serd",   "display a register bank from the GS2962" },
;    { &cmdSerVid,    "serv",   "display the GS2962 primary video registers" },
;    { &cmdAes1Read,  "aes1r",  "read one or more registers from AES 1" },
;    { &cmdAes1Write, "aes1w",  "write one or more registers to AES 1" },
;    { &cmdAes1Dump,  "aes1d",  "display all registers from AES 1" },
;    { &cmdAes2Read,  "aes2r",  "read one or more registers from AES 2" },
;    { &cmdAes2Write, "aes2w",  "write one or more registers to AES 2" },
;    { &cmdAes2Dump,  "aes2d",  "display all registers from AES 2" },
;    { &appRun,       "run",    "run the application loop continuously" },
;    { &appPause,     "pause",  "pause the application loop" },
;    { &appLoop,      "loop",   "run a single loop of the application" },
; #endif
; };
; #define MENUSIZE (sizeof(menuItems)/sizeof(MenuItem))
; 
; /**********************************************/
; /* static implementation of menu functions    */
; /**********************************************/
; 
; /**
;  *  \fn     void showVersion(int argc, char *argv[])
;  *  \brief  Display the product name, software version and date stamp
;  *  \param
;  *  \return void
;  */
; void showVersion(int argc, char* argv[])
; {
	.dbline 126
;    char name[32];
;    char rev[32];
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 128
; 
;    cprintf("%s v%s", getProductName(name), getSoftwareRevString(rev));
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getProductName
	movw R2,R16
	movw R16,R28
	subi R16,222  ; offset = 34
	sbci R17,255
	push R2
	push R3
	xcall _getSoftwareRevString
	pop R3
	pop R2
	std y+1,R17
	std y+0,R16
	movw R18,R2
	ldi R16,<L4
	ldi R17,>L4
	xcall _cprintf
	.dbline 129
;    cprintf(" - built %S, %S\n", __DATE__, __TIME__);
	ldi R24,<L7
	ldi R25,>L7
	std y+1,R25
	std y+0,R24
	ldi R18,<L6
	ldi R19,>L6
	ldi R16,<L5
	ldi R17,>L5
	xcall _cprintf
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,3  ; offset = 66
	xjmp pop_xgset003C
	.dbsym l rev 34 A[32:32]c
	.dbsym l name 2 A[32:32]c
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s adcToBin _adcToBin fi
;          value -> R20,R21
	.even
_adcToBin:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 141
; }
; 
; #define ADC_BIN      32  // bin size in counts
; #define MAX_BIN      32  // number of bins in 10-bit register
; #define ADC_ROUND    16  // half-bin used for rounding
; 
; /**
;  *  Converts a 10-bit adc value to a bin using
;  * the openGear standard resistor values.
;  */
; static unsigned int adcToBin(unsigned int value)
; {
	.dbline 142
;    return MAX_BIN - (value + ADC_ROUND) / ADC_BIN;
	ldi R18,5
	ldi R19,0
	movw R16,R20
	subi R16,240  ; offset = 16
	sbci R17,255
	xcall lsr16
	movw R2,R16
	ldi R16,32
	ldi R17,0
	sub R16,R2
	sbc R17,R3
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r value 20 i
	.dbend
	.dbfunc s showAdc _showAdc fV
;      converted -> y+4
;            adc -> R10,R11
;        channel -> R20
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_showAdc:
	xcall push_xgset303C
	movw R12,R18
	movw R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 147
; }
; 
; /** read and display the adc values */
; static void showAdc(int argc, char* argv[])
; {
	.dbline 151
;     uint16 adc;
;     float  converted;
;     uint8  channel;
;     flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 153
; 
;     for (channel = 0; channel < ADC_CHANNELS; channel++)
	clr R20
	xjmp L13
L10:
	.dbline 154
;     {
	.dbline 155
;         adc = getAdcValue(channel);
	mov R16,R20
	xcall _getAdcValue
	movw R10,R16
	.dbline 156
;         cprintf("adc %d = %4d  (%d)\n", channel, adc, adcToBin(adc));
	xcall _adcToBin
	std y+3,R17
	std y+2,R16
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	ldi R16,<L14
	ldi R17,>L14
	xcall _cprintf
	.dbline 157
;     }
L11:
	.dbline 153
	inc R20
L13:
	.dbline 153
	cpi R20,8
	brlo L10
X0:
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l converted 4 D
	.dbsym r adc 10 i
	.dbsym r channel 20 c
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s displayAltReg _displayAltReg fV
;           data -> y+2
;             ix -> R12
;          count -> R20
;           addr -> R10
	.even
_displayAltReg:
	xcall push_xgset303C
	mov R20,R18
	mov R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,4  ; offset = 130
	.dbline -1
	.dbline 162
; }
; 
; /** display one or more registers from the FPGA */
; static void displayAltReg(uint8 addr, uint8 count)
; {
	.dbline 166
;    uint8 data[MAX_WORDS];
;    uint8 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L16
X1:
	.dbline 167
;       count = MAX_WORDS;
	ldi R20,128
L16:
	.dbline 169
; 
;    for (ix = 0; ix < count; ix++)
	clr R12
	xjmp L21
L18:
	.dbline 170
;       data[ix] = alteraRead(addr + ix);
	mov R16,R10
	add R16,R12
	xcall _alteraRead
	movw R24,R28
	adiw R24,2
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
L19:
	.dbline 169
	inc R12
L21:
	.dbline 169
	cp R12,R20
	brlo L18
X2:
	.dbline 172
;          
;    cprintf("Reading fpga registers:\n");
	ldi R16,<L22
	ldi R17,>L22
	xcall _cprintf
	.dbline 173
;    displayByteReg(data, count, addr);
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayByteReg
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,4  ; offset = 130
	xjmp pop_xgset303C
	.dbsym l data 2 A[128:128]c
	.dbsym r ix 12 c
	.dbsym r count 20 c
	.dbsym r addr 10 c
	.dbend
	.dbfunc s cmdAltRead _cmdAltRead fV
;             ix -> <dead>
;           data -> y+0
;           addr -> R10
;          count -> R20,R21
;           argv -> R22,R23
;           argc -> R12,R13
	.even
_cmdAltRead:
	xcall push_xgsetF03C
	movw R22,R18
	movw R12,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,4  ; offset = 256
	.dbline -1
	.dbline 178
; }
; 
; /** read one or more registers from the FPGA */
; static void cmdAltRead(int argc, char* argv[])
; {
	.dbline 179
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt L24
X3:
	.dbline 180
;    {
	.dbline 181
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L26
	ldi R17,>L26
	xcall _cprintf
	.dbline 182
;    }
	xjmp L25
L24:
	.dbline 184
;    else
;    {
	.dbline 186
;       uint8 data[MAX_BYTES];
;       uint8 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R10,R16
	.dbline 188
;       uint16 ix;
;       uint16 count = 1;
	ldi R20,1
	ldi R21,0
	.dbline 190
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L27
X4:
	.dbline 191
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R20,R16
L27:
	.dbline 193
; 
;       displayAltReg(addr, count);
	mov R18,R20
	mov R16,R10
	xcall _displayAltReg
	.dbline 194
;    }
L25:
	.dbline -2
L23:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,4  ; offset = 256
	xjmp pop_xgsetF03C
	.dbsym l ix 1 i
	.dbsym l data 0 A[256:256]c
	.dbsym r addr 10 c
	.dbsym r count 20 i
	.dbsym r argv 22 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc s cmdAltWrite _cmdAltWrite fV
;           addr -> R10
;          count -> R20
;           data -> y+2
;             ix -> R22
;          start -> R12
;           argv -> y+28
;           argc -> R14,R15
	.even
_cmdAltWrite:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R14,R16
	sbiw R28,18
	.dbline -1
	.dbline 199
; }
; 
; /** write one or more registers to the FPGA */
; static void cmdAltWrite(int argc, char* argv[])
; {
	.dbline 200
;    uint8 start = 2;
	ldi R24,2
	mov R12,R24
	.dbline 201
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L30
X5:
	.dbline 202
;    {
	.dbline 203
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+28
	ldd R31,y+29
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L32
	ldi R17,>L32
	xcall _cprintf
	.dbline 204
;    }
	xjmp L31
L30:
	.dbline 206
;    else
;    {
	.dbline 207
;       uint8 addr = parseHex(argv[1]);
	ldd R30,y+28
	ldd R31,y+29
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R10,R16
	.dbline 209
;       uint8 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 211
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R12
	xjmp L36
L33:
	.dbline 212
;       {
	.dbline 213
;          data[ix - start] = parseHex(argv[ix]);
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	ldd R0,y+28
	ldd R1,y+29
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	ldd R17,z+1
	xcall _parseHex
	mov R2,R12
	clr R3
	mov R30,R22
	clr R31
	sub R30,R2
	sbc R31,R3
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 214
;       }
L34:
	.dbline 211
	inc R22
L36:
	.dbline 211
	mov R2,R22
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L33
X6:
	.dbline 215
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 216
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L40
L37:
	.dbline 217
;          alteraWrite(addr + ix, data[ix]);
	movw R24,R28
	adiw R24,2
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	mov R16,R10
	add R16,R22
	xcall _alteraWrite
L38:
	.dbline 216
	inc R22
L40:
	.dbline 216
	cp R22,R20
	brlo L37
X7:
	.dbline 218
;       cprintf("Setting fpga register values:\n");
	ldi R16,<L41
	ldi R17,>L41
	xcall _cprintf
	.dbline 219
;       displayByteReg(data, count, addr);
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayByteReg
	.dbline 221
;       // readback
;       displayAltReg(addr, count);
	mov R18,R20
	mov R16,R10
	xcall _displayAltReg
	.dbline 222
;    } 
L31:
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r addr 10 c
	.dbsym r count 20 c
	.dbsym l data 2 A[16:16]c
	.dbsym r ix 22 c
	.dbsym r start 12 c
	.dbsym l argv 28 ppc
	.dbsym r argc 14 I
	.dbend
	.dbfunc s cmdAltDump _cmdAltDump fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAltDump:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 227
; }
; 
; /** display all registers from the FPGA */
; static void cmdAltDump(int argc, char* argv[])
; {
	.dbline 228
;    displayAltReg(0x00, ALT_REG_COUNT);
	ldi R18,64
	clr R16
	xcall _displayAltReg
	.dbline 229
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L42:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s displayDesReg _displayDesReg fV
;           data -> y+2
;             ix -> R22,R23
;          count -> R20
;           addr -> R10,R11
	.even
_displayDesReg:
	xcall push_xgsetF00C
	mov R20,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,6  ; offset = 258
	.dbline -1
	.dbline 234
; }
; 
; /** display one or more registers from the GS2970 */
; static void displayDesReg(uint16 addr, uint8 count)
; {
	.dbline 238
;    uint16 data[MAX_WORDS];
;    uint16 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L44
X8:
	.dbline 239
;       count = MAX_WORDS;
	ldi R20,128
L44:
	.dbline 241
; 
;    for (ix = 0; ix < count; ix++)
	clr R22
	clr R23
	xjmp L49
L46:
	.dbline 242
;       data[ix] = gs2970Read(addr + ix);
	movw R16,R10
	add R16,R22
	adc R17,R23
	xcall _gs2970Read
	movw R24,R28
	adiw R24,2
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R17
	std z+0,R16
L47:
	.dbline 241
	subi R22,255  ; offset = 1
	sbci R23,255
L49:
	.dbline 241
	mov R2,R20
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L46
X9:
	.dbline 244
;          
;    cprintf("Reading GS2970 registers:\n");
	ldi R16,<L50
	ldi R17,>L50
	xcall _cprintf
	.dbline 245
;    displayWordReg(data, count, addr);
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayWordReg
	.dbline -2
L43:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,6  ; offset = 258
	xjmp pop_xgsetF00C
	.dbsym l data 2 A[256:128]i
	.dbsym r ix 22 i
	.dbsym r count 20 c
	.dbsym r addr 10 i
	.dbend
	.dbfunc s cmdDesRead _cmdDesRead fV
;           addr -> R10,R11
;          count -> R20,R21
;           argv -> R22,R23
;           argc -> R12,R13
	.even
_cmdDesRead:
	xcall push_xgsetF03C
	movw R22,R18
	movw R12,R16
	.dbline -1
	.dbline 250
; }
; 
; /** read one or more registers from the GS2970 */
; static void cmdDesRead(int argc, char* argv[])
; {
	.dbline 251
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt L52
X10:
	.dbline 252
;    {
	.dbline 253
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L26
	ldi R17,>L26
	xcall _cprintf
	.dbline 254
;    }
	xjmp L53
L52:
	.dbline 256
;    else
;    {
	.dbline 257
;       uint16 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 258
;       uint16 count = 1;
	ldi R20,1
	ldi R21,0
	.dbline 260
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L54
X11:
	.dbline 261
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R20,R16
L54:
	.dbline 263
; 
;       displayDesReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displayDesReg
	.dbline 264
;    }
L53:
	.dbline -2
L51:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r addr 10 i
	.dbsym r count 20 i
	.dbsym r argv 22 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc s cmdDesWrite _cmdDesWrite fV
;           addr -> R10,R11
;          count -> R20
;           data -> y+2
;             ix -> R22
;          start -> R12
;           argv -> y+44
;           argc -> R14,R15
	.even
_cmdDesWrite:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R14,R16
	sbiw R28,34
	.dbline -1
	.dbline 269
; }
; 
; /** write one or more registers to the GS2970 */
; static void cmdDesWrite(int argc, char* argv[])
; {
	.dbline 270
;    uint8 start = 2;
	ldi R24,2
	mov R12,R24
	.dbline 271
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L57
X12:
	.dbline 272
;    {
	.dbline 273
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L32
	ldi R17,>L32
	xcall _cprintf
	.dbline 274
;    }
	xjmp L58
L57:
	.dbline 276
;    else
;    {
	.dbline 277
;       uint16 addr = parseHex(argv[1]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 279
;       uint16 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 281
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R12
	xjmp L62
L59:
	.dbline 282
;       {
	.dbline 283
;          data[ix - start] = parseHex(argv[ix]);
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	ldd R0,y+44
	ldd R1,y+45
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	ldd R17,z+1
	xcall _parseHex
	mov R2,R12
	clr R3
	mov R30,R22
	clr R31
	sub R30,R2
	sbc R31,R3
	lsl R30
	rol R31
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R17
	std z+0,R16
	.dbline 284
;       }
L60:
	.dbline 281
	inc R22
L62:
	.dbline 281
	mov R2,R22
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L59
X13:
	.dbline 285
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 286
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L66
L63:
	.dbline 287
;          gs2970Write(addr + ix, data[ix]);
	movw R24,R28
	adiw R24,2
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldd R19,z+1
	mov R2,R22
	clr R3
	movw R16,R10
	add R16,R2
	adc R17,R3
	xcall _gs2970Write
L64:
	.dbline 286
	inc R22
L66:
	.dbline 286
	cp R22,R20
	brlo L63
X14:
	.dbline 288
;       cprintf("Set GS2970 register values:\n");
	ldi R16,<L67
	ldi R17,>L67
	xcall _cprintf
	.dbline 289
;       displayWordReg(data, count, addr);
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayWordReg
	.dbline 291
;       // readback
;       displayDesReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displayDesReg
	.dbline 292
;    } 
L58:
	.dbline -2
L56:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r addr 10 i
	.dbsym r count 20 c
	.dbsym l data 2 A[32:16]i
	.dbsym r ix 22 c
	.dbsym r start 12 c
	.dbsym l argv 44 ppc
	.dbsym r argc 14 I
	.dbend
	.dbfunc s cmdDesDump _cmdDesDump fV
;           base -> R12,R13
;           addr -> R22,R23
;          count -> R10
;           argv -> R20,R21
;           argc -> R12,R13
	.even
_cmdDesDump:
	xcall push_xgsetF03C
	movw R20,R18
	movw R12,R16
	.dbline -1
	.dbline 297
; }
; 
; /** display a bank of registers from the GS2970 */
; static void cmdDesDump(int argc, char* argv[])
; {
	.dbline 298
;    uint16 addr = 0xffff;
	ldi R22,65535
	ldi R23,255
	.dbline 299
;    uint8 count = 0;
	clr R10
	.dbline 301
;    
;    if (argc >= 2)
	movw R24,R12
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brlt L69
X15:
	.dbline 302
;    {
	.dbline 303
;       char* base = argv[1];
	movw R30,R20
	ldd R12,z+2
	ldd R13,z+3
	.dbline 304
;       if (cstrcmp("vid", base) == 0)
	movw R18,R12
	ldi R16,<L73
	ldi R17,>L73
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L71
X16:
	.dbline 305
;       {
	.dbline 306
;          addr = 0x000;
	clr R22
	clr R23
	.dbline 307
;          count = MAX_WORDS;
	ldi R24,128
	mov R10,R24
	.dbline 308
;       }
	xjmp L72
L71:
	.dbline 309
;       else if (cstrcmp("sd", base) == 0)
	movw R18,R12
	ldi R16,<L76
	ldi R17,>L76
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L74
X17:
	.dbline 310
;       {
	.dbline 311
;          addr = 0x400;
	ldi R22,1024
	ldi R23,4
	.dbline 312
;          count = MAX_WORDS;
	ldi R24,128
	mov R10,R24
	.dbline 313
;       }
	xjmp L75
L74:
	.dbline 314
;       else if (cstrcmp("hd", base) == 0)
	movw R18,R12
	ldi R16,<L79
	ldi R17,>L79
	xcall _cstrcmp
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L77
X18:
	.dbline 315
;       {
	.dbline 316
;          addr = 0x200;
	ldi R22,512
	ldi R23,2
	.dbline 317
;          count = MAX_WORDS;
	ldi R24,128
	mov R10,R24
	.dbline 318
;       }
L77:
L75:
L72:
	.dbline 319
;    }
L69:
	.dbline 321
;    
;    if (count > 0)
	ldi R24,0
	cp R24,R10
	brsh L80
X19:
	.dbline 322
;    {
	.dbline 323
;       displayDesReg(addr, count);
	mov R18,R10
	movw R16,R22
	xcall _displayDesReg
	.dbline 324
;    }
	xjmp L81
L80:
	.dbline 326
;    else
;    {
	.dbline 327
;       cprintf("usage:  %s [vid|sd|hd] where sd/hd are audio banks\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L82
	ldi R17,>L82
	xcall _cprintf
	.dbline 328
;    }
L81:
	.dbline -2
L68:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r base 12 pc
	.dbsym r addr 22 i
	.dbsym r count 10 c
	.dbsym r argv 20 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc s cmdDesVid _cmdDesVid fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdDesVid:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 333
; }
; 
; /** display the main video registers from the GS2970 */
; static void cmdDesVid(int argc, char* argv[])
; {
	.dbline 334
;    displayDesReg(0x00, 40);
	ldi R18,40
	clr R16
	clr R17
	xcall _displayDesReg
	.dbline 335
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L83:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s displaySerReg _displaySerReg fV
;           data -> y+2
;             ix -> R22,R23
;          count -> R20
;           addr -> R10,R11
	.even
_displaySerReg:
	xcall push_xgsetF00C
	mov R20,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,6  ; offset = 258
	.dbline -1
	.dbline 340
; }
; 
; /** display one or more registers from the GS2962 */
; static void displaySerReg(uint16 addr, uint8 count)
; {
	.dbline 344
;    uint16 data[MAX_WORDS];
;    uint16 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L85
X20:
	.dbline 345
;       count = MAX_WORDS;
	ldi R20,128
L85:
	.dbline 347
; 
;    for (ix = 0; ix < count; ix++)
	clr R22
	clr R23
	xjmp L90
L87:
	.dbline 348
;       data[ix] = gs2962Read(addr + ix);
	movw R16,R10
	add R16,R22
	adc R17,R23
	xcall _gs2962Read
	movw R24,R28
	adiw R24,2
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R17
	std z+0,R16
L88:
	.dbline 347
	subi R22,255  ; offset = 1
	sbci R23,255
L90:
	.dbline 347
	mov R2,R20
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L87
X21:
	.dbline 350
;          
;    cprintf("Reading GS2962 registers:\n");
	ldi R16,<L91
	ldi R17,>L91
	xcall _cprintf
	.dbline 351
;    displayWordReg(data, count, addr);
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayWordReg
	.dbline -2
L84:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,6  ; offset = 258
	xjmp pop_xgsetF00C
	.dbsym l data 2 A[256:128]i
	.dbsym r ix 22 i
	.dbsym r count 20 c
	.dbsym r addr 10 i
	.dbend
	.dbfunc s cmdSerRead _cmdSerRead fV
;           addr -> R10,R11
;          count -> R20,R21
;           argv -> R22,R23
;           argc -> R12,R13
	.even
_cmdSerRead:
	xcall push_xgsetF03C
	movw R22,R18
	movw R12,R16
	.dbline -1
	.dbline 356
; }
; 
; /** read one or more registers from the GS2962 */
; static void cmdSerRead(int argc, char* argv[])
; {
	.dbline 357
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt L93
X22:
	.dbline 358
;    {
	.dbline 359
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L26
	ldi R17,>L26
	xcall _cprintf
	.dbline 360
;    }
	xjmp L94
L93:
	.dbline 362
;    else
;    {
	.dbline 363
;       uint16 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 364
;       uint16 count = 1;
	ldi R20,1
	ldi R21,0
	.dbline 366
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L95
X23:
	.dbline 367
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R20,R16
L95:
	.dbline 369
; 
;       displaySerReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displaySerReg
	.dbline 370
;    }
L94:
	.dbline -2
L92:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r addr 10 i
	.dbsym r count 20 i
	.dbsym r argv 22 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc s cmdSerWrite _cmdSerWrite fV
;           addr -> R10,R11
;          count -> R20
;           data -> y+2
;             ix -> R22
;          start -> R12
;           argv -> y+44
;           argc -> R14,R15
	.even
_cmdSerWrite:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R14,R16
	sbiw R28,34
	.dbline -1
	.dbline 375
; }
; 
; /** write one or more registers to the GS2962 */
; static void cmdSerWrite(int argc, char* argv[])
; {
	.dbline 376
;    uint8 start = 2;
	ldi R24,2
	mov R12,R24
	.dbline 377
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L98
X24:
	.dbline 378
;    {
	.dbline 379
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L32
	ldi R17,>L32
	xcall _cprintf
	.dbline 380
;    }
	xjmp L99
L98:
	.dbline 382
;    else
;    {
	.dbline 383
;       uint16 addr = parseHex(argv[1]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 385
;       uint16 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 387
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R12
	xjmp L103
L100:
	.dbline 388
;       {
	.dbline 389
;          data[ix - start] = parseHex(argv[ix]);
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	ldd R0,y+44
	ldd R1,y+45
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	ldd R17,z+1
	xcall _parseHex
	mov R2,R12
	clr R3
	mov R30,R22
	clr R31
	sub R30,R2
	sbc R31,R3
	lsl R30
	rol R31
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+1,R17
	std z+0,R16
	.dbline 390
;       }
L101:
	.dbline 387
	inc R22
L103:
	.dbline 387
	mov R2,R22
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L100
X25:
	.dbline 391
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 392
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L107
L104:
	.dbline 393
;          gs2962Write(addr + ix, data[ix]);
	movw R24,R28
	adiw R24,2
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldd R19,z+1
	mov R2,R22
	clr R3
	movw R16,R10
	add R16,R2
	adc R17,R3
	xcall _gs2962Write
L105:
	.dbline 392
	inc R22
L107:
	.dbline 392
	cp R22,R20
	brlo L104
X26:
	.dbline 394
;       cprintf("Set GS2962 register values:\n");
	ldi R16,<L108
	ldi R17,>L108
	xcall _cprintf
	.dbline 395
;       displayWordReg(data, count, addr);
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayWordReg
	.dbline 397
;       // readback
;       displaySerReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displaySerReg
	.dbline 398
;    } 
L99:
	.dbline -2
L97:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r addr 10 i
	.dbsym r count 20 c
	.dbsym l data 2 A[32:16]i
	.dbsym r ix 22 c
	.dbsym r start 12 c
	.dbsym l argv 44 ppc
	.dbsym r argc 14 I
	.dbend
	.dbfunc s cmdSerDump _cmdSerDump fV
;           base -> R12,R13
;           addr -> R22,R23
;          count -> R10
;           argv -> R20,R21
;           argc -> R12,R13
	.even
_cmdSerDump:
	xcall push_xgsetF0FC
	movw R20,R18
	movw R12,R16
	.dbline -1
	.dbline 403
; }
; 
; /** display a bank of registers from the GS2962 */
; static void cmdSerDump(int argc, char* argv[])
; {
	.dbline 404
;    uint16 addr = 0xffff;
	ldi R22,65535
	ldi R23,255
	.dbline 405
;    uint8 count = 0;
	clr R10
	.dbline 407
;    
;    if (argc >= 2)
	movw R24,R12
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X35
	xjmp L110
X35:
X27:
	.dbline 408
;    {
	.dbline 409
;       char* base = argv[1];
	movw R30,R20
	ldd R12,z+2
	ldd R13,z+3
	.dbline 410
;       if (cstrcmp("vid", base) == 0)
	movw R18,R12
	ldi R16,<L73
	ldi R17,>L73
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L112
X28:
	.dbline 411
;       {
	.dbline 412
;          addr = 0x000;
	clr R22
	clr R23
	.dbline 413
;          count = 48;
	ldi R24,48
	mov R10,R24
	.dbline 414
;       }
	xjmp L113
L112:
	.dbline 415
;       else if (cstrcmp("anc1", base) == 0)
	movw R18,R12
	ldi R16,<L116
	ldi R17,>L116
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L114
X29:
	.dbline 416
;       {
	.dbline 417
;          addr = 0x40;
	ldi R22,64
	ldi R23,0
	.dbline 418
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 419
;       }
	xjmp L115
L114:
	.dbline 420
;       else if (cstrcmp("anc2", base) == 0)
	movw R18,R12
	ldi R16,<L119
	ldi R17,>L119
	xcall _cstrcmp
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	brne L117
X30:
	.dbline 421
;       {
	.dbline 422
;          addr = 0x80;
	ldi R22,128
	ldi R23,0
	.dbline 423
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 424
;       }
	xjmp L118
L117:
	.dbline 425
;       else if (cstrcmp("anc3", base) == 0)
	movw R18,R12
	ldi R16,<L122
	ldi R17,>L122
	xcall _cstrcmp
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	brne L120
X31:
	.dbline 426
;       {
	.dbline 427
;          addr = 0xC0;
	ldi R22,192
	ldi R23,0
	.dbline 428
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 429
;       }
	xjmp L121
L120:
	.dbline 430
;       else if (cstrcmp("anc4", base) == 0)
	movw R18,R12
	ldi R16,<L125
	ldi R17,>L125
	xcall _cstrcmp
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	brne L123
X32:
	.dbline 431
;       {
	.dbline 432
;          addr = 0x100;
	ldi R22,256
	ldi R23,1
	.dbline 433
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 434
;       }
	xjmp L124
L123:
	.dbline 435
;       else if (cstrcmp("xtra", base) == 0)
	movw R18,R12
	ldi R16,<L128
	ldi R17,>L128
	xcall _cstrcmp
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L126
X33:
	.dbline 436
;       {
	.dbline 437
;          addr = 0x20A;
	ldi R22,522
	ldi R23,2
	.dbline 438
;          count = 8;
	ldi R24,8
	mov R10,R24
	.dbline 439
;       }
L126:
L124:
L121:
L118:
L115:
L113:
	.dbline 440
;    }
L110:
	.dbline 442
;    
;    if (count > 0)
	ldi R24,0
	cp R24,R10
	brsh L129
X34:
	.dbline 443
;    {
	.dbline 444
;       displaySerReg(addr, count);
	mov R18,R10
	movw R16,R22
	xcall _displaySerReg
	.dbline 445
;    }
	xjmp L130
L129:
	.dbline 447
;    else
;    {
	.dbline 448
;       cprintf("usage:  %s [vid|anc1|anc2|anc3|anc4|xtra]\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L131
	ldi R17,>L131
	xcall _cprintf
	.dbline 449
;    }
L130:
	.dbline -2
L109:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r base 12 pc
	.dbsym r addr 22 i
	.dbsym r count 10 c
	.dbsym r argv 20 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc s cmdSerVid _cmdSerVid fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdSerVid:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 454
; }
; 
; /** display the main video registers from the GS2962 */
; static void cmdSerVid(int argc, char* argv[])
; {
	.dbline 455
;    displaySerReg(0x00, 40);
	ldi R18,40
	clr R16
	clr R17
	xcall _displaySerReg
	.dbline 456
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L132:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s displayAesReg _displayAesReg fV
;           data -> y+2
;             ix -> R14
;          count -> R20
;           addr -> R10
;         device -> R12
	.even
_displayAesReg:
	xcall push_xgset30FC
	mov R10,R18
	mov R12,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,4  ; offset = 130
	movw R30,R28
	subi R30,118  ; addi 138
	sbci R31,255
	ldd R20,z+0
	.dbline -1
	.dbline 461
; }
; 
; /** display one or more registers from the CS8416 */
; static void displayAesReg(uint8 device, uint8 addr, uint8 count)
; {
	.dbline 465
;    uint8 data[MAX_WORDS];
;    uint8 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L134
X36:
	.dbline 466
;       count = MAX_WORDS;
	ldi R20,128
L134:
	.dbline 468
; 
;    for (ix = 0; ix < count; ix++)
	clr R14
	xjmp L139
L136:
	.dbline 469
;       data[ix] = cs8416Read(device, addr + ix);
	mov R18,R10
	add R18,R14
	mov R16,R12
	xcall _cs8416Read
	movw R24,R28
	adiw R24,2
	mov R30,R14
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
L137:
	.dbline 468
	inc R14
L139:
	.dbline 468
	cp R14,R20
	brlo L136
X37:
	.dbline 471
;          
;    cprintf("Reading CS8416[%d] registers:\n", device);
	mov R18,R12
	clr R19
	ldi R16,<L140
	ldi R17,>L140
	xcall _cprintf
	.dbline 472
;    displayByteReg(data, count, addr);
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayByteReg
	.dbline -2
L133:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,4  ; offset = 130
	xjmp pop_xgset30FC
	.dbsym l data 2 A[128:128]c
	.dbsym r ix 14 c
	.dbsym r count 20 c
	.dbsym r addr 10 c
	.dbsym r device 12 c
	.dbend
	.dbfunc s cmdAesRead _cmdAesRead fV
;           addr -> R12
;          count -> R20
;           argv -> R22,R23
;           argc -> R14,R15
;         device -> R10
	.even
_cmdAesRead:
	xcall push_xgsetF0FC
	movw R14,R18
	mov R10,R16
	sbiw R28,1
	ldd R22,y+11
	ldd R23,y+12
	.dbline -1
	.dbline 477
; }
; 
; /** read one or more registers from the CS8416 */
; static void cmdAesRead(uint8 device, int argc, char* argv[])
; {
	.dbline 478
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R14
	cpc R25,R15
	brlt L142
X38:
	.dbline 479
;    {
	.dbline 480
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L26
	ldi R17,>L26
	xcall _cprintf
	.dbline 481
;    }
	xjmp L143
L142:
	.dbline 483
;    else
;    {
	.dbline 484
;       uint8 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R12,R16
	.dbline 485
;       uint8 count = 1;
	ldi R20,1
	.dbline 487
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R14
	cpc R25,R15
	brge L144
X39:
	.dbline 488
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	mov R20,R16
L144:
	.dbline 490
; 
;       displayAesReg(device, addr, count);
	std y+0,R20
	mov R18,R12
	mov R16,R10
	xcall _displayAesReg
	.dbline 491
;    }
L143:
	.dbline -2
L141:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF0FC
	.dbsym r addr 12 c
	.dbsym r count 20 c
	.dbsym r argv 22 ppc
	.dbsym r argc 14 I
	.dbsym r device 10 c
	.dbend
	.dbfunc s cmdAesWrite _cmdAesWrite fV
;           addr -> R12
;          count -> R20
;           data -> y+2
;             ix -> R22
;          start -> R14
;           argv -> y+32
;           argc -> R10,R11
;         device -> y+28
	.even
_cmdAesWrite:
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 496
; }
; 
; /** write one or more registers to the CS8416 */
; static void cmdAesWrite(uint8 device, int argc, char* argv[])
; {
	.dbline 497
;    uint8 start = 2;
	ldi R24,2
	mov R14,R24
	.dbline 498
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R10
	cpc R3,R11
	brlt L147
X40:
	.dbline 499
;    {
	.dbline 500
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+32
	ldd R31,y+33
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L32
	ldi R17,>L32
	xcall _cprintf
	.dbline 501
;    }
	xjmp L148
L147:
	.dbline 503
;    else
;    {
	.dbline 504
;       uint8 addr = parseHex(argv[1]);
	ldd R30,y+32
	ldd R31,y+33
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R12,R16
	.dbline 506
;       uint8 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 508
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R14
	xjmp L152
L149:
	.dbline 509
;       {
	.dbline 510
;          data[ix - start] = parseHex(argv[ix]);
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	ldd R0,y+32
	ldd R1,y+33
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	ldd R17,z+1
	xcall _parseHex
	mov R2,R14
	clr R3
	mov R30,R22
	clr R31
	sub R30,R2
	sbc R31,R3
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 511
;       }
L150:
	.dbline 508
	inc R22
L152:
	.dbline 508
	mov R2,R22
	clr R3
	cp R2,R10
	cpc R3,R11
	brlt L149
X41:
	.dbline 512
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 513
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L156
L153:
	.dbline 514
;          cs8416Write(device, addr + ix, data[ix]);
	movw R24,R28
	adiw R24,2
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+0,R2
	mov R18,R12
	add R18,R22
	ldd R16,y+28
	xcall _cs8416Write
L154:
	.dbline 513
	inc R22
L156:
	.dbline 513
	cp R22,R20
	brlo L153
X42:
	.dbline 515
;       cprintf("Set CS8416[%d] register values:\n", device);
	ldd R18,y+28
	clr R19
	ldi R16,<L157
	ldi R17,>L157
	xcall _cprintf
	.dbline 516
;       displayByteReg(data, count, addr);
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayByteReg
	.dbline 518
;       // readback
;       displayAesReg(device, addr, count);
	std y+0,R20
	mov R18,R12
	ldd R16,y+28
	xcall _displayAesReg
	.dbline 519
;    } 
L148:
	.dbline -2
L146:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r addr 12 c
	.dbsym r count 20 c
	.dbsym l data 2 A[16:16]c
	.dbsym r ix 22 c
	.dbsym r start 14 c
	.dbsym l argv 32 ppc
	.dbsym r argc 10 I
	.dbsym l device 28 c
	.dbend
	.dbfunc s cmdAesDump _cmdAesDump fV
;           argv -> y+5
;           argc -> R10,R11
;         device -> R12
	.even
_cmdAesDump:
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	sbiw R28,1
	.dbline -1
	.dbline 524
; }
; 
; /** display a bank of registers from the CS8416 */
; static void cmdAesDump(uint8 device, int argc, char* argv[])
; {
	.dbline 525
;    displayAesReg(device, 0x00, 40);
	ldi R24,40
	std y+0,R24
	clr R18
	mov R16,R12
	xcall _displayAesReg
	.dbline 526
;    flagUnusedArguments(argc, argv);
	ldd R18,y+5
	ldd R19,y+6
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L158:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset003C
	.dbsym l argv 5 ppc
	.dbsym r argc 10 I
	.dbsym r device 12 c
	.dbend
	.dbfunc s cmdAes1Read _cmdAes1Read fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAes1Read:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 531
; }
; 
; /** read one or more registers from AES 1 */
; static void cmdAes1Read(int argc, char* argv[])
; {
	.dbline 532
;    cmdAesRead(1, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _cmdAesRead
	.dbline -2
L159:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s cmdAes1Write _cmdAes1Write fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAes1Write:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 537
; }
; 
; /** write one or more registers on AES 1 */
; static void cmdAes1Write(int argc, char* argv[])
; {
	.dbline 538
;    cmdAesWrite(1, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _cmdAesWrite
	.dbline -2
L160:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s cmdAes1Dump _cmdAes1Dump fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAes1Dump:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 543
; }
; 
; /** display all registers from AES 1 */
; static void cmdAes1Dump(int argc, char* argv[])
; {
	.dbline 544
;    cmdAesDump(1, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _cmdAesDump
	.dbline -2
L161:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s cmdAes2Read _cmdAes2Read fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAes2Read:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 549
; }
; 
; /** read one or more registers from AES 2 */
; static void cmdAes2Read(int argc, char* argv[])
; {
	.dbline 550
;    cmdAesRead(2, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _cmdAesRead
	.dbline -2
L162:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s cmdAes2Write _cmdAes2Write fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAes2Write:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 555
; }
; 
; /** write one or more registers on AES 2 */
; static void cmdAes2Write(int argc, char* argv[])
; {
	.dbline 556
;    cmdAesWrite(2, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _cmdAesWrite
	.dbline -2
L163:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s cmdAes2Dump _cmdAes2Dump fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdAes2Dump:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 561
; }
; 
; /** display all registers from AES 2 */
; static void cmdAes2Dump(int argc, char* argv[])
; {
	.dbline 562
;    cmdAesDump(2, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _cmdAesDump
	.dbline -2
L164:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s appRun _appRun fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_appRun:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 569
; }
; 
; /** DEBUG: signal the app to run */
; #include "apptask.h"
; /** run the application loop continuously */
; static void appRun(int argc, char* argv[])
; {
	.dbline 570
;    setRunControl(2);
	ldi R16,2
	xcall _setRunControl
	.dbline 571
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L165:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s appPause _appPause fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_appPause:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 576
; }
; 
; /** pause the application loop */
; static void appPause(int argc, char* argv[])
; {
	.dbline 577
;    setRunControl(0);
	clr R16
	xcall _setRunControl
	.dbline 578
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L166:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc s appLoop _appLoop fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_appLoop:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 583
; }
; 
; /** run a single loop of the application */
; static void appLoop(int argc, char* argv[])
; {
	.dbline 584
;    setRunControl(1);
	ldi R16,1
	xcall _setRunControl
	.dbline 585
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L167:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e initCli _initCli fV
	.even
_initCli::
	.dbline -1
	.dbline 592
; }
; 
; /**
;  *  initialize the command line interface
;  */
; void  initCli(void)
; {
	.dbline 593
;    initCliMenu(menuItems, MENUSIZE);
	ldi R18,1
	ldi R16,<_menuItems
	ldi R17,>_menuItems
	xcall _initCliMenu
	.dbline -2
L168:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L157:
	.byte 'S,'e,'t,32,'C,'S,56,52,49,54,91,37,'d,93,32,'r
	.byte 'e,'g,'i,'s,'t,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10
	.byte 0
L140:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'C,'S,56,52,49,54,91,37
	.byte 'd,93,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,58,10,0
L131:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,91,'v,'i,'d,124
	.byte 'a,'n,'c,49,124,'a,'n,'c,50,124,'a,'n,'c,51,124,'a
	.byte 'n,'c,52,124,'x,'t,'r,'a,93,10,0
L128:
	.byte 'x,'t,'r,'a,0
L125:
	.byte 'a,'n,'c,52,0
L122:
	.byte 'a,'n,'c,51,0
L119:
	.byte 'a,'n,'c,50,0
L116:
	.byte 'a,'n,'c,49,0
L108:
	.byte 'S,'e,'t,32,'G,'S,50,57,54,50,32,'r,'e,'g,'i,'s
	.byte 't,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10,0
L91:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'G,'S,50,57,54,50,32,'r
	.byte 'e,'g,'i,'s,'t,'e,'r,'s,58,10,0
L82:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,91,'v,'i,'d,124
	.byte 's,'d,124,'h,'d,93,32,'w,'h,'e,'r,'e,32,'s,'d,47
	.byte 'h,'d,32,'a,'r,'e,32,'a,'u,'d,'i,'o,32,'b,'a,'n
	.byte 'k,'s,10,0
L79:
	.byte 'h,'d,0
L76:
	.byte 's,'d,0
L73:
	.byte 'v,'i,'d,0
L67:
	.byte 'S,'e,'t,32,'G,'S,50,57,55,48,32,'r,'e,'g,'i,'s
	.byte 't,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10,0
L50:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'G,'S,50,57,55,48,32,'r
	.byte 'e,'g,'i,'s,'t,'e,'r,'s,58,10,0
L41:
	.byte 'S,'e,'t,'t,'i,'n,'g,32,'f,'p,'g,'a,32,'r,'e,'g
	.byte 'i,'s,'t,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10,0
L32:
	.byte 'u,'s,'a,'g,'e,58,32,37,'s,32,'a,'d,'d,'r,32,'v
	.byte 'a,'l,'u,'e,32,91,'m,'o,'r,'e,32,'v,'a,'l,'u,'e
	.byte 's,93,10,0
L26:
	.byte 'u,'s,'a,'g,'e,58,32,37,'s,32,'a,'d,'d,'r,32,91
	.byte 'c,'o,'u,'n,'t,93,32,'w,'h,'e,'r,'e,32,'c,'o,'u
	.byte 'n,'t,32,61,32,35,32,'v,'a,'l,'u,'e,'s,32,'t,'o
	.byte 32,'r,'e,'a,'d,10,0
L22:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'f,'p,'g,'a,32,'r,'e,'g
	.byte 'i,'s,'t,'e,'r,'s,58,10,0
L14:
	.byte 'a,'d,'c,32,37,'d,32,61,32,37,52,'d,32,32,40,37
	.byte 'd,41,10,0
L7:
	.byte 49,49,58,49,54,58,53,56,0
L6:
	.byte 'M,'a,'r,32,49,55,32,50,48,49,49,0
L5:
	.byte 32,45,32,'b,'u,'i,'l,'t,32,37,'S,44,32,37,'S,10
	.byte 0
L4:
	.byte 37,'s,32,'v,37,'s,0
L2:
	.byte 's,'a,'m,'p,'l,'e,32,'t,'h,'e,32,'A,'D,'C,0
L1:
	.byte 'a,'d,'c,0
; }
	.area  func_lit
PL_showAdc:	.word `_showAdc
