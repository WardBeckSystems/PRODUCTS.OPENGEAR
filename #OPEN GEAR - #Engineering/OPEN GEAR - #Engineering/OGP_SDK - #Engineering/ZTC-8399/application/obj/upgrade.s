	.module upgrade.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\common\upgrade.c
	.dbfunc e sendUpgradeWait _sendUpgradeWait fV
;        message -> y+4
;         millis -> R12,R13
;           dest -> R10
	.even
_sendUpgradeWait::
	xcall push_xgset003C
	movw R12,R18
	mov R10,R16
	sbiw R28,7
	.dbline -1
	.dbline 71
; // Filename: upgrade.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
; //                                                                          
; // Description:
; //      Functions to handle the software upgrade process via OGP.
; //      This file is
; 
; 
; #include <macros.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/types.h"
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/product.h"
; #include "common/process.h"
; 
; #define UTYPE_MAIN_SW        0
; 
; // time in milliseconds to reboot AVR and prepare for upload
; #define AVR_WAIT_TIME      500
; 
; // offset to info in the start upgrade message
; #define UST_TYPE_LOC    16
; 
; // offset to info in the upgrade page message
; #define UPG_LENGTH       4
; 
; /**
;  *  send the "try-again-later" response
;  */
; void sendUpgradeWait(unsigned char dest, unsigned int millis)
; {
	.dbline 73
;    unsigned char message[3];
;    message[0] = OGP_UPGRADE_WAIT;
	ldi R24,20
	std y+4,R24
	.dbline 74
;    writeUint(millis, &message[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R16,R12
	xcall _writeUint
	.dbline 75
;    ogpSendMessage(dest, OGP_START_UPGRADE + OGP_RESPONSE, 3, message);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,192
	mov R16,R10
	xcall _ogpSendMessage
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,7
	xjmp pop_xgset003C
	.dbsym l message 4 A[3:3]c
	.dbsym r millis 12 i
	.dbsym r dest 10 c
	.dbend
	.dbfunc s isCompatibleProduct _isCompatibleProduct fc
;         buffer -> y+0
;           name -> R10,R11
	.even
_isCompatibleProduct:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,32
	.dbline -1
	.dbline 82
; }
; 
; /**
;  *  return true if the name matches this product type
;  */
; static boolean isCompatibleProduct(char* name)
; {
	.dbline 85
;    char buffer[32];
; 
;    if (name != NULL && strcmp(getProductType(buffer), name) == 0)
	tst R10
	brne X0
	tst R11
	breq L4
X0:
	movw R16,R28
	xcall _getProductType
	movw R18,R10
	xcall _strcmp
	cpi R16,0
	cpc R16,R17
	brne L4
X1:
	.dbline 86
;       return TRUE;
	ldi R16,1
	xjmp L3
L4:
	.dbline 88
;    else
;       return FALSE;
	clr R16
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,32
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l buffer 0 A[32:32]c
	.dbsym r name 10 pc
	.dbend
	.dbfunc e startUpgrade _startUpgrade fV
;    requestType -> R12
;           data -> R22,R23
;            len -> y+12
;            msg -> R20
;           dest -> R12
;         source -> R10
	.even
_startUpgrade::
	xcall push_xgsetF03C
	mov R12,R18
	mov R10,R16
	sbiw R28,2
	ldd R20,y+10
	ldd R22,y+14
	ldd R23,y+15
	.dbline -1
	.dbline 96
; }
; 
; /**
;  *  verify software upgrade
;  */
; void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                   unsigned int len, unsigned char *data)
; {
	.dbline 99
;    // what type of upgrade is being requested?
;    unsigned char requestType;
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R12
	andi R24,63
	mov R12,R24
	.dbline 101
; 
;    cprintf("starting upgrade...\n");
	ldi R16,<L7
	ldi R17,>L7
	xcall _cprintf
	.dbline 104
; 
;    // verify that this is the correct message
;    if (msg != OGP_START_UPGRADE)
	cpi R20,64
	breq L8
X2:
	.dbline 105
;       return;
	xjmp L6
L8:
	.dbline 108
; 
;    // make sure the message is the right length
;    if (len != OGP_START_UPGRADE_LEN)
	ldd R24,y+12
	ldd R25,y+13
	cpi R24,40
	ldi R30,0
	cpc R25,R30
	breq L10
X3:
	.dbline 109
;    {
	.dbline 110
;       cprintf("start upgrade - length error\n");
	ldi R16,<L12
	ldi R17,>L12
	xcall _cprintf
	.dbline 111
;       ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	mov R18,R20
	subi R18,128    ; addi 128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 112
;       return;
	xjmp L6
L10:
	.dbline 116
;    }
; 
;    // extract the upgrade type from the message
;    requestType = data[UST_TYPE_LOC];
	movw R30,R22
	ldd R12,z+16
	.dbline 117
;    cprintf("start upgrade - %s %d\n", data, requestType);
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R30
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	.dbline 120
; 
;    // make sure the product type is correct
;    if (!isCompatibleProduct(data))
	movw R16,R22
	xcall _isCompatibleProduct
	tst R16
	brne L14
X4:
	.dbline 121
;    {
	.dbline 122
;       cprintf("upgrade error - wrong product\n");
	ldi R16,<L16
	ldi R17,>L16
	xcall _cprintf
	.dbline 123
;       ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_PRODUCT);
	ldi R24,17
	std y+0,R24
	mov R18,R20
	subi R18,128    ; addi 128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 124
;       return;
	xjmp L6
L14:
	.dbline 128
;    }
; 
;    // if we are upgrading the main software, let the bootloader do it
;    if (requestType == UTYPE_MAIN_SW)
	tst R12
	brne L17
X5:
	.dbline 129
;    {
	.dbline 130
;       cprintf("rebooting to upgrade software\n");
	ldi R16,<L19
	ldi R17,>L19
	xcall _cprintf
	.dbline 131
;       sendUpgradeWait(source, AVR_WAIT_TIME);
	ldi R18,500
	ldi R19,1
	mov R16,R10
	xcall _sendUpgradeWait
	.dbline 132
;       reboot(TRUE);
	ldi R16,1
	xcall _reboot
	.dbline 133
;    }
	xjmp L18
L17:
	.dbline 137
; 
;    // make sure the upgrade type is supported
;    else
;    {
	.dbline 138
;       cprintf("upgrade error - wrong type\n");
	ldi R16,<L20
	ldi R17,>L20
	xcall _cprintf
	.dbline 139
;       ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_UPGRADE);
	ldi R24,18
	std y+0,R24
	mov R18,R20
	subi R18,128    ; addi 128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 140
;    }
L18:
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r requestType 12 c
	.dbsym r data 22 pc
	.dbsym l len 12 i
	.dbsym r msg 20 c
	.dbsym r dest 12 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e upgradePage _upgradePage fV
