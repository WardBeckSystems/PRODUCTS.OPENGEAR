	.module filedownloadobj.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.c
	.area lit(rom, con, rel)
_partitions::
	.word 0
	.word 0
	.word 474
	.word 65535
	.word 10
	.word 478
	.word 1
	.word 65535
	.word 11
	.word 476
	.word 2
	.word 65535
	.word 12
	.word 475
	.word 1
	.word 65535
	.dbstruct 0 8 ptabEntry
	.dbfield 0 loadType i
	.dbfield 2 firstPage i
	.dbfield 4 pageCount i
	.dbfield 6 spare i
	.dbend
	.dbsym e partitions _partitions A[32:4]kS[ptabEntry]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.c
	.dbfunc s getStartPageOf _getStartPageOf fc
;             ix -> R20,R21
;      startPage -> R18,R19
;       loadType -> R16
	.even
_getStartPageOf:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 133
; // Filename: filedownloadobj.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:55 $                            
; //                                                                          
; // Description:
; //      External object type containing a data file.
; 
;  
; #include "params/filedownloadobj.h"
; #include "params/paramdef.h"
; #include "common/binio.h"
; #include "common/product.h"
; 
; #include <string.h>
; 
; //TODO: make them public
; // the start upload header structure
; typedef struct uphdr
; {
;    char product[16];    // product code
;    char loadType;    // load type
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
; // the file header structure
; typedef struct fileHeader
; {
;    uint8  loadType;
;    uint8  bitOrder;
;    uint16 version;
;    uint32 compat;
;    uint32 target;
;    uint16 pcount;
;    uint8  products[14 * 16];
; } FileHeader;
; 
; // structure defining a separately addressable flash partition
; typedef struct ptabEntry
; {
;    uint16 loadType;
;    uint16 firstPage;
;    uint16 pageCount;
;    uint16 spare;
; } PartitionEntry;
; 
; // program partition
; #define PROGRAM_PARTITION  0
; #define PROGRAM_START      0
; #define PROGRAM_SIZE       0x1DA
; #define PROGRAM_SIGNATURE  PROGRAM_SIZE
; 
; // Partition holding product key information
; #define PRODUCT_PARTITION  10
; #define PRODUCT_START      0x1DE
; #define PRODUCT_SIZE       1
; 
; // Partition holding OEM-specific product info
; #define OEMINFO_PARTITION  11
; #define OEMINFO_START      0x1DC
; #define OEMINFO_SIZE       2
; 
; // spare partition for use by software (not used by boot loader)
; #define SPARE_PARTITION    12
; #define SPARE_START        0x1DB
; #define SPARE_SIZE         1
; 
; #define PAGE_SIZE          256
; 
; #define NUM_FRAGS_PER_PAGE 2
; 
; #define MAX_LEN_DATA_EACH_FRAG (PAGE_SIZE / NUM_FRAGS_PER_PAGE)
; 
; 
; // defines separately writable partitions available on this card
; const PartitionEntry partitions[] =
; {
;    { PROGRAM_PARTITION, PROGRAM_START, PROGRAM_SIZE, 0xffff },
;    { PRODUCT_PARTITION, PRODUCT_START, PRODUCT_SIZE, 0xffff },
;    { OEMINFO_PARTITION, OEMINFO_START, OEMINFO_SIZE, 0xffff },
;    { SPARE_PARTITION,   SPARE_START,   SPARE_SIZE,   0xffff },
; };
; 
; #define FILE_HEADER_LEN  sizeof(FileHeader)
; 
; static UploadHeader uploaderHeader;
; 
; static boolean getStartPageOf (uint8 loadType, uint16* startPage)
; {  
	.dbline 135
;    uint16 ix;
;    for (ix = 0; ix < (sizeof(partitions)/sizeof(PartitionEntry)); ix++)
	clr R20
	clr R21
	xjmp L5
L2:
	.dbline 136
;    {
	.dbline 137
;       if (partitions[ix].loadType == loadType)
	ldi R24,<_partitions
	ldi R25,>_partitions
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	mov R4,R16
	clr R5
	cp R2,R4
	cpc R3,R5
	brne L6
X0:
	.dbline 138
; 	  {
	.dbline 139
; 	     *startPage = partitions[ix].firstPage;
	ldi R24,<_partitions+2
	ldi R25,>_partitions+2
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R18
	std z+1,R3
	std z+0,R2
	.dbline 140
; 		 return TRUE;
	ldi R16,1
	xjmp L1
L6:
	.dbline 142
; 	  }
;    }
L3:
	.dbline 135
	subi R20,255  ; offset = 1
	sbci R21,255
L5:
	.dbline 135
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brlo L2
X1:
	.dbline 143
;    return FALSE;   
	clr R16
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 i
	.dbsym r startPage 18 pi
	.dbsym r loadType 16 c
	.dbend
	.dbfunc s writeFileDownloadPart _writeFileDownloadPart fi
	.dbstruct 0 4 sExternalObjType
	.dbfield 0 type i
	.dbfield 2 writePart pfi
	.dbend
	.dbstruct 0 8 sExternalObj
	.dbfield 0 oid i
	.dbfield 2 impl pkS[sExternalObjType]
	.dbfield 4 len i
	.dbfield 6 data pkV
	.dbend
;         offset -> R12,R13
;           page -> R14,R15
;      startPage -> y+16
;    remaingSize -> y+12
; calculatedSize -> y+8
;     headerType -> R12
;           hlen -> R14,R15
;        dataLen -> y+4
;     headerPage -> R12,R13
;          count -> R10,R11
;         maxlen -> y+34
;         buffer -> y+32
;           part -> y+30
;            obj -> y+28
	.even
_writeFileDownloadPart:
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 151
; }
; 
; /**
;  *  write part of this object to the specified byte array
;  */ 
; static uint16 writeFileDownloadPart(ExternalObj *obj, uint16 *part, 
;                                      char* buffer, uint16 maxlen)
; {
	.dbline 152
;    uint16 headerPage = (uint16) obj->data;
	ldd R30,y+28
	ldd R31,y+29
	adiw R30,6
	elpm R12,Z+
	elpm R13,Z
	.dbline 153
;    uint16 count = 0;
	clr R10
	clr R11
	.dbline 156
;    uint32 dataLen;   
;    
;    if (maxlen < 2)
	ldd R24,y+34
	ldd R25,y+35
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brsh L10
X2:
	.dbline 157
;    {
	.dbline 158
;       return 0; 
	clr R16
	clr R17
	xjmp L9
L10:
	.dbline 161
;    }   
;    
;    readFlashBytes(&uploaderHeader, headerPage, 0, UPLOAD_HEADER_LEN);
	ldi R24,40
	ldi R25,0
	std y+3,R25
	std y+2,R24
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R12
	ldi R16,<_uploaderHeader
	ldi R17,>_uploaderHeader
	xcall _readFlashBytes
	.dbline 163
;    
;    dataLen = readUlong (uploaderHeader.length); 
	ldi R16,<_uploaderHeader+28
	ldi R17,>_uploaderHeader+28
	xcall _readUlong
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 165
;    
;    if (*part == 0)
	ldd R30,y+30
	ldd R31,y+31
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	breq X12
	xjmp L13
X12:
	tst R3
	breq X13
	xjmp L13
X13:
X3:
	.dbline 166
;    {
	.dbline 167
;      uint8 headerType = 0;
	clr R12
	.dbline 169
; 	 
; 	 uint16 hlen = 6; 
	ldi R24,6
	ldi R25,0
	movw R14,R24
	.dbline 171
; 	 
; 	 if (obj->len == 1)
	ldd R30,y+28
	ldd R31,y+29
	adiw R30,4
	elpm R24,Z+
	elpm R25,Z
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L15
X4:
	.dbline 172
; 	 {
	.dbline 173
; 	    headerType = 1;
	clr R12
	inc R12
	.dbline 174
; 		hlen += sizeof(uint16); 
	movw R24,R14
	adiw R24,2
	movw R14,R24
	.dbline 175
; 	 }
	xjmp L16
L15:
	.dbline 176
; 	 else if (obj->len == 2)
	ldd R30,y+28
	ldd R31,y+29
	adiw R30,4
	elpm R24,Z+
	elpm R25,Z
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brne L17
X5:
	.dbline 177
; 	 {
	.dbline 178
; 	    headerType = 2;
	ldi R24,2
	mov R12,R24
	.dbline 179
; 		hlen += FILE_HEADER_LEN;
	movw R24,R14
	subi R24,18  ; offset = 238
	sbci R25,255
	movw R14,R24
	.dbline 180
; 	 }
L17:
L16:
	.dbline 183
; 	 
;      // write objtype
;      writeUint(FILE_DOWNLOAD_OBJECT, buffer);
	ldd R18,y+32
	ldd R19,y+33
	ldi R16,2
	ldi R17,0
	xcall _writeUint
	.dbline 184
;      count = sizeof(uint16);	 
	ldi R24,2
	ldi R25,0
	movw R10,R24
	.dbline 186
; 	 
; 	 if (hlen > (maxlen - 2))
	ldd R24,y+34
	ldd R25,y+35
	sbiw R24,2
	cp R24,R14
	cpc R25,R15
	brsh L19
X6:
	.dbline 187
; 	 {
	.dbline 188
; 	    buffer[2] = 0;
	clr R2
	ldd R30,y+32
	ldd R31,y+33
	std z+2,R2
	.dbline 189
; 		count ++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 190
; 		*part = 0;
	clr R3
	ldd R30,y+30
	ldd R31,y+31
	std z+1,R3
	std z+0,R2
	.dbline 191
; 	 }
	xjmp L14
L19:
	.dbline 193
; 	 else
; 	 {
	.dbline 195
; 	      // write hlen
;          writeUint(hlen, &buffer[count]);
	movw R18,R10
	ldd R0,y+32
	ldd R1,y+33
	add R18,R0
	adc R19,R1
	movw R16,R14
	xcall _writeUint
	.dbline 196
; 	     count += sizeof(uint16);
	movw R24,R10
	adiw R24,2
	.dbline 198
; 	     // write version
; 	     buffer[count++] = 1;
	movw R2,R24
	adiw R24,1
	movw R10,R24
	movw R30,R2
	ldd R0,y+32
	ldd R1,y+33
	add R30,R0
	adc R31,R1
	ldi R24,1
	std z+0,R24
	.dbline 200
;          // write minver
; 	     buffer[count++] = 1;
	movw R2,R10
	movw R24,R2
	adiw R24,1
	movw R10,R24
	movw R30,R2
	add R30,R0
	adc R31,R1
	ldi R24,1
	std z+0,R24
	.dbline 202
; 		 // write no-cache
; 		 buffer[count++] = 0;
	movw R14,R10
	movw R24,R14
	adiw R24,1
	movw R30,R14
	add R30,R0
	adc R31,R1
	clr R2
	std z+0,R2
	.dbline 204
; 	     // write header type
;  	     buffer[count++] = headerType;
	movw R14,R24
	adiw R24,1
	movw R10,R24
	movw R30,R14
	add R30,R0
	adc R31,R1
	std z+0,R12
	.dbline 206
; 	  	  
;          if (headerType == 1)
	mov R24,R12
	cpi R24,1
	brne L21
X7:
	.dbline 207
; 	     {
	.dbline 208
;             writeUint(FILE_HEADER_LEN, &buffer[count]);	
	movw R18,R10
	add R18,R0
	adc R19,R1
	ldi R16,238
	ldi R17,0
	xcall _writeUint
	.dbline 209
; 		    count += sizeof (uint16);
	movw R24,R10
	adiw R24,2
	movw R10,R24
	.dbline 210
; 	     }
	xjmp L22
L21:
	.dbline 211
; 	     else if (headerType == 2)
	mov R24,R12
	cpi R24,2
	breq X14
	xjmp L23
X14:
X8:
	.dbline 212
; 	     {
	.dbline 214
; 		    // write load type
; 			buffer[count++] = uploaderHeader.loadType;
	movw R12,R10
	movw R24,R12
	adiw R24,1
	movw R30,R12
	ldd R0,y+32
	ldd R1,y+33
	add R30,R0
	adc R31,R1
	lds R2,_uploaderHeader+16
	std z+0,R2
	.dbline 216
; 			//write bit order
; 			buffer[count++] = 0;
	movw R12,R24
	adiw R24,1
	movw R10,R24
	movw R30,R12
	add R30,R0
	adc R31,R1
	clr R2
	std z+0,R2
	.dbline 218
; 			// write version
; 			writeUint (readUint(uploaderHeader.version), &buffer[count]);
	ldi R16,<_uploaderHeader+18
	ldi R17,>_uploaderHeader+18
	xcall _readUint
	movw R12,R16
	movw R18,R10
	ldd R0,y+32
	ldd R1,y+33
	add R18,R0
	adc R19,R1
	xcall _writeUint
	.dbline 219
; 			count += sizeof(uint16);
	movw R24,R10
	adiw R24,2
	movw R10,R24
	.dbline 221
; 			// write compat
; 			writeUlong (readUlong(uploaderHeader.compat), &buffer[count]);
	ldi R16,<_uploaderHeader+20
	ldi R17,>_uploaderHeader+20
	xcall _readUlong
	movw R2,R10
	ldd R0,y+32
	ldd R1,y+33
	add R2,R0
	adc R3,R1
	std y+1,R3
	std y+0,R2
	xcall _writeUlong
	.dbline 222
; 			count += sizeof(uint32);
	movw R24,R10
	adiw R24,4
	movw R10,R24
	.dbline 224
; 			//write target
; 			writeUlong (readUlong(uploaderHeader.target), &buffer[count]);
	ldi R16,<_uploaderHeader+32
	ldi R17,>_uploaderHeader+32
	xcall _readUlong
	movw R2,R10
	ldd R0,y+32
	ldd R1,y+33
	add R2,R0
	adc R3,R1
	std y+1,R3
	std y+0,R2
	xcall _writeUlong
	.dbline 225
; 			count += sizeof(uint32);
	movw R24,R10
	adiw R24,4
	movw R10,R24
	.dbline 227
; 			// write pcount
; 			writeUint(1, &buffer[count]);
	movw R18,R24
	ldd R0,y+32
	ldd R1,y+33
	add R18,R0
	adc R19,R1
	ldi R16,1
	ldi R17,0
	xcall _writeUint
	.dbline 228
; 			count += sizeof(uint16);
	movw R24,R10
	adiw R24,2
	movw R10,R24
	.dbline 230
; 			// write product
; 			memcpy (&buffer[count], uploaderHeader.product, 16);
	ldi R24,16
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,<_uploaderHeader
	ldi R19,>_uploaderHeader
	movw R16,R10
	ldd R0,y+32
	ldd R1,y+33
	add R16,R0
	adc R17,R1
	xcall _memcpy
	.dbline 231
; 			count += 16;			
	movw R24,R10
	adiw R24,16
	movw R10,R24
	.dbline 232
; 			memset (&buffer[count], 0, 13 * 16);
	ldi R24,208
	ldi R25,0
	std y+1,R25
	std y+0,R24
	clr R18
	clr R19
	movw R16,R10
	ldd R0,y+32
	ldd R1,y+33
	add R16,R0
	adc R17,R1
	xcall _memset
	.dbline 233
; 			count += 13 * 16;						
	movw R24,R10
	subi R24,48  ; offset = 208
	sbci R25,255
	movw R10,R24
	.dbline 234
; 		 }
L23:
L22:
	.dbline 235
; 	     *part = 1;
	ldi R24,1
	ldi R25,0
	ldd R30,y+30
	ldd R31,y+31
	std z+1,R25
	std z+0,R24
	.dbline 236
; 	  }
	.dbline 237
;    }
	xjmp L14
L13:
	.dbline 239
;    else
;    {  
	.dbline 240
;      uint32 calculatedSize = (uint32)MAX_LEN_DATA_EACH_FRAG * 
	ldd R30,y+30
	ldd R31,y+31
	ldd R24,z+0
	ldd R25,z+1
	sbiw R24,1
	movw R2,R24
	clr R4
	clr R5
	ldi R20,128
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
	std y+8,R16
	std y+9,R17
	std y+10,R18
	std y+11,R19
	.dbline 242
; 	                          (uint32)((*part) - 1);
;      if (dataLen <= calculatedSize)
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	ldd R6,y+4
	ldd R7,y+5
	ldd R8,y+6
	ldd R9,y+7
	cp R2,R6
	cpc R3,R7
	cpc R4,R8
	cpc R5,R9
	brlo L29
X9:
	.dbline 243
; 	 {
	.dbline 244
; 	    *part = 0;
	clr R2
	clr R3
	ldd R30,y+30
	ldd R31,y+31
	std z+1,R3
	std z+0,R2
	.dbline 245
; 	 }
	xjmp L30
L29:
	.dbline 247
; 	 else
; 	 {
	.dbline 249
; 	    uint16 startPage;
;         uint32 remaingSize = dataLen - calculatedSize;
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	ldd R6,y+4
	ldd R7,y+5
	ldd R8,y+6
	ldd R9,y+7
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	std y+12,R6
	std y+13,R7
	std y+14,R8
	std y+15,R9
	.dbline 250
; 		if (!getStartPageOf(uploaderHeader.loadType, &startPage))
	movw R18,R28
	subi R18,240  ; offset = 16
	sbci R19,255
	lds R16,_uploaderHeader+16
	xcall _getStartPageOf
	mov R12,R16
	tst R16
	brne L31
X10:
	.dbline 251
; 		{
	.dbline 252
;            *part = 0;		   
	clr R2
	clr R3
	ldd R30,y+30
	ldd R31,y+31
	std z+1,R3
	std z+0,R2
	.dbline 253
; 		}
	xjmp L32
L31:
	.dbline 255
; 		else 
; 		{
	.dbline 256
; 		   uint16 page = startPage + ((*part) - 1) / NUM_FRAGS_PER_PAGE;
	ldd R30,y+30
	ldd R31,y+31
	ldd R24,z+0
	ldd R25,z+1
	sbiw R24,1
	lsr R25
	ror R24
	ldd R14,y+16
	ldd R15,y+17
	add R14,R24
	adc R15,R25
	.dbline 257
; 		   uint16 offset = (((*part) - 1) % NUM_FRAGS_PER_PAGE) * 
	ldd R18,z+0
	ldd R19,z+1
	subi R18,1
	sbci R19,0
	andi R18,1
	andi R19,0
	ldi R16,128
	ldi R17,0
	xcall empy16s
	movw R12,R16
	.dbline 259
; 		                    MAX_LEN_DATA_EACH_FRAG;
; 		   count = MAX_LEN_DATA_EACH_FRAG;
	ldi R24,128
	ldi R25,0
	movw R10,R24
	.dbline 261
; 
; 		   if (remaingSize <= count)
	movw R2,R24
	clr R4
	clr R5
	ldd R6,y+12
	ldd R7,y+13
	ldd R8,y+14
	ldd R9,y+15
	cp R2,R6
	cpc R3,R7
	cpc R4,R8
	cpc R5,R9
	brlo L34
X11:
	.dbline 262
; 		   {
	.dbline 263
; 		      count = remaingSize;
	movw R10,R6
	.dbline 264
; 			  *part = 0;
	clr R2
	ldd R30,y+30
	ldd R31,y+31
	std z+1,R3
	std z+0,R2
	.dbline 265
; 		   }
	xjmp L35
L34:
	.dbline 267
; 		   else
; 		   {
	.dbline 268
;               *part = (*part) + 1;		   
	ldd R30,y+30
	ldd R31,y+31
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	std z+1,R25
	std z+0,R24
	.dbline 269
; 		   }					
L35:
	.dbline 270
; 		   readFlashBytes(buffer, page, offset, count);
	std y+3,R11
	std y+2,R10
	std y+1,R13
	std y+0,R12
	movw R18,R14
	ldd R16,y+32
	ldd R17,y+33
	xcall _readFlashBytes
	.dbline 271
; 		}	      
L32:
	.dbline 272
; 	 }      
L30:
	.dbline 273
;    }  
L14:
	.dbline 275
;       
;    return count;
	movw R16,R10
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r offset 12 i
	.dbsym r page 14 i
	.dbsym l startPage 16 i
	.dbsym l remaingSize 12 l
	.dbsym l calculatedSize 8 l
	.dbsym r headerType 12 c
	.dbsym r hlen 14 i
	.dbsym l dataLen 4 l
	.dbsym r headerPage 12 i
	.dbsym r count 10 i
	.dbsym l maxlen 34 i
	.dbsym l buffer 32 pc
	.dbsym l part 30 pi
	.dbsym l obj 28 pkS[sExternalObj]
	.dbend
	.area lit(rom, con, rel)
_fileDownloadObjectType::
	.word 2
	.word PL_writeFileDownloadPart
	.dbsym e fileDownloadObjectType _fileDownloadObjectType kS[sExternalObjType]
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.c
_uploaderHeader:
	.blkb 40
	.dbstruct 0 40 uphdr
	.dbfield 0 product A[16:16]c
	.dbfield 16 loadType c
	.dbfield 17 spare c
	.dbfield 18 version A[2:2]c
	.dbfield 20 compat A[4:4]c
	.dbfield 24 date A[4:4]c
	.dbfield 28 length A[4:4]c
	.dbfield 32 target A[4:4]c
	.dbfield 36 dcrc A[2:2]c
	.dbfield 38 hcrc A[2:2]c
	.dbend
	.dbsym s uploaderHeader _uploaderHeader S[uphdr]
; }
; 
; /**
;  *  instance of this type for use by all objects containing a data file.
;  */
; ExternalObjType fileDownloadObjectType =
; {
;    FILE_DOWNLOAD_OBJECT,     // what type of object it is
;    writeFileDownloadPart,    // encode the file to a buffer
; };
	.area  func_lit
PL_writeFileDownloadPart:	.word `_writeFileDownloadPart
