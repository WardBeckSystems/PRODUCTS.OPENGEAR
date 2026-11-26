	.module upgrade.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\upgrade.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\upgrade.c
_upgradeState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\upgrade.c
	.dbsym s upgradeState _upgradeState c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\upgrade.c
	.dbfunc s canReply _canReply fV
;             rc -> y+14
;           data -> R12,R13
;            len -> y+10
;            msg -> R20
;           dest -> R10
	.even
_canReply:
	xcall push_xgset303C
	mov R20,R18
	mov R10,R16
	sbiw R28,4
	ldd R12,y+12
	ldd R13,y+13
	.dbline -1
	.dbline 148
; // Filename: upgrade.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
; //                                                                          
; // Description:
; //      Functions to handle the software upgrade process via CAN bus.
; //      This version is for the bootloader - upgrades the AVR application. 
; 
; #include <ioCAN128v.h>
; 
; #include <macros.h>
; #include <string.h>
;  
; #include "common/types.h"
; #include "common/avrflash.h"
; #include "common/binio.h"
; #include "common/candrv.h"
; #include "common/canmsg.h"
; #include "common/crc16.h"
; #include "common/process.h"
; #include "common/prodkey.h"
; #include "common/product.h"
; #include "common/pstring.h"
; #include "common/smallio.h"
; 
; #define UPG_PAGE_SIZE     ((unsigned long) FLASH_PAGE)
;  
; #define USTATE_NORMAL     0x00
; #define USTATE_ERASING    0x01
; #define USTATE_ERASED     0x02
; #define USTATE_UPGRADING  0x04
; #define USTATE_VERIFIED   0x08
; 
; #define UTYPE_MAIN_SW        0
; #define UTYPE_MAIN_FW        1
; #define UTYPE_DAUG_SW        2
; #define UTYPE_DAUG_FW        3
; 
; // time in milliseconds to erase FPGA and prepare for upload
; #define FPGA_WAIT_TIME   12000
; 
; // time in milliseconds to reboot AVR and prepare for upload 
; #define AVR_WAIT_TIME      500
; 
; // the start upload header structure
; typedef struct uphdr
; {
;    char name[16];    // product code
;    char partnum;     // partition number
;    char spare;       // spare byte
;    char version[2];  // version major.minor
;    char compat[4];   // compatibility
;    char date[4];     // date in seconds since 1970
;    char length[4];   // number of bytes to be uploaded
;    char target[4];   // target address (ignored)
;    char dcrc[2];     // crc16 for content
;    char hcrc[2];     // crc16 for header
; } UploadHeader;
; 
; #define UPLOAD_HEADER_LEN  sizeof(UploadHeader)
; 
; // the header for each uploaded page
; typedef struct pghdr
; {
;    char rc;
;    char partnum;
;    char pagenum[2];
; } PageHeader;
; 
; #define PAGE_HEADER_LEN  sizeof(PageHeader)
; 
; // the header for the verify command
; typedef struct vhdr
; {
;    char rc;
;    char partnum;
; } VerifyHeader;
; 
; #define VERIFY_HEADER_LEN  sizeof(VerifyHeader)
; 
; // structure for holding the important info about the upgrade
; typedef struct
; {
;    unsigned long length;
;    unsigned long start;
;    unsigned int  pages;
;    unsigned int  crc;
; } UpgradeInfo;
; 
; // structure for holding the important info about the upgrade
; typedef struct
; {
;    unsigned int partNum;
;    unsigned int firstPage;
;    unsigned int pageCount;
; } PartitionInfo;
; 
; // file scope variable keeps track of upgrade state
; static unsigned char upgradeState = USTATE_NORMAL;
; 
; // file scope variables keep track of upgrade details
; static char uploadHeader[UPLOAD_HEADER_LEN];
; static UpgradeInfo upgradeInfo;
; static PartitionInfo partitionInfo;
; 
; /**
;  *  write the value to string, LSB first
;  */
; static void canReply(unsigned char dest, unsigned char msg,
;                      unsigned char len, unsigned char* data,
;                      unsigned char rc)
; {
	.dbline 149
;    data[CANMSG_RC_LOC] = rc;
	movw R30,R12
	ldd R0,y+14
	std z+0,R0
	.dbline 150
;    canSend(dest, msg | CANMSG_RESPONSE, len, data);
	std y+3,R13
	std y+2,R12
	ldd R2,y+10
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R20
	ori R18,128
	mov R16,R10
	xcall _canSend
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset303C
	.dbsym l rc 14 c
	.dbsym r data 12 pc
	.dbsym l len 10 c
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbend
	.dbfunc s isCompatibleProduct _isCompatibleProduct fc
;    productCode -> R10,R11
;           part -> R20
;           name -> R12,R13
	.even
_isCompatibleProduct:
	xcall push_xgset303C
	mov R20,R18
	movw R12,R16
	.dbline -1
	.dbline 157
; }
; 
; /**
;  *  return true if the name matches this product name
;  */
; static boolean isCompatibleProduct(char* name, uint8 part)
; {
	.dbline 158
;    const char* productCode = getProductCode();
	xcall _getProductCode
	movw R10,R16
	.dbline 161
;    
;    // product upgrades are stamped by hardware
;    if (part == PRODUCT_PARTITION)
	cpi R20,10
	brne L5
X0:
	.dbline 162
;       productCode = getHardwareCode();
	xcall _getHardwareCode
	movw R10,R16
L5:
	.dbline 164
;    
;    if (name != NULL && cstrcmpx(productCode, name) == 0)
	tst R12
	brne X1
	tst R13
	breq L7
X1:
	movw R18,R12
	movw R16,R10
	xcall _cstrcmpx
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L7
X2:
	.dbline 166
;    //if (name != NULL && strcmp(productCode, name) == 0)
;       return TRUE;
	ldi R16,1
	xjmp L4
L7:
	.dbline 168
;    else
;       return FALSE;
	clr R16
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r productCode 10 pkc
	.dbsym r part 20 c
	.dbsym r name 12 pc
	.dbend
	.dbfunc e startUpgrade _startUpgrade fV
	.dbstruct 0 40 uphdr
	.dbfield 0 name A[16:16]c
	.dbfield 16 partnum c
	.dbfield 17 spare c
	.dbfield 18 version A[2:2]c
	.dbfield 20 compat A[4:4]c
	.dbfield 24 date A[4:4]c
	.dbfield 28 length A[4:4]c
	.dbfield 32 target A[4:4]c
	.dbfield 36 dcrc A[2:2]c
	.dbfield 38 hcrc A[2:2]c
	.dbend
;         partix -> R12
;         header -> R10,R11
;    requestType -> R14
;           data -> y+20
;            len -> y+18
;            msg -> y+16
;           dest -> <dead>
;         source -> y+12
	.even
_startUpgrade::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,2
	.dbline -1
	.dbline 176
; }
; 
; /**
;  *  verify software upgrade
;  */
; void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                   unsigned int len, unsigned char *data)
; {
	.dbline 182
;    // what type of upgrade is being requested?
;    unsigned char requestType;
;    // partition index
;    unsigned char partix;
;    // structure to interpret the data
;    UploadHeader *header = (UploadHeader *) data; 
	ldd R10,y+20
	ldd R11,y+21
	.dbline 185
;    
;    // verify that this is the correct message
;    if (msg != CANMSG_START_UPGRADE)
	ldd R24,y+16
	cpi R24,64
	breq L10
X3:
	.dbline 186
;       return;
	xjmp L9
L10:
	.dbline 189
;       
;    // make sure the message is the right length
;    if (len != UPLOAD_HEADER_LEN)
	ldd R24,y+18
	ldd R25,y+19
	cpi R24,40
	ldi R30,0
	cpc R25,R30
	breq L12
X4:
	.dbline 190
;    {
	.dbline 191
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	ldd R18,y+16
	ori R18,128
	ldd R16,y+12
	xcall _sendCanErrorMessage
	.dbline 192
;       return;
	xjmp L9
L12:
	.dbline 196
;    }
;    
;    // extract the upgrade type from the message 
;    requestType = header->partnum;
	movw R30,R10
	ldd R14,z+16
	.dbline 197
;    partix = findPartition(requestType);
	mov R16,R14
	clr R17
	xcall _findPartition
	mov R12,R16
	.dbline 200
;    
;    // record the relevant partition info if found
;    if (partix < PARTABLE_SIZE)
	cpi R16,8
	brsh L14
X5:
	.dbline 201
;    {
	.dbline 202
;       partitionInfo.partNum   = requestType;
	mov R2,R14
	clr R3
	sts _partitionInfo+1,R3
	sts _partitionInfo,R2
	.dbline 203
;       partitionInfo.firstPage = getPartitionStart(partix);
	xcall _getPartitionStart
	sts _partitionInfo+2+1,R17
	sts _partitionInfo+2,R16
	.dbline 204
;       partitionInfo.pageCount = getPartitionSize(partix);
	mov R16,R12
	xcall _getPartitionSize
	movw R12,R16
	sts _partitionInfo+4+1,R13
	sts _partitionInfo+4,R12
	.dbline 205
;    }
	xjmp L15
L14:
	.dbline 209
;       
;    // otherwise boot loader does not support this upgrade type
;    else
;    {
	.dbline 210
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_UPGRADE);
	ldi R24,18
	std y+0,R24
	ldd R18,y+16
	ori R18,128
	ldd R16,y+12
	xcall _sendCanErrorMessage
	.dbline 211
;       return;
	xjmp L9
L15:
	.dbline 215
;    }
;    
;    // make sure the product type is correct
;    if (!isCompatibleProduct(data, requestType))
	mov R18,R14
	ldd R16,y+20
	ldd R17,y+21
	xcall _isCompatibleProduct
	mov R12,R16
	tst R16
	brne L18
