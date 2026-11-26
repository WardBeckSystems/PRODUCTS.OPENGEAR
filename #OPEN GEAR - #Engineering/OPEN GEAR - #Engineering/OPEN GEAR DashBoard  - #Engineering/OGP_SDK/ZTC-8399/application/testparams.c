// Filename: testparams.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Some parameters to test the database.


#include <stdio.h>
#include <string.h>

#include "common/checkarg.h"
#include "common/clock.h"
#include "common/product.h"
#include "common/ogpdef.h"

#include "params/extintconst.h"
#include "params/intconstobj.h"
#include "params/filedownloadobj.h"
#include "params/intarray.h"
#include "params/int32array.h"
#include "params/intparam.h"
#include "params/int32param.h"
#include "params/intrange.h"
#include "params/intrangestep.h"
#include "params/int32rangestep.h"
#include "params/intchoice.h"
#include "params/floatparam.h"
#include "params/floatrange.h"
#include "params/floatrangestep.h"
#include "params/stringparam.h"
#include "params/stringchoice.h"
#include "params/stringarray.h"
#include "params/paramdef.h"
#include "params/alarmtable.h"

#include "framework/parman.h"
#include "framework/parcomm.h"

#include "hwif.h"
#include "lm86drv.h"
#include "testparams.h"
#include "vsync.h"
#include "ztcoids.h"
#include "ztcboard.h"
#include "ztcmenus.h"
#include "psb_test.h"
#include "ztcparams.h"  // TODO - remove circular dependency

// define ee tags to be the same as oids
#define TAG_FRAC      OID_FRAC
#define TAG_CARDNAME  OID_CARDNAME

#define FAN_DOOR_CLOSED  1
#define FAN_DOOR_OPEN    2


