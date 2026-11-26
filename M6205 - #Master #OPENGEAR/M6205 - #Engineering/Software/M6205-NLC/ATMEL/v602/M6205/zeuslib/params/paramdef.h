// Filename: paramdef.h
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
//      Parameter database - parameter type definitions


#ifndef __PARAMDEF_H
#define __PARAMDEF_H

extern uint8 parAccessReadWrite(void);
extern uint8 parAccessReadOnly(void);

#define INT_PARAM_TYPE   INT16_PARAM_TYPE
#define INT_PARAM_SIZE   INT16_PARAM_SIZE

// parameter types supported
#define INT8U_PARAM_TYPE      1  // not implemented
#define INT16_PARAM_TYPE      2
#define INT16U_PARAM_TYPE     3  // not implemented
#define INT32_PARAM_TYPE      4
#define INT32U_PARAM_TYPE     5  // not implemented
#define FLOAT_PARAM_TYPE      6
#define STRING_PARAM_TYPE     7
#define BOOLEAN_PARAM_TYPE    8  // not implemented
#define COMMAND_PARAM_TYPE    9  // not implemented
#define ALARM_PARAM_TYPE     10

#define INT16_ARRAY_TYPE     12  // array of 16-bit integers
#define INT32_ARRAY_TYPE     14  // array of 32-bit integers
#define FLOAT_ARRAY_TYPE     16  // array of 32-bit floats
#define STRING_ARRAY_TYPE    17  // array of string

// length for each parameter type
#define INT8U_PARAM_SIZE      1
#define INT16_PARAM_SIZE      2
#define INT16U_PARAM_SIZE     2
#define INT32_PARAM_SIZE      4
#define INT32U_PARAM_SIZE     4
#define FLOAT_PARAM_SIZE      4
#define STRING_PARAM_SIZE     1
#define BOOLEAN_PARAM_SIZE    1
#define COMMAND_PARAM_SIZE    1
#define ALARM_PARAM_SIZE      2

#define NULL_LENGTH           0  // length of a NULL object

// settings for the access flag
#define ACCESS_CTRL_READWRITE   0x01
#define ACCESS_CTRL_READONLY    0x00

#define ACCESS_READWRITE   parAccessReadWrite
#define ACCESS_READONLY    parAccessReadOnly

// this means do not store the value
#define EETAG_NONE         0x0000

// precision is used for numerical displays
#define PRECISION_PCT      0x80  // display as percent - not implemented
#define PRECISION_NONE     0x00
#define PRECISION_0        0x00  // display whole numbers only
#define PRECISION_1        0x01  // display with one digit after the decimal
#define PRECISION_2        0x02
#define PRECISION_3        0x03

// constraint types
#define NULL_CONSTRAINT       0  // unconstrained
#define RANGE_CONSTRAINT      1  // constrained by min and max
#define CHOICE_CONSTRAINT     2  // choice of several values (max 255)
#define EXTENDED_CHOICE       3  // choice of several values (more than 255)
#define STRING_CHOICE         4  // choice of several strings
#define RANGE_STEP_CONSTRAINT 5  // range with step size
#define ALARM_TABLE          10  // alarm encoded as a bit field
#define EXTERNAL_CONSTRAINT  11  // reference to constraint table

// external object types
#define CONSTRAINT_OBJECT     1  // external object containing a constraint
#define FILE_DOWNLOAD_OBJECT  2  // external object containing a data file

// widget hints for all parameter types
#define WIDGET_DEFAULT                  0  // let DashBoard decide
#define WIDGET_TEXT_DISPLAY             1  // display as text, read only
#define WIDGET_HIDDEN                   2  // do not display

// widget hints for numeric types with NULL_CONSTRAINT or RANGE_CONSTRAINT
#define WIDGET_SLIDER_HORIZONTAL        3  // slider (RANGE only)
#define WIDGET_SLIDER_VERTICAL          4  // slider (RANGE only)
#define WIDGET_SPINNER                  5  // spinner
#define WIDGET_TEXTBOX                  6  // numeric entry field
#define WIDGET_PROGRESS_BAR            17  // progress bar display

// widget hints for integer types with CHOICE_CONSTRAINT
#define WIDGET_COMBO_BOX                7  // combo box - usually the default
#define WIDGET_CHECKBOX                 8  // two choices
#define WIDGET_RADIO_HORIZONTAL         9  // radio buttons
#define WIDGET_RADIO_VERTICAL          10  // radio buttons
#define WIDGET_BUTTON_PROMPT           11  // single choice
#define WIDGET_BUTTON_NO_PROMPT        12  // single choice
#define WIDGET_BUTTON_TOGGLE           13  // two choices
#define WIDGET_FILE_DOWNLOAD           18  // file download 


// widget hints for INT32_PARAM
#define WIDGET_IP_ADDRESS              14  // nnn.nnn.nnn.nnn

// widget hints for integer arrays
#define WIDGET_ARRAY_HEADER_VERTICAL   15  // array layout specification
#define WIDGET_ARRAY_HEADER_HORIZONTAL 16  // array layout specification

// widget hints for STRING_PARAM
#define WIDGET_TEXT_ENTRY               3  // normal text entry field
#define WIDGET_PASSWORD                 4  // uses password entry field
#define WIDGET_TITLE_LINE               5  // layout hint - read only
#define WIDGET_LINE_ONLY                6  // layout hint - read only
#define WIDGET_TITLE_ONLY               7  // layout hint - read only
#define WIDGET_PAGE_TAB                 8  // layout hint - read only
#define WIDGET_LICENSE                  9  // RossKeys license adapter
#define WIDGET_TITLE_HEADER            10  // layout hint - read only
#define WIDGET_COMBO_ENTRY             11  // combo box plus entry field
#define WIDGET_ICON_DISPLAY            12  // text display with colored icon
#define WIDGET_RICH_LABEL              13  // multiline text with HTML format
#define WIDGET_TEXT_AREA               14  // multiline text 

// widget hints for STRING_PARAM (used with special OID 255.1)
#define WIDGET_NAME_OVERRIDE_APPEND     0
#define WIDGET_NAME_OVERRIDE_REPLACE    1

// deprecated values - here for backward compatibility
#define WIDGET_NONE        WIDGET_DEFAULT
#define WIDGET_COMBO       WIDGET_COMBO_BOX
#define WIDGET_RADIO       WIDGET_RADIO_HORIZONTAL
#define WIDGET_HSLIDER     WIDGET_SLIDER_HORIZONTAL
#define WIDGET_VSLIDER     WIDGET_SLIDER_VERTICAL

#define WIDGET_SUFFIX      WIDGET_NAME_OVERRIDE_APPEND
#define WIDGET_OVERWRITE   WIDGET_NAME_OVERRIDE_REPLACE
#define WIDGET_LINE        WIDGET_LINE_ONLY

// new widget hints
#define WIDGET_SLIDER_HORIZONTAL_NO_LABEL			   7
#define WIDGET_SLIDER_VERTICAL_NO_LABEL				   8
#define WIDGET_VERTICAL_FADER						   9
#define WIDGET_TOUCH_WHEEL							   10
#define WIDGET_AUDIO_METER_VERTICAL					   19
#define WIDGET_MENU_POPUP  				   			   20
#define WIDGET_COUNTDOWN							   21
#define WIDGET_RADIO_TOGGLE_BUTTONS					   22
#endif