X6:
	.dbline 216
;    {
	.dbline 217
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_PRODUCT);
	ldi R24,17
	std y+0,R24
	ldd R18,y+16
	ori R18,128
	ldd R16,y+12
	xcall _sendCanErrorMessage
	.dbline 218
;       return;
	xjmp L9
L18:
	.dbline 222
;    }
;       
;    // save the info about this upgrade
;    memcpy(&uploadHeader, data, UPLOAD_HEADER_LEN);
	ldi R24,40
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+20
	ldd R19,y+21
	ldi R16,<_uploadHeader
	ldi R17,>_uploadHeader
	xcall _memcpy
	.dbline 223
;    upgradeInfo.length   = readUlong(header->length);
	movw R16,R10
	subi R16,228  ; offset = 28
	sbci R17,255
	xcall _readUlong
	sts _upgradeInfo+1,R17
	sts _upgradeInfo,R16
	sts _upgradeInfo+2+1,R19
	sts _upgradeInfo+2,R18
	.dbline 224
;    upgradeInfo.start    = partitionInfo.firstPage * UPG_PAGE_SIZE;
	lds R2,_partitionInfo+2
	lds R3,_partitionInfo+2+1
	clr R4
	clr R5
	ldi R20,0
	ldi R21,1
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32u
	sts _upgradeInfo+4+1,R17
	sts _upgradeInfo+4,R16
	sts _upgradeInfo+4+2+1,R19
	sts _upgradeInfo+4+2,R18
	.dbline 225
