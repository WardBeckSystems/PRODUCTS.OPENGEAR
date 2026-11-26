/*******************************************************************************
 * FILENAME:
 *    version.c
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    Version stamp for the software.
 *    This implements the protoype defined in common/product.h
 *    Note:  this should be updated for each software release.
 *
 * REVISION HISTORY:
 *    Glenn Greig (24 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/

#include <stdio.h>
#include "common/product.h"

#define MAJOR_REV     1
#define MINOR_REV     05
#define SOFTWARE_TAG  ""

#define SOFTWARE_REV  ((MAJOR_REV << 8) | MINOR_REV)

/** return the software revision */
char* getSoftwareRevString(char* buffer)
{
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d%S", MAJOR_REV, MINOR_REV, SOFTWARE_TAG);
   return buffer;
}
