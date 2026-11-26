#ifndef __FLOATLOGVAL_H
#define __FLOATLOGVAL_H

#include "common/types.h"
#include "params/logval.h"

// external reference to the associated LogValType
extern LogValType floatLogValType;

// prototypes for get and set functions
typedef float (*GetFloatVal)(void);
typedef void  (*SetFloatVal)(float newval);

typedef const struct sFloatLogVal
{
   float                      dval;    // default value
   GetFloatVal                 get;    // get function
   SetFloatVal                 set;    // set function
} FloatLogVal;

#endif