;    upgradeInfo.pages    = (upgradeInfo.length + UPG_PAGE_SIZE - 1) / UPG_PAGE_SIZE;   
	ldi R20,0
	ldi R21,1
	ldi R22,0
	ldi R23,0
	lds R18,_upgradeInfo+2
	lds R19,_upgradeInfo+2+1
	lds R16,_upgradeInfo
	lds R17,_upgradeInfo+1
	add R16,R20
	adc R17,R21
	adc R18,R22
	adc R19,R23
	ldi R20,1
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sub R16,R20
	sbc R17,R21
	sbc R18,R22
	sbc R19,R23
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall lsr32
	sts _upgradeInfo+8+1,R17
	sts _upgradeInfo+8,R16
	.dbline 226
;    upgradeInfo.crc      = readUint(header->dcrc);
	movw R16,R10
	subi R16,220  ; offset = 36
	sbci R17,255
	xcall _readUint
	movw R10,R16
	sts _upgradeInfo+10+1,R11
	sts _upgradeInfo+10,R10
	.dbline 229
; 
;    // make sure the upgrade can fit in the partition
;    if (upgradeInfo.pages > partitionInfo.pageCount)
	lds R2,_partitionInfo+4
	lds R3,_partitionInfo+4+1
	lds R4,_upgradeInfo+8
	lds R5,_upgradeInfo+8+1
	cp R2,R4
	cpc R3,R5
	brsh L24
X7:
	.dbline 230
;    {
	.dbline 231
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_FILESIZE);
	ldi R24,23
	std y+0,R24
	ldd R18,y+16
	ori R18,128
	ldd R16,y+12
	xcall _sendCanErrorMessage
	.dbline 232
