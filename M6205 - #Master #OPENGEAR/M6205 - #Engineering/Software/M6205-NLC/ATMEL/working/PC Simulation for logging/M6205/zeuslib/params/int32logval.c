#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/int32logval.h"
#include "params/paramdef.h"

/**
 *   get the logval value as a int32
 */
static int32 getInt32LogValValue(Int32LogVal* logval)
{
   if (logval->get != NULL)
      return logval->get();
   else
      return logval->dval;
}

/**
 *   set the logval value to the specified int32
 */
static boolean setInt32LogValValue(Int32LogVal* logval, int32 val)
{
   if (logval->set != NULL)
      logval->set(val);
   return TRUE;
}

/**
 *  read the logval value from the specified byte array
 *  implements LogValType.readValue().
 */
static boolean readInt32LogValValue(LogVal *logval, char* buffer, uint8 len)
{
   if (len >= 4)
   {
      int32 value = readUlong(buffer);
      return setInt32LogValValue((Int32LogVal*) logval->data, value);
   }
   else
      return FALSE;
}

/**
 *  write the logval value to the specified byte array
 *  implements LogValType.writeValue().
 */
static uint8 writeInt32LogValValue(LogVal *logval, char* buffer)
{
   int32 value = getInt32LogValValue((Int32LogVal*) logval->data);
   writeUlong(value, buffer);
   return 4;
}

/**
 *  get the data size
 *  implements LogValType.getSize().
 */
static uint8 getInt32LogValSize(LogVal *logval)
{
   logval = NULL;  // eliminate compiler warning
   return 4;
}

/**
 *  Create a ParamType instance implementing Int32Param
 */
LogValType int32LogValType =
{
   readInt32LogValValue,
   writeInt32LogValValue,
   getInt32LogValSize,
};
