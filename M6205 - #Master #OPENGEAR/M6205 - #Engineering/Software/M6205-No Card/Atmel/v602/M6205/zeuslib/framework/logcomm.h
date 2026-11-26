#ifndef __LOGCOMM_H
#define __LOGCOMM_H

#include "common/types.h"
#include "params/logval.h"

void rxLoggingData(unsigned char *data);

void txLoggingData(unsigned char* data);

extern unsigned long txLogCount;
extern unsigned long rxLogCount;

#endif