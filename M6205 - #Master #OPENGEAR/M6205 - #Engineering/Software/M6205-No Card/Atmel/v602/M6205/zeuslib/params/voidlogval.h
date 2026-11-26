#ifndef __VOIDLOGVAL_H
#define __VOIDLOGVAL_H

#include "common/types.h"
#include "params/logval.h"

// external reference to the associated LogValType
extern LogValType voidLogValType;

// prototypes for get and set functions
typedef char* (*GetVoidVal)(char* buffer);
typedef void  (*SetVoidVal)(char* newval, uint8 len);

typedef const struct sVoidLogVal
{
   const char*             dval;    // default value
   uint8                 maxlen;    // maximum length
   GetVoidVal               get;    // get function
   SetVoidVal               set;    // set function
} VoidLogVal;


#endif