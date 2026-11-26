	.module upgrade.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
_alteraProgStart:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s alteraProgStart _alteraProgStart c
_alteraProgComplete:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s alteraProgComplete _alteraProgComplete c
_alteraEraseStart:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s alteraEraseStart _alteraEraseStart c
_alteraEraseComplete:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s alteraEraseComplete _alteraEraseComplete c
_alteraProgReady:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s alteraProgReady _alteraProgReady c
_pageVerified:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s pageVerified _pageVerified c
_alteraProgVerified:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbsym s alteraProgVerified _alteraProgVerified c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\upgrade.c
	.dbfunc e hasAlteraProgStart _hasAlteraProgStart fc
	.even
_hasAlteraProgStart::
	.dbline -1
	.dbline 83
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
; #include "common/as.h" //Ali-Add
; 
; #define UTYPE_MAIN_SW        0
; #define UTYPE_FPGA_SW		 1 //Ali-Add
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
; //Ali-Add Start
; #define NO	   0
; #define YES    1
; 
; static uint8 alteraProgStart = NO;
; static uint8 alteraProgComplete = NO;
; static uint8 alteraEraseStart = NO;
; static uint8 alteraEraseComplete = NO;
; static uint8 alteraProgReady = NO;
; static uint8 pageVerified = 1;
; static uint8 alteraProgVerified = 1;
; 
; uint8 hasAlteraProgStart(void)
; {
	.dbline 84
;    return alteraProgReady;
	lds R16,_alteraProgReady
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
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
	.dbline 92
; }   
; //Ali-Add End
; 
; /**
;  *  send the "try-again-later" response
;  */
; void sendUpgradeWait(unsigned char dest, unsigned int millis)
; {
	.dbline 94
;    unsigned char message[3];
;    message[0] = OGP_UPGRADE_WAIT;
	ldi R24,20
	std y+4,R24
	.dbline 95
;    writeUint(millis, &message[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R16,R12
	xcall _writeUint
	.dbline 96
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
L2:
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
	.dbline 103
; }
; 
; /**
;  *  return true if the name matches this product type
;  */
; static boolean isCompatibleProduct(char* name)
; {
	.dbline 106
;    char buffer[32];
; 
;    if (name != NULL && strcmp(getProductType(buffer), name) == 0)
	tst R10
	brne X0
	tst R11
	breq L5
X0:
	movw R16,R28
	xcall _getProductType
	movw R18,R10
	xcall _strcmp
	cpi R16,0
	cpc R16,R17
	brne L5
X1:
	.dbline 107
;       return TRUE;
	ldi R16,1
	xjmp L4
L5:
	.dbline 109
;    else
;       return FALSE;
	clr R16
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,32
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l buffer 0 A[32:32]c
	.dbsym r name 10 pc
	.dbend
	.dbfunc e startUpgrade _startUpgrade fV
;        message -> y+4
;    requestType -> R22
;           data -> R12,R13
;            len -> y+15
;            msg -> R20
;           dest -> R22
;         source -> R10
	.even
_startUpgrade::
	xcall push_xgsetF03C
	mov R22,R18
	mov R10,R16
	sbiw R28,5
	ldd R20,y+13
	ldd R12,y+17
	ldd R13,y+18
	.dbline -1
	.dbline 117
; }
; 
; /**
;  *  verify software upgrade
;  */
; void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                   unsigned int len, unsigned char *data)
; {
	.dbline 120
;    // what type of upgrade is being requested?
;    unsigned char requestType;
;    dest &= OGP_ADDRESS_MASK;
	andi R22,63
	.dbline 125
; 
; //   cprintf("starting upgrade...\n");
; 
;    // verify that this is the correct message
;    if (msg != OGP_START_UPGRADE)
	cpi R20,64
	breq L8
X2:
	.dbline 126
;       return;
	xjmp L7
L8:
	.dbline 129
; 
;    // make sure the message is the right length
;    if (len != OGP_START_UPGRADE_LEN)
	ldd R24,y+15
	ldd R25,y+16
	cpi R24,40
	ldi R30,0
	cpc R25,R30
	breq L10
X3:
	.dbline 130
;    {
	.dbline 131
;       cprintf("start upgrade - length error\n");
	ldi R16,<L12
	ldi R17,>L12
	xcall _cprintf
	.dbline 132
;       ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	mov R18,R20
	subi R18,128    ; addi 128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 133
;       return;
	xjmp L7
L10:
	.dbline 137
;    }
; 
;    // extract the upgrade type from the message
;    requestType = data[UST_TYPE_LOC];
	movw R30,R12
	ldd R22,z+16
	.dbline 141
; //Ali-Rem   cprintf("start upgrade - %s %d\n", data, requestType);
; 
;    // make sure the product type is correct
;    if (!isCompatibleProduct(data))
	movw R16,R30
	xcall _isCompatibleProduct
	tst R16
	brne L13
X4:
	.dbline 142
;    {
	.dbline 143
;       cprintf("upgrade error - wrong product\n");
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline 144
;       ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_PRODUCT);
	ldi R24,17
	std y+0,R24
	mov R18,R20
	subi R18,128    ; addi 128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 145
;       return;
	xjmp L7
L13:
	.dbline 149
;    }
; 
;    // if we are upgrading the main software, let the bootloader do it
;    if (requestType == UTYPE_MAIN_SW)
	tst R22
	brne L16
X5:
	.dbline 150
;    {
	.dbline 151
;       cprintf("rebooting to upgrade software\n");
	ldi R16,<L18
	ldi R17,>L18
	xcall _cprintf
	.dbline 152
;       sendUpgradeWait(source, AVR_WAIT_TIME);
	ldi R18,500
	ldi R19,1
	mov R16,R10
	xcall _sendUpgradeWait
	.dbline 153
;       reboot(TRUE);
	ldi R16,1
	xcall _reboot
	.dbline 154
;    }
	xjmp L17
L16:
	.dbline 157
; 
; //Ali-Add Start
;    else if (requestType == UTYPE_FPGA_SW)
	cpi R22,1
	breq X12
	xjmp L19
X12:
X6:
	.dbline 158
;    {
	.dbline 159
;       if ((alteraEraseStart == YES) && (alteraEraseComplete == NO))
	lds R24,_alteraEraseStart
	cpi R24,1
	brne L21
X7:
	lds R2,_alteraEraseComplete
	tst R2
	brne L21
X8:
	.dbline 160
; 	  {
	.dbline 161
; 	     if (asIsEraseComplete())
	xcall _asIsEraseComplete
	tst R16
	breq L23
X9:
	.dbline 162
; 		 {
	.dbline 163
; 		    alteraEraseComplete = YES;
	ldi R24,1
	sts _alteraEraseComplete,R24
	.dbline 164
; 			alteraEraseStart = NO;
	clr R2
	sts _alteraEraseStart,R2
	.dbline 165
; 		 } 	
L23:
	.dbline 166
; 	  }
L21:
	.dbline 168
; 
; 	  if (alteraProgReady == NO)
	lds R2,_alteraProgReady
	tst R2
	brne L25
X10:
	.dbline 169
; 	  {
	.dbline 170
; 	     asMain();
	xcall _asMain
	.dbline 171
;          asBulkErase();
	xcall _asBulkErase
	.dbline 172
; 		 alteraEraseStart = YES;
	ldi R24,1
	sts _alteraEraseStart,R24
	.dbline 173
; 		 alteraProgReady = YES;
	sts _alteraProgReady,R24
	.dbline 174
; 		 sendUpgradeWait(source, 20000);
	ldi R18,20000
	ldi R19,78
	mov R16,R10
	xcall _sendUpgradeWait
	.dbline 175
;       } 
	xjmp L20
L25:
	.dbline 176
; 	  else if (alteraEraseComplete == YES)
	lds R24,_alteraEraseComplete
	cpi R24,1
	brne L27
X11:
	.dbline 177
; 	  {
	.dbline 180
;          unsigned char message[1];
; 		 
; 		 alteraProgStart = YES;
	ldi R24,1
	sts _alteraProgStart,R24
	.dbline 181
;          message[0] = OGP_OK;
	clr R2
	std y+4,R2
	.dbline 182
;          ogpSendMessage(source, OGP_START_UPGRADE + OGP_RESPONSE, 1, message);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,192
	mov R16,R10
	xcall _ogpSendMessage
	.dbline 183
; 	  } 
	xjmp L20
L27:
	.dbline 185
; 	  else 
; 	  {
	.dbline 186
; 		 sendUpgradeWait(source, 20000);
	ldi R18,20000
	ldi R19,78
	mov R16,R10
	xcall _sendUpgradeWait
	.dbline 187
; 	  }
	.dbline 189
; 	  
;    }
	xjmp L20
L19:
	.dbline 193
; //Ali-Add End   
;    // make sure the upgrade type is supported
;    else
;    {
	.dbline 194
;       cprintf("upgrade error - wrong type\n");
	ldi R16,<L29
	ldi R17,>L29
	xcall _cprintf
	.dbline 195
;       ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_UPGRADE);
	ldi R24,18
	std y+0,R24
	mov R18,R20
	subi R18,128    ; addi 128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 196
;    }
L20:
L17:
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF03C
	.dbsym l message 4 A[1:1]c
	.dbsym r requestType 22 c
	.dbsym r data 12 pc
	.dbsym l len 15 i
	.dbsym r msg 20 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e upgradePage _upgradePage fV
