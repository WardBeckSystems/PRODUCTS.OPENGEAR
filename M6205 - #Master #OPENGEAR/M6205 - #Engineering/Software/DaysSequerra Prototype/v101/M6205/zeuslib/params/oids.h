// Filename: oids.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:57 $                            
//                                                                          
// Description:
//      Standard object identifier codes for parameters


#ifndef __OIDS_H
#define __OIDS_H

#define CREATE_OID(category,type) (((category) << 8) | (type))

// identification class
#define OIDCLASS_ID      0x01

#define OID_CARD_ID        CREATE_OID(OIDCLASS_ID, 0x01)
#define OID_SUPPLIER       CREATE_OID(OIDCLASS_ID, 0x02)
#define OID_MFR_IDCODE     CREATE_OID(OIDCLASS_ID, 0x03)
#define OID_PRODUCT_GROUP  CREATE_OID(OIDCLASS_ID, 0x04)
#define OID_PRODUCT_NAME   CREATE_OID(OIDCLASS_ID, 0x05)
#define OID_SERIAL_NUM     CREATE_OID(OIDCLASS_ID, 0x06)
#define OID_BOARD_TYPE     CREATE_OID(OIDCLASS_ID, 0x07)
#define OID_BOARD_REV      CREATE_OID(OIDCLASS_ID, 0x08)
#define OID_BOARD_ISSUE    CREATE_OID(OIDCLASS_ID, 0x09)
#define OID_DAUGHTER_TYPE  CREATE_OID(OIDCLASS_ID, 0x0A)
#define OID_SOFTWARE_REV   CREATE_OID(OIDCLASS_ID, 0x0B)
#define OID_FIRMWARE_REV   CREATE_OID(OIDCLASS_ID, 0x0C)
#define OID_OPTION_SOFT    CREATE_OID(OIDCLASS_ID, 0x0D)
#define OID_OPTION_FIRM    CREATE_OID(OIDCLASS_ID, 0x0E)

#define OID_MANUFACTURER   OID_SUPPLIER

// Card status class
#define OIDCLASS_CARD      0x02
#define OID_SMPTE_STATUS   CREATE_OID(OIDCLASS_CARD, 0x01)
#define OID_CARDSTATUS     CREATE_OID(OIDCLASS_CARD, 0x02)
#define OID_SIGNALSTATUS   CREATE_OID(OIDCLASS_CARD, 0x03)
#define OID_VOLTAGE        CREATE_OID(OIDCLASS_CARD, 0x04)
#define OID_CURRENT        CREATE_OID(OIDCLASS_CARD, 0x05)
#define OID_TEMPERATURE    CREATE_OID(OIDCLASS_CARD, 0x06)
#define OID_REAR_MODULE    CREATE_OID(OIDCLASS_CARD, 0x07)
#define OID_UPTIME_SEC     CREATE_OID(OIDCLASS_CARD, 0x08)
#define OID_HEADROOM       CREATE_OID(OIDCLASS_CARD, 0x09)
#define OID_STACK_MARGIN   CREATE_OID(OIDCLASS_CARD, 0x0A)
#define OID_EEBANK         CREATE_OID(OIDCLASS_CARD, 0x0B)
#define OID_BOOTCOUNT      CREATE_OID(OIDCLASS_CARD, 0x0C)

#define OID_GENERALSTATUSPAGE CREATE_OID(OIDCLASS_CARD, 0x0D)

#define OIDCLASS_PLATFORM   0x03
// reference and frame sync timing
#define OID_REFERENCE       CREATE_OID(OIDCLASS_PLATFORM, 0x01)  // reference
#define OID_REF_STANDARD    CREATE_OID(OIDCLASS_PLATFORM, 0x02)  // reference standard name
#define OID_SYNCMODE        CREATE_OID(OIDCLASS_PLATFORM, 0x03)  // timing mode
#define OID_INPUT_OPTION    CREATE_OID(OIDCLASS_PLATFORM, 0x04)  // input format selection
#define OID_INPUT_FORMAT    CREATE_OID(OIDCLASS_PLATFORM, 0x05)  // input format from deserializer
#define OID_OUTPUT_FORMAT   CREATE_OID(OIDCLASS_PLATFORM, 0x06)  // selected output format
#define OID_MONITOR_FMT     CREATE_OID(OIDCLASS_PLATFORM, 0x07)  // monitor source

#define OID_HDELAY          CREATE_OID(OIDCLASS_PLATFORM, 0x08) // horizontal delay
#define OID_VDELAY          CREATE_OID(OIDCLASS_PLATFORM, 0x09) // vertical delay
#define OID_FDELAY          CREATE_OID(OIDCLASS_PLATFORM, 0x0a) // frame delay
#define OID_SYNCDELAY       CREATE_OID(OIDCLASS_PLATFORM, 0x0b) // total sync delay

