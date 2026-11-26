//test.c
#include <stdio.h>
#include <string.h>

#include "test.h"

//===========================================================================//
// Help Page
static StringParam helpPageStringParam =
{
   "HELP",  // default value
   10,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpPageParam =
{
   "",               // name
   OID_PAGE_HELP,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_PAGE_TAB,  // widget
   &stringParamType,     // type
   &helpPageStringParam  // type-specific content
};

 