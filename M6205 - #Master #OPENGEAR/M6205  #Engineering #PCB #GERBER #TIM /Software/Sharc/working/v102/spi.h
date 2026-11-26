#ifndef SPI_H
#define SPI_H

#include "stddef.h"

#define USE_SPI     0

// ------------------------
// Functions
// ------------------------
void    SPIInit();
void    SPIProcRX(ulong val);
ulong   SPIGetNextTXWord();

#endif

