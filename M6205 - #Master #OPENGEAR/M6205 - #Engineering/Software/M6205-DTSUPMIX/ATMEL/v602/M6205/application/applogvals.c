#include <stdio.h>
#include <string.h>

#include "common/product.h"

#include "params/stringlogval.h"
#include "params/paramdef.h"
#include "params/int32logval.h"
#include "params/floatlogval.h"
#include "params/voidlogval.h"
#include "params/int8logval.h"

#include "framework/logman.h"
#include "framework/parman.h"

#include "logaddrs.h"
#include "boardtype.h"
#include "settings.h"
#include "sigstat.h"
#include "dboids.h"

#ifdef NLC_LOG

/*****************************************************************************/
//Time Stamp
#define TIME_STAMP_LEN			8

static char timeStamp[TIME_STAMP_LEN];

char* getTimeStamp(char* buffer)
{
   char i;
   
   for (i = 0; i < TIME_STAMP_LEN; i++)
      buffer[i] = timeStamp[i];
   
   return buffer;
}

void setTimeStamp(char* newval, uint8 len)
{
   char i;
   
   if (len > TIME_STAMP_LEN)
      len = TIME_STAMP_LEN;
	  
   for (i = 0; i < len; i++)
      timeStamp[i] = newval[i];
}


static VoidLogVal timeStampVoidLogVal =
{
   "12345678",	   			    //dval
   TIME_STAMP_LEN,				//maxlen
   getTimeStamp,				//get
   setTimeStamp,  				//set
};

LogVal timeStampLogVal =
{
   TIME_STAMP_LOG_ADDR,		//address
   &voidLogValType,   		//type
   &timeStampVoidLogVal,	//type-specific data		
};

/*****************************************************************************/
//Name of Card
static StringLogVal cardNameStringLogVal =
{
   "card", 					//dval
   16,						//maxlen
   getProductName,			//get
   NULL,  					//set
};

LogVal cardNameLogVal =
{
   CARD_NAME_LOG_ADDR, 		//address
   &stringLogValType,   	//type
   &cardNameStringLogVal,	//type-specific data		
};

/*****************************************************************************/
//Identifier of Card
#define MAX_ID_LEN				32

static char cardId[MAX_ID_LEN];

char* getCardId(char* buffer)
{
   strcpy(buffer, cardId);
   return buffer;
}

void  setCardId(char* newval)
{
   strcpy(cardId, newval);
   reportParamValue(OID_NLC_LOG_ID);
}

static StringLogVal cardIdStringLogVal =
{
   "id", 					//dval
   MAX_ID_LEN,				//maxlen
   getCardId,				//get
   setCardId,  				//set
};

LogVal cardIdLogVal =
{
   CARD_ID_LOG_ADDR, 		//address
   &stringLogValType,   	//type
   &cardIdStringLogVal,	    //type-specific data		
};

/*****************************************************************************/
//Card Type
static Int8LogVal cardTypeInt8LogVal =
{
   0x01,		  		    //dval
   NULL,					//get
   NULL,					//set
};

LogVal cardTypeLogVal = 
{
   CARD_TYPE_LOG_ADDR,      //address
   &int8LogValType,			//type
   &cardTypeInt8LogVal,		//type-specific data
};

/*****************************************************************************/
// 5.1 Output Loudness
static FloatLogVal outLoud5FloatLogVal =
{
   0,	   				    //dval
   getNlcOutShortAvg,	    //get
   NULL,  				    //set
};

LogVal outLoud5LogVal =
{
   OUT_LOUD_5_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &outLoud5FloatLogVal,	//type-specific data		
};

/*****************************************************************************/
// 5.1 Output Peak
static FloatLogVal outPeak5FloatLogVal =
{
   0,	   				    //dval
   getNlcOutTruePeak,	    //get
   NULL,  				    //set
};

LogVal outPeak5LogVal =
{
   OUT_PEAK_5_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &outPeak5FloatLogVal,	//type-specific data		
};

/*****************************************************************************/
// Stereo Output Loudness
static FloatLogVal outLoud2FloatLogVal =
{
   0,	   				    //dval
   getNlcAuxOutShortAvg,	//get
   NULL,  				    //set
};

