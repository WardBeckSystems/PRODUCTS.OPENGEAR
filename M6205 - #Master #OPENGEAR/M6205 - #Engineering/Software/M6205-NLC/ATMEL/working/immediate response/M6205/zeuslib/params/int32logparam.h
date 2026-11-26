#ifndef __INT32LOGPARAM_H
#define __INT32LOGPARAM_H

#include "common/types.h"
#include "params/param.h"

// external reference to the associated ParamType
extern LogParamType int32LogParamType;

// prototypes for get and set functions
typedef int32 (*GetInt32Log)(void);
typedef void  (*SetInt32Log)(int32 newval);

typedef const struct sInt32LogParam
{
   int32                   	  dval;    // default value
   GetInt32Log                 get;    // get function
   SetInt32Log                 set;    // set function
} Int32LogParam;

#endif