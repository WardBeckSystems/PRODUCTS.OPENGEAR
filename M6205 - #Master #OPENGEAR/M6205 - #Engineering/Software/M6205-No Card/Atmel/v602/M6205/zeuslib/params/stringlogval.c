#include <stdio.h>
#include <string.h>

#include "params/stringlogval.h" 
#include "params/paramdef.h"
#define MAX_STRING_LENGTH  32

/**
 *   get the logval value
 */
static char* getStringLogValValue(StringLogVal* logval, char* buffer)
{
   buffer[0] = 0;
   if (logval->get != NULL)
      logval->get(buffer);
   else
   {
      cstrncpy(buffer, logval->dval, logval->maxlen);
      buffer[logval->maxlen - 1] = 0;
   }	  
   return buffer;
}

/**
 *   set the parameter value to the specified string
 */
static boolean setStringLogValValue(StringLogVal* logval, char* val)
{
   if (logval->set != NULL)
      logval->set(val);
   return TRUE;
}

/**
 *  read the logval value from the specified byte array
 *  implements LogValType.readValue().
 */
static boolean readStringLogValValue(LogVal *logval, char* buffer, uint8 len)
{
   len = 0;  // eliminate compiler warning
   return setStringLogValValue((StringLogVal*) logval->data, buffer);
}

/**
 *  write the logval value to the specified byte array
 *  implements LogValType.writeValue().
 */
static uint8 writeStringLogValValue(LogVal *logval, char* buffer)
{
   getStringLogValValue((StringLogVal*) logval->data, buffer);
   return strlen(buffer) + 1;
}

/**
 *  get the data size
 *  implements LogValType.getSize().
 */
static uint8 getStringLogValSize(LogVal *logval)
{
   StringLogVal *spar = (StringLogVal *) logval->data;
   return spar->maxlen;
}

/**
 *  Create a LogValType instance implementing StringLogVal
 */
LogValType stringLogValType =
{
   readStringLogValValue,
   writeStringLogValValue,
   getStringLogValSize,
};
