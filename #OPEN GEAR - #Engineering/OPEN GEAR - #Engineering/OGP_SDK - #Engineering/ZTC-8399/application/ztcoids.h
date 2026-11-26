// Filename: ztcoids.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:43 $                            
//                                                                          
// Description:
//      Object IDs for the ZTC-8399.


#ifndef __ZTCOIDS_H
#define __ZTCOIDS_H

#include "params/oids.h"

#define OIDCLASS_ZTC       0x03
#define OID_POWER_WATTS    CREATE_OID(OIDCLASS_ZTC,  0x01)
#define OID_LOAD_CURRENT   CREATE_OID(OIDCLASS_ZTC,  0x02)
#define OID_LOGIC_CURRENT  CREATE_OID(OIDCLASS_ZTC,  0x03)
#define OID_TEMP_1         CREATE_OID(OIDCLASS_ZTC,  0x04)
#define OID_TEMP_2         CREATE_OID(OIDCLASS_ZTC,  0x05)
#define OID_TEMP_3         CREATE_OID(OIDCLASS_ZTC,  0x06)
#define OID_TEMP_4         CREATE_OID(OIDCLASS_ZTC,  0x07)
#define OID_REF1_STATUS    CREATE_OID(OIDCLASS_ZTC,  0x08)
#define OID_REF2_STATUS    CREATE_OID(OIDCLASS_ZTC,  0x09)

#define OIDCLASS_TEST      0x05
#define OID_FRAC           CREATE_OID(OIDCLASS_TEST, 0x06)
#define OID_CARDNAME       CREATE_OID(OIDCLASS_TEST, 0x07)

#define OID_TAB_HORZ       CREATE_OID(OIDCLASS_TEST, 0x09)
#define OID_TAB_VERT       CREATE_OID(OIDCLASS_TEST, 0x0A)
#define OID_SEPARATOR1     CREATE_OID(OIDCLASS_TEST, 0x0B)
#define OID_SEPARATOR_LINE CREATE_OID(OIDCLASS_TEST, 0x0C)
#define OID_SEPARATOR3     CREATE_OID(OIDCLASS_TEST, 0x0D)
#define OID_SEPARATOR4     CREATE_OID(OIDCLASS_TEST, 0x0E)
#define OID_SEPARATOR5     CREATE_OID(OIDCLASS_TEST, 0x0F)

#define OID_ARRAY_HORZ     CREATE_OID(OIDCLASS_TEST, 0x10)
#define OID_ARRAY_VERT     CREATE_OID(OIDCLASS_TEST, 0x11)
#define OID_ARRAY_SOURCE   CREATE_OID(OIDCLASS_TEST, 0x12)
#define OID_ARRAY_DELAY    CREATE_OID(OIDCLASS_TEST, 0x13)
#define OID_ARRAY_GAIN     CREATE_OID(OIDCLASS_TEST, 0x14)
#define OID_ARRAY_INVERT   CREATE_OID(OIDCLASS_TEST, 0x15)
#define OID_ARRAY_DEST     CREATE_OID(OIDCLASS_TEST, 0x16)

#define OID_OUT_SELECT     CREATE_OID(OIDCLASS_TEST, 0x17)
#define OID_OUT_CHOICE     CREATE_OID(OIDCLASS_TEST, 0x18)
#define OID_RADIO_HEADER   CREATE_OID(OIDCLASS_TEST, 0x19)

#define OID_CHOICE_COMBO   CREATE_OID(OIDCLASS_TEST, 0x20)
#define OID_CHOICE_RADIOH  CREATE_OID(OIDCLASS_TEST, 0x21)
#define OID_CHOICE_RADIOV  CREATE_OID(OIDCLASS_TEST, 0x22)
#define OID_CHOICE_CHECK   CREATE_OID(OIDCLASS_TEST, 0x23)
#define OID_CHOICE_TOGGLE  CREATE_OID(OIDCLASS_TEST, 0x24)
#define OID_DISPLAY_CHECK  CREATE_OID(OIDCLASS_TEST, 0x25)
#define OID_DISPLAY_TOGGLE CREATE_OID(OIDCLASS_TEST, 0x26)

#define OID_TAB_RADIO      CREATE_OID(OIDCLASS_TEST, 0x27)
#define OID_ARRAY_RADSRC   CREATE_OID(OIDCLASS_TEST, 0x28)

#define OID_EXTRA_ENABLE   CREATE_OID(OIDCLASS_TEST, 0x29)
#define OID_DEBUG_KILL     CREATE_OID(OIDCLASS_TEST, 0x2A)
#define OID_DEBUG_HIDE     CREATE_OID(OIDCLASS_TEST, 0x2B)
#define OID_SEPARATOR6     CREATE_OID(OIDCLASS_TEST, 0x2C)
#define OID_FRAC_RESET     CREATE_OID(OIDCLASS_TEST, 0x2D)

