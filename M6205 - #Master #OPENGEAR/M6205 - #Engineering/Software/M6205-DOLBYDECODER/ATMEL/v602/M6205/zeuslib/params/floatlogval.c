#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/floatlogval.h" 

/**
 *   get the logval value as a float
 */
static float getFloatLogValValue(FloatLogVal* logval)
{
   if (logval->get != NULL)
      return logval->get();
   else
      return logval->dval;
}

/**
 *   set the logval value to the specified float
 */
static boolean setFloatLogValValue(FloatLogVal* logval, float val)
{
   if (logval->set != NULL)
      logval->set(val);
   return TRUE;
}

/**
 *  read the logval value from the specified byte array
 *  implements LogValType.readValue().
 */
static boolean readFloatLogValValue(LogVal *logval, char* buffer, uint8 len)
{
   if (len == 4)
   {
      float value = readFloat(buffer);
      return setFloatLogValValue((FloatLogVal*) logval->data, value);
   }
   else
      return FALSE;
}

/**
 *  write the logval value to the specified byte array
 *  implements LogValType.writeValue().
 */
static uint8 writeFloatLogValValue(LogVal *logval, char* buffer)
{
   float value = getFloatLogValValue((FloatLogVal*) logval->data);
   writeFloat(value, buffer);
   return 4;
}

/**
 *  get the data size
 *  implements LogValType.getSize().
 */
static uint8 getFloatLogValSize(LogVal *logval)
{
   logval = NULL;  // eliminate compiler warning
   return 4;
}

/**
 *  Create a LogValType instance implementing FloatLogVal
 */
LogValType floatLogValType =
{
   readFloatLogValValue,
   writeFloatLogValValue,
   getFloatLogValSize,
};
