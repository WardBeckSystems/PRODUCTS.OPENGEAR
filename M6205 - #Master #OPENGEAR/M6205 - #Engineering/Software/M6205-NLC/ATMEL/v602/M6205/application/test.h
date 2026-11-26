//test.h
#ifndef __TEST_H
#define __TEST_H

#include "dboids.h"
#include "dbparams.h"
#include "settings.h"
#include "sigstat.h"
#include "helptext.h"
#include "boardtype.h"

#include "common/checkarg.h"
#include "common/clock.h"
#include "common/product.h"
#include "common/ogpdef.h"
#include "common/types.h"
#include "common/ogp.h"

#include "params/intarray.h"
#include "params/intparam.h"
#include "params/intrange.h"
#include "params/intrangestep.h"
#include "params/intchoice.h"
#include "params/stringparam.h"
#include "params/stringchoice.h"
#include "params/paramdef.h"
#include "params/alarmtable.h"
#include "params/int32param.h"
#include "params/extintconst.h"
#include "params/extobj.h"
#include "params/intconstobj.h"
#include "params/stringarray.h"
#include "params/floatparam.h"

#include "framework/parman.h"
#include "framework/parcomm.h"
#include "framework/stdparam.h"
#include "framework/extobjcomm.h"

extern Param helpPageParam;

#endif

