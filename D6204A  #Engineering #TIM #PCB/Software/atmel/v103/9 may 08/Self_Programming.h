#ifndef __SELFPROGRAMMING_H
#define __SELFPROGRAMMING_H

#include "common.h"

#define PAGESIZE		   128
#define PAGESIZEB		   2*PAGESIZE

#define  SPMIE_BIT    	   BIT7
#define  RWWSB_BIT		   BIT6
#define  RWWSRE_BIT		   BIT4
#define  BLBSET_BIT		   BIT3
#define  PGWRT_BIT		   BIT2
#define  PGERS_BIT		   BIT1
#define  SPMEN_BIT		   BIT0

#define  EERIE_BIT    	   BIT3
#define  EEMWE_BIT    	   BIT2
#define  EEWE_BIT     	   BIT1
#define  EERE_BIT     	   BIT0

#define ZREGH			   (*(volatile unsigned char *)0x1F)
#define ZREGL			   (*(volatile unsigned char *)0x1E)
#define YREGH			   (*(volatile unsigned char *)0x1D)
#define YREGL			   (*(volatile unsigned char *)0x1C)
#define XREGH			   (*(volatile unsigned char *)0x1B)
#define XREGL			   (*(volatile unsigned char *)0x1A)

#define STATUSREG		   (*(volatile unsigned char *)0x5F)

#define OK				   1
#define ERROR			   0

#endif

