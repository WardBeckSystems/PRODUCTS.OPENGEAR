	.module bootavr.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\bootavr.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\bootavr.c
_upgradeStarted:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\bootavr.c
	.dbsym s upgradeStarted _upgradeStarted c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\bootavr.c
	.dbfunc e bootApp _bootApp fV
	.even
_bootApp::
	.dbline -1
	.dbline 78
; // Filename: bootavr.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:40 $                            
; //                                                                          
; // Description:
; //    Boot loader for the Atmel AVR family.
; //    Built with ImageCraft ICCAVR compiler v 7.00A
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include <string.h>
; 
; #include "common/adclib.h"
; #include "common/avrflash.h"
; #include "common/candrv.h"
; #include "common/canmsg.h"
; #include "common/clock.h"
; #include "common/crc16.h"
; #include "common/eeprom.h"
; #include "common/leds.h"
; #include "common/process.h"
; #include "common/product.h"
; #include "common/pstring.h"
; #include "common/smallio.h"
; #include "common/upgrade.h"
; #include "common/wdgavr.h"
; 
; #define MSG_INTERVAL 10   // send a message this often
; #define BOOT_TIMEOUT 60   // boot up if nothing received after this long
; 
; //const char AVRBootloader[] = "AVR Boot loader v2.01\n";
; //const char *WBSProductCode = "D6201A";
; 
; // set this flag once the upgrade starts
; static boolean upgradeStarted = FALSE;
; 
; /** boot the application */
; //static void bootApp(void)
; void bootApp(void)
; {
	.dbline 79
;    CLI();
	cli
	.dbline 80
;    MCUCR = (1<<IVCE);
	ldi R24,1
	out 0x35,R24
	.dbline 81
;    MCUCR = 0;
	clr R2
	out 0x35,R2
	.dbline 82
;    asm("jmp 0x00000");
	jmp 0x00000
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rxHandler _rxHandler fV
;           data -> R14,R15
;            len -> R12,R13
;            msg -> R20
;           dest -> R22
;         source -> R10
	.even
_rxHandler::
	xcall push_xgsetF0FC
	mov R22,R18
	mov R10,R16
	sbiw R28,6
	ldd R20,y+16
	ldd R12,y+18
	ldd R13,y+19
	ldd R14,y+20
	ldd R15,y+21
	.dbline -1
	.dbline 88
; }
; 
; /** deal with CAN messages */
; void rxHandler(unsigned char source, unsigned char dest, unsigned char msg,
;                unsigned int len, unsigned char *data)
; {
	.dbline 90
;    // start a software upgrade
;    if (msg == CANMSG_START_UPGRADE)
	cpi R20,64
	brne L4
X0:
	.dbline 91
;    {
	.dbline 92
;       startUpgrade(source, dest, msg, len, data);
	std y+5,R15
	std y+4,R14
	std y+3,R13
	std y+2,R12
	std y+0,R20
	mov R18,R22
	mov R16,R10
	xcall _startUpgrade
	.dbline 93
;       upgradeStarted = TRUE;
	ldi R24,1
	sts _upgradeStarted,R24
	.dbline 94
;    }
	xjmp L5
L4:
	.dbline 97
; 
;    // upgrade one page
;    else if (msg == CANMSG_UPGRADE_PAGE)
	cpi R20,65
	brne L6
X1:
	.dbline 98
;    {
	.dbline 99
;       upgradePage(source, dest, msg, len, data);
	std y+5,R15
	std y+4,R14
	std y+3,R13
	std y+2,R12
	std y+0,R20
	mov R18,R22
	mov R16,R10
	xcall _upgradePage
	.dbline 100
;       togglePowerLed();
	ldi R24,2
	in R2,0xd
	eor R2,R24
	out 0xd,R2
	.dbline 101
;    }
	xjmp L7
L6:
	.dbline 104
; 
;    // verify a software upgrade
;    else if (msg == CANMSG_VERIFY_UPGRADE)
	cpi R20,66
	brne L8
X2:
	.dbline 105
;    {
	.dbline 106
;       verifyUpgrade(source, dest, msg, len, data);
	std y+5,R15
	std y+4,R14
	std y+3,R13
	std y+2,R12
	std y+0,R20
	mov R18,R22
	mov R16,R10
	xcall _verifyUpgrade
	.dbline 107
;    }
	xjmp L9
L8:
	.dbline 110
; 
;    // reboot the application
;    else if (msg == CANMSG_REBOOT)
	cpi R20,67
	brne L10
X3:
	.dbline 111
;    {
	.dbline 112
;       rebootApp(source, dest, msg, len, data);
	std y+5,R15
	std y+4,R14
	std y+3,R13
	std y+2,R12
	std y+0,R20
	mov R18,R22
	mov R16,R10
	xcall _rebootApp
	.dbline 113
;    }
	xjmp L11
L10:
	.dbline 116
; 
;    // reboot the application
;    else if (msg == CANMSG_GET_PRODUCT_INFO)
	cpi R20,84
	brne L12
X4:
	.dbline 117
;    {
	.dbline 118
;       reportProductInfo(source, dest, msg, len, data);
	std y+5,R15
	std y+4,R14
	std y+3,R13
	std y+2,R12
	std y+0,R20
	mov R18,R22
	mov R16,R10
	xcall _reportProductInfo
	.dbline 119
;    }
	xjmp L13
L12:
	.dbline 122
; 
;    // just acknowledge the message but do not ack responses
;    else if (dest != CANBCAST && (msg & CANMSG_RESPONSE) == 0)
	cpi R22,63
	breq L14
X5:
	sbrc R20,7
	rjmp L14
X6:
	.dbline 123
;    {
	.dbline 124
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CANRESP_UNSUPPORTED);
	ldi R24,1
	std y+0,R24
	mov R18,R20
	ori R18,128
	mov R16,R10
	xcall _sendCanErrorMessage
	.dbline 125
;    }
L14:
L13:
L11:
L9:
L7:
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgsetF0FC
	.dbsym r data 14 pc
	.dbsym r len 12 i
	.dbsym r msg 20 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e main _main fV
