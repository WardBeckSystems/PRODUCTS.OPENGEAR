#ifndef __INT8LOGVAL_H
#define __INT8LOGVAL_H

#include "common/types.h"
#include "params/logval.h"

// external reference to the associated LogValType
extern LogValType int8LogValType;

// prototypes for get and set functions
typedef int8 (*GetInt8Val)(void);
typedef void (*SetInt8Val)(int8 newval);

typedef const struct sInt8LogVal
{
   int8                    dval;    // default value
   GetInt8Val              get;     // get function
   SetInt8Val              set;     // set function
} Int8LogVal;

#endif