;       return;
	xjmp L9
L24:
	.dbline 236
;    } 
;    
;    // for software load, start a new upgrade by erasing the last flash page
;    if (requestType == PROGRAM_PARTITION)
	tst R14
	brne L28
X8:
	.dbline 237
;    {
	.dbline 238
;       flashErasePage(PROGRAM_SIGNATURE);
	ldi R16,474
	ldi R17,1
	xcall _flashErasePage
	.dbline 239
;    }
L28:
	.dbline 241
; 
;    upgradeState = USTATE_UPGRADING;
	ldi R24,4
	sts _upgradeState,R24
	.dbline 242
;    canAddRxAddress(CAN_UPGRADE_ADDR);
	ldi R16,62
	xcall _canAddRxAddress
	.dbline 243
;    sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CANRESP_OK);
	clr R2
	std y+0,R2
	ldd R18,y+16
	ori R18,128
	ldd R16,y+12
	xcall _sendCanErrorMessage
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r partix 12 c
	.dbsym r header 10 pS[uphdr]
	.dbsym r requestType 14 c
	.dbsym l data 20 pc
	.dbsym l len 18 i
	.dbsym l msg 16 c
	.dbsym l dest 14 c
	.dbsym l source 12 c
	.dbend
	.dbfunc e upgradePage _upgradePage fV
	.dbstruct 0 4 pghdr
	.dbfield 0 rc c
	.dbfield 1 partnum c
	.dbfield 2 pagenum A[2:2]c
	.dbend
	.dbstruct 0 192 pkey
	.dbfield 0 hardwareCode A[32:32]c
	.dbfield 32 serialNumber A[32:32]c
	.dbfield 64 productCode A[32:32]c
	.dbfield 96 productInfo A[32:32]c
	.dbfield 128 issueDate A[32:32]c
	.dbfield 160 installKey A[32:32]c
	.dbend
;     productKey -> R10,R11
;    requestType -> R10
;         header -> R20,R21
;           page -> R12,R13
;           data -> R22,R23
;            len -> R14,R15
;            msg -> y+19
;           dest -> <dead>
;         source -> y+15
	.even
_upgradePage::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,5
	ldd R14,y+21
	ldd R15,y+22
	ldd R22,y+23
	ldd R23,y+24
	.dbline -1
	.dbline 251
