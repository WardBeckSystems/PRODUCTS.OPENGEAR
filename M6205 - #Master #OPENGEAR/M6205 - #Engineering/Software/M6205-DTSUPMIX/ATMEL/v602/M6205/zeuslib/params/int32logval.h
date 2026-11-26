#ifndef __INT32LOGVAL_H
#define __INT32LOGVAL_H

#include "common/types.h"
#include "params/logval.h"

// external reference to the associated LogValType
extern LogValType int32LogValType;

// prototypes for get and set functions
typedef int32 (*GetInt32Val)(void);
typedef void  (*SetInt32Val)(int32 newval);

typedef const struct sInt32LogVal
{
   int32                   dval;    // default value
   GetInt32Val              get;    // get function
   SetInt32Val              set;    // set function
} Int32LogVal;

#endif