// reset actions
#define OID_HRESET          CREATE_OID(OIDCLASS_PLATFORM, 0x0c) // reset H delay
#define OID_VRESET          CREATE_OID(OIDCLASS_PLATFORM, 0x0d) // reset V delay
#define OID_FRESET          CREATE_OID(OIDCLASS_PLATFORM, 0x0e) // reset F delay
#define OID_RESET_DELAY     CREATE_OID(OIDCLASS_PLATFORM, 0x0f) // reset HVF delay
#define OID_RESET_ALL       CREATE_OID(OIDCLASS_PLATFORM, 0x10) // reset params

// test pattern related
#define OID_FREEZE          CREATE_OID(OIDCLASS_PLATFORM, 0x11) // freeze type
#define OID_TESTPATVIDPATH  CREATE_OID(OIDCLASS_PLATFORM, 0x12) // test pattern for video path
#define OID_LOI             CREATE_OID(OIDCLASS_PLATFORM, 0x13) // loss of input
#define OID_INPUT_INVALID   CREATE_OID(OIDCLASS_PLATFORM, 0x14) // action on invalid format found

// input and reference status indicators
#define OID_INPUT_STATUS    CREATE_OID(OIDCLASS_PLATFORM, 0x15) // input status     (ok/invalid/none)
#define OID_REF_STATUS      CREATE_OID(OIDCLASS_PLATFORM, 0x16) // reference status (ok/invalid/none)
#define OID_GENLOCK_STATUS  CREATE_OID(OIDCLASS_PLATFORM, 0x17) // genlock status

// audio status indicators
#define OID_AUDIOSTATUS     CREATE_OID(OIDCLASS_PLATFORM, 0x18)
#define OID_AESSTATUS       CREATE_OID(OIDCLASS_PLATFORM, 0x19)
#define OID_AESSTATUSPAGE   CREATE_OID(OIDCLASS_PLATFORM, 0x20)
// object IDs for proc amp params
#define OIDCLASS_PROCAMP    0x04
// proc amp on output path
#define OID_VIDEO1_GAIN      CREATE_OID(OIDCLASS_PROCAMP, 0x01)  // overall video gain
#define OID_CHROMA1_GAIN     CREATE_OID(OIDCLASS_PROCAMP, 0x02)  // Chroma gain
#define OID_CB1_GAIN         CREATE_OID(OIDCLASS_PROCAMP, 0x03)  // Cb gain (blue)
#define OID_CR1_GAIN         CREATE_OID(OIDCLASS_PROCAMP, 0x04)  // Cr gain (red)
#define OID_BLACK1_OFFSET    CREATE_OID(OIDCLASS_PROCAMP, 0x05)  // black level offset
#define OID_PROCAMP1_RESET   CREATE_OID(OIDCLASS_PROCAMP, 0x06)  // reset proc amp

// Access control class
#define OIDCLASS_ACCESS      0x06
#define OID_EDIT_PERMISSION  CREATE_OID(OIDCLASS_ACCESS, 0x01)
#define OID_VERBOSITY        CREATE_OID(OIDCLASS_ACCESS, 0x02)
#define OID_CALIBRATE        CREATE_OID(OIDCLASS_ACCESS, 0x03)
#define OID_TRIM_INTERVAL    CREATE_OID(OIDCLASS_ACCESS, 0x04)
#define OID_TRIMWARN_TIME    CREATE_OID(OIDCLASS_ACCESS, 0x05)

#define OID_CARD_LOCKED      OID_EDIT_PERMISSION

// Debug probe parameters
#define OIDCLASS_PROBE     0x07
#define OID_FPGAPROBE0     CREATE_OID(OIDCLASS_PROBE, 0x01)
#define OID_FPGAPROBE1     CREATE_OID(OIDCLASS_PROBE, 0x02)
#define OID_FPGAPROBE2     CREATE_OID(OIDCLASS_PROBE, 0x03)
#define OID_FPGAPROBE3     CREATE_OID(OIDCLASS_PROBE, 0x04)
#define OID_FPGAPROBE4     CREATE_OID(OIDCLASS_PROBE, 0x05)
#define OID_FPGAPROBE5     CREATE_OID(OIDCLASS_PROBE, 0x06)
#define OID_GS1560APROBE0  CREATE_OID(OIDCLASS_PROBE, 0x07)
#define OID_GS1532PROBE0   CREATE_OID(OIDCLASS_PROBE, 0x08)

#define OID_FAN_DOOR_STATE CREATE_OID(0x07, 0x09)

// Reserved OID
#define OID_FEATURENAME          0xFF01            // Feature license
#define OID_UPLOAD_URL           0xFF02            // SW upload via URL
#define OID_DATASAFE_SW_VER      0xFF05            // Data Safe SW compatibility
#define OID_DATASAFE_SET_DELAY   0xFF06            // Data Safe SET delay
#define OID_DATASAFE_SET_START   0xFF07            // Data Safe SET start
#define OID_DATASAFE_SET_STOP    0xFF08            // Data Safe SET stop

#endif

