// Filename: filedownloadobj.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:55 $                            
//                                                                          
// Description:
//      External object type containing a data file.

 
#include "params/filedownloadobj.h"
#include "params/paramdef.h"
#include "common/binio.h"
#include "common/product.h"

#include <string.h>

//TODO: make them public
// the start upload header structure
typedef struct uphdr
{
   char product[16];    // product code
   char loadType;    // load type
   char spare;       // spare byte
   char version[2];  // version major.minor
   char compat[4];   // compatibility
   char date[4];     // date in seconds since 1970
   char length[4];   // number of bytes to be uploaded
   char target[4];   // target address (ignored)
   char dcrc[2];     // crc16 for content
   char hcrc[2];     // crc16 for header
} UploadHeader;

#define UPLOAD_HEADER_LEN  sizeof(UploadHeader)

// the file header structure
typedef struct fileHeader
{
   uint8  loadType;
   uint8  bitOrder;
   uint16 version;
   uint32 compat;
   uint32 target;
   uint16 pcount;
   uint8  products[14 * 16];
} FileHeader;

// structure defining a separately addressable flash partition
typedef struct ptabEntry
{
   uint16 loadType;
   uint16 firstPage;
   uint16 pageCount;
   uint16 spare;
} PartitionEntry;

// program partition
#define PROGRAM_PARTITION  0
#define PROGRAM_START      0
#define PROGRAM_SIZE       0x1DA
#define PROGRAM_SIGNATURE  PROGRAM_SIZE

// Partition holding product key information
#define PRODUCT_PARTITION  10
#define PRODUCT_START      0x1DE
#define PRODUCT_SIZE       1

// Partition holding OEM-specific product info
#define OEMINFO_PARTITION  11
#define OEMINFO_START      0x1DC
#define OEMINFO_SIZE       2

// spare partition for use by software (not used by boot loader)
#define SPARE_PARTITION    12
#define SPARE_START        0x1DB
#define SPARE_SIZE         1

#define PAGE_SIZE          256

#define NUM_FRAGS_PER_PAGE 2

#define MAX_LEN_DATA_EACH_FRAG (PAGE_SIZE / NUM_FRAGS_PER_PAGE)


// defines separately writable partitions available on this card
const PartitionEntry partitions[] =
{
   { PROGRAM_PARTITION, PROGRAM_START, PROGRAM_SIZE, 0xffff },
   { PRODUCT_PARTITION, PRODUCT_START, PRODUCT_SIZE, 0xffff },
   { OEMINFO_PARTITION, OEMINFO_START, OEMINFO_SIZE, 0xffff },
   { SPARE_PARTITION,   SPARE_START,   SPARE_SIZE,   0xffff },
};

#define FILE_HEADER_LEN  sizeof(FileHeader)

static UploadHeader uploaderHeader;

static boolean getStartPageOf (uint8 loadType, uint16* startPage)
{  
   uint16 ix;
   for (ix = 0; ix < (sizeof(partitions)/sizeof(PartitionEntry)); ix++)
   {
      if (partitions[ix].loadType == loadType)
	  {
	     *startPage = partitions[ix].firstPage;
		 return TRUE;
	  }
   }
   return FALSE;   
}

/**
 *  write part of this object to the specified byte array
 */ 
static uint16 writeFileDownloadPart(ExternalObj *obj, uint16 *part, 
                                     char* buffer, uint16 maxlen)
{
   uint16 headerPage = (uint16) obj->data;
   uint16 count = 0;
   uint32 dataLen;   
   
   if (maxlen < 2)
   {
      return 0; 
   }   
   
   readFlashBytes(&uploaderHeader, headerPage, 0, UPLOAD_HEADER_LEN);
   
   dataLen = readUlong (uploaderHeader.length); 
   
   if (*part == 0)
   {
     uint8 headerType = 0;
	 
	 uint16 hlen = 6; 
	 
	 if (obj->len == 1)
	 {
	    headerType = 1;
		hlen += sizeof(uint16); 
	 }
	 else if (obj->len == 2)
	 {
	    headerType = 2;
		hlen += FILE_HEADER_LEN;
	 }
	 
     // write objtype
     writeUint(FILE_DOWNLOAD_OBJECT, buffer);
     count = sizeof(uint16);	 
	 
	 if (hlen > (maxlen - 2))
	 {
	    buffer[2] = 0;
		count ++;
		*part = 0;
	 }
	 else
	 {
	      // write hlen
         writeUint(hlen, &buffer[count]);
	     count += sizeof(uint16);
	     // write version
	     buffer[count++] = 1;
         // write minver
	     buffer[count++] = 1;
		 // write no-cache
		 buffer[count++] = 0;
	     // write header type
 	     buffer[count++] = headerType;
	  	  
         if (headerType == 1)
	     {
            writeUint(FILE_HEADER_LEN, &buffer[count]);	
		    count += sizeof (uint16);
	     }
	     else if (headerType == 2)
	     {
		    // write load type
			buffer[count++] = uploaderHeader.loadType;
			//write bit order
			buffer[count++] = 0;
			// write version
			writeUint (readUint(uploaderHeader.version), &buffer[count]);
			count += sizeof(uint16);
			// write compat
			writeUlong (readUlong(uploaderHeader.compat), &buffer[count]);
			count += sizeof(uint32);
			//write target
			writeUlong (readUlong(uploaderHeader.target), &buffer[count]);
			count += sizeof(uint32);
			// write pcount
			writeUint(1, &buffer[count]);
			count += sizeof(uint16);
			// write product
			memcpy (&buffer[count], uploaderHeader.product, 16);
			count += 16;			
			memset (&buffer[count], 0, 13 * 16);
			count += 13 * 16;						
		 }
	     *part = 1;
	  }
   }
   else
   {  
     uint32 calculatedSize = (uint32)MAX_LEN_DATA_EACH_FRAG * 
	                          (uint32)((*part) - 1);
     if (dataLen <= calculatedSize)
	 {
	    *part = 0;
	 }
	 else
	 {
	    uint16 startPage;
        uint32 remaingSize = dataLen - calculatedSize;
		if (!getStartPageOf(uploaderHeader.loadType, &startPage))
		{
           *part = 0;		   
		}
		else 
		{
		   uint16 page = startPage + ((*part) - 1) / NUM_FRAGS_PER_PAGE;
		   uint16 offset = (((*part) - 1) % NUM_FRAGS_PER_PAGE) * 
		                    MAX_LEN_DATA_EACH_FRAG;
		   count = MAX_LEN_DATA_EACH_FRAG;

		   if (remaingSize <= count)
		   {
		      count = remaingSize;
			  *part = 0;
		   }
		   else
		   {
              *part = (*part) + 1;		   
		   }					
		   readFlashBytes(buffer, page, offset, count);
		}	      
	 }      
   }  
      
   return count;
}

/**
 *  instance of this type for use by all objects containing a data file.
 */
ExternalObjType fileDownloadObjectType =
{
   FILE_DOWNLOAD_OBJECT,     // what type of object it is
   writeFileDownloadPart,    // encode the file to a buffer
};
