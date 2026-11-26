/*******************************************************************************
 * FILENAME:
 *    wbsoidclass.h
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This defines the OID Classes for WBS Projects.
 *
 * REVISION HISTORY:
 *    Ali Sharifan (3 January 2011)
 *      Created.
 ******************************************************************************/

#ifndef __WBSOIDCLASS_H
#define __WBSOIDCLASS_H

#include "params/oids.h"

#define OIDCLASS_PAGE_FORM		  0x0A
#define OIDCLASS_DEBUG			  0x0B
#define OIDCLASS_VIDEO	          0x0C
#define OIDCLASS_AUDIO	      	  0x0D
#define OIDCLASS_DOLBY		      0x0E
#define OIDCLASS_DTS		  	  0x0F

#endif

/*
***  Reserved OIDs ***
0x0102		  Supplier Name
0x0105		  Product Name
0x0106		  Serial Number
0x010B		  Software Rev
0x010C		  Fpga Rev
0x010D		  Option Software Rev
0x010E		  Option fpga Rev

0x0201		  Smpte Status
0x0205		  Current Millis

0x0601		  Edit Permission

0x0709		  Door State

0x0802		  Slot Data Safe
0x0803		  Slot Names

0xFE01		  URM_STATE
0xFE02		  Master Password
0xFE03		  Apply Button
0xFE04		  Cancel Button
0xFE05		  Device Category
0xFE06		  Frame Icon
0xFE07		  Config Slot
0xFE08		  Config Url
0xFE09		  Index Url
0xFE0A - 0xFEFF		Reserved for MFC

0xFF01 	 	  name override
0xFF02		  upload url
0xFF03		  connect verify
0xFF04		  frame id
0xFF05		  Backward Compatible
0xFF06		  Restore Set Delay (disable datasafe)
0xFF07		  Restore Start
0xFF08		  Restore Stop
0xFF09		  Datasafe Name
0xFF0A		  Upload Name
0xFF0B		  Display Options
0xFF0C		  Device Icon
0xFF0D		  Device Index Url
0xFF0E - 0xFFFF		 reserved for future
*/
