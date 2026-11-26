#include <string.h>
#include "params/logval.h"
#include "common/binio.h"

/** read the logval value from the specified byte array */
boolean readLogValValue(LogVal *logval, char* buffer, uint8 len)
{
   LogValType *impl = logval->impl;
   return impl->readValue(logval, buffer, len);
}

/** write the logval value to the specified byte array */
uint8 writeLogValValue(LogVal *logval, char* buffer)
{
   LogValType *impl = logval->impl;
   return impl->writeValue(logval, buffer);
}

/** get the logval data size */
uint8 getLogValSize(LogVal *logval)
{
   LogValType *impl = logval->impl;
   return impl->getSize(logval);
}