;        message -> y+5
;          pData -> R14,R15
;       bytesNum -> R12,R13
;        pageNum -> R20,R21
;    requestType -> R10
;         finish -> R22
;           data -> y+27
;            len -> y+25
;            msg -> y+23
;           dest -> y+21
;         source -> y+19
	.even
_upgradePage::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,9
	.dbline -1
	.dbline 204
; }
; 
; /**
;  *  upgrade a page of software
;  */
; void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
;                  unsigned int len, unsigned char *data)
; {
	.dbline 212
; //Ali-Add Start
;    unsigned char requestType;
;    int pageNum;
;    int bytesNum;
;    char *pData;
;    uint8 finish;
;    
;    dest &= OGP_ADDRESS_MASK;
	ldd R24,y+21
	andi R24,63
	std y+21,R24
	.dbline 214
;    
;    if (msg != OGP_UPGRADE_PAGE)
	ldd R24,y+23
	cpi R24,65
	breq L31
X13:
	.dbline 215
;       return;
	xjmp L30
L31:
	.dbline 217
; 
;    requestType = data[1];
	ldd R30,y+27
	ldd R31,y+28
	ldd R10,z+1
	.dbline 219
; 
;    if (requestType == UTYPE_FPGA_SW)
	mov R24,R10
	cpi R24,1
	breq X16
	xjmp L33
X16:
X14:
	.dbline 220
;    {
	.dbline 223
;       unsigned char message[4];
; 
;       bytesNum = len - 4;
	ldd R24,y+25
	ldd R25,y+26
	sbiw R24,4
	movw R12,R24
	.dbline 224
; 	  pageNum = data[2] * 256 + data[3];
	ldd R18,z+2
	clr R19
	ldi R16,256
	ldi R17,1
	xcall empy16s
	movw R20,R16
	ldd R30,y+27
	ldd R31,y+28
	ldd R2,z+3
	clr R3
	add R20,R2
	adc R21,R3
	.dbline 225
;       pData = (char *)(data + 4);
	movw R24,R30
	adiw R24,4
	movw R14,R24
	.dbline 226
; 	  asProg(pData, pageNum, bytesNum);
	std y+1,R13
	std y+0,R12
	movw R18,R20
	movw R16,R24
	xcall _asProg
	.dbline 227
; 	  finish = asIsEraseComplete();
	xcall _asIsEraseComplete
	mov R22,R16
	xjmp L36
L35:
	.dbline 230
; 	  
; 	  while (!finish)
; 	     finish = asIsEraseComplete();
	xcall _asIsEraseComplete
	mov R22,R16
L36:
	.dbline 229
	tst R22
	breq L35
X15:
	.dbline 231
; 	  pageVerified = asVerify(pData, pageNum, bytesNum);
	std y+1,R13
	std y+0,R12
	movw R18,R20
	movw R16,R14
	xcall _asVerify
	mov R14,R16
	sts _pageVerified,R14
	.dbline 232
; 	  alteraProgVerified &= pageVerified;
	lds R3,_alteraProgVerified
	and R3,R16
	sts _alteraProgVerified,R3
	.dbline 234
;       
; 	  message[0] = OGP_OK;
	clr R2
	std y+5,R2
	.dbline 235
; 	  message[1] = requestType;
	std y+6,R10
	.dbline 236
;       message[2] = data[2];
	ldd R30,y+27
	ldd R31,y+28
	ldd R2,z+2
	std y+7,R2
	.dbline 237
; 	  message[3] = data[3];
	ldd R30,y+27
	ldd R31,y+28
	ldd R2,z+3
	std y+8,R2
	.dbline 238
;       ogpSendMessage(source, OGP_UPGRADE_PAGE + OGP_RESPONSE, 4, message);
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,193
	ldd R16,y+19
	xcall _ogpSendMessage
	.dbline 239
;    }
	xjmp L34
L33:
	.dbline 241
;    else
;    {
	.dbline 243
; //Ali-Add End
;    dest &= OGP_ADDRESS_MASK;
	ldd R24,y+21
	andi R24,63
	std y+21,R24
	.dbline 244
;    len = 0;  // mask compiler warnings
	clr R0
	clr R1
	std y+26,R1
	std y+25,R0
	.dbline 247
; 
;    // report a state error, since upgrades are only handled by boot loader
;    ogpSendReply(source, msg, UPG_LENGTH, data, OGP_INVALID_STATE);
	ldi R24,19
	std y+4,R24
	ldd R0,y+27
	ldd R1,y+28
	std y+3,R1
	std y+2,R0
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+23
	ldd R16,y+19
	xcall _ogpSendReply
	.dbline 248
;    }//Ali-Add
L34:
	.dbline -2
L30:
	.dbline 0 ; func end
	adiw R28,9
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l message 5 A[4:4]c
	.dbsym r pData 14 pc
	.dbsym r bytesNum 12 I
	.dbsym r pageNum 20 I
	.dbsym r requestType 10 c
	.dbsym r finish 22 c
	.dbsym l data 27 pc
	.dbsym l len 25 i
	.dbsym l msg 23 c
	.dbsym l dest 21 c
	.dbsym l source 19 c
	.dbend
	.dbfunc e verifyUpgrade _verifyUpgrade fV
;        message -> y+5
;    requestType -> R14
;           data -> R22,R23
;            len -> y+19
;            msg -> R20
;           dest -> R12
;         source -> R10
	.even
_verifyUpgrade::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R10,R16
	sbiw R28,7
	ldd R20,y+17
	ldd R22,y+21
	ldd R23,y+22
	.dbline -1
	.dbline 256
; }
; 
; /**
;  *  verify software upgrade
;  */
; void verifyUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                    unsigned int len, unsigned char *data)
; {
	.dbline 259
; //Ali-Add Start
;    unsigned char requestType;
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R12
	andi R24,63
	mov R12,R24
	.dbline 261
; 
;    if (msg != OGP_VERIFY_UPGRADE)
	cpi R20,66
	breq L42
X17:
	.dbline 262
;       return;
	xjmp L41
L42:
	.dbline 264
; 
;    requestType = data[1];
	movw R30,R22
	ldd R14,z+1
	.dbline 266
; 
;    if (requestType == UTYPE_FPGA_SW)
	mov R24,R14
	cpi R24,1
	brne L44
X18:
	.dbline 267
;    {
	.dbline 272
;       unsigned char message[2];
; 
; //      cprintf("FPGA verify upgrade\n");
; 	  
;       alteraProgStart = NO;
	clr R2
	sts _alteraProgStart,R2
	.dbline 273
; 	  alteraProgComplete = NO;
	sts _alteraProgComplete,R2
	.dbline 274
; 	  alteraEraseStart = NO;
	sts _alteraEraseStart,R2
	.dbline 275
; 	  alteraEraseComplete = NO;
	sts _alteraEraseComplete,R2
	.dbline 276
; 	  alteraProgReady = NO;
	sts _alteraProgReady,R2
	.dbline 277
; 	  pageVerified = 1;
	ldi R24,1
	sts _pageVerified,R24
	.dbline 278
;       asProgramDone();
	xcall _asProgramDone
	.dbline 279
;       if (alteraProgVerified)
	lds R2,_alteraProgVerified
	tst R2
	breq L46
X19:
	.dbline 280
; 	     message[0] = OGP_OK;
	clr R2
	std y+5,R2
	xjmp L47
L46:
	.dbline 282
; 	  else
; 	     message[1] = OGP_INVALID_CRC;
	ldi R24,22
	std y+6,R24
L47:
	.dbline 284
; 		 	 
; 	  message[1] = requestType;
	std y+6,R14
	.dbline 285
; 	  alteraProgVerified = 1;
	ldi R24,1
	sts _alteraProgVerified,R24
	.dbline 287
;       
; 	  ogpSendMessage(source, OGP_VERIFY_UPGRADE + OGP_RESPONSE, 2, message);
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	ldi R24,2
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,194
	mov R16,R10
	xcall _ogpSendMessage
	.dbline 289
; //      reboot(FALSE);
;    }
	xjmp L45
L44:
	.dbline 291
;    else
;    {
	.dbline 293
; //Ali-Add End
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R12
	andi R24,63
	mov R12,R24
	.dbline 294
;    len = 0;  // mask compiler warnings
	clr R0
	clr R1
	std y+20,R1
	std y+19,R0
	.dbline 297
; 
;    // report a state error, since upgrades are only handled by boot loader
;    ogpSendReply(source, msg, UPG_LENGTH, data, OGP_INVALID_STATE);
	ldi R24,19
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _ogpSendReply
	.dbline 298
;    } //Ali-Add
L45:
	.dbline -2
L41:
	.dbline 0 ; func end
	adiw R28,7
	xjmp pop_xgsetF0FC
	.dbsym l message 5 A[2:2]c
	.dbsym r requestType 14 c
	.dbsym r data 22 pc
	.dbsym l len 19 i
	.dbsym r msg 20 c
	.dbsym r dest 12 c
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
	.dbline 306
; }
; 
; /**
;  *  reboot the application
;  */
; void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
;                unsigned int len, unsigned char *data)
; {
	.dbline 307
;    dest &= OGP_ADDRESS_MASK;
	andi R22,63
	.dbline 308
;    len = 0;  // mask compiler warnings
	clr R0
	clr R1
	std y+14,R1
	std y+13,R0
	.dbline 311
; 
;    // verify that this is the correct message
;    if (msg != OGP_REBOOT)
	cpi R20,67
	breq L51
X20:
	.dbline 312
;       return;
	xjmp L50
L51:
	.dbline 315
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
	.dbline 317
; 
;    reboot(FALSE);
	clr R16
	xcall _reboot
	.dbline -2
L50:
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
L29:
	.byte 'u,'p,'g,'r,'a,'d,'e,32,'e,'r,'r,'o,'r,32,45,32
	.byte 'w,'r,'o,'n,'g,32,'t,'y,'p,'e,10,0
L18:
	.byte 'r,'e,'b,'o,'o,'t,'i,'n,'g,32,'t,'o,32,'u,'p,'g
	.byte 'r,'a,'d,'e,32,'s,'o,'f,'t,'w,'a,'r,'e,10,0
L15:
	.byte 'u,'p,'g,'r,'a,'d,'e,32,'e,'r,'r,'o,'r,32,45,32
	.byte 'w,'r,'o,'n,'g,32,'p,'r,'o,'d,'u,'c,'t,10,0
L12:
	.byte 's,'t,'a,'r,'t,32,'u,'p,'g,'r,'a,'d,'e,32,45,32
	.byte 'l,'e,'n,'g,'t,'h,32,'e,'r,'r,'o,'r,10,0
; }
