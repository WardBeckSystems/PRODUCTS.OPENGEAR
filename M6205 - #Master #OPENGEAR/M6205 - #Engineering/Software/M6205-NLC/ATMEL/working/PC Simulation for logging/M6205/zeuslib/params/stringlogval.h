#ifndef __STRINGLOGVAL_H
#define __STRINGLOGVAL_H

#include "common/types.h"
#include "params/logval.h"

// external reference to the associated LogValType
extern LogValType stringLogValType;

// prototypes for get and set functions
typedef char* (*GetStringVal)(char* buffer);
typedef void  (*SetStringVal)(char* newval);

typedef const struct sStringLogVal
{
   const char*             dval;    // default value
   uint8                 maxlen;    // maximum length
   GetStringVal             get;    // get function
   SetStringVal             set;    // set function
} StringLogVal;

#endif
