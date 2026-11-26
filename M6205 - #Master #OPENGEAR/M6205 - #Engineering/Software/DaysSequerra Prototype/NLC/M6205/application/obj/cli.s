	.module cli.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\cli.c
	.area lit(rom, con, rel)
_menuItems::
	.word PL_showAdc
	.word L1
	.word L2
	.word PL_cliRWPort
	.word L3
	.word L4
	.word PL_cliAllPorts
	.word L5
	.word L6
	.word PL_cliRWPin
	.word L7
	.word L8
	.word PL_cmdAltRead
	.word L9
	.word L10
	.word PL_cmdAltWrite
	.word L11
	.word L12
	.word PL_cmdAltDump
	.word L13
	.word L14
	.word PL_cmdDesRead
	.word L15
	.word L16
	.word PL_cmdDesWrite
	.word L17
	.word L18
	.word PL_cmdDesDump
	.word L19
	.word L20
	.word PL_cmdDesVid
	.word L21
	.word L22
	.word PL_cmdSerRead
	.word L23
	.word L24
	.word PL_cmdSerWrite
	.word L25
	.word L26
	.word PL_cmdSerDump
	.word L27
	.word L28
	.word PL_cmdSerVid
	.word L29
	.word L30
	.word PL_cmdAes1Read
	.word L31
	.word L32
	.word PL_cmdAes1Write
	.word L33
	.word L34
	.word PL_cmdAes1Dump
	.word L35
	.word L36
	.word PL_cmdAes2Read
	.word L37
	.word L38
	.word PL_cmdAes2Write
	.word L39
	.word L40
	.word PL_cmdAes2Dump
	.word L41
	.word L42
	.word PL_appRun
	.word L43
	.word L44
	.word PL_appPause
	.word L45
	.word L46
	.word PL_appLoop
	.word L47
	.word L48
	.word PL_cmdRstSer
	.word L49
	.word L50
	.dbstruct 0 6 sMenuItem
	.dbfield 0 handler pfV
	.dbfield 2 name pkc
	.dbfield 4 description pkc
	.dbend
	.dbsym e menuItems _menuItems A[150:25]kS[sMenuItem]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\DAYSSE~1\NLC\M6205\application\cli.c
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
	.dbline 127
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
; #include "wbsutils.h"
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
; static void cmdRstSer(int argc, char* argv[]);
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
;    { &cmdRstSer,	"rstser", "reset the serializer" },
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
	.dbline 130
;    char name[32];
;    char rev[32];
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 132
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
	ldi R16,<L52
	ldi R17,>L52
	xcall _cprintf
	.dbline 133
;    cprintf(" - built %S, %S\n", __DATE__, __TIME__);
	ldi R24,<L55
	ldi R25,>L55
	std y+1,R25
	std y+0,R24
	ldi R18,<L54
	ldi R19,>L54
	ldi R16,<L53
	ldi R17,>L53
	xcall _cprintf
	.dbline -2
L51:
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
	.dbline 145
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
	.dbline 146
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
L56:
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
	.dbline 151
