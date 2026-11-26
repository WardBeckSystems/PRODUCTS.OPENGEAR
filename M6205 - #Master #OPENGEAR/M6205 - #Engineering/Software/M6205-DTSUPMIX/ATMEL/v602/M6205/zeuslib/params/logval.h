#ifndef __LOGVAL_H
#define __LOGVAL_H

#include "common/types.h"

// This structure defines the basic content of a log val
typedef const struct sLogVal
{
   uint8                      addr;    // address of the log val : 1~255 Address 0 is reserved
   const struct sLogValType  *impl;    // type-specific implementation
   const void*                data;    // type-specific logval info
} LogVal;

// read the logval value from the specified byte array 
typedef boolean (*ReadLogValValue)(LogVal *logval, char* buffer, uint8 len);

// write the logval value to the specified byte array 
typedef uint8 (*WriteLogValValue)(LogVal *logval, char* buffer);

// return the data size for this logval
typedef uint8 (*GetLogValSize)(LogVal *logval);

// LogValType provides access to the type-specific logval info
typedef const struct sLogValType
{
   ReadLogValValue    readValue;    // read the logval value from a byte array
   WriteLogValValue   writeValue;   // write the logval value to a byte array
   GetLogValSize      getSize;      // number of bytes for binary storage
} LogValType;

/** read the logval value from the specified byte array */
boolean readLogValValue(LogVal* logval, char* buffer, uint8 len);

/** write the logval value to the specified byte array */
uint8 writeLogValValue(LogVal* logval, char* buffer);

/** get the logval data size */
uint8 getLogValSize(LogVal* logval);

#endif
