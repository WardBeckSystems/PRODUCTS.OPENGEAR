/*******************************************************************************
* FILENAME:
* paramdef.h
*
* PROJECT:
* Zeus AVR Common
*
* FILE DESCRIPTION:
* Parameter database - parameter type definitions
*
* REVISION HISTORY:
* Glenn Greig (20 July 2005)
* Created.
* Glenn Greig (17 August 2007)
* Added array parameters.
* Glenn Greig (29 Nov 2007)
* Added new widget hints.
******************************************************************************/
#ifndef __PARAMDEF_H
#define __PARAMDEF_H

// parameter types supported
#define INT8U_PARAM_TYPE 		1
#define INT16_PARAM_TYPE 		2
#define INT16U_PARAM_TYPE 		3
#define INT32_PARAM_TYPE 		4
#define INT32U_PARAM_TYPE 		5
#define FLOAT_PARAM_TYPE 		6
#define STRING_PARAM_TYPE 		7
#define BOOLEAN_PARAM_TYPE 		8
#define COMMAND_PARAM_TYPE 		9
#define ALARM_PARAM_TYPE 		10
#define INT16_ARRAY_TYPE 		12 // array of 16-bit integers
#define FLOAT_ARRAY_TYPE 		16 // array of 32-bit floats

// length for each parameter type
#define INT8U_PARAM_SIZE 	    1
#define INT16_PARAM_SIZE 		2
#define INT16U_PARAM_SIZE 		2
#define INT32_PARAM_SIZE 		4
#define INT32U_PARAM_SIZE 		4
#define FLOAT_PARAM_SIZE 		4
#define STRING_PARAM_SIZE 		1
#define BOOLEAN_PARAM_SIZE 		1
#define COMMAND_PARAM_SIZE 		1
#define ALARM_PARAM_SIZE 		2

// settings for the access flag
#define ACCESS_READWRITE   	    0x01
#define ACCESS_READONLY 		0x00

// this means do not store the value
#define EETAG_NONE 	 	   	    0x0000

// precision is used for numerical displays
#define PRECISION_PCT 	 		0x80 // display as percent
#define PRECISION_NONE 			0x00
#define PRECISION_0 			0x00 // display whole numbers only
#define PRECISION_1 			0x01 // display with one digit after the decimal
#define PRECISION_2 			0x02
#define PRECISION_3 			0x03

// constraint types
#define NULL_CONSTRAINT 		0 // unconstrained
#define RANGE_CONSTRAINT 		1 // constrained by min and max
#define CHOICE_CONSTRAINT 		2 // choice of several values
#define EXTENDED_CHOICE_CONSTRAINT 3 // choice of many values
#define RANGE_STEP_CONSTRAINT   5 //Ali-Add
#define ALARM_TABLE 			10 // alarm encoded as a bit field
#define EXTERNAL_CONSTRAINT 	11 // reference to constraint table
#define NULL_LENGTH 			0 // length of a NULL object

// widget hints for all parameter types
#define WIDGET_DEFAULT 			0 // let DashBoard decide
#define WIDGET_TEXT_DISPLAY 	1 // display as text, read only
#define WIDGET_HIDDEN 			2 // do not display

// widget hints for numeric types with NULL_CONSTRAINT or RANGE_CONSTRAINT
#define WIDGET_SLIDER_HORIZONTAL 3 // slider (RANGE only)
#define WIDGET_SLIDER_VERTICAL 	 4 // slider (RANGE only)
#define WIDGET_SPINNER 			 5 // spinner
#define WIDGET_TEXTBOX 			 6 // numeric entry field

// widget hints for integer types with CHOICE_CONSTRAINT
#define WIDGET_COMBO_BOX 		 7 // combo box - usually the default
#define WIDGET_CHECKBOX 		 8 // two choices
#define WIDGET_RADIO_HORIZONTAL  9 // radio buttons
#define WIDGET_RADIO_VERTICAL 	 10 // radio buttons
#define WIDGET_BUTTON_PROMPT 	 11 // single choice
#define WIDGET_BUTTON_NO_PROMPT  12 // single choice
#define WIDGET_BUTTON_TOGGLE 	 13 // two choices

// widget hints for INT32_PARAM
#define WIDGET_IP_ADDRESS 	   	 14 // nnn.nnn.nnn.nnn

// widget hints for integer arrays
#define WIDGET_ARRAY_HEADER_VERTICAL 15 // array layout specification
#define WIDGET_ARRAY_HEADER_HORIZONTAL 16 // array layout specification

// widget hints for STRING_PARAM
#define WIDGET_TEXT_ENTRY 		 3 // normal text entry field
#define WIDGET_PASSWORD 		 4 // uses password entry field
#define WIDGET_TITLE_LINE 		 5 // layout hint - read only
#define WIDGET_LINE_ONLY 		 6 // layout hint - read only
#define WIDGET_TITLE_ONLY 		 7 // layout hint - read only
#define WIDGET_PAGE_TAB 		 8 // layout hint - read only
#define WIDGET_LICENSE 			 9 // RossKeys license adapter
#define WIDGET_TITLE_HEADER 	 10 // layout hint - read only
#define WIDGET_ICON_DISPLAY 	 12 // layout hint - read only
#define WIDGET_MULTILINE_TEXT_ENTRY 		 14 // normal text entry field

// widget hints for STRING_PARAM (used with special OID 255.1)
#define WIDGET_NAME_OVERRIDE_APPEND  0
#define WIDGET_NAME_OVERRIDE_REPLACE 1

#endif