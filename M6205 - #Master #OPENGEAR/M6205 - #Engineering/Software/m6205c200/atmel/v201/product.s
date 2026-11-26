	.module product.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
_supplierName:
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbsym s supplierName _supplierName pc
_productType:
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbsym s productType _productType pc
_cardDescriptor:
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbsym s cardDescriptor _cardDescriptor pc
_mibBaseOid:
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbsym s mibBaseOid _mibBaseOid pc
_upgradesAllowed:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbsym s upgradesAllowed _upgradesAllowed c
_ptabOk:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbsym s ptabOk _ptabOk c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
	.dbfunc e readFlashBytes _readFlashBytes fV
;           addr -> R14,R15
;       saveSREG -> R10
;      saveRAMPZ -> R12
;           size -> <dead>
;         offset -> y+6
;           page -> R18,R19
;           dest -> R16,R17
	.even
_readFlashBytes::
	xcall push_xgset00FC
	.dbline -1
	.dbline 127
; // Filename: product.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
; //                                                                          
; // Description:
; //      Functions to identify module type and supported upgrade types.
; 
; 
; #include <iocan128v.h>
; #include <macros.h>
; #include <ctype.h>
; #include <string.h>
; 
; #include "Ross Video/product.h"
; 
; // page containing base product info and partition table
; #define BPI_PAGE           0x1DF
; 
; // size of the partition table
; #define PARTABLE_OFFSET    128
; #define PARTABLE_MAGIC    0xAB1987CD // magic tag denoting header
; 
; // length of fields in the product info table
; #define BPI_SUPPLIER_LEN   32
; #define BPI_FIELD_LEN      16
; #define BPI_DESCRIPTOR_LEN 32
; 
; // offset from partition base address to fields in the product info table
; #define BPI_SUPPLIER_LOC    0
; #define BPI_HARDWARE_LOC   32
; #define BPI_SERIALNUM_LOC  48   
; #define BPI_PRODUCT_LOC    64   
; 
; // length of fields in the OEM info table
; #define OEM_SUPPLIER_LEN   32
; #define OEM_FIELD_LEN      16
; #define OEM_SNMPBASE_LEN   32
; 
; // offset from partition base address to fields in the OEM info table
; #define OEM_SUPPLIER_LOC    0   // OEM supplier - 32 bytes at 0   
; #define OEM_BPITYPE_LOC    32   // matching product type - 16 bytes at 32
; #define OEM_PRODUCT_LOC    48   // OEM product name - 16 bytes at 48
; #define OEM_SNMPBASE_LOC   64   // OEM SNMP base - 32 bytes at 64
; 
; // offset from partition base address to fields in the product key table
; #define KEY_PRODUCT_LOC    32
; 
; // empty string to be used for undefined quantities
; #define EMPTY_STRING ""
; 
; // string to be used for undefined serial number
; #define NO_SERIAL_NUMBER "n/a"
; 
; // partition table header (16 bytes)
; typedef struct ptab
; {
;    uint32 magic;        // boot loader / ptable version
;    uint16 version;      // boot loader / ptable version
;    uint16 bpiPage;      // where to find base product info
;    uint16 keyPage;      // where to find product key info
;    uint16 oemPage;      // where to find oem product info
;    uint16 ptabOffset;   // offset to first partition table entry
;    uint16 ptabSize;     // number of entries in partition table
; } PartitionTableHeader;
; 
; // pointers to the base product info in ROM
; static char* supplierName   = EMPTY_STRING;
; static char* productType    = EMPTY_STRING;
; static char* cardDescriptor = EMPTY_STRING;
; static char* mibBaseOid     = EMPTY_STRING;
; 
; // what kind of upgrades to accept
; static uint8 upgradesAllowed = MAIN_SOFTWARE;
; 
; // flag to indicate if partition table header is valid
; static boolean ptabOk = FALSE;
; 
; // place to store the partition table header
; static PartitionTableHeader ptabHeader;
; 
; /**
;  *  \fn     readFlashBytes(void* dest, uint16 page, uint16 offset, uint16 size)
;  *  \brief  read some bytes from flash into RAM
;  *  \param  dest - pointer to RAM structure where bytes are to be copied 
;  *  \param  page - flash page to read 
;  *  \param  offset - data offset from start of page 
;  *  \param  size - number of bytes to read 
;  *  \return void
;  */
; void readFlashBytes(void* dest, uint16 page, uint16 offset, uint16 size)
; {
	.dbline 128
;    if (dest != NULL)
	cpi R16,0
	cpc R16,R17
	breq L3
X0:
	.dbline 129
;    {
	.dbline 130
;       uint8  saveRAMPZ = RAMPZ;
	in R12,0x3b
	.dbline 131
;       uint8  saveSREG  = SREG;
	in R10,0x3f
	.dbline 132
;       uint16 addr = (page << 8) + offset;
	movw R14,R18
	mov R15,R14
	clr R14
	ldd R0,y+6
	ldd R1,y+7
	add R14,R0
	adc R15,R1
	.dbline 135
;       // must disable interrupts while RAMPZ is changed
;       // otherwise interrupt may access the wrong page of flash
;       CLI();
	cli
	.dbline 136
;       RAMPZ = (page >> 8) & 0x01;
	movw R24,R18
	mov R24,R25
	clr R25
	andi R24,1
	andi R25,0
	out 0x3b,R24
	.dbline 139
; //      cmemcpyx(dest, (char*) addr, size);
; //      memcpyx(dest, (char*) addr, size);
;       RAMPZ = saveRAMPZ;
	out 0x3b,R12
	.dbline 140
;       SREG  = saveSREG;
	out 0x3f,R10
	.dbline 141
;    }
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r addr 14 i
	.dbsym r saveSREG 10 c
	.dbsym r saveRAMPZ 12 c
	.dbsym l size 8 i
	.dbsym l offset 6 i
	.dbsym r page 18 i
	.dbsym r dest 16 pV
	.dbend
	.dbfunc e readFlashString _readFlashString fV
;           last -> R22,R23
;             ix -> R20,R21
;           size -> R20,R21
;         offset -> <dead>
;           page -> <dead>
;           dest -> R10,R11
	.even
_readFlashString::
	st -y,r19
	st -y,r18
	xcall push_xgsetF00C
	movw R10,R16
	ldd R20,y+10
	ldd R21,y+11
	.dbline -1
	.dbline 155
; }
; 
; /**
;  *  \fn     readFlashString(char* dest, uint16 page, uint16 offset, uint16 size)
;  *  \brief  Read an ascii string from flash into RAM
;  *          The first non-prinatble character is replaced with \0.
;  *  \param  dest - location to copy the string 
;  *  \param  page - flash page to read 
;  *  \param  offset - data offset from start of page 
;  *  \param  size - maximum number of bytes to read 
;  *  \return void
;  */
; void readFlashString(char* dest, uint16 page, uint16 offset, uint16 size)
; {
	.dbline 156
;    if (dest != NULL && size > 0)
	tst R10
	brne X1
	tst R11
	breq L6
X1:
	cpi R20,0
	cpc R20,R21
	breq L6
X2:
	.dbline 157
;    {
	.dbline 159
;       uint16 ix;
;       uint16 last = size - 1;
	movw R22,R20
	subi R22,1
	sbci R23,0
	.dbline 162
;       
; //      readFlashBytes(dest, page, offset, size);
;       for (ix = 0; ix < last; ix++)
	clr R20
	clr R21
	xjmp L11
L8:
	.dbline 163
;       {
	.dbline 164
;          if (!isprint(dest[ix]))
	movw R30,R20
	add R30,R10
	adc R31,R11
	ldd R16,z+0
	clr R17
	xcall _isprint
	cpi R16,0
	cpc R16,R17
	brne L12
X3:
	.dbline 165
;             break;
	xjmp L10
L12:
	.dbline 166
;       }
L9:
	.dbline 162
	subi R20,255  ; offset = 1
	sbci R21,255
L11:
	.dbline 162
	cp R20,R22
	cpc R21,R23
	brlo L8
X4:
L10:
	.dbline 168
;       
;       dest[ix] = 0;
	movw R30,R20
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline 169
;    }
L6:
	.dbline -2
L5:
	.dbline 0 ; func end
	xcall pop_xgsetF00C
	adiw R28,2
	ret
	.dbsym r last 22 i
	.dbsym r ix 20 i
	.dbsym r size 20 i
	.dbsym l offset 8 i
	.dbsym l page 6 i
	.dbsym r dest 10 pc
	.dbend
	.dbfunc e copyConstString _copyConstString fpc
;            len -> R12
;         source -> R20,R21
;           dest -> R10,R11
	.even
_copyConstString::
	xcall push_xgset303C
	movw R20,R18
	movw R10,R16
	sbiw R28,2
	ldd R12,y+8
	.dbline -1
	.dbline 184
; }
; 
; /**
;  *  \fn     char* copyConstString(char* dest, const char* source, uint16 len)
;  *  \brief  copies a const string to a buffer in RAM with argument checking.
;  *          If source is NULL, uses empty string.
;  *          If dest is NULL, does not copy.
;  *          Copies up to (len - 1) characters
;  *  \param  dest - where to write the string
;  *  \param  source - const string to be copied
;  *  \param  len - max length to be copied (including terminating zero)
;  *  \return pointer to dest
;  */
; char* copyConstString(char* dest, char* source, uint8 len)
; {
	.dbline 185
;    if (dest != NULL && len > 0)
	tst R10
	brne X5
	tst R11
	breq L15
X5:
	ldi R24,0
	cp R24,R12
	brsh L15
X6:
	.dbline 186
;    {
	.dbline 187
;       if (source == NULL)
	cpi R20,0
	cpc R20,R21
	brne L17
X7:
	.dbline 188
;          source = EMPTY_STRING;
	ldi R20,<L1
	ldi R21,>L1
L17:
	.dbline 191
;       
; //      cstrncpy(dest, source, len);
;       strncpy(dest, source, len);
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	movw R16,R10
	xcall _strncpy
	.dbline 192
;       dest[len - 1] = 0;
	mov R30,R12
	clr R31
	sbiw R30,1
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline 193
;    }
L15:
	.dbline 195
;    
;    return dest;
	movw R16,R10
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset303C
	.dbsym r len 12 c
	.dbsym r source 20 pc
	.dbsym r dest 10 pc
	.dbend
	.dbfunc e readSupplierName _readSupplierName fpc
	.dbstruct 0 16 ptab
	.dbfield 0 magic l
	.dbfield 4 version i
	.dbfield 6 bpiPage i
	.dbfield 8 keyPage i
	.dbfield 10 oemPage i
	.dbfield 12 ptabOffset i
	.dbfield 14 ptabSize i
	.dbend
;          phead -> R20,R21
;         buffer -> R10,R11
	.even
_readSupplierName::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 202
; }
; 
; /**
;  *  read the supplier name into the buffer provided
;  */
; char* readSupplierName(char* buffer, PartitionTableHeader *phead)
; {
	.dbline 204
;    // read the value from the oemPage first, default from bpiPage
;    readFlashString(buffer, phead->oemPage, OEM_SUPPLIER_LOC, BPI_SUPPLIER_LEN);
	ldi R24,32
	ldi R25,0
	std y+3,R25
	std y+2,R24
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R30,R20
	ldd R18,z+10
	ldd R19,z+11
	movw R16,R10
	xcall _readFlashString
	.dbline 205
;    if (*buffer == 0)
	movw R30,R10
	ldd R2,z+0
	tst R2
	brne L20
X8:
	.dbline 206
;       readFlashString(buffer, phead->bpiPage, BPI_SUPPLIER_LOC, BPI_SUPPLIER_LEN);
	ldi R24,32
	ldi R25,0
	std y+3,R25
	std y+2,R24
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R30,R20
	ldd R18,z+6
	ldd R19,z+7
	movw R16,R10
	xcall _readFlashString
L20:
	.dbline 207
;    return buffer;
	movw R16,R10
	.dbline -2
L19:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r phead 20 pS[ptab]
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getSupplierName _getSupplierName fpc
;         buffer -> R10,R11
	.even
_getSupplierName::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 218
; }
; 
; /**
;  *  \fn     char* getSupplierName(char* buffer)
;  *  \brief  return the name of the supplier
;  *  \param  buffer - character array to hold the name
;  *                   length >= BPI_SUPPLIER_LEN
;  *  \return pointer to buffer 
;  */
; char* getSupplierName(char* buffer)
; {
	.dbline 219
;    if (ptabOk)
	lds R2,_ptabOk
	tst R2
	breq L23
X9:
	.dbline 220
;       return readSupplierName(buffer, &ptabHeader);
	ldi R18,<_ptabHeader
	ldi R19,>_ptabHeader
	movw R16,R10
	xcall _readSupplierName
	xjmp L22
L23:
	.dbline 222
;    else
;       return copyConstString(buffer, supplierName, BPI_SUPPLIER_LEN);
	ldi R24,32
	std y+0,R24
	lds R18,_supplierName
	lds R19,_supplierName+1
	movw R16,R10
	xcall _copyConstString
	.dbline -2
L22:
	.dbline 0 ; func end
	adiw R28,1
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readHardwareType _readHardwareType fpc
;          phead -> R20,R21
;         buffer -> R10,R11
	.even
_readHardwareType::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 229
; }
; 
; /**
;  *  read the hardware product type into the buffer provided
;  */
; char* readHardwareType(char* buffer, PartitionTableHeader *phead)
; {
	.dbline 230
;    readFlashString(buffer, phead->bpiPage, BPI_HARDWARE_LOC, BPI_FIELD_LEN);
	ldi R24,16
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,32
	std y+1,R25
	std y+0,R24
	movw R30,R20
	ldd R18,z+6
	ldd R19,z+7
	movw R16,R10
	xcall _readFlashString
	.dbline 231
;    return buffer;
	movw R16,R10
	.dbline -2
L25:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r phead 20 pS[ptab]
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getHardwareType _getHardwareType fpc
;         buffer -> R10,R11
	.even
_getHardwareType::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 236
; }
; 
; /** return the name of the hardware */
; char* getHardwareType(char* buffer)
; {
	.dbline 237
;    if (ptabOk)
	lds R2,_ptabOk
	tst R2
	breq L27
X10:
	.dbline 238
;       return readHardwareType(buffer, &ptabHeader);
	ldi R18,<_ptabHeader
	ldi R19,>_ptabHeader
	movw R16,R10
	xcall _readHardwareType
	xjmp L26
L27:
	.dbline 240
;    else
;       return getProductType(buffer);
	movw R16,R10
	xcall _getProductType
	.dbline -2
L26:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readProductType _readProductType fpc
;          phead -> R20,R21
;         buffer -> R10,R11
	.even
_readProductType::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 247
; }
; 
; /**
;  *  read the product type into the buffer provided
;  */
; char* readProductType(char* buffer, PartitionTableHeader *phead)
; {
	.dbline 249
;    // read the value from the keyPage first, default from bpipage
;    readFlashString(buffer, phead->keyPage, KEY_PRODUCT_LOC, BPI_FIELD_LEN);
	ldi R24,16
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,32
	std y+1,R25
	std y+0,R24
	movw R30,R20
	ldd R18,z+8
	ldd R19,z+9
	movw R16,R10
	xcall _readFlashString
	.dbline 250
;    if (*buffer == 0)
	movw R30,R10
	ldd R2,z+0
	tst R2
	brne L30
X11:
	.dbline 251
;       readFlashString(buffer, phead->bpiPage, BPI_PRODUCT_LOC, BPI_FIELD_LEN);
	ldi R24,16
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,64
	std y+1,R25
	std y+0,R24
	movw R30,R20
	ldd R18,z+6
	ldd R19,z+7
	movw R16,R10
	xcall _readFlashString
L30:
	.dbline 252
;    return buffer;
	movw R16,R10
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r phead 20 pS[ptab]
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getProductType _getProductType fpc
;         buffer -> R10,R11
	.even
_getProductType::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 257
; }
; 
; /** return the original name of the product */
; char* getProductType(char* buffer)
; {
	.dbline 258
;    if (ptabOk)
	lds R2,_ptabOk
	tst R2
	breq L33
X12:
	.dbline 259
;       return readProductType(buffer, &ptabHeader);
	ldi R18,<_ptabHeader
	ldi R19,>_ptabHeader
	movw R16,R10
	xcall _readProductType
	xjmp L32
L33:
	.dbline 261
;    else
;       return copyConstString(buffer, productType, BPI_FIELD_LEN);
	ldi R24,16
	std y+0,R24
	lds R18,_productType
	lds R19,_productType+1
	movw R16,R10
	xcall _copyConstString
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,1
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readSerialNumber _readSerialNumber fpc
;          phead -> R20,R21
;         buffer -> R10,R11
	.even
_readSerialNumber::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 268
; }
; 
; /**
;  *  copy the serial number to the buffer provided
;  */
; char* readSerialNumber(char* buffer, PartitionTableHeader *phead)
; {
	.dbline 269
;    readFlashString(buffer, phead->bpiPage, BPI_SERIALNUM_LOC, BPI_FIELD_LEN);
	ldi R24,16
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,48
	std y+1,R25
	std y+0,R24
	movw R30,R20
	ldd R18,z+6
	ldd R19,z+7
	movw R16,R10
	xcall _readFlashString
	.dbline 270
;    return buffer;
	movw R16,R10
	.dbline -2
L35:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r phead 20 pS[ptab]
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getSerialNumber _getSerialNumber fpc
;         buffer -> R10,R11
	.even
_getSerialNumber::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 275
; }
; 
; /** return the serial number of this card */
; char* getSerialNumber(char* buffer)
; {
	.dbline 276
;    if (ptabOk)
	lds R2,_ptabOk
	tst R2
	breq L37
X13:
	.dbline 277
;       return readSerialNumber(buffer, &ptabHeader);
	ldi R18,<_ptabHeader
	ldi R19,>_ptabHeader
	movw R16,R10
	xcall _readSerialNumber
	xjmp L36
L37:
	.dbline 279
;    else
;       return copyConstString(buffer, NO_SERIAL_NUMBER, BPI_SUPPLIER_LEN);
	ldi R24,32
	std y+0,R24
	ldi R18,<L39
	ldi R19,>L39
	movw R16,R10
	xcall _copyConstString
	.dbline -2
L36:
	.dbline 0 ; func end
	adiw R28,1
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readMibBaseOid _readMibBaseOid fpc
;          phead -> R20,R21
;         buffer -> R10,R11
	.even
_readMibBaseOid::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 286
; }
; 
; /**
;  *  copy the SNMP base from the OEM area to the buffer provided
;  */
; char* readMibBaseOid(char* buffer, PartitionTableHeader *phead)
; {
	.dbline 288
;    // read the value from the oemPage first, default to product type
;    readFlashString(buffer, phead->oemPage, OEM_SNMPBASE_LOC, OEM_SNMPBASE_LEN);
	ldi R24,32
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,64
	std y+1,R25
	std y+0,R24
	movw R30,R20
	ldd R18,z+10
	ldd R19,z+11
	movw R16,R10
	xcall _readFlashString
	.dbline 289
;    return buffer;
	movw R16,R10
	.dbline -2
L40:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r phead 20 pS[ptab]
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getMibBaseOid _getMibBaseOid fpc
;         buffer -> R10,R11
	.even
_getMibBaseOid::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 294
; }
; 
; /** return the base OID for the SNMP MIB */
; char* getMibBaseOid(char* buffer)
; {
	.dbline 295
;    buffer[0] = 0;
	clr R2
	movw R30,R10
	std z+0,R2
	.dbline 298
;    
;    // read the value from the OEM area
;    if (ptabOk)
	lds R2,_ptabOk
	tst R2
	breq L42
X14:
	.dbline 299
;       readMibBaseOid(buffer, &ptabHeader);
	ldi R18,<_ptabHeader
	ldi R19,>_ptabHeader
	movw R16,R30
	xcall _readMibBaseOid
L42:
	.dbline 302
;    
;    // if nothing there, get the local value
;    if (*buffer == 0)
	movw R30,R10
	ldd R2,z+0
	tst R2
	brne L44
X15:
	.dbline 303
;       copyConstString(buffer, mibBaseOid, OEM_SNMPBASE_LEN);
	ldi R24,32
	std y+0,R24
	lds R18,_mibBaseOid
	lds R19,_mibBaseOid+1
	movw R16,R30
	xcall _copyConstString
L44:
	.dbline 305
;    
;    return buffer;
	movw R16,R10
	.dbline -2
L41:
	.dbline 0 ; func end
	adiw R28,1
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e readProductName _readProductName fpc
;          phead -> R20,R21
;         buffer -> R10,R11
	.even
_readProductName::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 312
; }
; 
; /**
;  *  read the product name to the buffer provided
;  */
; char* readProductName(char* buffer, PartitionTableHeader *phead)
; {
	.dbline 314
;    // read the value from the oemPage first, default to product type
;    readFlashString(buffer, phead->oemPage, OEM_PRODUCT_LOC, BPI_FIELD_LEN);
	ldi R24,16
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,48
	std y+1,R25
	std y+0,R24
	movw R30,R20
	ldd R18,z+10
	ldd R19,z+11
	movw R16,R10
	xcall _readFlashString
	.dbline 316
;    
;    if (*buffer == 0)
	movw R30,R10
	ldd R2,z+0
	tst R2
	brne L47
X16:
	.dbline 317
;       readProductType(buffer, phead);
	movw R18,R20
	movw R16,R30
	xcall _readProductType
L47:
	.dbline 319
; 
;    return buffer;
	movw R16,R10
	.dbline -2
L46:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r phead 20 pS[ptab]
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getProductName _getProductName fpc
;         buffer -> R10,R11
	.even
_getProductName::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 324
; }
; 
; /** return the product name to be reported */
; char* getProductName(char* buffer)
; {
	.dbline 325
;    if (ptabOk)
	lds R2,_ptabOk
	tst R2
	breq L50
X17:
	.dbline 326
;       return readProductName(buffer, &ptabHeader);
	ldi R18,<_ptabHeader
	ldi R19,>_ptabHeader
	movw R16,R10
	xcall _readProductName
	xjmp L49
L50:
	.dbline 328
;    else
;       return copyConstString(buffer, productType, BPI_FIELD_LEN);
	ldi R24,16
	std y+0,R24
	lds R18,_productType
	lds R19,_productType+1
	movw R16,R10
	xcall _copyConstString
	.dbline -2
L49:
	.dbline 0 ; func end
	adiw R28,1
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e getCardDescriptor _getCardDescriptor fpc
;         buffer -> R10,R11
	.even
_getCardDescriptor::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 333
; }
; 
; /** copy the card descriptor to a string */
; char* getCardDescriptor(char* buffer)
; {
	.dbline 334
;    return copyConstString(buffer, cardDescriptor, BPI_DESCRIPTOR_LEN); 
	ldi R24,32
	std y+0,R24
	lds R18,_cardDescriptor
	lds R19,_cardDescriptor+1
	movw R16,R10
	xcall _copyConstString
	.dbline -2
L52:
	.dbline 0 ; func end
	adiw R28,1
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e isSupportedUpgrade _isSupportedUpgrade fc
;           type -> R10
	.even
_isSupportedUpgrade::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 344
; }
; 
; /**
;  *  \fn     boolean isSupportedUpgrade(unsigned char type)
;  *  \brief  return true if the given upgrade type is supported
;  *  \param  type - upgrade type to be checked - see definitions in product.h  
;  *  \return TRUE if supported, FALSE otherwise
;  */
; boolean isSupportedUpgrade(unsigned char type)
; {
	.dbline 345
;    return ((upgradesAllowed & BIT(type)) != 0);
	ldi R16,1
	mov R17,R10
	xcall lsl8
	lds R2,_upgradesAllowed
	and R2,R16
	breq L54
X18:
	ldi R20,1
	ldi R21,0
	xjmp L55
L54:
	clr R20
	clr R21
L55:
	mov R16,R20
	.dbline -2
L53:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r type 10 c
	.dbend
	.dbfunc e setBaseProductInfo _setBaseProductInfo fV
;   upgradeTypes -> y+14
;        mibBase -> y+12
;     descriptor -> y+10
;        product -> R10,R11
;       supplier -> R12,R13
	.even
_setBaseProductInfo::
	xcall push_xgset303C
	movw R10,R18
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 364
; }
; 
; /**
;  *  \fn     setBaseProductInfo 
;  *  \brief  set the base product info - what is reported if there is 
;  *          no info stored in the card's product info area
;  *  \param  supplier - supplier name (Ross)
;  *  \param  product - original product name
;  *  \param  descriptor - what this card does
;  *  \param  mibBase - base OID for the SNMP MIB
;  *  \param  upgradeTypes - what upgrade types are supported 
;  *  \return void
;  */
; void setBaseProductInfo(char* supplier,
;                         char* product,
;                         char* descriptor,
;                         char* mibBase,
;                         uint8 upgradeTypes)
; {
	.dbline 365
;    supplierName    = supplier;
	sts _supplierName+1,R13
	sts _supplierName,R12
	.dbline 366
;    productType     = product;
	sts _productType+1,R11
	sts _productType,R10
	.dbline 367
;    cardDescriptor  = descriptor;
	ldd R0,y+10
	ldd R1,y+11
	sts _cardDescriptor+1,R1
	sts _cardDescriptor,R0
	.dbline 368
;    mibBaseOid      = mibBase;
	ldd R0,y+12
	ldd R1,y+13
	sts _mibBaseOid+1,R1
	sts _mibBaseOid,R0
	.dbline 369
;    upgradesAllowed = upgradeTypes;
	ldd R0,y+14
	sts _upgradesAllowed,R0
	.dbline 372
; 
;    // read the partition table header and see if it is valid
;    readFlashBytes(&ptabHeader, BPI_PAGE, PARTABLE_OFFSET, sizeof(ptabHeader));
	ldi R24,16
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,128
	std y+1,R25
	std y+0,R24
	ldi R18,479
	ldi R19,1
	ldi R16,<_ptabHeader
	ldi R17,>_ptabHeader
	xcall _readFlashBytes
	.dbline 373
;    ptabOk = (ptabHeader.magic == PARTABLE_MAGIC);
	ldi R24,205
	ldi R25,135
	ldi R26,25
	ldi R27,171
	lds R4,_ptabHeader+2
	lds R5,_ptabHeader+2+1
	lds R2,_ptabHeader
	lds R3,_ptabHeader+1
	cp R2,R24
	cpc R3,R25
	cpc R4,R26
	cpc R5,R27
	brne L57
X19:
	ldi R20,1
	ldi R21,0
	xjmp L58
L57:
	clr R20
	clr R21
L58:
	sts _ptabOk,R20
	.dbline -2
L56:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset303C
	.dbsym l upgradeTypes 14 c
	.dbsym l mibBase 12 pc
	.dbsym l descriptor 10 pc
	.dbsym r product 10 pc
	.dbsym r supplier 12 pc
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
_ptabHeader:
	.blkb 16
	.dbsym s ptabHeader _ptabHeader S[ptab]
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
L39:
	.blkb 4
	.area idata
	.byte 'n,47,'a,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
L1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\ROSSVI~1\product.c
; }
;                         
; 