;           data -> y+11
;            len -> y+9
;            msg -> y+7
;           dest -> R20
;         source -> R10
	.even
_upgradePage::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 148
; }
; 
; /**
;  *  upgrade a page of software
;  */
; void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
;                  unsigned int len, unsigned char *data)
; {
	.dbline 149
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 150
;    len = 0;  // mask compiler warnings
	clr R0
	clr R1
	std y+10,R1
	std y+9,R0
	.dbline 153
; 
;    // report a state error, since upgrades are only handled by boot loader
;    ogpSendReply(source, msg, UPG_LENGTH, data, OGP_INVALID_STATE);
	ldi R24,19
	std y+4,R24
	ldd R0,y+11
	ldd R1,y+12
	std y+3,R1
	std y+2,R0
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+7
	mov R16,R10
	xcall _ogpSendReply
	.dbline -2
L21:
	.dbline 0 ; func end
	adiw R28,5
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l data 11 pc
	.dbsym l len 9 i
	.dbsym l msg 7 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e verifyUpgrade _verifyUpgrade fV
;           data -> y+11
;            len -> y+9
;            msg -> y+7
;           dest -> R20
;         source -> R10
	.even
_verifyUpgrade::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 161
; }
; 
; /**
;  *  verify software upgrade
;  */
; void verifyUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                    unsigned int len, unsigned char *data)
; {
	.dbline 162
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 163
;    len = 0;  // mask compiler warnings
	clr R0
	clr R1
	std y+10,R1
	std y+9,R0
	.dbline 166
; 
;    // report a state error, since upgrades are only handled by boot loader
;    ogpSendReply(source, msg, UPG_LENGTH, data, OGP_INVALID_STATE);
	ldi R24,19
	std y+4,R24
	ldd R0,y+11
	ldd R1,y+12
	std y+3,R1
	std y+2,R0
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+7
	mov R16,R10
	xcall _ogpSendReply
	.dbline -2
L22:
	.dbline 0 ; func end
	adiw R28,5
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l data 11 pc
	.dbsym l len 9 i
	.dbsym l msg 7 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rebootApp _rebootApp fV
;           data -> y+15
;            len -> y+13
;            msg -> R20
;           dest -> R22
;         source -> R10
	.even
_rebootApp::
	xcall push_xgsetF00C
	mov R22,R18
	mov R10,R16
	sbiw R28,5
	ldd R20,y+11
	.dbline -1
	.dbline 174
; }
; 
; /**
;  *  reboot the application
;  */
; void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
;                unsigned int len, unsigned char *data)
; {
	.dbline 175
;    dest &= OGP_ADDRESS_MASK;
	andi R22,63
	.dbline 176
;    len = 0;  // mask compiler warnings
	clr R0
	clr R1
	std y+14,R1
	std y+13,R0
	.dbline 179
; 
;    // verify that this is the correct message
;    if (msg != OGP_REBOOT)
	cpi R20,67
	breq L24
X6:
	.dbline 180
;       return;
	xjmp L23
L24:
	.dbline 183
; 
;    // just send an acknowledgement and reboot
;    ogpSendReply(source, msg, 1, data, OGP_OK);
	clr R2
	std y+4,R2
	ldd R0,y+15
	ldd R1,y+16
	std y+3,R1
	std y+2,R0
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _ogpSendReply
	.dbline 185
; 
;    reboot(FALSE);
	clr R16
	xcall _reboot
	.dbline -2
L23:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF00C
	.dbsym l data 15 pc
	.dbsym l len 13 i
	.dbsym r msg 20 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
	.area lit(rom, con, rel)
L20:
	.byte 'u,'p,'g,'r,'a,'d,'e,32,'e,'r,'r,'o,'r,32,45,32
	.byte 'w,'r,'o,'n,'g,32,'t,'y,'p,'e,10,0
L19:
	.byte 'r,'e,'b,'o,'o,'t,'i,'n,'g,32,'t,'o,32,'u,'p,'g
	.byte 'r,'a,'d,'e,32,'s,'o,'f,'t,'w,'a,'r,'e,10,0
L16:
	.byte 'u,'p,'g,'r,'a,'d,'e,32,'e,'r,'r,'o,'r,32,45,32
	.byte 'w,'r,'o,'n,'g,32,'p,'r,'o,'d,'u,'c,'t,10,0
L13:
	.byte 's,'t,'a,'r,'t,32,'u,'p,'g,'r,'a,'d,'e,32,45,32
	.byte 37,'s,32,37,'d,10,0
L12:
	.byte 's,'t,'a,'r,'t,32,'u,'p,'g,'r,'a,'d,'e,32,45,32
	.byte 'l,'e,'n,'g,'t,'h,32,'e,'r,'r,'o,'r,10,0
L7:
	.byte 's,'t,'a,'r,'t,'i,'n,'g,32,'u,'p,'g,'r,'a,'d,'e
	.byte 46,46,46,10,0
; }