; }
; 
; /** read and display the adc values */
; static void showAdc(int argc, char* argv[])
; {
	.dbline 155
;     uint16 adc;
;     float  converted;
;     uint8  channel;
;     flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 157
; 
;     for (channel = 0; channel < ADC_CHANNELS; channel++)
	clr R20
	xjmp L61
L58:
	.dbline 158
;     {
	.dbline 159
;         adc = getAdcValue(channel);
	mov R16,R20
	xcall _getAdcValue
	movw R10,R16
	.dbline 160
;         cprintf("adc %d = %4d  (%d)\n", channel, adc, adcToBin(adc));
	xcall _adcToBin
	std y+3,R17
	std y+2,R16
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	ldi R16,<L62
	ldi R17,>L62
	xcall _cprintf
	.dbline 161
;     }
L59:
	.dbline 157
	inc R20
L61:
	.dbline 157
	cpi R20,8
	brlo L58
X0:
	.dbline -2
L57:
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
	.dbline 166
; }
; 
; /** display one or more registers from the FPGA */
; static void displayAltReg(uint8 addr, uint8 count)
; {
	.dbline 170
;    uint8 data[MAX_WORDS];
;    uint8 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L64
X1:
	.dbline 171
;       count = MAX_WORDS;
	ldi R20,128
L64:
	.dbline 173
; 
;    for (ix = 0; ix < count; ix++)
	clr R12
	xjmp L69
L66:
	.dbline 174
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
L67:
	.dbline 173
	inc R12
L69:
	.dbline 173
	cp R12,R20
	brlo L66
X2:
	.dbline 176
;          
;    cprintf("Reading fpga registers:\n");
	ldi R16,<L70
	ldi R17,>L70
	xcall _cprintf
	.dbline 177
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
L63:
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
	.dbline 182
; }
; 
; /** read one or more registers from the FPGA */
; static void cmdAltRead(int argc, char* argv[])
; {
	.dbline 183
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt L72
X3:
	.dbline 184
;    {
	.dbline 185
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L74
	ldi R17,>L74
	xcall _cprintf
	.dbline 186
;    }
	xjmp L73
L72:
	.dbline 188
;    else
;    {
	.dbline 190
;       uint8 data[MAX_BYTES];
;       uint8 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R10,R16
	.dbline 192
;       uint16 ix;
;       uint16 count = 1;
	ldi R20,1
	ldi R21,0
	.dbline 194
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L75
X4:
	.dbline 195
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R20,R16
L75:
	.dbline 197
; 
;       displayAltReg(addr, count);
	mov R18,R20
	mov R16,R10
	xcall _displayAltReg
	.dbline 198
;    }
L73:
	.dbline -2
L71:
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
	.dbline 203
; }
; 
; /** write one or more registers to the FPGA */
; static void cmdAltWrite(int argc, char* argv[])
; {
	.dbline 204
;    uint8 start = 2;
	ldi R24,2
	mov R12,R24
	.dbline 205
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L78
X5:
	.dbline 206
;    {
	.dbline 207
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+28
	ldd R31,y+29
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L80
	ldi R17,>L80
	xcall _cprintf
	.dbline 208
;    }
	xjmp L79
L78:
	.dbline 210
;    else
;    {
	.dbline 211
;       uint8 addr = parseHex(argv[1]);
	ldd R30,y+28
	ldd R31,y+29
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R10,R16
	.dbline 213
;       uint8 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 215
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R12
	xjmp L84
L81:
	.dbline 216
;       {
	.dbline 217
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
	.dbline 218
;       }
L82:
	.dbline 215
	inc R22
L84:
	.dbline 215
	mov R2,R22
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L81
X6:
	.dbline 219
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 220
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L88
L85:
	.dbline 221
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
L86:
	.dbline 220
	inc R22
L88:
	.dbline 220
	cp R22,R20
	brlo L85
X7:
	.dbline 222
;       cprintf("Setting fpga register values:\n");
	ldi R16,<L89
	ldi R17,>L89
	xcall _cprintf
	.dbline 223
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
	.dbline 225
;       // readback
;       displayAltReg(addr, count);
	mov R18,R20
	mov R16,R10
	xcall _displayAltReg
	.dbline 226
;    } 
L79:
	.dbline -2
L77:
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
	.dbline 231
; }
; 
; /** display all registers from the FPGA */
; static void cmdAltDump(int argc, char* argv[])
; {
	.dbline 232
;    displayAltReg(0x00, ALT_REG_COUNT);
	ldi R18,64
	clr R16
	xcall _displayAltReg
	.dbline 233
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L90:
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
	.dbline 238
; }
; 
; /** display one or more registers from the GS2970 */
; static void displayDesReg(uint16 addr, uint8 count)
; {
	.dbline 242
;    uint16 data[MAX_WORDS];
;    uint16 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L92
X8:
	.dbline 243
;       count = MAX_WORDS;
	ldi R20,128
L92:
	.dbline 245
; 
;    for (ix = 0; ix < count; ix++)
	clr R22
	clr R23
	xjmp L97
L94:
	.dbline 246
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
L95:
	.dbline 245
	subi R22,255  ; offset = 1
	sbci R23,255
L97:
	.dbline 245
	mov R2,R20
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L94
X9:
	.dbline 248
;          
;    cprintf("Reading GS2970 registers:\n");
	ldi R16,<L98
	ldi R17,>L98
	xcall _cprintf
	.dbline 249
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
L91:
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
	.dbline 254
; }
; 
; /** read one or more registers from the GS2970 */
; static void cmdDesRead(int argc, char* argv[])
; {
	.dbline 255
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt L100
X10:
	.dbline 256
;    {
	.dbline 257
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L74
	ldi R17,>L74
	xcall _cprintf
	.dbline 258
;    }
	xjmp L101
L100:
	.dbline 260
;    else
;    {
	.dbline 261
;       uint16 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 262
;       uint16 count = 1;
	ldi R20,1
	ldi R21,0
	.dbline 264
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L102
X11:
	.dbline 265
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R20,R16
L102:
	.dbline 267
; 
;       displayDesReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displayDesReg
	.dbline 268
;    }
L101:
	.dbline -2
L99:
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
	.dbline 273
; }
; 
; /** write one or more registers to the GS2970 */
; static void cmdDesWrite(int argc, char* argv[])
; {
	.dbline 274
;    uint8 start = 2;
	ldi R24,2
	mov R12,R24
	.dbline 275
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L105
X12:
	.dbline 276
;    {
	.dbline 277
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L80
	ldi R17,>L80
	xcall _cprintf
	.dbline 278
;    }
	xjmp L106
L105:
	.dbline 280
;    else
;    {
	.dbline 281
;       uint16 addr = parseHex(argv[1]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 283
;       uint16 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 285
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R12
	xjmp L110
L107:
	.dbline 286
;       {
	.dbline 287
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
	.dbline 288
;       }
L108:
	.dbline 285
	inc R22
L110:
	.dbline 285
	mov R2,R22
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L107
X13:
	.dbline 289
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 290
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L114
L111:
	.dbline 291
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
L112:
	.dbline 290
	inc R22
L114:
	.dbline 290
	cp R22,R20
	brlo L111
X14:
	.dbline 292
;       cprintf("Set GS2970 register values:\n");
	ldi R16,<L115
	ldi R17,>L115
	xcall _cprintf
	.dbline 293
;       displayWordReg(data, count, addr);
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayWordReg
	.dbline 295
;       // readback
;       displayDesReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displayDesReg
	.dbline 296
;    } 
L106:
	.dbline -2
L104:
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
	.dbline 301
; }
; 
; /** display a bank of registers from the GS2970 */
; static void cmdDesDump(int argc, char* argv[])
; {
	.dbline 302
;    uint16 addr = 0xffff;
	ldi R22,65535
	ldi R23,255
	.dbline 303
;    uint8 count = 0;
	clr R10
	.dbline 305
;    
;    if (argc >= 2)
	movw R24,R12
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brlt L117
X15:
	.dbline 306
;    {
	.dbline 307
;       char* base = argv[1];
	movw R30,R20
	ldd R12,z+2
	ldd R13,z+3
	.dbline 308
;       if (cstrcmp("vid", base) == 0)
	movw R18,R12
	ldi R16,<L121
	ldi R17,>L121
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L119
X16:
	.dbline 309
;       {
	.dbline 310
;          addr = 0x000;
	clr R22
	clr R23
	.dbline 311
;          count = MAX_WORDS;
	ldi R24,128
	mov R10,R24
	.dbline 312
;       }
	xjmp L120
L119:
	.dbline 313
;       else if (cstrcmp("sd", base) == 0)
	movw R18,R12
	ldi R16,<L124
	ldi R17,>L124
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L122
X17:
	.dbline 314
;       {
	.dbline 315
;          addr = 0x400;
	ldi R22,1024
	ldi R23,4
	.dbline 316
;          count = MAX_WORDS;
	ldi R24,128
	mov R10,R24
	.dbline 317
;       }
	xjmp L123
L122:
	.dbline 318
;       else if (cstrcmp("hd", base) == 0)
	movw R18,R12
	ldi R16,<L127
	ldi R17,>L127
	xcall _cstrcmp
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L125
X18:
	.dbline 319
;       {
	.dbline 320
;          addr = 0x200;
	ldi R22,512
	ldi R23,2
	.dbline 321
;          count = MAX_WORDS;
	ldi R24,128
	mov R10,R24
	.dbline 322
;       }
L125:
L123:
L120:
	.dbline 323
;    }
L117:
	.dbline 325
;    
;    if (count > 0)
	ldi R24,0
	cp R24,R10
	brsh L128
X19:
	.dbline 326
;    {
	.dbline 327
;       displayDesReg(addr, count);
	mov R18,R10
	movw R16,R22
	xcall _displayDesReg
	.dbline 328
;    }
	xjmp L129
L128:
	.dbline 330
;    else
;    {
	.dbline 331
;       cprintf("usage:  %s [vid|sd|hd] where sd/hd are audio banks\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L130
	ldi R17,>L130
	xcall _cprintf
	.dbline 332
;    }
L129:
	.dbline -2
L116:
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
	.dbline 337
; }
; 
; /** display the main video registers from the GS2970 */
; static void cmdDesVid(int argc, char* argv[])
; {
	.dbline 338
;    displayDesReg(0x00, 40);
	ldi R18,40
	clr R16
	clr R17
	xcall _displayDesReg
	.dbline 339
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L131:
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
	.dbline 344
; }
; 
; /** display one or more registers from the GS2962 */
; static void displaySerReg(uint16 addr, uint8 count)
; {
	.dbline 348
;    uint16 data[MAX_WORDS];
;    uint16 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L133
X20:
	.dbline 349
;       count = MAX_WORDS;
	ldi R20,128
L133:
	.dbline 351
; 
;    for (ix = 0; ix < count; ix++)
	clr R22
	clr R23
	xjmp L138
L135:
	.dbline 352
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
L136:
	.dbline 351
	subi R22,255  ; offset = 1
	sbci R23,255
L138:
	.dbline 351
	mov R2,R20
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L135
X21:
	.dbline 354
;          
;    cprintf("Reading GS2962 registers:\n");
	ldi R16,<L139
	ldi R17,>L139
	xcall _cprintf
	.dbline 355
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
L132:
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
	.dbline 360
; }
; 
; /** read one or more registers from the GS2962 */
; static void cmdSerRead(int argc, char* argv[])
; {
	.dbline 361
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt L141
X22:
	.dbline 362
;    {
	.dbline 363
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L74
	ldi R17,>L74
	xcall _cprintf
	.dbline 364
;    }
	xjmp L142
L141:
	.dbline 366
;    else
;    {
	.dbline 367
;       uint16 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 368
;       uint16 count = 1;
	ldi R20,1
	ldi R21,0
	.dbline 370
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brge L143
X23:
	.dbline 371
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	movw R20,R16
L143:
	.dbline 373
; 
;       displaySerReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displaySerReg
	.dbline 374
;    }
L142:
	.dbline -2
L140:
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
	.dbline 379
; }
; 
; /** write one or more registers to the GS2962 */
; static void cmdSerWrite(int argc, char* argv[])
; {
	.dbline 380
;    uint8 start = 2;
	ldi R24,2
	mov R12,R24
	.dbline 381
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L146
X24:
	.dbline 382
;    {
	.dbline 383
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L80
	ldi R17,>L80
	xcall _cprintf
	.dbline 384
;    }
	xjmp L147
L146:
	.dbline 386
;    else
;    {
	.dbline 387
;       uint16 addr = parseHex(argv[1]);
	ldd R30,y+44
	ldd R31,y+45
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 389
;       uint16 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 391
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R12
	xjmp L151
L148:
	.dbline 392
;       {
	.dbline 393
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
	.dbline 394
;       }
L149:
	.dbline 391
	inc R22
L151:
	.dbline 391
	mov R2,R22
	clr R3
	cp R2,R14
	cpc R3,R15
	brlt L148
X25:
	.dbline 395
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 396
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L155
L152:
	.dbline 397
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
L153:
	.dbline 396
	inc R22
L155:
	.dbline 396
	cp R22,R20
	brlo L152
X26:
	.dbline 398
;       cprintf("Set GS2962 register values:\n");
	ldi R16,<L156
	ldi R17,>L156
	xcall _cprintf
	.dbline 399
;       displayWordReg(data, count, addr);
	std y+1,R11
	std y+0,R10
	mov R18,R20
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _displayWordReg
	.dbline 401
;       // readback
;       displaySerReg(addr, count);
	mov R18,R20
	movw R16,R10
	xcall _displaySerReg
	.dbline 402
;    } 
L147:
	.dbline -2
L145:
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
	.dbline 407
; }
; 
; /** display a bank of registers from the GS2962 */
; static void cmdSerDump(int argc, char* argv[])
; {
	.dbline 408
;    uint16 addr = 0xffff;
	ldi R22,65535
	ldi R23,255
	.dbline 409
;    uint8 count = 0;
	clr R10
	.dbline 411
;    
;    if (argc >= 2)
	movw R24,R12
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X35
	xjmp L158
X35:
X27:
	.dbline 412
;    {
	.dbline 413
;       char* base = argv[1];
	movw R30,R20
	ldd R12,z+2
	ldd R13,z+3
	.dbline 414
;       if (cstrcmp("vid", base) == 0)
	movw R18,R12
	ldi R16,<L121
	ldi R17,>L121
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L160
X28:
	.dbline 415
;       {
	.dbline 416
;          addr = 0x000;
	clr R22
	clr R23
	.dbline 417
;          count = 48;
	ldi R24,48
	mov R10,R24
	.dbline 418
;       }
	xjmp L161
L160:
	.dbline 419
;       else if (cstrcmp("anc1", base) == 0)
	movw R18,R12
	ldi R16,<L164
	ldi R17,>L164
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L162
X29:
	.dbline 420
;       {
	.dbline 421
;          addr = 0x40;
	ldi R22,64
	ldi R23,0
	.dbline 422
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 423
;       }
	xjmp L163
L162:
	.dbline 424
;       else if (cstrcmp("anc2", base) == 0)
	movw R18,R12
	ldi R16,<L167
	ldi R17,>L167
	xcall _cstrcmp
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	brne L165
X30:
	.dbline 425
;       {
	.dbline 426
;          addr = 0x80;
	ldi R22,128
	ldi R23,0
	.dbline 427
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 428
;       }
	xjmp L166
L165:
	.dbline 429
;       else if (cstrcmp("anc3", base) == 0)
	movw R18,R12
	ldi R16,<L170
	ldi R17,>L170
	xcall _cstrcmp
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	brne L168
X31:
	.dbline 430
;       {
	.dbline 431
;          addr = 0xC0;
	ldi R22,192
	ldi R23,0
	.dbline 432
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 433
;       }
	xjmp L169
L168:
	.dbline 434
;       else if (cstrcmp("anc4", base) == 0)
	movw R18,R12
	ldi R16,<L173
	ldi R17,>L173
	xcall _cstrcmp
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	brne L171
X32:
	.dbline 435
;       {
	.dbline 436
;          addr = 0x100;
	ldi R22,256
	ldi R23,1
	.dbline 437
;          count = 64;
	ldi R24,64
	mov R10,R24
	.dbline 438
;       }
	xjmp L172
L171:
	.dbline 439
;       else if (cstrcmp("xtra", base) == 0)
	movw R18,R12
	ldi R16,<L176
	ldi R17,>L176
	xcall _cstrcmp
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L174
X33:
	.dbline 440
;       {
	.dbline 441
;          addr = 0x20A;
	ldi R22,522
	ldi R23,2
	.dbline 442
;          count = 8;
	ldi R24,8
	mov R10,R24
	.dbline 443
;       }
L174:
L172:
L169:
L166:
L163:
L161:
	.dbline 444
;    }
L158:
	.dbline 446
;    
;    if (count > 0)
	ldi R24,0
	cp R24,R10
	brsh L177
X34:
	.dbline 447
;    {
	.dbline 448
;       displaySerReg(addr, count);
	mov R18,R10
	movw R16,R22
	xcall _displaySerReg
	.dbline 449
;    }
	xjmp L178
L177:
	.dbline 451
;    else
;    {
	.dbline 452
;       cprintf("usage:  %s [vid|anc1|anc2|anc3|anc4|xtra]\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L179
	ldi R17,>L179
	xcall _cprintf
	.dbline 453
;    }
L178:
	.dbline -2
L157:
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
	.dbline 458
; }
; 
; /** display the main video registers from the GS2962 */
; static void cmdSerVid(int argc, char* argv[])
; {
	.dbline 459
;    displaySerReg(0x00, 40);
	ldi R18,40
	clr R16
	clr R17
	xcall _displaySerReg
	.dbline 460
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L180:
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
	.dbline 465
; }
; 
; /** display one or more registers from the CS8416 */
; static void displayAesReg(uint8 device, uint8 addr, uint8 count)
; {
	.dbline 469
;    uint8 data[MAX_WORDS];
;    uint8 ix;
; 
;    if (count > MAX_WORDS)
	ldi R24,128
	cp R24,R20
	brsh L182
X36:
	.dbline 470
;       count = MAX_WORDS;
	ldi R20,128
L182:
	.dbline 472
; 
;    for (ix = 0; ix < count; ix++)
	clr R14
	xjmp L187
L184:
	.dbline 473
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
L185:
	.dbline 472
	inc R14
L187:
	.dbline 472
	cp R14,R20
	brlo L184
X37:
	.dbline 475
;          
;    cprintf("Reading CS8416[%d] registers:\n", device);
	mov R18,R12
	clr R19
	ldi R16,<L188
	ldi R17,>L188
	xcall _cprintf
	.dbline 476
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
L181:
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
	.dbline 481
; }
; 
; /** read one or more registers from the CS8416 */
; static void cmdAesRead(uint8 device, int argc, char* argv[])
; {
	.dbline 482
;    if (argc <= 1)
	ldi R24,1
	ldi R25,0
	cp R24,R14
	cpc R25,R15
	brlt L190
X38:
	.dbline 483
;    {
	.dbline 484
;       cprintf("usage: %s addr [count] where count = # values to read\n", argv[0]);
	movw R30,R22
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L74
	ldi R17,>L74
	xcall _cprintf
	.dbline 485
;    }
	xjmp L191
L190:
	.dbline 487
;    else
;    {
	.dbline 488
;       uint8 addr = parseHex(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R12,R16
	.dbline 489
;       uint8 count = 1;
	ldi R20,1
	.dbline 491
; 
;       if (argc > 2)
	ldi R24,2
	ldi R25,0
	cp R24,R14
	cpc R25,R15
	brge L192
X39:
	.dbline 492
;          count = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	mov R20,R16
L192:
	.dbline 494
; 
;       displayAesReg(device, addr, count);
	std y+0,R20
	mov R18,R12
	mov R16,R10
	xcall _displayAesReg
	.dbline 495
;    }
L191:
	.dbline -2
L189:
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
	.dbline 500
; }
; 
; /** write one or more registers to the CS8416 */
; static void cmdAesWrite(uint8 device, int argc, char* argv[])
; {
	.dbline 501
;    uint8 start = 2;
	ldi R24,2
	mov R14,R24
	.dbline 502
;    if (argc <= start)
	mov R2,R24
	clr R3
	cp R2,R10
	cpc R3,R11
	brlt L195
X40:
	.dbline 503
;    {
	.dbline 504
;       cprintf("usage: %s addr value [more values]\n", argv[0]);
	ldd R30,y+32
	ldd R31,y+33
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L80
	ldi R17,>L80
	xcall _cprintf
	.dbline 505
;    }
	xjmp L196
L195:
	.dbline 507
;    else
;    {
	.dbline 508
;       uint8 addr = parseHex(argv[1]);
	ldd R30,y+32
	ldd R31,y+33
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	mov R12,R16
	.dbline 510
;       uint8 data[16];
;       uint8 count = 0;
	clr R20
	.dbline 512
;       uint8 ix;
;       for (ix = start; ix < argc; ix++)
	mov R22,R14
	xjmp L200
L197:
	.dbline 513
;       {
	.dbline 514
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
	.dbline 515
;       }
L198:
	.dbline 512
	inc R22
L200:
	.dbline 512
	mov R2,R22
	clr R3
	cp R2,R10
	cpc R3,R11
	brlt L197
X41:
	.dbline 516
;       count = ix - 2;
	mov R20,R2
	subi R20,2
	.dbline 517
;       for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L204
L201:
	.dbline 518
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
L202:
	.dbline 517
	inc R22
L204:
	.dbline 517
	cp R22,R20
	brlo L201
X42:
	.dbline 519
;       cprintf("Set CS8416[%d] register values:\n", device);
	ldd R18,y+28
	clr R19
	ldi R16,<L205
	ldi R17,>L205
	xcall _cprintf
	.dbline 520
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
	.dbline 522
;       // readback
;       displayAesReg(device, addr, count);
	std y+0,R20
	mov R18,R12
	ldd R16,y+28
	xcall _displayAesReg
	.dbline 523
;    } 
L196:
	.dbline -2
L194:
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
	.dbline 528
; }
; 
; /** display a bank of registers from the CS8416 */
; static void cmdAesDump(uint8 device, int argc, char* argv[])
; {
	.dbline 529
;    displayAesReg(device, 0x00, 40);
	ldi R24,40
	std y+0,R24
	clr R18
	mov R16,R12
	xcall _displayAesReg
	.dbline 530
;    flagUnusedArguments(argc, argv);
	ldd R18,y+5
	ldd R19,y+6
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L206:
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
	.dbline 535
; }
; 
; /** read one or more registers from AES 1 */
; static void cmdAes1Read(int argc, char* argv[])
; {
	.dbline 536
;    cmdAesRead(1, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _cmdAesRead
	.dbline -2
L207:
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
	.dbline 541
; }
; 
; /** write one or more registers on AES 1 */
; static void cmdAes1Write(int argc, char* argv[])
; {
	.dbline 542
;    cmdAesWrite(1, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _cmdAesWrite
	.dbline -2
L208:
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
	.dbline 547
; }
; 
; /** display all registers from AES 1 */
; static void cmdAes1Dump(int argc, char* argv[])
; {
	.dbline 548
;    cmdAesDump(1, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _cmdAesDump
	.dbline -2
L209:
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
	.dbline 553
; }
; 
; /** read one or more registers from AES 2 */
; static void cmdAes2Read(int argc, char* argv[])
; {
	.dbline 554
;    cmdAesRead(2, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _cmdAesRead
	.dbline -2
L210:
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
	.dbline 559
; }
; 
; /** write one or more registers on AES 2 */
; static void cmdAes2Write(int argc, char* argv[])
; {
	.dbline 560
;    cmdAesWrite(2, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _cmdAesWrite
	.dbline -2
L211:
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
	.dbline 565
; }
; 
; /** display all registers from AES 2 */
; static void cmdAes2Dump(int argc, char* argv[])
; {
	.dbline 566
;    cmdAesDump(2, argc, argv);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _cmdAesDump
	.dbline -2
L212:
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
	.dbline 573
; }
; 
; /** DEBUG: signal the app to run */
; #include "apptask.h"
; /** run the application loop continuously */
; static void appRun(int argc, char* argv[])
; {
	.dbline 574
;    setRunControl(2);
	ldi R16,2
	xcall _setRunControl
	.dbline 575
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L213:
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
	.dbline 580
; }
; 
; /** pause the application loop */
; static void appPause(int argc, char* argv[])
; {
	.dbline 581
;    setRunControl(0);
	clr R16
	xcall _setRunControl
	.dbline 582
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L214:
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
	.dbline 587
; }
; 
; /** run a single loop of the application */
; static void appLoop(int argc, char* argv[])
; {
	.dbline 588
;    setRunControl(1);
	ldi R16,1
	xcall _setRunControl
	.dbline 589
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L215:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e initCli _initCli fV
	.even
_initCli::
	.dbline -1
	.dbline 596
; }
; 
; /**
;  *  initialize the command line interface
;  */
; void  initCli(void)
; {
	.dbline 597
;    initCliMenu(menuItems, MENUSIZE);
	ldi R18,25
	ldi R16,<_menuItems
	ldi R17,>_menuItems
	xcall _initCliMenu
	.dbline -2
L216:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s cmdRstSer _cmdRstSer fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_cmdRstSer:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 601
; }
; 
; static void cmdRstSer(int argc, char* argv[])
; {
	.dbline 602
;    cprintf("Resetting Serializer\n");
	ldi R16,<L218
	ldi R17,>L218
	xcall _cprintf
	.dbline 603
;    resInitSer();
	xcall _resInitSer
	.dbline 604
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline -2
L217:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.area lit(rom, con, rel)
L218:
	.byte 'R,'e,'s,'e,'t,'t,'i,'n,'g,32,'S,'e,'r,'i,'a,'l
	.byte 'i,'z,'e,'r,10,0
L205:
	.byte 'S,'e,'t,32,'C,'S,56,52,49,54,91,37,'d,93,32,'r
	.byte 'e,'g,'i,'s,'t,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10
	.byte 0
L188:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'C,'S,56,52,49,54,91,37
	.byte 'd,93,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,58,10,0
L179:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,91,'v,'i,'d,124
	.byte 'a,'n,'c,49,124,'a,'n,'c,50,124,'a,'n,'c,51,124,'a
	.byte 'n,'c,52,124,'x,'t,'r,'a,93,10,0
L176:
	.byte 'x,'t,'r,'a,0
L173:
	.byte 'a,'n,'c,52,0
L170:
	.byte 'a,'n,'c,51,0
L167:
	.byte 'a,'n,'c,50,0
L164:
	.byte 'a,'n,'c,49,0
L156:
	.byte 'S,'e,'t,32,'G,'S,50,57,54,50,32,'r,'e,'g,'i,'s
	.byte 't,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10,0
L139:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'G,'S,50,57,54,50,32,'r
	.byte 'e,'g,'i,'s,'t,'e,'r,'s,58,10,0
L130:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,91,'v,'i,'d,124
	.byte 's,'d,124,'h,'d,93,32,'w,'h,'e,'r,'e,32,'s,'d,47
	.byte 'h,'d,32,'a,'r,'e,32,'a,'u,'d,'i,'o,32,'b,'a,'n
	.byte 'k,'s,10,0
L127:
	.byte 'h,'d,0
L124:
	.byte 's,'d,0
L121:
	.byte 'v,'i,'d,0
L115:
	.byte 'S,'e,'t,32,'G,'S,50,57,55,48,32,'r,'e,'g,'i,'s
	.byte 't,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10,0
L98:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'G,'S,50,57,55,48,32,'r
	.byte 'e,'g,'i,'s,'t,'e,'r,'s,58,10,0
L89:
	.byte 'S,'e,'t,'t,'i,'n,'g,32,'f,'p,'g,'a,32,'r,'e,'g
	.byte 'i,'s,'t,'e,'r,32,'v,'a,'l,'u,'e,'s,58,10,0
L80:
	.byte 'u,'s,'a,'g,'e,58,32,37,'s,32,'a,'d,'d,'r,32,'v
	.byte 'a,'l,'u,'e,32,91,'m,'o,'r,'e,32,'v,'a,'l,'u,'e
	.byte 's,93,10,0
L74:
	.byte 'u,'s,'a,'g,'e,58,32,37,'s,32,'a,'d,'d,'r,32,91
	.byte 'c,'o,'u,'n,'t,93,32,'w,'h,'e,'r,'e,32,'c,'o,'u
	.byte 'n,'t,32,61,32,35,32,'v,'a,'l,'u,'e,'s,32,'t,'o
	.byte 32,'r,'e,'a,'d,10,0
L70:
	.byte 'R,'e,'a,'d,'i,'n,'g,32,'f,'p,'g,'a,32,'r,'e,'g
	.byte 'i,'s,'t,'e,'r,'s,58,10,0
L62:
	.byte 'a,'d,'c,32,37,'d,32,61,32,37,52,'d,32,32,40,37
	.byte 'd,41,10,0
L55:
	.byte 49,49,58,50,50,58,52,54,0
L54:
	.byte 'M,'a,'y,32,49,54,32,50,48,49,49,0
L53:
	.byte 32,45,32,'b,'u,'i,'l,'t,32,37,'S,44,32,37,'S,10
	.byte 0
L52:
	.byte 37,'s,32,'v,37,'s,0
L50:
	.byte 'r,'e,'s,'e,'t,32,'t,'h,'e,32,'s,'e,'r,'i,'a,'l
	.byte 'i,'z,'e,'r,0
L49:
	.byte 'r,'s,'t,'s,'e,'r,0
L48:
	.byte 'r,'u,'n,32,'a,32,'s,'i,'n,'g,'l,'e,32,'l,'o,'o
	.byte 'p,32,'o,'f,32,'t,'h,'e,32,'a,'p,'p,'l,'i,'c,'a
	.byte 't,'i,'o,'n,0
L47:
	.byte 'l,'o,'o,'p,0
L46:
	.byte 'p,'a,'u,'s,'e,32,'t,'h,'e,32,'a,'p,'p,'l,'i,'c
	.byte 'a,'t,'i,'o,'n,32,'l,'o,'o,'p,0
L45:
	.byte 'p,'a,'u,'s,'e,0
L44:
	.byte 'r,'u,'n,32,'t,'h,'e,32,'a,'p,'p,'l,'i,'c,'a,'t
	.byte 'i,'o,'n,32,'l,'o,'o,'p,32,'c,'o,'n,'t,'i,'n,'u
	.byte 'o,'u,'s,'l,'y,0
L43:
	.byte 'r,'u,'n,0
L42:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'a,'l,'l,32,'r,'e,'g,'i
	.byte 's,'t,'e,'r,'s,32,'f,'r,'o,'m,32,'A,'E,'S,32,50
	.byte 0
L41:
	.byte 'a,'e,'s,50,'d,0
L40:
	.byte 'w,'r,'i,'t,'e,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r
	.byte 'e,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'t,'o,32,'A
	.byte 'E,'S,32,50,0
L39:
	.byte 'a,'e,'s,50,'w,0
L38:
	.byte 'r,'e,'a,'d,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r,'e
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'f,'r,'o,'m,32
	.byte 'A,'E,'S,32,50,0
L37:
	.byte 'a,'e,'s,50,'r,0
L36:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'a,'l,'l,32,'r,'e,'g,'i
	.byte 's,'t,'e,'r,'s,32,'f,'r,'o,'m,32,'A,'E,'S,32,49
	.byte 0
L35:
	.byte 'a,'e,'s,49,'d,0
L34:
	.byte 'w,'r,'i,'t,'e,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r
	.byte 'e,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'t,'o,32,'A
	.byte 'E,'S,32,49,0
L33:
	.byte 'a,'e,'s,49,'w,0
L32:
	.byte 'r,'e,'a,'d,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r,'e
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'f,'r,'o,'m,32
	.byte 'A,'E,'S,32,49,0
L31:
	.byte 'a,'e,'s,49,'r,0
L30:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'t,'h,'e,32,'G,'S,50,57
	.byte 54,50,32,'p,'r,'i,'m,'a,'r,'y,32,'v,'i,'d,'e,'o
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,0
L29:
	.byte 's,'e,'r,'v,0
L28:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'a,32,'r,'e,'g,'i,'s,'t
	.byte 'e,'r,32,'b,'a,'n,'k,32,'f,'r,'o,'m,32,'t,'h,'e
	.byte 32,'G,'S,50,57,54,50,0
L27:
	.byte 's,'e,'r,'d,0
L26:
	.byte 'w,'r,'i,'t,'e,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r
	.byte 'e,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'t,'o,32,'t
	.byte 'h,'e,32,'G,'S,50,57,54,50,0
L25:
	.byte 's,'e,'r,'w,0
L24:
	.byte 'r,'e,'a,'d,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r,'e
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'f,'r,'o,'m,32
	.byte 't,'h,'e,32,'G,'S,50,57,54,50,0
L23:
	.byte 's,'e,'r,'r,0
L22:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'t,'h,'e,32,'G,'S,50,57
	.byte 55,48,32,'p,'r,'i,'m,'a,'r,'y,32,'v,'i,'d,'e,'o
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,0
L21:
	.byte 'd,'e,'s,'v,0
L20:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'a,32,'r,'e,'g,'i,'s,'t
	.byte 'e,'r,32,'b,'a,'n,'k,32,'f,'r,'o,'m,32,'t,'h,'e
	.byte 32,'G,'S,50,57,55,48,0
L19:
	.byte 'd,'e,'s,'d,0
L18:
	.byte 'w,'r,'i,'t,'e,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r
	.byte 'e,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'t,'o,32,'t
	.byte 'h,'e,32,'G,'S,50,57,55,48,0
L17:
	.byte 'd,'e,'s,'w,0
L16:
	.byte 'r,'e,'a,'d,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r,'e
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'f,'r,'o,'m,32
	.byte 't,'h,'e,32,'G,'S,50,57,55,48,0
L15:
	.byte 'd,'e,'s,'r,0
L14:
	.byte 'd,'i,'s,'p,'l,'a,'y,32,'a,'l,'l,32,'r,'e,'g,'i
	.byte 's,'t,'e,'r,'s,32,'f,'r,'o,'m,32,'t,'h,'e,32,'F
	.byte 'P,'G,'A,0
L13:
	.byte 'a,'l,'t,'d,0
L12:
	.byte 'w,'r,'i,'t,'e,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r
	.byte 'e,32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'t,'o,32,'t
	.byte 'h,'e,32,'F,'P,'G,'A,0
L11:
	.byte 'a,'l,'t,'w,0
L10:
	.byte 'r,'e,'a,'d,32,'o,'n,'e,32,'o,'r,32,'m,'o,'r,'e
	.byte 32,'r,'e,'g,'i,'s,'t,'e,'r,'s,32,'f,'r,'o,'m,32
	.byte 't,'h,'e,32,'F,'P,'G,'A,0
L9:
	.byte 'a,'l,'t,'r,0
L8:
	.byte 'r,'e,'a,'d,32,'o,'r,32,'w,'r,'i,'t,'e,32,'a,'n
	.byte 32,'I,47,'O,32,'p,'i,'n,0
L7:
	.byte 'p,'i,'n,0
L6:
	.byte 'r,'e,'a,'d,32,'v,'a,'l,'u,'e,32,40,'a,'n,'d,32
	.byte 'd,'i,'r,'e,'c,'t,'i,'o,'n,41,32,'f,'o,'r,32,'a
	.byte 'l,'l,32,'I,47,'O,32,'p,'o,'r,'t,'s,0
L5:
	.byte 'p,'o,'r,'t,'s,0
L4:
	.byte 'r,'e,'a,'d,32,'o,'r,32,'w,'r,'i,'t,'e,32,'a,'n
	.byte 32,'I,47,'O,32,'p,'o,'r,'t,0
L3:
	.byte 'p,'o,'r,'t,0
L2:
	.byte 's,'a,'m,'p,'l,'e,32,'t,'h,'e,32,'A,'D,'C,0
L1:
	.byte 'a,'d,'c,0
; }
	.area  func_lit
PL_cmdRstSer:	.word `_cmdRstSer
PL_appLoop:	.word `_appLoop
PL_appPause:	.word `_appPause
PL_appRun:	.word `_appRun
PL_cmdAes2Dump:	.word `_cmdAes2Dump
PL_cmdAes2Write:	.word `_cmdAes2Write
PL_cmdAes2Read:	.word `_cmdAes2Read
PL_cmdAes1Dump:	.word `_cmdAes1Dump
PL_cmdAes1Write:	.word `_cmdAes1Write
PL_cmdAes1Read:	.word `_cmdAes1Read
PL_cmdSerVid:	.word `_cmdSerVid
PL_cmdSerDump:	.word `_cmdSerDump
PL_cmdSerWrite:	.word `_cmdSerWrite
PL_cmdSerRead:	.word `_cmdSerRead
PL_cmdDesVid:	.word `_cmdDesVid
PL_cmdDesDump:	.word `_cmdDesDump
PL_cmdDesWrite:	.word `_cmdDesWrite
PL_cmdDesRead:	.word `_cmdDesRead
PL_cmdAltDump:	.word `_cmdAltDump
PL_cmdAltWrite:	.word `_cmdAltWrite
PL_cmdAltRead:	.word `_cmdAltRead
PL_cliRWPin:	.word `_cliRWPin
PL_cliAllPorts:	.word `_cliAllPorts
PL_cliRWPort:	.word `_cliRWPort
PL_showAdc:	.word `_showAdc