; }
; 
; /**
;  *  upgrade a page of software
;  */
; void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
;                  unsigned int len, unsigned char *data)
; {
	.dbline 257
;    // what page to write
;    unsigned int page;
;    // what code we are updating
;    unsigned char requestType;
;    // structure to interpret the data
;    PageHeader *header = (PageHeader *) data; 
	movw R20,R22
	.dbline 260
;    
;    // verify that this is the correct message
;    if (msg != CANMSG_UPGRADE_PAGE)
	ldd R24,y+19
	cpi R24,65
	breq L31
X9:
	.dbline 261
;       return;
	xjmp L30
L31:
	.dbline 264
; 
;    // make sure the message is long enough
;    if (len <= PAGE_HEADER_LEN)
	ldi R24,4
	ldi R25,0
	cp R24,R14
	cpc R25,R15
	brlo L33
X10:
	.dbline 265
;    {
	.dbline 266
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	ldd R18,y+19
	ori R18,128
	ldd R16,y+15
	xcall _sendCanErrorMessage
	.dbline 267
;       return;
	xjmp L30
L33:
	.dbline 271
;    }
;    
;    // get the info from the message
;    requestType = header->partnum;
	movw R30,R20
	ldd R10,z+1
	.dbline 272
;    page = readUint(header->pagenum);
	movw R16,R30
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _readUint
	movw R12,R16
	.dbline 274
;    
;    if ((requestType  != partitionInfo.partNum) ||
	lds R2,_partitionInfo
	lds R3,_partitionInfo+1
	mov R4,R10
	clr R5
	cp R4,R2
	cpc R5,R3
	brne L37
X11:
	lds R24,_upgradeState
	cpi R24,4
	breq L35
X12:
L37:
	.dbline 276
;        (upgradeState != USTATE_UPGRADING))
;    { 
	.dbline 277
;       canReply(source, msg, PAGE_HEADER_LEN, data, CAN_INVALID_STATE);
	ldi R24,19
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,4
	std y+0,R24
	ldd R18,y+19
	ldd R16,y+15
	xcall _canReply
	.dbline 278
;       return;
	xjmp L30
L35:
	.dbline 282
;    }
; 
;    // make sure the page is in range
;    if (page > upgradeInfo.pages)
	lds R2,_upgradeInfo+8
	lds R3,_upgradeInfo+8+1
	cp R2,R12
	cpc R3,R13
	brsh L38
X13:
	.dbline 283
;    {
	.dbline 284
;       canReply(source, msg, PAGE_HEADER_LEN, data, CAN_INVALID_PAGE);
	ldi R24,21
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,4
	std y+0,R24
	ldd R18,y+19
	ldd R16,y+15
	xcall _canReply
	.dbline 285
;       return;
	xjmp L30
L38:
	.dbline 289
;    }
;    
;    // do security check on key upload
;    if (partitionInfo.partNum == PRODUCT_PARTITION)
	lds R24,_partitionInfo
	lds R25,_partitionInfo+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	breq X19
	xjmp L41
X19:
X14:
	.dbline 290
;    {
	.dbline 291
;       ProductKey *productKey = (ProductKey *) &data[PAGE_HEADER_LEN];
	movw R24,R22
	adiw R24,4
	movw R10,R24
	.dbline 295
;       
;       // only check if there is a product code or signature provided
;       // otherwise, we are just removing the key (no need for check)  
;       if (isprint(productKey->productCode[0]) ||
	movw R30,R24
	subi R30,192  ; addi 64
	sbci R31,255
	ldd R16,z+0
	xcall _isprint
	tst R16
	brne L45
X15:
	movw R30,R10
	subi R30,96  ; addi 160
	sbci R31,255
	ldd R16,z+0
	xcall _isprint
	mov R20,R16
	tst R16
	breq L43
X16:
L45:
	.dbline 297
;           isprint(productKey->installKey[0]))
;       {
	.dbline 300
;          // reject the upgrade if serial number and key don't match
;          // but always accept if productCode field is empty 
;          if (cstrcmpx(getSerialNumber(), productKey->serialNumber) ||
	xcall _getSerialNumber
	movw R18,R10
	subi R18,224  ; offset = 32
	sbci R19,255
	xcall _cstrcmpx
	movw R20,R16
	cpi R16,0
	cpc R16,R17
	brne L48
X17:
	movw R16,R10
	xcall _verifyInstallationKey
	mov R10,R16
	tst R16
	brne L46
X18:
L48:
	.dbline 303
; 		 //if (strcmp(getSerialNumber(), productKey->serialNumber) ||
;              !verifyInstallationKey(productKey))
;          {
	.dbline 304
;             canReply(source, msg, PAGE_HEADER_LEN, data, CAN_INVALID_KEY);
	ldi R24,24
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,4
	std y+0,R24
	ldd R18,y+19
	ldd R16,y+15
	xcall _canReply
	.dbline 305
;             reboot(FALSE);
	clr R16
	xcall _reboot
	.dbline 306
;             return;
	xjmp L30
L46:
	.dbline 308
;          }
;       }
L43:
	.dbline 309
;    }
L41:
	.dbline 312
;    
;    // now just write the page
;    flashWritePage(partitionInfo.firstPage + page,
	movw R24,R14
	sbiw R24,4
	std y+1,R25
	std y+0,R24
	movw R18,R22
	subi R18,252  ; offset = 4
	sbci R19,255
	lds R16,_partitionInfo+2
	lds R17,_partitionInfo+2+1
	add R16,R12
	adc R17,R13
	xcall _flashWritePage
	.dbline 314
;                   &data[PAGE_HEADER_LEN], len - PAGE_HEADER_LEN);
;    canReply(source, msg, PAGE_HEADER_LEN, data, CANRESP_OK);
	clr R2
	std y+4,R2
	std y+3,R23
	std y+2,R22
	ldi R24,4
	std y+0,R24
	ldd R18,y+19
	ldd R16,y+15
	xcall _canReply
	.dbline -2
L30:
	.dbline 0 ; func end
	adiw R28,5
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r productKey 10 pS[pkey]
	.dbsym r requestType 10 c
	.dbsym r header 20 pS[pghdr]
	.dbsym r page 12 i
	.dbsym r data 22 pc
	.dbsym r len 14 i
	.dbsym l msg 19 c
	.dbsym l dest 17 c
	.dbsym l source 15 c
	.dbend
	.dbfunc e getLoadCrc _getLoadCrc fi
;           page -> R12,R13
;         buffer -> y+6
;            crc -> R10,R11
;             ix -> y+2
;         length -> y+274
;          start -> y+270
	.even
_getLoadCrc::
	xcall push_arg4
	xcall push_xgsetF03C
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,10  ; offset = 262
	.dbline -1
	.dbline 321
; }
; 
; /**
;  *  read back the load and compute the crc
;  */
; unsigned int getLoadCrc(unsigned long start, unsigned long length)
; {
	.dbline 323
;    char buffer[FLASH_PAGE];
;    unsigned int crc = 0;
	clr R10
	clr R11
	.dbline 326
;    unsigned long ix;
;    
;    for (ix = 0; ix < length; ix += FLASH_PAGE)
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+2,R20
	std y+3,R21
	std y+4,R22
	std y+5,R23
	xjmp L54
L51:
	.dbline 327
;    {
	.dbline 328
;       unsigned int page = (start + ix) >> 8;
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	movw R30,R28
	subi R30,242  ; addi 270
	sbci R31,254
	ldd R16,z+0
	ldd R17,z+1
	ldd R18,z+2
	ldd R19,z+3
	add R16,R2
	adc R17,R3
	adc R18,R4
	adc R19,R5
	ldi R24,8
	ldi R25,0
	st -y,R24
	xcall lsr32
	movw R12,R16
	.dbline 329
;       flashReadPage(page, buffer);
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	xcall _flashReadPage
	.dbline 331
;          
;       if (ix + FLASH_PAGE <= length)
	ldi R20,0
	ldi R21,1
	ldi R22,0
	ldi R23,0
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	add R2,R20
	adc R3,R21
	adc R4,R22
	adc R5,R23
	movw R30,R28
	subi R30,238  ; addi 274
	sbci R31,254
	ldd R6,z+0
	ldd R7,z+1
	ldd R8,z+2
	ldd R9,z+3
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brlo L55
X20:
	.dbline 332
;          crc = getMessageCrc(buffer, FLASH_PAGE, crc);
	std y+1,R11
	std y+0,R10
	ldi R18,256
	ldi R19,1
	movw R16,R28
	subi R16,250  ; offset = 6
	sbci R17,255
	xcall _getMessageCrc
	movw R10,R16
	xjmp L56
L55:
	.dbline 334
;       else
;          crc = getMessageCrc(buffer, length - ix, crc);
	std y+1,R11
	std y+0,R10
	ldd R2,y+2
	ldd R3,y+3
	movw R30,R28
	subi R30,238  ; addi 274
	sbci R31,254
	ldd R18,z+0
	ldd R19,z+1
	sub R18,R2
	sbc R19,R3
	movw R16,R28
	subi R16,250  ; offset = 6
	sbci R17,255
	xcall _getMessageCrc
	movw R10,R16
L56:
	.dbline 336
;          
;       WDR();
	wdr
	.dbline 337
;    }
L52:
	.dbline 326
	ldi R20,0
	ldi R21,1
	ldi R22,0
	ldi R23,0
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	add R2,R20
	adc R3,R21
	adc R4,R22
	adc R5,R23
	std y+2,R2
	std y+3,R3
	std y+4,R4
	std y+5,R5
L54:
	.dbline 326
	movw R26,R28
	subi R26,238  ; addi 274
	sbci R27,254
	ld R2,x+
	ld R3,x+
	ld R4,x+
	ld R5,x
	ldd R6,y+2
	ldd R7,y+3
	ldd R8,y+4
	ldd R9,y+5
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brsh X22
	xjmp L51
X22:
X21:
	.dbline 339
;    
;    return crc;
	movw R16,R10
	.dbline -2
L50:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,10  ; offset = 262
	xcall pop_xgsetF03C
	adiw R28,4
	ret
	.dbsym r page 12 i
	.dbsym l buffer 6 A[256:256]c
	.dbsym r crc 10 i
	.dbsym l ix 2 l
	.dbsym l length 274 l
	.dbsym l start 270 l
	.dbend
	.dbfunc e verifyUpgrade _verifyUpgrade fV
	.dbstruct 0 2 vhdr
	.dbfield 0 rc c
	.dbfield 1 partnum c
	.dbend
;             ix -> y+5
;         header -> R14,R15
;            crc -> R22,R23
;    requestType -> R14
;           data -> R12,R13
;            len -> y+23
;            msg -> R20
;           dest -> <dead>
;         source -> R10
	.even
_verifyUpgrade::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R10,R16
	sbiw R28,9
	ldd R20,y+21
	ldd R12,y+25
	ldd R13,y+26
	.dbline -1
	.dbline 347
; }
; 
; /**
;  *  verify software upgrade
;  */
; void verifyUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
;                    unsigned int len, unsigned char *data)
; {
	.dbline 352
;    // the upgrade type from the message
;    unsigned char requestType;
; 
;    // crc for the code in flash
;    unsigned int crc = 0;
	clr R22
	clr R23
	.dbline 355
;    
;    // loop counter for address
;    unsigned long ix = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+5,R24
	std y+6,R25
	std y+7,R26
	std y+8,R27
	.dbline 358
; 
;    // structure to interpret the data
;    VerifyHeader *header = (VerifyHeader *) data; 
	movw R14,R12
	.dbline 361
; 
;    // verify that this is the correct message
;    if (msg != CANMSG_VERIFY_UPGRADE)
	cpi R20,66
	breq L58
X23:
	.dbline 362
;       return;
	xjmp L57
L58:
	.dbline 365
; 
;    // make sure the message is long enough
;    if (len < VERIFY_HEADER_LEN)
	ldd R24,y+23
	ldd R25,y+24
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brsh L60
X24:
	.dbline 366
;    {
	.dbline 367
;       sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	mov R18,R20
	ori R18,128
	mov R16,R10
	xcall _sendCanErrorMessage
	.dbline 368
;       return;
	xjmp L57
L60:
	.dbline 372
;    }
; 
;    // get the info from the message
;    requestType = header->partnum;
	movw R30,R14
	ldd R14,z+1
	.dbline 375
;   
;    // make sure we are actually upgrading this code
;    if ((requestType != partitionInfo.partNum) ||
	lds R2,_partitionInfo
	lds R3,_partitionInfo+1
	mov R4,R14
	clr R5
	cp R4,R2
	cpc R5,R3
	brne L64
X25:
	lds R24,_upgradeState
	cpi R24,4
	breq L62
X26:
L64:
	.dbline 377
;        (upgradeState != USTATE_UPGRADING))
;    { 
	.dbline 378
;       canReply(source, msg, VERIFY_HEADER_LEN, data, CAN_INVALID_STATE);
	ldi R24,19
	std y+4,R24
	std y+3,R13
	std y+2,R12
	ldi R24,2
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _canReply
	.dbline 379
;       return;
	xjmp L57
L62:
	.dbline 383
;    }
;    
;    // read back the flash and compute the CRC
;    crc = getLoadCrc(upgradeInfo.start, upgradeInfo.length);
	lds R4,_upgradeInfo+2
	lds R5,_upgradeInfo+2+1
	lds R2,_upgradeInfo
	lds R3,_upgradeInfo+1
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_upgradeInfo+4+2
	lds R19,_upgradeInfo+4+2+1
	lds R16,_upgradeInfo+4
	lds R17,_upgradeInfo+4+1
	xcall _getLoadCrc
	movw R22,R16
	.dbline 386
;    
;    // if crc is bad, notify the sender
;    if (crc != upgradeInfo.crc)
	lds R2,_upgradeInfo+10
	lds R3,_upgradeInfo+10+1
	cp R16,R2
	cpc R17,R3
	breq L66
X27:
	.dbline 387
;    {
	.dbline 388
;       canReply(source, msg, VERIFY_HEADER_LEN, data, CAN_INVALID_CRC);
	ldi R24,22
	std y+4,R24
	std y+3,R13
	std y+2,R12
	ldi R24,2
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _canReply
	.dbline 389
;       return;
	xjmp L57
L66:
	.dbline 393
;    }
;    
;    // for the program partition, write the header to flash
;    if (requestType == UTYPE_MAIN_SW)
	tst R14
	brne L69
X28:
	.dbline 394
;    {
	.dbline 396
;       // write the upload header to flash so we know we have a good load
;       flashWritePage(PROGRAM_SIGNATURE, uploadHeader, UPLOAD_HEADER_LEN);
	ldi R24,40
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,<_uploadHeader
	ldi R19,>_uploadHeader
	ldi R16,474
	ldi R17,1
	xcall _flashWritePage
	.dbline 397
;    }
L69:
	.dbline 399
;    
;    upgradeState = USTATE_VERIFIED;
	ldi R24,8
	sts _upgradeState,R24
	.dbline 400
;    canRemoveRxAddress(CAN_UPGRADE_ADDR);
	ldi R16,62
	xcall _canRemoveRxAddress
	.dbline 401
;    canReply(source, msg, VERIFY_HEADER_LEN, data, CANRESP_OK);
	clr R2
	std y+4,R2
	std y+3,R13
	std y+2,R12
	ldi R24,2
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _canReply
	.dbline -2
L57:
	.dbline 0 ; func end
	adiw R28,9
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym l ix 5 l
	.dbsym r header 14 pS[vhdr]
	.dbsym r crc 22 i
	.dbsym r requestType 14 c
	.dbsym r data 12 pc
	.dbsym l len 23 i
	.dbsym r msg 20 c
	.dbsym l dest 19 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rebootApp _rebootApp fV
;           data -> y+13
;            len -> <dead>
;            msg -> R20
;           dest -> <dead>
;         source -> R10
	.even
_rebootApp::
	st -y,r19
	st -y,r18
	st -y,R10
	st -y,R20
	mov R10,R16
	sbiw R28,5
	ldd R20,y+9
	.dbline -1
	.dbline 409
; }
; 
; /**
;  *  reboot the application
;  */
; void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
;                unsigned int len, unsigned char *data)
; {
	.dbline 411
;    // verify that this is the correct message
;    if (msg != CANMSG_REBOOT)
	cpi R20,67
	breq L72
X29:
	.dbline 412
;       return;
	xjmp L71
L72:
	.dbline 415
;       
;    // just send an acknowledgement and reboot   
;    canReply(source, msg, 1, data, CANRESP_OK);
	clr R2
	std y+4,R2
	ldd R0,y+13
	ldd R1,y+14
	std y+3,R1
	std y+2,R0
	ldi R24,1
	std y+0,R24
	mov R18,R20
	mov R16,R10
	xcall _canReply
	.dbline 421
; 
; //Ali-Rem   PORTB |= 0x08;
; //Ali-Rem   PORTB &= ~0x02;
; //Ali-Rem   PORTB &= ~0x04;
;    
;    reboot(FALSE);
	clr R16
	xcall _reboot
	.dbline -2
L71:
	.dbline 0 ; func end
	adiw R28,5
	ld R20,y+
	ld R10,y+
	adiw R28,2
	ret
	.dbsym l data 13 pc
	.dbsym l len 11 i
	.dbsym r msg 20 c
	.dbsym l dest 7 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e isCurrentLoadValid _isCurrentLoadValid fc
;         buffer -> y+0
	.even
_isCurrentLoadValid::
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,4  ; offset = 256
	.dbline -1
	.dbline 428
; }
; 
; /**
;  *  return TRUE if current load is valid
;  */
; boolean isCurrentLoadValid(void)
; {
	.dbline 430
;    char buffer[FLASH_PAGE];
;    flashReadPage(PROGRAM_SIGNATURE, buffer);
	movw R18,R28
	ldi R16,474
	ldi R17,1
	xcall _flashReadPage
	.dbline 431
;    return isCompatibleProduct(buffer, PROGRAM_PARTITION);
	clr R18
	movw R16,R28
	xcall _isCompatibleProduct
	.dbline -2
L74:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,4  ; offset = 256
	ret
	.dbsym l buffer 0 A[256:256]c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\upgrade.c
_partitionInfo:
	.blkb 6
	.dbstruct 0 6 .2
	.dbfield 0 partNum i
	.dbfield 2 firstPage i
	.dbfield 4 pageCount i
	.dbend
	.dbsym s partitionInfo _partitionInfo S[.2]
_upgradeInfo:
	.blkb 12
	.dbstruct 0 12 .1
	.dbfield 0 length l
	.dbfield 4 start l
	.dbfield 8 pages i
	.dbfield 10 crc i
	.dbend
	.dbsym s upgradeInfo _upgradeInfo S[.1]
_uploadHeader:
	.blkb 40
	.dbsym s uploadHeader _uploadHeader A[40:40]c
; } 
; 
