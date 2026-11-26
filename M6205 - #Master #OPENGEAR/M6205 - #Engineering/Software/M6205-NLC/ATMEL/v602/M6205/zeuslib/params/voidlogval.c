#include <stdio.h>
#include <string.h>

#include "params/voidlogval.h" 
#include "params/paramdef.h"
#define MAX_STRING_LENGTH  32

/**
 *   get the logval value
 */
static char* getVoidLogValValue(VoidLogVal* logval, char* buffer)
{
   buffer[0] = 0;
   logval->get(buffer);
   return buffer;
}

/**
 *   set the parameter value to the specified float
 */
static boolean setVoidLogValValue(VoidLogVal* logval, char* val, uint8 len)
{
   if (logval->set != NULL)
      logval->set(val, len);
   return TRUE;
}

/**
 *  read the logval value from the specified byte array
 *  implements LogValType.readValue().
 */
static boolean readVoidLogValValue(LogVal *logval, char* buffer, uint8 len)
{
   return setVoidLogValValue((VoidLogVal*) logval->data, buffer, len);
}

/**
 *  write the logval value to the specified byte array
 *  implements LogValType.writeValue().
 */
static uint8 writeVoidLogValValue(LogVal *logval, char* buffer)
{
   VoidLogVal *spar = (VoidLogVal *) logval->data;
   getVoidLogValValue((VoidLogVal*) logval->data, buffer);
   return spar->maxlen;
}

/**
 *  get the data size
 *  implements LogValType.getSize().
 */
static uint8 getVoidLogValSize(LogVal *logval)
{
   VoidLogVal *spar = (VoidLogVal *) logval->data;
   return spar->maxlen;
}

/**
 *  Create a LogValType instance implementing StringLogVal
 */
LogValType voidLogValType =
{
   readVoidLogValValue,
   writeVoidLogValValue,
   getVoidLogValSize,
};
