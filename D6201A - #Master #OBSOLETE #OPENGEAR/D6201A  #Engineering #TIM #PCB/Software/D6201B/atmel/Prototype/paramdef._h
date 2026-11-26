/****************************************************************************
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
***************************************************************************/
#ifndef __PARAMDEF_H
#define __PARAMDEF_H

#define INT_PARAM_TYPE       INT16_PARAM_TYPE
#define INT_PARAM_SIZE 		 INT16_PARAM_SIZE

// parameter types supported
#define INT8U_PARAM_TYPE     1
#define INT16_PARAM_TYPE 	 2
#define INT16U_PARAM_TYPE 	 3
#define INT32_PARAM_TYPE 	 4
#define INT32U_PARAM_TYPE 	 5
#define FLOAT_PARAM_TYPE 	 6
#define STRING_PARAM_TYPE 	 7
#define BOOLEAN_PARAM_TYPE 	 8
#define COMMAND_PARAM_TYPE 	 9
#define ALARM_PARAM_TYPE 	 10

// length for each parameter type
#define INT8U_PARAM_SIZE 	 1
#define INT16_PARAM_SIZE 	 2
#define INT16U_PARAM_SIZE 	 2
#define INT32_PARAM_SIZE 	 4
#define INT32U_PARAM_SIZE 	 4
#define FLOAT_PARAM_SIZE 	 4
#define STRING_PARAM_SIZE 	 1
#define BOOLEAN_PARAM_SIZE 	 1
#define COMMAND_PARAM_SIZE 	 1
#define ALARM_PARAM_SIZE 	 2

// settings for the access flag
#define ACCESS_READWRITE     0x01
#define ACCESS_READONLY 	 0x00

// this means do not store the value
#define EETAG_NONE 	 	     0x0000

// supported widget types
#define WIDGET_NONE 	 	 0x00
#define WIDGET_COMBO 		 0x01
#define WIDGET_RADIO 		 0x02
//3-28 • Communication Protocols openGear Development Guide (Iss. 02)
#define WIDGET_HSLIDER 		 0x03
#define WIDGET_VSLIDER 		 0x04

// precision is used for numerical displays
#define PRECISION_PCT 	 	 0x80    // display as percent
#define PRECISION_NONE 		 0x00
#define PRECISION_0 		 0x00 	 // display whole numbers only
#define PRECISION_1 		 0x01 	 // display with one digit after the decimal
#define PRECISION_2 		 0x02
#define PRECISION_3 		 0x03

// constraint types
#define NULL_CONSTRAINT 	 0 	 	 // unconstrained
#define RANGE_CONSTRAINT 	 1 		 // constrained by min and max
#define CHOICE_CONSTRAINT 	 2 		 // choice of several values
#define ALARM_TABLE 		 10 	 // alarm encoded as a bit field
#define NULL_LENGTH 		 0 		 // length of a NULL object

#endif