#define OID_PRODUCT_VIEW   CREATE_OID(OIDCLASS_TEST, 0x2E)
#define OID_SUPPLIER_VIEW  CREATE_OID(OIDCLASS_TEST, 0x2F)

// OIDS for the numeric display page
#define OID_FLOAT_HEADER   CREATE_OID(OIDCLASS_TEST, 0x30)
#define OID_INT_HEADER     CREATE_OID(OIDCLASS_TEST, 0x31)
#define OID_SPECIAL_HEADER CREATE_OID(OIDCLASS_TEST, 0x32)

#define OID_FLOAT_TEXTBOX  CREATE_OID(OIDCLASS_TEST, 0x33)
#define OID_FLOAT_HSLIDER  CREATE_OID(OIDCLASS_TEST, 0x34)
#define OID_FLOAT_VSLIDER  CREATE_OID(OIDCLASS_TEST, 0x35)
#define OID_FLOAT_SPINNER  CREATE_OID(OIDCLASS_TEST, 0x36)

#define OID_INT_TEXTBOX    CREATE_OID(OIDCLASS_TEST, 0x37)
#define OID_INT_HSLIDER    CREATE_OID(OIDCLASS_TEST, 0x38)
#define OID_INT_VSLIDER    CREATE_OID(OIDCLASS_TEST, 0x39)
#define OID_INT_SPINNER    CREATE_OID(OIDCLASS_TEST, 0x3A)
#define OID_INT_ADDRESS    CREATE_OID(OIDCLASS_TEST, 0x3B)

#define OID_TRANS_SELECT   CREATE_OID(OIDCLASS_TEST, 0x3C)
#define OID_TRANS_VIEW     CREATE_OID(OIDCLASS_TEST, 0x3D)

#define OID_MENU_SELECT    CREATE_OID(OIDCLASS_TEST, 0x3E)
#define OID_PARAM_SELECT   CREATE_OID(OIDCLASS_TEST, 0x3F)

#define OID_ARRAY_TAB_H    CREATE_OID(OIDCLASS_TEST, 0x40)
#define OID_ARRAY_TAB_V    CREATE_OID(OIDCLASS_TEST, 0x41)
#define OID_ARRAY_LAB_H    CREATE_OID(OIDCLASS_TEST, 0x42)
#define OID_ARRAY_LAB_V    CREATE_OID(OIDCLASS_TEST, 0x43)
#define OID_ARRAY_ONE      CREATE_OID(OIDCLASS_TEST, 0x44)
#define OID_ARRAY_TWO      CREATE_OID(OIDCLASS_TEST, 0x45)
#define OID_ARRAY_THREE    CREATE_OID(OIDCLASS_TEST, 0x46)

#define OID_INT_PROGRESS   CREATE_OID(OIDCLASS_TEST, 0x47)
#define OID_FLOAT_PROGRESS CREATE_OID(OIDCLASS_TEST, 0x48)

#define OID_ICON_DISPLAY   CREATE_OID(OIDCLASS_TEST, 0x49)
#define OID_RICH_LABEL     CREATE_OID(OIDCLASS_TEST, 0x4A)
#define OID_ICON_SOURCE    CREATE_OID(OIDCLASS_TEST, 0x4B)
#define OID_RICH_SOURCE    CREATE_OID(OIDCLASS_TEST, 0x4C)

#define OID_ARRAY_CHAN_STR_HOR CREATE_OID(OIDCLASS_TEST, 0x4D)

#define OID_FAN_DOOR       CREATE_OID(OIDCLASS_TEST, 0x4E)

#define OID_ARRAY_CHAN_STR_VER CREATE_OID(OIDCLASS_TEST, 0x4F)
#define OID_ARRAY_CHAN_STR_VER_HIDDEN CREATE_OID(OIDCLASS_TEST, 0x50)

#define OID_ARRAY_VERT_UPDATE CREATE_OID(OIDCLASS_TEST, 0x51)

#define OID_TAB_VERT_UDDATE   CREATE_OID(OIDCLASS_TEST, 0x52)

#define OID_TEXT_AREA_SOURCE  CREATE_OID(OIDCLASS_TEST, 0x53)

#define OID_INT_ADDRESS_ARRAY CREATE_OID(OIDCLASS_TEST, 0x54)

#define OID_FILE_DOWNLOAD     CREATE_OID(OIDCLASS_TEST, 0x55)

#define OID_PSB_TEST          CREATE_OID(OIDCLASS_TEST, 0x56)

#endif

