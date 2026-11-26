#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/int8logval.h"
#include "params/paramdef.h"

/**
 *   get the logval value as a int8
 */
static int8 getInt8LogValValue(Int8LogVal* logval)
{
   if (logval->get != NULL)
      return logval->get();
   else
      return logval->dval;
}

/**
 *   set the logval value to the specified int8
 */
static boolean setInt8LogValValue(Int8LogVal* logval, int8 val)
{
   if (logval->set != NULL)
      logval->set(val);
   return TRUE;
}

/**
 *  read the logval value from the specified byte array
 *  implements LogValType.readValue().
 */
static boolean readInt8LogValValue(LogVal *logval, char* buffer, uint8 len)
{
   if (len >= 1)
   {
      int8 value = buffer[0];
      return setInt8LogValValue((Int8LogVal*) logval->data, value);
   }
   else
      return FALSE;
}

/**
 *  write the logval value to the specified byte array
 *  implements LogValType.writeValue().
 */
static uint8 writeInt8LogValValue(LogVal *logval, char* buffer)
{
   int8 value = getInt8LogValValue((Int8LogVal*) logval->data);
   buffer[0] = value;
   return 1;
}

/**
 *  get the data size
 *  implements LogValType.getSize().
 */
static uint8 getInt8LogValSize(LogVal *logval)
{
   logval = NULL;  // eliminate compiler warning
   return 1;
}

/**
 *  Create a ParamType instance implementing Int32Param
 */
LogValType int8LogValType =
{
   readInt8LogValValue,
   writeInt8LogValValue,
   getInt8LogValSize,
};