;            now -> R14
;  buttonPressed -> R22
;        bootapp -> R14
;         msgLen -> R10
;        bootMsg -> y+4
;        msgSent -> R20
;         second -> R12
	.even
_main::
	sbiw R28,63
	sbiw R28,21  ; offset = 84
	.dbline -1
	.dbline 130
; }
; 
; /** this is the bootloader mainline code */
; void main(void)
; {
	.dbline 132
;    char bootMsg[80];
;    char msgLen = 0;
	clr R10
	.dbline 135
;    boolean bootapp;
;    boolean buttonPressed;
;    unsigned char second = 0;
	clr R12
	.dbline 136
;    unsigned char msgSent = 2;
	ldi R20,2
	.dbline 144
; 
; #ifdef FINC_AVR
;    // add internal pullups on PC5 (mute/bootloader) and PC7 (fault input)
; //Ali-Rem   PORTC |= BIT(PC5) | BIT(PC7);
; #endif
; 
;    // set the watchdog for 1 second
;    wdgEnable(WDT_1000MS);
	ldi R16,6
	xcall _wdgEnable
	.dbline 147
; 
;    // this is probably not necessary
;    CLI();
	cli
	.dbline 150
; 
;    // read SW0 to see what to do
;    buttonPressed = bootLoadPressed();
	clr R22
	.dbline 153
; 
;    // read control byte from eeprom (then clear it)
;    bootapp = (BOOTC_RUNAPP == eepromReadByte(BOOT_CONTROL));
	ldi R16,4094
	ldi R17,15
	xcall _eepromReadByte
	cpi R16,255
	brne L17
X7:
	ldi R24,1
	ldi R25,0
	movw R14,R24
	xjmp L18
L17:
	clr R14
	clr R15
L18:
	.dbline 154
;    if (!bootapp)
	tst R14
	brne L19
X8:
	.dbline 155
;       eepromWriteByte(BOOT_CONTROL, BOOTC_RUNAPP);
	ldi R18,255
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
L19:
	.dbline 158
; 
;    // Enable interrupts
;    SEI();
	sei
	.dbline 161
; 
;    // boot the application unless there is a reason not to
;    if (!buttonPressed && bootapp && isCurrentLoadValid())
	tst R22
	brne L21
X9:
	tst R14
	breq L21
X10:
	xcall _isCurrentLoadValid
	tst R16
	breq L21
X11:
	.dbline 162
;    {
	.dbline 163
;       bootApp();
	xcall _bootApp
	.dbline 164
;    }
L21:
	.dbline 167
; 
;    // disable interrupts during initialization
;    CLI();
	cli
	.dbline 169
; 
;    DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 170
;    DDRB  = 0x00;
	out 0x4,R2
	.dbline 171
;    DDRC  = 0x00;
	out 0x7,R2
	.dbline 172
;    DDRD  = 0x00;
	out 0xa,R2
	.dbline 173
;    DDRE  = 0x00;
	out 0xd,R2
	.dbline 174
;    DDRF  = 0x00;
	out 0x10,R2
	.dbline 175
;    DDRG  = 0x00;
	out 0x13,R2
	.dbline 178
; 
;    // Turn the power led ON and the alarm led OFF
;    clearAlarmLed();
	sbi 0xd,3
	.dbline 179
;    togglePowerLed();
	ldi R24,2
	in R2,0xd
	eor R2,R24
	out 0xd,R2
	.dbline 182
; 
;    // Initialize the system clock
;    clockInit();
	xcall _clockInit
	.dbline 185
; 
;    // initialize the CAN bus
;    getAdcValue(0);
	clr R16
	xcall _getAdcValue
	.dbline 186
;    canInit(16 + getSlotID());
	xcall _getSlotID
	mov R22,R16
	subi R16,240    ; addi 16
	xcall _canInit
	.dbline 187
;    canSetRxHandler(rxHandler);
	ldi R16,<PL_rxHandler
	ldi R17,>PL_rxHandler
	xcall _canSetRxHandler
	.dbline 193
; 
;    //DDRB  = 0xFF;
;    //PORTB |= 0x02;
;    
;    // create a broadcast message
;    copyField(bootMsg, getProductName());
	xcall _getProductName
	movw R14,R16
	movw R18,R14
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _copyField
	.dbline 194
;    msgLen = strlen(bootMsg);
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _strlen
	movw R14,R16
	mov R10,R14
	.dbline 204
;    
;    //PORTB |= 0x04;
;    
;  /*  if (msgLen == 0){
;    	  copyField(bootMsg, "D6201A");
; 	  msgLen = strlen(bootMsg);
; 	  }
; */	  
;    // enable interrupts (for CAN and clock)
;    SEI();
	sei
	.dbline 207
; 
;    // Display a startup string
;    cputs("AVR Boot loader v2.01a\n");
	ldi R16,<L23
	ldi R17,>L23
	xcall _cputs
	.dbline 211
;    //cputs(AVRBootloader);
;    
;    // loop forever, handling handle input from CAN bus
;    for (;;)
L24:
	.dbline 212
;    {
	.dbline 213
;       unsigned char now = getSecond();
	xcall _getSecond
	mov R14,R16
	.dbline 214
;       if (now != second)
	cp R16,R12
	breq L28
X12:
	.dbline 215
;       {
	.dbline 216
;          togglePowerLed();
	ldi R24,2
	in R2,0xd
	eor R2,R24
	out 0xd,R2
	.dbline 217
;          second = now;
	mov R12,R14
	.dbline 219
; 
;          if (now > BOOT_TIMEOUT && !upgradeStarted)
	ldi R24,60
	cp R24,R16
	brsh L30
X13:
	lds R2,_upgradeStarted
	tst R2
	brne L30
X14:
	.dbline 220
;             reboot(FALSE);
	clr R16
	xcall _reboot
L30:
	.dbline 221
;       }
L28:
	.dbline 223
; 
;       if (now - msgSent >= MSG_INTERVAL)
	mov R24,R14
	sub R24,R20
	cpi R24,10
	brlo L32
X15:
	.dbline 224
;       {
	.dbline 225
;          canSend(CANADDR_TRAP, CANMSG_BOOTING, msgLen, bootMsg);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,19
	ldi R16,1
	xcall _canSend
	.dbline 226
;          msgSent = now;
	mov R20,R14
	.dbline 227
;       }
L32:
	.dbline 229
; 
;       canReceive();
	xcall _canReceive
	.dbline 230
;       WDR();
	wdr
	.dbline 231
;    }
	.dbline 211
	.dbline 211
	xjmp L24
X16:
	.dbline -2
L16:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,21  ; offset = 84
	ret
	.dbsym r now 14 c
	.dbsym r buttonPressed 22 c
	.dbsym r bootapp 14 c
	.dbsym r msgLen 10 c
	.dbsym l bootMsg 4 A[80:80]c
	.dbsym r msgSent 20 c
	.dbsym r second 12 c
	.dbend
	.area lit(rom, con, rel)
L23:
	.byte 'A,'V,'R,32,'B,'o,'o,'t,32,'l,'o,'a,'d,'e,'r,32
	.byte 'v,50,46,48,49,'a,10,0
; }
; 
	.area  func_lit
PL_rxHandler:	.word `_rxHandler