//===========================================================================//
// product name
static StringParam productStringParam =
{
   "Product",            // default value
   20,                   // maximum length
   getProductName,       // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param productViewParam =
{
   "Product",           // name
   OID_PRODUCT_VIEW,    // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXT_ENTRY,   // widget
   &stringParamType,    // type
   &productStringParam  // type-specific content
};

//===========================================================================//
// supplier name
static StringParam supplierStringParam =
{
   "n/a",                // default value
   32,                   // maximum length
   getSupplierName,      // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param supplierViewParam =
{
   "Supplier",          // name
   OID_SUPPLIER_VIEW,   // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXT_ENTRY,   // widget
   &stringParamType,    // type
   &supplierStringParam  // type-specific content
};

//===========================================================================//
// floating point slider
// range constraint that limits to [0, 10] in steps of 0.2
const float fracVals[] = { 1, 10, 0.5};//, 1, 10 };
FloatConstraint fracRange = MAKE_FLOAT_RANGE_STEP(fracVals);
const float extVals[] = { 0, 20, 0, 20 };
FloatConstraint extRange = MAKE_FLOAT_RANGE(extVals);

// gang together OID_FRAC and OID_FLOAT_VSLIDER
void setFracVal(float val)
{
   setFrac(val);
   reportParamValue(OID_FLOAT_VSLIDER);
   reportParamValue(OID_FLOAT_PROGRESS);
}
void setElevation(float val)
{
   setFrac(val);
   reportParamValue(OID_FRAC);
   reportParamValue(OID_FLOAT_PROGRESS);
}

/**
 *  Finally, we can define the parameters
 *  Note that the get and set functions come from <hwif.h>
 */
FloatParam fracFloatParam =
{
   0,                   // default value
   getFrac,             // get function
   setFracVal,          // set function
   &fracRange           // constraint
};

Param fracParam =
{
   "frac",              // name
   OID_FRAC,            // oid
   TAG_FRAC,            // tag
   ACCESS_READWRITE,    // access
   PRECISION_3,         // precision - single digit
   WIDGET_HSLIDER,      // widget
   &floatParamType,     // type
   &fracFloatParam      // type-specific content
};

//===========================================================================//
// button to reset frac
#define RESET_CMD  77
static const NamedChoice resetValues[] =
{
   {  RESET_CMD,  "Reset" },
};

static IntConstraint resetChoice = MAKE_INT_CHOICE(resetValues);
void resetFrac(int val)
{
   if (val == RESET_CMD)
      defaultParamValue(OID_FRAC);
}

static IntParam resetFracIntParam =
{
   RESET_CMD,           // default value
   NULL,                // get function
   resetFrac,           // set function
   &resetChoice         // constraint
};

Param resetFracParam =
{
   "Reset Frac",        // name
   OID_FRAC_RESET,      // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   2,//WIDGET_BUTTON_NO_PROMPT,// widget
   &intParamType,       // type
   &resetFracIntParam   // type-specific content
};

//===========================================================================//
// user-defined card name
static const char * const cardNames[] = 
{
   "Zeus Test Card",
   "ZTC",
   "Johnny",
   "Matilda",
};

static StringConstraint cardChoice = MAKE_STRING_CHOICE(cardNames);

StringParam cardNameStringParam =
{
   "Zeus Test Card",    // default value
   20,                  // maximum length
   getCardName,         // get function
   setCardName,         // set function
   &cardChoice          // constraint
};

Param cardNameParam =
{
   "Card Name",         // name
   OID_CARDNAME,        // oid
   TAG_CARDNAME,        // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_ENTRY,  // widget
   &stringParamType,    // type
   &cardNameStringParam // type-specific content
};

//===========================================================================//
// total power in watts
char* getPowerWatts(char* buffer)
{
   int power = getPowerConsumption() + 50;  // round to nearest 10th
   if (buffer)
      csprintf(buffer, "%d.%d", power / 1000, (power % 1000) / 100);
   return buffer;
}

StringParam powerStringParam =
{
   "0",                 // default value
   20,                  // maximum length
   getPowerWatts,       // get function
   NULL,                // set function
   NULL                 // constraint
};

Param powerWatts =
{
   "Total Power (W)",   // name
   OID_POWER_WATTS,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &powerStringParam    // type-specific content
};

//===========================================================================//
// load current
IntParam loadCurrentIntParam =
{
   0,                   // default value
   getLoadCurrent,      // get function
   NULL,                // set function
   NULL                 // constraint
};

Param loadCurrent =
{
   "Load current (mA)", // name
   OID_LOAD_CURRENT,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &loadCurrentIntParam // type-specific content
};

//===========================================================================//
// logic current
IntParam logicCurrentIntParam =
{
   0,                    // default value
   getLogicCurrent,      // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param logicCurrent =
{
   "Logic current (mA)", // name
   OID_LOGIC_CURRENT,    // oid
   EETAG_NONE,           // tag
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_NONE,          // widget
   &intParamType,        // type
   &logicCurrentIntParam // type-specific content
};

//===========================================================================//
// temperature sensor 1
int getTemperature1(void) { return lm86ReadTemp(0); }
IntParam tempSensor1IntParam =
{
   0,                   // default value
   getTemperature1,     // get function
   NULL,                // set function
   NULL                 // constraint
};

Param tempSensor1 =
{
   "Temp_1 (C)",        // name
   OID_TEMP_1,          // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &tempSensor1IntParam // type-specific content
};

//===========================================================================//
// temperature sensor 2
int getTemperature2(void) { return lm86ReadTemp(1); }
IntParam tempSensor2IntParam =
{
   0,                   // default value
   getTemperature2,     // get function
   NULL,                // set function
   NULL                 // constraint
};

Param tempSensor2 =
{
   "Temp_2 (C)",        // name
   OID_TEMP_2,          // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &tempSensor2IntParam // type-specific content
};

//===========================================================================//
// temperature sensor 3
int getTemperature3(void) { return lm86ReadTemp(2); }
IntParam tempSensor3IntParam =
{
   0,                   // default value
   getTemperature3,     // get function
   NULL,                // set function
   NULL                 // constraint
};

Param tempSensor3 =
{
   "Temp_3 (C)",        // name
   OID_TEMP_3,          // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &tempSensor3IntParam // type-specific content
};

//===========================================================================//
// temperature sensor 4
int getTemperature4(void) { return lm86ReadTemp(3); }
IntParam tempSensor4IntParam =
{
   0,                   // default value
   getTemperature4,     // get function
   NULL,                // set function
   NULL                 // constraint
};

Param tempSensor4 =
{
   "Temp_4 (C)",        // name
   OID_TEMP_4,          // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &tempSensor4IntParam // type-specific content
};

//===========================================================================//
// reference status 1
const NamedChoice refValues[] =
{
   {  REF_TYPE_NONE,    "None" },
   {  REF_TYPE_NTSC,    "NTSC" },
   {  REF_TYPE_PAL,     "PAL" }
};

IntConstraint refChoice = MAKE_INT_CHOICE(refValues);

IntParam refStatus1IntParam =
{
   0,                   // default value
   getRef1Type,         // get function
   NULL,                // set function
   &refChoice            // constraint
};

Param refStatus1 =
{
   "Reference_1",       // name
   OID_REF1_STATUS,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &refStatus1IntParam  // type-specific content
};

//===========================================================================//
// reference status 2
IntParam refStatus2IntParam =
{
   0,                   // default value
   getRef2Type,         // get function
   NULL,                // set function
   &refChoice            // constraint
};

Param refStatus2 =
{
   "Reference_2",       // name
   OID_REF2_STATUS,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &refStatus2IntParam  // type-specific content
};

//===========================================================================//
// boot count parameter

static uint16 bootCount = 0;
static int getBootCount(void) 
{
   return bootCount;
}

static void setBootCount(int count)
{
   bootCount = count;
}

void incrementBootCount(void)
{
   bootCount++;
   reportParamValue(OID_BOOTCOUNT);
}

IntParam bootCountIntParam =
{
   0,                   // default value
   getBootCount,        // get function
   setBootCount,        // set function
   NULL                 // constraint
};

Param bootCountParam =
{
   "Boot Count",        // name
   OID_BOOTCOUNT,       // oid
   OID_BOOTCOUNT,       // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXTBOX,      // widget
   &intParamType,       // type
   &bootCountIntParam   // type-specific content
};

//===========================================================================//
// extended choice selector

static int outputChan = 1;
static int getOutputChan(void)
{
   return outputChan;
}
static void setOutputChan(int chan) 
{
   outputChan = chan;
}

static const NamedChoice outputValues[] =
{
   {   1, "Channel  1" },
   {   2, "Channel  2" },
   {   3, "Channel  3" },
   {   4, "Channel  4" },
   {   5, "Channel  5" },
   {   6, "Channel  6" },
   {   7, "Channel  7" },
   {   8, "Channel  8" },
   {   9, "Channel  9" },
   {  10, "Channel 10" },
   {  11, "Channel 11" },
   {  12, "Channel 12" },
   {  13, "Channel 13" },
   {  14, "Channel 14" },
   {  15, "Channel 15" },
   {  16, "Channel 16" },
   {  17, "Channel 17" },
   {  18, "Channel 18" },
   {  19, "Channel 19" },
   {  20, "Channel 20" },
   {  21, "Channel 21" },
   {  22, "Channel 22" },
   {  23, "Channel 23" },
   {  24, "Channel 24" },
   {  25, "Channel 25" },
   {  26, "Channel 26" },
   {  27, "Channel 27" },
   {  28, "Channel 28" },
   {  29, "Channel 29" },
   {  30, "Channel 30" },
   {  31, "Channel 31" },
   {  32, "Channel 32" },
   {  33, "Channel 33" },
   {  34, "Channel 34" },
   {  35, "Channel 35" },
   {  36, "Channel 36" },
   {  37, "Channel 37" },
   {  38, "Channel 38" },
   {  39, "Channel 39" },
   {  40, "Channel 40" },
};

static IntConstraint outputChoice = MAKE_INT_CHOICE(outputValues);
static IntConstraint extOutputChoice = 
   MAKE_EXT_INT_CONSTRAINT(OID_OUT_SELECT, outputChoice);
ExternalObj outputChoiceObj = 
   MAKE_INT_CONSTRAINT_OBJECT(OID_OUT_SELECT, outputChoice); 

static const NamedChoice contentValues[] =
{
   {   1, "News" },
   {   2, "Headlines" },
   {   3, "Commentary" },
   {   4, "Sports" },
   {   5, "Weather" },
   {   6, "Euro News (BBC)" },
   {   7, "US News (NBC)" },
   {   8, "News - en Francais" },
   {   9, "Talk Talk" },
   {  10, "Discovery" },
   {  11, "Nature" },
   {  12, "Science 1" },
   {  13, "Science 2" },
   {  14, "History" },
   {  15, "Hi tech" },
   {  16, "Hockey" },
   {  17, "Wrestling" },
   {  18, "Simpsons" },
   {  19, "Adventure" },
   {  20, "Space Channel" },
   {  21, "Futurama" },
   {  22, "Commentary" },
   {  23, "Movies" },
   {  24, "Classics" },
   {  25, "Adult" },
   {  26, "Fantasy" },
   {  27, "Cartoons" },
   {  28, "Music - Rap" },
   {  29, "Music - Rock" },
   {  30, "Community" },
   {  31, "Food" },
   {  32, "Automotive" },
   {  33, "Home Repairs" },
   {  34, "Knitting" },
   {  35, "Cooking" },
   {  36, "Gardening" },
   {  37, "Parliament" },
   {  38, "City Hall" },
   {  39, "Trivia" },
   {  40, "Geraldo" },
};

static IntConstraint contentChoice = MAKE_INT_CHOICE(contentValues);
static IntConstraint extContentChoice = 
   MAKE_EXT_INT_CONSTRAINT(OID_OUT_SELECT + 1, contentChoice);
ExternalObj contentChoiceObj = 
   MAKE_INT_CONSTRAINT_OBJECT(OID_OUT_SELECT + 1, contentChoice); 

static IntParam outputChanIntParam =
{
   1,                   // default value
   getOutputChan,       // get function
   setOutputChan,       // set function
   &extContentChoice    // constraint
};

Param outputChanParam =
{
   "Selected Output",   // name
   OID_OUT_SELECT,      // oid
   OID_OUT_SELECT,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intParamType,       // type
   &outputChanIntParam  // type-specific content
};

// alternate version with content names
static IntParam outputChanIntParamExt =
{
   1,                   // default value
   getOutputChan,       // get function
   setOutputChan,       // set function
   &extOutputChoice     // constraint
};

Param outputChanParamExt =
{
   "Selected Output",   // name
   OID_OUT_SELECT,      // oid
   OID_OUT_SELECT,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intParamType,       // type
   &outputChanIntParamExt  // type-specific content
};

//===========================================================================//
// horizontal tab header
static StringParam horzTabStringParam =
{
   "Horizontal",        // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param horzTabParam =
{
   "H-Tab",             // name
   OID_TAB_HORZ,        // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_PAGE_TAB,     // widget
   &stringParamType,    // type
   &horzTabStringParam  // type-specific content
};

static char vertTabName[13];

static char* getVertTabName (char* buffer)
{
    if (vertTabName[0] == '\0')
	{
	   cstrcpy (buffer, "Vertical");
	}
	else
	{
	   strcpy (buffer, vertTabName);	  
	}
	return buffer;
}

static void setVertTabName (char* buffer)
{
   strncpy (vertTabName, buffer, 13);
   reportParamValue (OID_TAB_VERT);
}

//===========================================================================//
// vertical tab header
static StringParam vertTabStringParam =
{
   "Vertical",          // default value
   12,                  // maximum length
   getVertTabName,      // get function
   setVertTabName,      // set function
   NULL                 // constraint
};

Param vertTabParam =
{
   "V-Tab",             // name
   OID_TAB_VERT,        // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_PAGE_TAB,     // widget
   &stringParamType,    // type
   &vertTabStringParam  // type-specific content
};

Param vertTabUpdateParam =
{
   "V-Tab Update",      // name
   OID_TAB_VERT_UDDATE, // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_DEFAULT,      // widget
   &stringParamType,    // type
   &vertTabStringParam  // type-specific content
};

//===========================================================================//
// vertical tab header
static StringParam radioTabStringParam =
{
   "Matrix",            // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param radioTabParam =
{
   "M-Tab",             // name
   OID_TAB_RADIO,       // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_PAGE_TAB,     // widget
   &stringParamType,    // type
   &radioTabStringParam // type-specific content
};

//===========================================================================//
// separator params
static StringParam sep1StringParam =
{
   "Card Info",         // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam1 =
{
   "Sep-1",             // name
   OID_SEPARATOR1,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_LINE,   // widget
   &stringParamType,    // type
   &sep1StringParam     // type-specific content
};

static StringParam sep2StringParam =
{
   "Line Only",         // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam2 =
{
   "Sep-2",             // name
   OID_SEPARATOR_LINE,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_LINE_ONLY,    // widget
   &stringParamType,    // type
   &sep2StringParam     // type-specific content
};

static StringParam sep3StringParam =
{
   "Other Stuff",       // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam3 =
{
   "Sep-3",             // name
   OID_SEPARATOR3,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_ONLY,   // widget
   &stringParamType,    // type
   &sep3StringParam     // type-specific content
};

static StringParam sep4StringParam =
{
   "Choice Selectors",  // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam4 =
{
   "Sep-4",             // name
   OID_SEPARATOR4,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &sep4StringParam     // type-specific content
};

static StringParam sep5StringParam =
{
   "Binary Selectors",  // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam5 =
{
   "Sep-5",             // name
   OID_SEPARATOR5,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &sep5StringParam     // type-specific content
};

static StringParam sep6StringParam =
{
   "String Fields",     // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam6 =
{
   "Sep-6",             // name
   OID_SEPARATOR6,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &sep6StringParam     // type-specific content
};

//===========================================================================//
// choice selectors
static const NamedChoice simpsonValues[] =
{
   {   1, "Bart" },
   {   2, "Lisa" },
   {   3, "Homer" },
   {   4, "Marge" },
};

static IntConstraint simpsonChoice = MAKE_INT_CHOICE(simpsonValues);

static const NamedChoice simpsonValuesExt[] =
{
//   {   1, "Bart" },
//   {   2, "Lisa" },
//   {   3, "Homer" },
//   {   4, "Marge" },
   {   5, "Maggie" },
   {   6, "Abe" },
   {   7, "Moe" },
};

static IntConstraint simpsonChoiceExt = MAKE_INT_CHOICE(simpsonValuesExt);

// simpsons character choice selection
static int simpson = 1;
static int getSimpson(void)     {  return simpson; }
static void setSimpson(int val) {  simpson = val;  }

// simpsons character radio selection
static int hRadio = 1;
static int getHRadio(void)      {  return hRadio; }
static void setHRadio(int val)  {  hRadio = val;  }

// simpsons character vertical radio selection
static int vRadio = 1;
static int getVRadio(void)      {  return vRadio; }
static void setVRadio(int val)  {  vRadio = val;  }

// ensure the value is legal for the short choice list
void trimRadio(void)
{
   if (vRadio > 4)
   {
      defaultParamValue(OID_CHOICE_RADIOV);
   }
}

static IntParam simpsonIntParam =
{
   1,                   // default value
   getSimpson,          // get function
   setSimpson,          // set function
   &simpsonChoice       // constraint
};

Param simpsonParam =
{
   "Character",         // name
   OID_CHOICE_COMBO,    // oid
   OID_CHOICE_COMBO,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intParamType,       // type
   &simpsonIntParam     // type-specific content
};

// read-only version of this param
Param simpsonParamRO =
{
   "Character",         // name
   OID_CHOICE_COMBO,    // oid
   OID_CHOICE_COMBO,    // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intParamType,       // type
   &simpsonIntParam     // type-specific content
};

static IntParam hRadioIntParam =
{
   1,                   // default value
   getHRadio,           // get function
   setHRadio,           // set function
   &simpsonChoice       // constraint
};

Param hRadioParam =
{
   "Radio Choice",      // name
   OID_CHOICE_RADIOH,   // oid
   OID_CHOICE_RADIOH,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,       // type
   &hRadioIntParam      // type-specific content
};

static IntParam vRadioIntParam =
{
   1,                   // default value
   getVRadio,           // get function
   setVRadio,           // set function
   &simpsonChoice       // constraint
};

Param vRadioParam =
{
   "Vertical Radio",      // name
   OID_CHOICE_RADIOV,   // oid
   OID_CHOICE_RADIOV,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO, //   WIDGET_RADIO_VERTICAL,    // widget
   &intParamType,       // type
   &vRadioIntParam      // type-specific content
};

static IntParam vRadioIntParamExt =
{
   1,                   // default value
   getVRadio,           // get function
   setVRadio,           // set function
   &simpsonChoiceExt    // constraint
};

Param vRadioParamExt =
{
   "Vertical Radio",      // name
   OID_CHOICE_RADIOV,   // oid
   OID_CHOICE_RADIOV,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO, //   WIDGET_RADIO_VERTICAL,    // widget
   &intParamType,       // type
   &vRadioIntParamExt   // type-specific content
};

//===========================================================================//
// binary choice selectors
#define CHOICE_NO  0
#define CHOICE_YES 1
static const NamedChoice yesNoValues[] =
{
   {   CHOICE_NO,  "No" },
   {   CHOICE_YES, "Yes" },
};

static IntConstraint yesNoChoice = MAKE_INT_CHOICE(yesNoValues);

// binary choice selectors
#define CHOICE_OFF 0
#define CHOICE_ON  1
static const NamedChoice onOffValues[] =
{
   {   CHOICE_OFF, "Off" },
   {   CHOICE_ON, "On" },
};

static IntConstraint onOffChoice = MAKE_INT_CHOICE(onOffValues);

//===========================================================================//
// binary choice selectors
// yes/no toggle selection
static int toggler = CHOICE_YES;
static int getToggler(void)      {  return toggler; }
static void setToggler(int val)
{
   toggler = val;
   reportParamValue(OID_DISPLAY_TOGGLE);
   reportParamValue(OID_ICON_DISPLAY);
}

static IntParam toggleIntParam =
{
   CHOICE_YES,          // default value
   getToggler,          // get function
   setToggler,          // set function
   &onOffChoice         // constraint
};

Param toggleParam =
{
   "Bold Toggler",      // name
   OID_CHOICE_TOGGLE,   // oid
   OID_CHOICE_TOGGLE,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_TOGGLE,// widget
   &intParamType,       // type
   &toggleIntParam     // type-specific content
};

static IntParam toggleViewIntParam =
{
   CHOICE_YES,          // default value
   getToggler,          // get function
   NULL,                // set function
   &onOffChoice         // constraint
};

Param toggleViewParam =
{
   "Toggler State",     // name
   OID_DISPLAY_TOGGLE,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intParamType,       // type
   &toggleViewIntParam  // type-specific content
};

// yes/no checkBox selection
static int checker = CHOICE_YES;
static int getChecker(void)      {  return checker; }
static void setChecker(int val)
{
  checker = val;
  reportParamValue(OID_DISPLAY_CHECK);
  reportParamValue(OID_UPLOAD_URL);
}

static IntParam checkBoxIntParam =
{
   CHOICE_YES,          // default value
   getChecker,          // get function
   setChecker,          // set function
   &yesNoChoice         // constraint
};

Param checkBoxParam =
{
   "Enable Upload",     // name
   OID_CHOICE_CHECK,    // oid
   OID_CHOICE_CHECK,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_CHECKBOX,     // widget
   &intParamType,       // type
   &checkBoxIntParam    // type-specific content
};

static IntParam checkViewIntParam =
{
   CHOICE_YES,          // default value
   getChecker,          // get function
   NULL,                // set function
   &yesNoChoice         // constraint
};

Param checkViewParam =
{
   "Check View",        // name
   OID_DISPLAY_CHECK,   // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intParamType,       // type
   &checkViewIntParam   // type-specific content
};

//===========================================================================//
// Array headers providing element names

static const NamedChoice channelValues[] =
{
   {  0, "Chan 01" },
   {  1, "Chan 02" },
   {  2, "Chan 03" },
   {  3, "Chan 04" },
};

static IntConstraint channelChoice = MAKE_INT_CHOICE(channelValues);

//===========================================================================//
// array of channel names
static uint8 channelNameIdx[4];
static int getChannelName(int ix) { return channelNameIdx[ix]; }
static void setChannelName (int ix, int val)
{
   if (ix < 4)
   { 
     channelNameIdx[ix] = val; 
	 reportParamValue(OID_ARRAY_HORZ);	 
	 reportParamValue(OID_ARRAY_VERT);
   }
}

IntArray chanNameIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getChannelName,      // get function
   setChannelName,      // set function
   &channelChoice       // constraint
};
// UTF-8 code
static const char horzHeaderParamName [] = {0xE9, 0xA2, 0x91, 0xE9, 0x81, 0x93, 0};

Param horzHeaderParam =
{
//   "Channel",           // name
   horzHeaderParamName,  // name 
   OID_ARRAY_HORZ,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
   &intArrayType,       // type
   &chanNameIntArray    // type-specific content
};

Param vertHeaderParam =
{
   "Channel",           // name
   OID_ARRAY_VERT,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_VERTICAL, // widget
   &intArrayType,       // type
   &chanNameIntArray    // type-specific content
};

Param vertHeaderUpdateParam =
{
   "Channel Update",           // name
   OID_ARRAY_VERT_UPDATE,   // oid
   OID_ARRAY_VERT_UPDATE,    // tag
   ACCESS_READWRITE,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX, // widget
   &intArrayType,       // type
   &chanNameIntArray    // type-specific content
};

Param radioHeaderParam =
{
   "Channel",           // name
   OID_RADIO_HEADER,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_VERTICAL, // widget
   &intArrayType,       // type
   &chanNameIntArray    // type-specific content
};

Param radioHeaderParamAlt =
{
   "Channel",           // name
   OID_RADIO_HEADER,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
   &intArrayType,       // type
   &chanNameIntArray    // type-specific content
};

//===========================================================================//
// source selection for each channel
static int sourceVals[4];
static int getSourceVal(int ix)
{
   return sourceVals[ix];
}
static void setSourceVal(int ix, int val)
{
   sourceVals[ix] = val;
}

static const char sourceValue_0 [] = {'A', 'E', 'S', '1', ' ',
                                       0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
static const char sourceValue_2 [] = {'A', 'E', 'S', '2', ' ',
                                       0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
static const char sourceValue_4 [] = {'A', 'E', 'S', '4', ' ', 
                                      0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
static const char sourceValue_6 [] = {'A', 'E', 'S', '6', ' ', 
                                      0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
							   

const NamedChoice sourceValues[] =
{
//   {  0, "AES1 Left" },
   {  0, sourceValue_0 },
   {  1, "AES1 Right"  },
   {  2, sourceValue_2 },
   {  3, "AES2 Right"  },
   {  4, sourceValue_4 },
   {  5, "AES3 Right"  },
   {  6, sourceValue_6 },
   {  7, "AES4 Right" },
};

IntConstraint sourceChoice = MAKE_INT_CHOICE(sourceValues);

IntArray sourceIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getSourceVal,        // get function
   setSourceVal,        // set function
   &sourceChoice        // constraint
};

Param sourceParam =
{
   "Source",            // name
   OID_ARRAY_SOURCE,    // oid
   OID_ARRAY_SOURCE,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intArrayType,       // type
   &sourceIntArray      // type-specific content
};

// read-only version of the parameter
Param sourceParamRO =
{
   "Source",            // name
   OID_ARRAY_SOURCE,    // oid
   OID_ARRAY_SOURCE,    // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,    // widget
   &intArrayType,       // type
   &sourceIntArray      // type-specific content
};

//===========================================================================//
#define MAX_CHAN_NAME_LEN 8 // including the null character
#define MAX_NUM_CHANS     4

static uint8 chanNameStr [MAX_CHAN_NAME_LEN * MAX_NUM_CHANS];

static char* getChanNameStr (int ix, char* buffer)
{
   strcpy (buffer, &chanNameStr[ix * MAX_CHAN_NAME_LEN]);
   return buffer;
}

static void  setChanNameStr (int ix, char* newval)
{
   strncpy (&chanNameStr[ix * MAX_CHAN_NAME_LEN], newval, MAX_CHAN_NAME_LEN);   
}


StringArray chanNameStrArray =
{
   "Chan",                                  // default value
   (MAX_CHAN_NAME_LEN + 1)*MAX_NUM_CHANS,   // max size of the array(serialized)
   NULL,                                    // get current index
   getChanNameStr,                          // get function
   setChanNameStr,                          // set function
   NULL                                     // constraint
};

Param chanNameStrParam =
{
   "Horizontal Channel",  // name
   OID_ARRAY_CHAN_STR_HOR,    // oid
   OID_ARRAY_CHAN_STR_HOR,    // tag
   ACCESS_READONLY,       // access
   MAX_CHAN_NAME_LEN - 1, // precision
   WIDGET_ICON_DISPLAY,   // widget
   &stringArrayType,       // type
   &chanNameStrArray      // type-specific content
};

// 
// user-defined card name
static const char * const chanVerNames[] = 
{
   "CH 001",
   "CH 002",
   "CH 003",
   "CH 004",
};

static StringConstraint chanVerChoices = MAKE_STRING_CHOICE(chanVerNames);

StringArray chanNameVerStrArray =
{
   "Chan",                                  // default value
   (MAX_CHAN_NAME_LEN + 1)*MAX_NUM_CHANS,   // max size of the array(serialized)
   NULL,                                    // get current index
   getChanNameStr,                          // get function
   setChanNameStr,                          // set function
   &chanVerChoices                          // constraint
};


Param chanNameStrVerParam =
{
   "Vertical Channel",  // name
   OID_ARRAY_CHAN_STR_VER,    // oid
   OID_ARRAY_CHAN_STR_VER,    // tag
   ACCESS_READWRITE,      // access
   MAX_CHAN_NAME_LEN - 1, // precision
   WIDGET_COMBO_ENTRY,    // widget
   &stringArrayType,       // type
   &chanNameVerStrArray      // type-specific content
};

Param chanNameStrVerHiddenParam =
{
   "Hidden Channel",  // name
   OID_ARRAY_CHAN_STR_VER_HIDDEN,    // oid
   OID_ARRAY_CHAN_STR_VER_HIDDEN,    // tag
   ACCESS_READWRITE,      // access
   MAX_CHAN_NAME_LEN - 1, // precision
   WIDGET_PAGE_TAB,        // widget
   &stringArrayType,       // type
   &chanNameVerStrArray      // type-specific content
};


//===========================================================================//
// source inversion for each channel
static int inverted[4];
static int getInverted(int ix)
{
   return inverted[ix];
}
static void setInverted(int ix, int val)
{
   inverted[ix] = val;
}

static IntArray invertIntArray =
{
   CHOICE_NO,           // default value
   4,                   // number of elements
   NULL,                // get current index
   getInverted,         // get function
   setInverted,         // set function
   &yesNoChoice         // constraint
};

Param invertParam =
{
   "Invert",            // name
   OID_ARRAY_INVERT,    // oid
   OID_ARRAY_INVERT,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_CHECKBOX,     // widget
   &intArrayType,       // type
   &invertIntArray      // type-specific content
};

// read-only version of the parameter
Param invertParamRO =
{
   "Invert",            // name
   OID_ARRAY_INVERT,    // oid
   OID_ARRAY_INVERT,    // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_CHECKBOX,     // widget
   &intArrayType,       // type
   &invertIntArray      // type-specific content
};

//===========================================================================//
// delay for each channel
// range constraint that limits to [0, 10] in steps of 0.1
static int delayMillis[4];
static int getDelayMillis(int ix)
{
   return delayMillis[ix];
}
static void setDelayMillis(int ix, int val)
{
   delayMillis[ix] = val;
}

const int delayVals[] = { 0, 1000, 7 };
IntConstraint delayRange = MAKE_INT_RANGE_STEP(delayVals);

static IntArray delayIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getDelayMillis,      // get function
   setDelayMillis,      // set function
   &delayRange          // constraint
};

Param delayParam =
{
   "Delay Array (ms)",        // name
   OID_ARRAY_DELAY,     // oid
   OID_ARRAY_DELAY,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_VSLIDER,      // widget
   &intArrayType,       // type
   &delayIntArray       // type-specific content
};

// read-only version of the parameter
Param delayParamRO =
{
   "Delay (ms)",        // name
   OID_ARRAY_DELAY,     // oid
   OID_ARRAY_DELAY,     // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_VSLIDER,      // widget
   &intArrayType,       // type
   &delayIntArray       // type-specific content
};

//===========================================================================//
// gain for each channel
// range constraint that limits to [0, 10] in steps of 0.1
const int gainVals[] = { 0, 100, 0, 10 };
IntConstraint gainRange = MAKE_INT_RANGE(gainVals);
IntConstraint gainRangeExt = MAKE_EXT_INT_CONSTRAINT(OID_ARRAY_GAIN, gainRange);
ExternalObj gainRangeObj = MAKE_INT_CONSTRAINT_OBJECT(OID_ARRAY_GAIN, gainRange); 

static int gainDB[4];
static int getGainDB(int ix)
{
   return gainDB[ix];
}
static void setGainDB(int ix, int val)
{
   gainDB[ix] = val;
}

static IntArray gainIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getGainDB,           // get function
   setGainDB,           // set function
   &gainRange           // constraint
};

Param gainParam =
{
   "Gain (dB)",         // name
   OID_ARRAY_GAIN,      // oid
   OID_ARRAY_GAIN,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision
   WIDGET_SPINNER,      // widget
   &intArrayType,       // type
   &gainIntArray        // type-specific content
};

//===========================================================================//
// source selection for each channel
static int destination[4];
static int getDestination(int ix)
{
   return destination[ix];
}
static void setDestination(int ix, int val)
{
   destination[ix] = val;
}

const NamedChoice destValues[] =
{
   {  0, "Bart" },
   {  1, "Lisa" },
};

IntConstraint destChoice = MAKE_INT_CHOICE(destValues);

static IntArray destIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getDestination,      // get function
   setDestination,      // set function
   &destChoice          // constraint
};

Param destParam =
{
   "Destination",       // name
   OID_ARRAY_DEST,      // oid
   OID_ARRAY_DEST,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_RADIO_VERTICAL,    // widget
   &intArrayType,       // type
   &destIntArray        // type-specific content
};

//===========================================================================//
// source selection for each channel
static int srcVals[4];
static int getSrcVal(int ix)
{
   return srcVals[ix];
}
static void setSrcVal(int ix, int val)
{
   srcVals[ix] = val;
}

const NamedChoice srcValues[] =
{
   {  0, "1L  " },
   {  1, "1R  " },
   {  2, "2L  " },
   {  3, "2R  " },
   {  4, "3L  " },
   {  5, "3R  " },
   {  6, "4L  " },
   {  7, "4R  " },
};

IntConstraint srcChoice = MAKE_INT_CHOICE(srcValues);

IntArray radioSrcIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getSrcVal,           // get function
   setSrcVal,           // set function
   &srcChoice           // constraint
};

Param radioSrcParam =
{
   "Audio Source",      // name
   OID_ARRAY_RADSRC,    // oid
   OID_ARRAY_RADSRC,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intArrayType,       // type
   &radioSrcIntArray    // type-specific content
};

// alternate version with vertical radio
Param radioSrcParamAlt =
{
   "Audio Source",      // name
   OID_ARRAY_RADSRC,    // oid
   OID_ARRAY_RADSRC,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_RADIO_VERTICAL, // widget
   &intArrayType,       // type
   &radioSrcIntArray    // type-specific content
};

//===========================================================================//
// controls for extra page
#define HIDE_PAGE  99
static const NamedChoice hideValues[] =
{
   {   HIDE_PAGE,  "Hide" },
};

static IntConstraint hideChoice = MAKE_INT_CHOICE(hideValues);

//===========================================================================//
// binary choice selectors
// yes/no toggle selection
static void setExtraHidden(int val)
{
   if (val == HIDE_PAGE)
      setExtraEnabled(FALSE);
}

static IntParam hideIntParam =
{
   HIDE_PAGE,           // default value
   NULL,                // get function
   setExtraHidden,      // set function
   &hideChoice          // constraint
};

Param hideParam =
{
   "Debug Menu",        // name
   OID_DEBUG_HIDE,      // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &hideIntParam        // type-specific content
};

//===========================================================================//
// password to enable Extra menu
void checkExtraPassword(char* value)
{
   if (cstrcmp("extra", value) == 0)
      setExtraEnabled(TRUE);
   else if (cstrcmp("hide", value) == 0)
      setExtraEnabled(FALSE);
}

StringParam loginStringParam =
{
   "",                  // default value
   20,                  // maximum length
   NULL,                // get function
   checkExtraPassword,  // set function
   NULL                 // constraint
};

Param loginParam =
{
   "Extra Menu Login",  // name
   OID_EXTRA_ENABLE,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_PASSWORD,     // widget
   &stringParamType,    // type
   &loginStringParam    // type-specific content
};

//===========================================================================//
// Feature name string
char* getFeatureName(char* buffer)
{
   if (isExtraEnabled())
      cstrcpy(buffer, "-X");
   else
      cstrcpy(buffer, "");
   return buffer;
}

StringParam featureStringParam =
{
   "",                  // default value
   10,                  // maximum length
   getFeatureName,      // get function
   NULL,                // set function
   NULL                 // constraint
};

Param featureParam =
{
   "Feature",           // name
   OID_FEATURENAME,     // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &featureStringParam    // type-specific content
};

//===========================================================================//
// password to enable debug menu
static char cardName[20];
static char* xgetCardName(char* buffer)
{
   strcpy(buffer, cardName);
   return buffer;
}
static void xsetCardName(char* buffer)
{
   strcpy(cardName, buffer);
}

//===========================================================================//
// params for the numeric page

//===========================================================================//
// header for the float params
static StringParam floatHeaderStringParam =
{
   "Float Variables",   // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param floatHeaderParam =
{
   "FPH",               // name
   OID_FLOAT_HEADER,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &floatHeaderStringParam  // type-specific content
};

//===========================================================================//
// header for the int params
static StringParam intHeaderStringParam =
{
   "Integer Variables", // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param intHeaderParam =
{
   "IntH",              // name
   OID_INT_HEADER,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &intHeaderStringParam  // type-specific content
};

//===========================================================================//
// header for the special int params (IP address)
static StringParam ipHeaderStringParam =
{
   "Special Integers",  // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param ipHeaderParam =
{
   "IPH",               // name
   OID_SPECIAL_HEADER,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &ipHeaderStringParam  // type-specific content
};

//===========================================================================//
// float with horizontal slider
static float azimuth = 0;
static float getAzimuth(void) { return azimuth; }
static void setAzimuth(float val) { azimuth = val; } 
FloatParam floatHorzFloatParam =
{
   0,                   // default value
   getAzimuth,          // get function
   setAzimuth,          // set function
   &fracRange           // constraint
};

Param floatHorzParam =
{
   "Azimuth",           // name
   OID_FLOAT_HSLIDER,   // oid
   OID_FLOAT_HSLIDER,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_3,         // precision - single digit
   WIDGET_HSLIDER,      // widget
   &floatParamType,     // type
   &floatHorzFloatParam      // type-specific content
};

// alternate version with extended range
FloatParam floatHorzFloatParamExt =
{
   0,                   // default value
   getAzimuth,          // get function
   setAzimuth,          // set function
   &extRange            // constraint
};

Param floatHorzParamExt =
{
   "Azimuth",           // name
   OID_FLOAT_HSLIDER,   // oid
   OID_FLOAT_HSLIDER,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_HSLIDER,      // widget
   &floatParamType,     // type
   &floatHorzFloatParamExt      // type-specific content
};

// ensure the value is legal for the smaller azimuth range
void trimAzimuth(void)
{
   if (azimuth > 10)
   {
      defaultParamValue(OID_FLOAT_HSLIDER);
   }
}

//===========================================================================//
// float with vertical slider
//static float elevation = 0;
//static float getElevation(void) { return elevation; }
//static void setElevation(float val) { elevation = val; } 
FloatParam floatVertFloatParam =
{
   0,                   // default value
   getFrac, //getElevation,        // get function
   setElevation,        // set function
   &fracRange           // constraint
};

Param floatVertParam =
{
   "Elevation",           // name
   OID_FLOAT_VSLIDER,   // oid
   OID_FLOAT_VSLIDER,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_3,         // precision - single digit
   WIDGET_VSLIDER,      // widget
   &floatParamType,     // type
   &floatVertFloatParam      // type-specific content
};

// alternate version with horizontal slider
Param floatVertParamAlt =
{
   "Elevation",           // name
   OID_FLOAT_VSLIDER,   // oid
   OID_FLOAT_VSLIDER,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_HSLIDER,      // widget
   &floatParamType,     // type
   &floatVertFloatParam      // type-specific content
};

//===========================================================================//
// float with spinner
static float density = 0;
static float getDensity(void) { return density; }
static void setDensity(float val) { density = val; } 
FloatParam floatSpinFloatParam =
{
   0,                   // default value
   getDensity,          // get function
   setDensity,          // set function
   &fracRange           // constraint
};

Param floatSpinParam =
{
   "Density",           // name
   OID_FLOAT_SPINNER,   // oid
   OID_FLOAT_SPINNER,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_SPINNER,      // widget
   &floatParamType,     // type
   &floatSpinFloatParam  // type-specific content
};

//===========================================================================//
// float with entry field
static float mass = 0;
static float getMass(void) { return mass; }
static void setMass(float val) { mass = val; } 
FloatParam floatTextFloatParam =
{
   0,                   // default value
   getMass,             // get function
   setMass,             // set function
   NULL                 // constraint
};

Param floatTextParam =
{
   "Mass",              // name
   OID_FLOAT_TEXTBOX,   // oid
   OID_FLOAT_TEXTBOX,   // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_TEXTBOX,      // widget
   &floatParamType,     // type
   &floatTextFloatParam  // type-specific content
};

//===========================================================================//
// int with horizontal slider
static int vgain = 0;
static int getVgain(void) { return vgain; }
static void setVgain(int val) { vgain = val; } 
IntParam intHorzIntParam =
{
   0,                   // default value
   getVgain,            // get function
   setVgain,            // set function
   &gainRangeExt        // constraint
};

Param intHorzParam =
{
   "Video gain",        // name
   OID_INT_HSLIDER,     // oid
   OID_INT_HSLIDER,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_HSLIDER,      // widget
   &intParamType,       // type
   &intHorzIntParam     // type-specific content
};

//===========================================================================//
// int with vertical slider
static int chGain = 0;
static int getChGain(void) { return chGain; }
static void setChGain(int val)
{
   chGain = val;
   reportParamValue(OID_INT_PROGRESS);
} 
IntParam intVertIntParam =
{
   0,                   // default value
   getChGain,           // get function
   setChGain,           // set function
   &gainRange           // constraint
};

Param intVertParam =
{
   "Chroma Gain",       // name
   OID_INT_VSLIDER,     // oid
   OID_INT_VSLIDER,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_VSLIDER,      // widget
   &intParamType,       // type
   &intVertIntParam     // type-specific content
};

// alternate version with horizontal slider
Param intVertParamAlt =
{
   "Chroma Gain",       // name
   OID_INT_VSLIDER,     // oid
   OID_INT_VSLIDER,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_HSLIDER,      // widget
   &intParamType,       // type
   &intVertIntParam     // type-specific content
};

//===========================================================================//
// int with spinner
static int cbGain = 0;
static int getCbGain(void) { return cbGain; }
static void setCbGain(int val) { cbGain = val; } 
IntParam intSpinIntParam =
{
   0,                  // default value
   getCbGain,          // get function
   setCbGain,          // set function
   &gainRange          // constraint
};

Param intSpinParam =
{
   "Cb Gain",           // name
   OID_INT_SPINNER,     // oid
   OID_INT_SPINNER,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_SPINNER,      // widget
   &intParamType,       // type
   &intSpinIntParam     // type-specific content
};

//===========================================================================//
// int with entry field
static int offset = 0;
static int getOffset(void) { return offset; }
static void setOffset(int val) { offset = val; } 
IntParam intTextIntParam =
{
   0,                   // default value
   getOffset,           // get function
   setOffset,           // set function
   NULL                 // constraint
};

Param intTextParam =
{
   "Black Offset",      // name
   OID_INT_TEXTBOX,     // oid
   OID_INT_TEXTBOX,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_1,         // precision - single digit
   WIDGET_TEXTBOX,      // widget
   &intParamType,       // type
   &intTextIntParam     // type-specific content
};

//===========================================================================//
// int with IP address
static int32 ipaddress = 0;
static int32 getIpAddress(void) { return ipaddress; }
static void setIpAddress(int32 val) { ipaddress = val; } 
Int32Param ipAddressIntParam =
{
   0,                   // default value
   getIpAddress,        // get function
   setIpAddress,        // set function
   NULL                 // constraint
};

Param ipAddressParam =
{
   "IP Address",        // name
   OID_INT_ADDRESS,     // oid
   OID_INT_ADDRESS,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision - single digit  
   WIDGET_IP_ADDRESS,   // widget
   &int32ParamType,     // type
   &ipAddressIntParam   // type-specific content
};

const int32 ipAddressRanges [] = { 0, 2000000000, 10000000 };
 
Int32Constraint ipAddressRangeConst = MAKE_INT32_RANGE_STEP(ipAddressRanges);

static int32 ipaddresses[4];
static int32 getOneIpAddress(int ix) { return ipaddresses[ix]; }
static void setOneIpAddress(int ix, int32 val) 
{
  if (ix < 4)
  {
     ipaddresses[ix] = val;
  }
} 

Int32Array ipAddressIntArray =
{
   100,                  // default value
   4,                    // number of elements
   NULL,                 // get current Index
   getOneIpAddress,      // get function
   setOneIpAddress,      // set function
   &ipAddressRangeConst  // constraint
};

Param ipAddressArrayParam =
{
   "Int32 Array IP",         // name
   OID_INT_ADDRESS_ARRAY,   // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,     // access
   PRECISION_NONE,      // precision - 
//   WIDGET_IP_ADDRESS,   // widget
   WIDGET_DEFAULT,   // widget
   &int32ArrayType,     // type
   &ipAddressIntArray   // type-specific content
};

//===========================================================================//
// array of buttons
#define TRANS_SELECT    0
#define TRANS_SELECTED  1
#define TRANS_COUNT     4

static uint8 transSelect = TRANS_COUNT; 
static void setTransSelect(int ix)
{
   uint8 trans = (uint8) ix;
   if (transSelect != trans)
   {
      transSelect = trans;
      reportParamValue(OID_TRANS_VIEW);
   }
}
static int getTransVal(int ix)
{
   ix = 0;
   return TRANS_SELECT;
}
static void setTransVal(int ix, int val)
{
   if (val == TRANS_SELECTED)
   {
      setTransSelect(ix);
   }
}
static char* getTransView(char* buffer)
{
   if (transSelect < TRANS_COUNT)
      csprintf(buffer, "Selected %d", transSelect + 1);
   else
      csprintf(buffer, "Waiting...");

   return buffer; 
}

const NamedChoice transValues[] =
{
   {  TRANS_SELECT,   "Select" },
   {  TRANS_SELECTED, "Selected" },
};

IntConstraint transChoice = MAKE_INT_CHOICE(transValues);

IntArray transSelectIntArray =
{
   TRANS_SELECT,        // default value
   TRANS_COUNT,         // number of elements
   NULL,                // get current index
   getTransVal,         // get function
   setTransVal,         // set function
   &transChoice         // constraint
};

Param transSelectParam =
{
   "Transition",        // name
   OID_TRANS_SELECT,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intArrayType,       // type
   &transSelectIntArray // type-specific content
};

//===========================================================================//
// display the result
static StringParam transViewStringParam =
{
   "n/a",                // default value
   16,                   // maximum length
   getTransView,         // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param transViewParam =
{
   "Result",            // name
   OID_TRANS_VIEW,      // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXT_ENTRY,   // widget
   &stringParamType,    // type
   &transViewStringParam  // type-specific content
};

//===========================================================================//
// menu selection
static const NamedChoice menuValues[] =
{
   {  MENU_SELECT_NORMAL,   "Normal" },
   {  MENU_SELECT_NO_ARRAY, "No Arrays" },
   {  MENU_SELECT_ADVANCED, "Advanced" },
   {  MENU_SELECT_READONLY, "Read Only" },
};

static IntConstraint menuChoice = MAKE_INT_CHOICE(menuValues);

static IntParam menuSelectIntParam =
{
   MENU_SELECT_NORMAL,  // default value
   getMenuSelect,       // get function
   setMenuSelect,       // set function
   &menuChoice          // constraint
};

Param menuSelectParam =
{
   "Menu Selection",    // name
   OID_MENU_SELECT,     // oid
   OID_MENU_SELECT,     // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &menuSelectIntParam  // type-specific content
};

//===========================================================================//
// param selection
static uint8 paramSelect = PARAM_SELECT_NORMAL;

static int getParamSelect(void)
{
   return paramSelect;
}

static void setParamSelect(int value)
{
   uint8 setting = (uint8) value;
   if (setting < PARAM_SELECT_COUNT && setting != paramSelect)
   {
      // first make sure we have the correct table selected
      selectParamTable(setting);
      
      // fire any traps required to revert from the old setting
      if (paramSelect == PARAM_SELECT_ALTVIEW)
      {
         sendParamChangeTrap(OID_RADIO_HEADER,  OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_ARRAY_RADSRC,  OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_FLOAT_VSLIDER, OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_INT_VSLIDER,   OGP_PARAM_DESC_CHANGED);
      }
      else if (paramSelect == PARAM_SELECT_EXTENDED)
      {
         trimRadio();
         trimAzimuth();
         setVRadio(4);
         sendParamChangeTrap(OID_OUT_SELECT,    OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_CHOICE_RADIOV, OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_FLOAT_HSLIDER, OGP_PARAM_DESC_CHANGED);
      }
      else if (paramSelect == PARAM_SELECT_READONLY)
      {
         sendParamChangeTrap(OID_CHOICE_COMBO, OGP_PARAM_ACCESS_READWRITE);
         sendParamChangeTrap(OID_ARRAY_DELAY,  OGP_PARAM_ACCESS_READWRITE);
         sendParamChangeTrap(OID_ARRAY_SOURCE, OGP_PARAM_ACCESS_READWRITE);
         sendParamChangeTrap(OID_ARRAY_INVERT, OGP_PARAM_ACCESS_READWRITE);
      }

      paramSelect = setting;

      // fire any traps required to change to the new setting
      if (paramSelect == PARAM_SELECT_ALTVIEW)
      {
         sendParamChangeTrap(OID_RADIO_HEADER,  OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_ARRAY_RADSRC,  OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_FLOAT_VSLIDER, OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_INT_VSLIDER,   OGP_PARAM_DESC_CHANGED);
      }
      else if (paramSelect == PARAM_SELECT_EXTENDED)
      {
         setVRadio(7);
         sendParamChangeTrap(OID_OUT_SELECT,    OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_CHOICE_RADIOV, OGP_PARAM_DESC_CHANGED);
         sendParamChangeTrap(OID_FLOAT_HSLIDER, OGP_PARAM_DESC_CHANGED);
      }
      else if (paramSelect == PARAM_SELECT_READONLY)
      {
         sendParamChangeTrap(OID_CHOICE_COMBO, OGP_PARAM_ACCESS_READONLY);
         sendParamChangeTrap(OID_ARRAY_DELAY,  OGP_PARAM_ACCESS_READONLY);
         sendParamChangeTrap(OID_ARRAY_SOURCE, OGP_PARAM_ACCESS_READONLY);
         sendParamChangeTrap(OID_ARRAY_INVERT, OGP_PARAM_ACCESS_READONLY);
      }
   }
}

const NamedChoice paramValues[] =
{
   {  PARAM_SELECT_NORMAL,    "Normal" },
   {  PARAM_SELECT_ALTVIEW,   "Alternate View" },
   {  PARAM_SELECT_EXTENDED,  "New Constraints" },
   {  PARAM_SELECT_READONLY,  "Read Only" },
};

IntConstraint paramChoice = MAKE_INT_CHOICE(paramValues);

IntParam paramSelectIntParam =
{
   PARAM_SELECT_NORMAL, // default value
   getParamSelect,      // get function
   setParamSelect,      // set function
   &paramChoice         // constraint
};

Param paramSelectParam =
{
   "Param Selection",   // name
   OID_PARAM_SELECT,    // oid
   OID_PARAM_SELECT,    // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &paramSelectIntParam // type-specific content
};

//===========================================================================//
// param selection

const NamedChoice labValues[] =
{
   {  0, "Header[0]" },
   {  1, "Header[1]" },
   {  2, "Header[2]" },
   {  3, "Header[3]" },
};

IntConstraint labChoice = MAKE_INT_CHOICE(labValues);

const NamedChoice a1Values[] =
{
   {  0, "Array1[0]" },
   {  1, "Array1[1]" },
   {  2, "Array1[2]" },
   {  3, "Array1[3]" },
};

IntConstraint a1Choice = MAKE_INT_CHOICE(a1Values);

const NamedChoice a2Values[] =
{
   {  0, "Array2[0]" },
   {  1, "Array2[1]" },
   {  2, "Array2[2]" },
   {  3, "Array2[3]" },
};

IntConstraint a2Choice = MAKE_INT_CHOICE(a2Values);

const NamedChoice a3Values[] =
{
   {  0, "Array3[0]" },
   {  1, "Array3[1]" },
   {  2, "Array3[2]" },
   {  3, "Array3[3]" },
};

IntConstraint a3Choice = MAKE_INT_CHOICE(a3Values);

IntArray labIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getChannelName,      // get function
   NULL,                // set function
   &labChoice           // constraint
};

Param hlabHeaderParam =
{
   "Header Name",       // name
   OID_ARRAY_LAB_H,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
   &intArrayType,       // type
   &labIntArray         // type-specific content
};

Param vlabHeaderParam =
{
   "Header Name",       // name
   OID_ARRAY_LAB_V,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_VERTICAL, // widget
   &intArrayType,       // type
   &labIntArray         // type-specific content
};

IntArray a1IntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getChannelName,      // get function
   NULL,                // set function
   &a1Choice            // constraint
};

Param a1ArrayParam =
{
   "Array1 Name",       // name
   OID_ARRAY_ONE,       // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXT_DISPLAY, // widget
   &intArrayType,       // type
   &a1IntArray         // type-specific content
};

IntArray a2IntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getChannelName,      // get function
   NULL,                // set function
   &a2Choice            // constraint
};

Param a2ArrayParam =
{
   "Array2 Name",       // name
   OID_ARRAY_TWO,       // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXT_DISPLAY, // widget
   &intArrayType,       // type
   &a2IntArray         // type-specific content
};

IntArray a3IntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getChannelName,      // get function
   NULL,                // set function
   &a3Choice            // constraint
};

Param a3ArrayParam =
{
   "Array3 Name",       // name
   OID_ARRAY_THREE,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TEXT_DISPLAY, // widget
   &intArrayType,       // type
   &a3IntArray         // type-specific content
};

static StringParam tabhStringParam =
{
   "Horz",              // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param tabhParam =
{
   "H-Tab",             // name
   OID_ARRAY_TAB_H,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_PAGE_TAB,     // widget
   &stringParamType,    // type
   &tabhStringParam     // type-specific content
};

static StringParam tabvStringParam =
{
   "Vert",              // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param tabvParam =
{
   "V-Tab",             // name
   OID_ARRAY_TAB_V,     // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_PAGE_TAB,     // widget
   &stringParamType,    // type
   &tabhStringParam     // type-specific content
};

//===========================================================================//
// progress bars
FloatParam floatProgFloatParam =
{
   0,                   // default value
   getFrac,             // get function
   NULL,                // set function
   &fracRange           // constraint
};

Param floatProgParam =
{
   "Overall Rating",    // name
   OID_FLOAT_PROGRESS,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_3,         // precision - single digit
   WIDGET_PROGRESS_BAR, // widget
   &floatParamType,     // type
   &floatProgFloatParam      // type-specific content
};

IntParam intProgIntParam =
{
   0,                   // default value
   getChGain,           // get function
   NULL,                // set function
   NULL                 // constraint
};

Param intProgParam =
{
   "Upload Progress",   // name
   OID_INT_PROGRESS,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_1,         // precision - single digit
   WIDGET_PROGRESS_BAR, // widget
   &intParamType,       // type
   &intProgIntParam     // type-specific content
};

//===========================================================================//
// allow user to enter text for the icon display
#define MAX_ICON  32
static char iconText[MAX_ICON + 1];
static void setIconText(char* value)
{
   strncpy(iconText, value, MAX_ICON);
   iconText[MAX_ICON] = 0;
   reportParamValue(OID_ICON_DISPLAY);
}

static char* getIconText(char* buffer)
{
   strcpy(buffer, iconText);
   return buffer;
}

static StringParam iconSourceStringParam =
{
   "Royal Blue <#3F3FFF>",
   MAX_ICON,               // maximum length
   getIconText,            // get function
   setIconText,            // set function
   NULL                    // constraint
};

Param iconSourceParam =
{
   "Icon Text",            // name
   OID_ICON_SOURCE,        // oid
   EETAG_NONE,             // read only
   ACCESS_READWRITE,       // access
   PRECISION_NONE,         // precision
   WIDGET_NONE,            // widget
   &stringParamType,       // type
   &iconSourceStringParam  // type-specific content
};

//===========================================================================//
// display a color icon
static StringParam iconStringParam =
{
   "",                     // default value
   MAX_ICON,               // maximum length
   getIconText,            // get function
   NULL,                   // set function
   NULL                    // constraint
};

Param iconParam =
{
   "Color Fill",        // name
   OID_ICON_DISPLAY,    // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ICON_DISPLAY, // widget
   &stringParamType,    // type
   &iconStringParam     // type-specific content
};

//===========================================================================//
// allow user to enter text for the rich label
#define MAX_LABEL  50            // reserve the memory
static char richText[MAX_LABEL + 1];
static void setRichText(char* value)
{
   strncpy(richText, value, MAX_LABEL);
   richText[MAX_LABEL] = 0;
   reportParamValue(OID_RICH_LABEL);
}

static char* getRichText(char* buffer)
{
   strcpy(buffer, richText);
   return buffer;
}

static StringParam richSourceStringParam =
{
   "",
   MAX_LABEL,              // maximum length
   getRichText,            // get function
   setRichText,            // set function
   NULL                    // constraint
};

Param richSourceParam =
{
   "Text Area",            // name
   OID_RICH_SOURCE,        // oid
   EETAG_NONE,             // read only
   ACCESS_READWRITE,       // access
   PRECISION_NONE,         // precision
   WIDGET_TEXT_AREA,            // widget
   &stringParamType,       // type
   &richSourceStringParam  // type-specific content
};

//===========================================================================//
// allow user to enter text for the rich label
#define MAX_TEXT_AREA  32
static char textArea[MAX_TEXT_AREA + 1];
static void setTextArea(char* value)
{
   strncpy(textArea, value, MAX_TEXT_AREA);
   textArea[MAX_TEXT_AREA] = 0;
   reportParamValue(OID_TEXT_AREA_SOURCE);
}

static char* getTextArea(char* buffer)
{
   strcpy(buffer, textArea);
   return buffer;
}

static StringParam textAreaSourceStringParam =
{
   "",
   MAX_TEXT_AREA,          // maximum length
   getTextArea,            // get function
   setTextArea,            // set function
   NULL                    // constraint
};

Param textAreaSourceParam =
{
   "Rich Text",            // name
   OID_TEXT_AREA_SOURCE,        // oid
   EETAG_NONE,             // read only
   ACCESS_READWRITE,       // access
   PRECISION_NONE,         // precision
   WIDGET_NONE,       // widget
   &stringParamType,       // type
   &textAreaSourceStringParam  // type-specific content
};

//===========================================================================//
// display a formatted label
static StringParam richStringParam =
{
   "",
   240,                    // maximum length
   getRichText,            // get function
   NULL,                   // set function
   NULL                    // constraint
};

Param richParam =
{
   "QA Status",         // name
   OID_RICH_LABEL,      // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_RICH_LABEL,   // widget
   &stringParamType,    // type
   &richStringParam     // type-specific content
};

//===========================================================================//
// provide an upload url
/** return the product name to be reported */
char* getUploadUrl(char* buffer)
{
   csprintf(buffer, "%S", checker ? "" : "Disabled" ); 
   return buffer;
}

static StringParam urlStringParam =
{
   "",                     // default value
   24,                     // maximum length
   getUploadUrl,           // get function
   NULL,                   // set function
   NULL                    // constraint
};

Param urlParam =
{
   "Color Fill",        // name
   OID_UPLOAD_URL,      // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &urlStringParam      // type-specific content
};

//===========================================================================//
// fan door param
const NamedChoice doorValues[] =
{
   { FAN_DOOR_CLOSED, "Closed" },
   { FAN_DOOR_OPEN,   "Open" }
};

static IntConstraint doorTable = MAKE_INT_CHOICE(doorValues);

static int fanDoorState = 0;

static int getFanDoorState (void)
{
   return fanDoorState;
}

void setFanDoorState (int state)
{
   if (fanDoorState != state)
   {
      fanDoorState = state;
      reportParamValue(OID_FAN_DOOR);	  
   }
}


IntParam fanDoorIntParam =
{
   FAN_DOOR_CLOSED,     // default value
   getFanDoorState,     // get function
   NULL,                // set function
   &doorTable           // constraint
};

Param fanDoorParam =
{
   "Fan Door",          // name
   OID_FAN_DOOR,        // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fanDoorIntParam     // type-specific content
};

//===========================================================================//
// file download param
ExternalObj mainSWDownloadObj = MAKE_FILE_DOWNLOAD_OBJECT(OID_FILE_DOWNLOAD,\
2,(void*)0x1DA);
                             
const NamedChoice oidFileValues[] =
{
   { OID_FILE_DOWNLOAD, "main_software" },
};

static IntConstraint oidFileTable = MAKE_INT_CHOICE(oidFileValues);

static int fileDownloadOid;

static int getFileDownloadOid (void)
{
   return fileDownloadOid;
}

void setFileDownloadOid (int oid)
{
   if (fileDownloadOid != oid)
   {
      fileDownloadOid = oid;	  
   }
}


IntParam fileDownloadIntParam =
{
   OID_FILE_DOWNLOAD,     // default value
   getFileDownloadOid,     // get function
   setFileDownloadOid,  // set function
   &oidFileTable           // constraint
};

Param fileDownloadParam =
{
   "File Download",      // name
   OID_FILE_DOWNLOAD,         // oid
   EETAG_NONE,           // tag
   ACCESS_READWRITE,     // access
   PRECISION_NONE,       // precision
   WIDGET_FILE_DOWNLOAD, // widget
   &intParamType,        // type
   &fileDownloadIntParam     // type-specific content
};

//===========================================================================//
// SET delay for Data Safe
static int dataSafeSetDelay_i;

int getDataSafeSetDelay(void)
{
   return dataSafeSetDelay_i;
}

void setDataSafeSetDelay(int val_i)
{
   dataSafeSetDelay_i = val_i;
}

const int setDelayVals[] = { -1, 2000, 1 };
IntConstraint setDelayRange = MAKE_INT_RANGE_STEP(setDelayVals);

IntParam dataSafeSetDelayIntParam =
{
   0,                   // default value
   getDataSafeSetDelay, // get function
   setDataSafeSetDelay, // set function
   &setDelayRange       // constraint
};

Param dataSafeSetDelayParam =
{
   "DataSafe SET Delay",          // name
   OID_DATASAFE_SET_DELAY,        // oid
   OID_DATASAFE_SET_DELAY,        // tag
   ACCESS_READWRITE,              // access
   PRECISION_NONE,                // precision
   WIDGET_NONE,                   // widget
   &intParamType,                 // type
   &dataSafeSetDelayIntParam      // type-specific content
};

//===========================================================================//
// Data Safe START and STOP indicator
void dataSafeSetStart(int val_i)
{
   flagUnusedArgument(val_i);
   cprintf("Data-Safe SET starts at %dms\n", getTickCount());
}

IntParam dataSafeSetStartIntParam =
{
   0,                   // default value
   NULL,                // get function
   dataSafeSetStart,    // set function
   NULL                 // constraint
};

Param dataSafeSetStartParam =
{
   "",                            // name
   OID_DATASAFE_SET_START,        // oid
   EETAG_NONE,                    // no persistence
   ACCESS_READWRITE,              // access
   PRECISION_NONE,                // precision
   WIDGET_NONE,                   // widget
   &intParamType,                 // type
   &dataSafeSetStartIntParam      // type-specific content
};

void dataSafeSetStop(int val_i)
{
   flagUnusedArgument(val_i);
   cprintf("Data-Safe SET stops at %dms\n", getTickCount());
}

IntParam dataSafeSetStopIntParam =
{
   0,                   // default value
   NULL,                // get function
   dataSafeSetStop,     // set function
   NULL                 // constraint
};

Param dataSafeSetStopParam =
{
   "",                            // name
   OID_DATASAFE_SET_STOP,         // oid
   EETAG_NONE,                    // no persistence
   ACCESS_READWRITE,              // access
   PRECISION_NONE,                // precision
   WIDGET_NONE,                   // widget
   &intParamType,                 // type
   &dataSafeSetStopIntParam       // type-specific content
};

//===========================================================================//
// Data Safe Software Compatibility
static char dataSafeSwVer_str[20];
static char* getDataSafeSwVer(char* buffer)
{
   strcpy(buffer, dataSafeSwVer_str);
   return buffer;
}

static void setDataSafeSwVer(char* buffer)
{
   strncpy (dataSafeSwVer_str, buffer, 19);
   dataSafeSwVer_str[19] = 0;
}

static StringParam dataSafeSwVerStringParam =
{
   "2.01",              // default value
   20,                  // maximum length
   getDataSafeSwVer,    // get function
   setDataSafeSwVer,    // set function
   NULL                 // constraint
};

Param dataSafeSwVerParam =
{
   "Data Safe SW Compatibility",  // name
   OID_DATASAFE_SW_VER,           // oid
   OID_DATASAFE_SW_VER,           // no persistence
   ACCESS_READWRITE,              // access
   PRECISION_NONE,                // precision
   WIDGET_NONE,                   // widget
   &stringParamType,              // type
   &dataSafeSwVerStringParam      // type-specific content
};

IntParam psbTestIntParam =
{
   0,     // default value
   readPsbStatus,     // get function
   NULL,  // set function
   NULL           // constraint
};

Param psbTestParam = 
{
   "PSB status",
   OID_PSB_TEST,
   EETAG_NONE,
   ACCESS_READONLY,
   PRECISION_NONE,
   WIDGET_DEFAULT,
   &intParamType,
   &psbTestIntParam
};