LogVal outLoud2LogVal =
{
   OUT_LOUD_2_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &outLoud2FloatLogVal,	//type-specific data		
};

/*****************************************************************************/
// Stereo Output Peak
static FloatLogVal outPeak2FloatLogVal =
{
   0,	   				    //dval
   getNlcAuxOutTruePeak,	//get
   NULL,  				    //set
};

LogVal outPeak2LogVal =
{
   OUT_PEAK_2_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &outPeak2FloatLogVal,	//type-specific data		
};

/*****************************************************************************/
// 5.1 Input Loudness
static FloatLogVal inLoud5FloatLogVal =
{
   0,	   				    //dval
   getNlcInShortAvg,	    //get
   NULL,  				    //set
};

LogVal inLoud5LogVal =
{
   IN_LOUD_5_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &inLoud5FloatLogVal,		//type-specific data		
};

/*****************************************************************************/
// 5.1 Input Peak
static FloatLogVal inPeak5FloatLogVal =
{
   0,	   				    //dval
   getNlcInTruePeak,	    //get
   NULL,  				    //set
};

LogVal inPeak5LogVal =
{
   IN_PEAK_5_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &inPeak5FloatLogVal,		//type-specific data		
}; 

/*****************************************************************************/
// Stereo Input Loudness
static FloatLogVal inLoud2FloatLogVal =
{
   0,	   				    //dval
   getNlcAuxInShortAvg,		//get
   NULL,  				    //set
};

LogVal inLoud2LogVal =
{
   IN_LOUD_2_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &inLoud2FloatLogVal,		//type-specific data		
};

/*****************************************************************************/
// Stereo Input Peak
static FloatLogVal inPeak2FloatLogVal =
{
   0,	   				    //dval
   getNlcAuxInTruePeak,		//get
   NULL,  				    //set
};

LogVal inPeak2LogVal =
{
   IN_PEAK_2_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &inPeak2FloatLogVal,		//type-specific data		
};

/*****************************************************************************/
// 5.1 Output Correction
static FloatLogVal correction5FloatLogVal =
{
   0,	   				    //dval
   getNlcOutCorrection,	    //get
   NULL,  				    //set
};

LogVal correction5LogVal =
{
   OUT_CORR_5_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &correction5FloatLogVal,	//type-specific data		
};

/*****************************************************************************/
// 5.1 Output Compression
static FloatLogVal compression5FloatLogVal =
{
   0,	   				    //dval
   getNlcOutCompression,	//get
   NULL,  				    //set
};

LogVal compression5LogVal =
{
   OUT_COMP_5_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &compression5FloatLogVal,//type-specific data		
};

/*****************************************************************************/
// Stereo Output Correction
static FloatLogVal correction2FloatLogVal =
{
   0,	   				    //dval
   getNlcAuxOutCorrection,  //get
   NULL,  				    //set
};

LogVal correction2LogVal =
{
   OUT_CORR_2_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &correction2FloatLogVal,	//type-specific data		
};

/*****************************************************************************/
// Stereo Output Compression
static FloatLogVal compression2FloatLogVal =
{
   0,	   				    //dval
   getNlcAuxOutCompression,	//get
   NULL,  				    //set
};

LogVal compression2LogVal =
{
   OUT_COMP_2_LOG_ADDR,		//address
   &floatLogValType,   		//type
   &compression2FloatLogVal,//type-specific data		
};

/*****************************************************************************/
LogVal * const appLogVals[] =
{
   &timeStampLogVal,
   &cardNameLogVal,
   &cardIdLogVal,
   &cardTypeLogVal,
   &outLoud5LogVal,
   &outPeak5LogVal,
   &outLoud2LogVal,
   &outPeak2LogVal,
   &inLoud5LogVal,
   &inPeak5LogVal,
   &inLoud2LogVal,
   &inPeak2LogVal,
   &correction5LogVal,
   &compression5LogVal,
   &correction2LogVal,
   &compression2LogVal,
};

#define numLogVals (sizeof(appLogVals) / sizeof(LogVal*))
/*****************************************************************************/
/**
 *  initialize all the logvals on boot
 */
void initLogVals(void)
{
   initLogValManager(appLogVals, numLogVals);
}
/*****************************************************************************/
#endif