/*******************************************************************************
 * FILENAME:
 *    boardimp.c
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This is the card-specific implementation of functions
 *    defined in common/board.h.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/

#include "common/board.h."
#include "common/adclib.h"

/**
 *  Return the supply voltage for the board (mV)
 *  (prototype in common/board.h)
 */
/*Ali-Rem Start int getSupplyVoltage(void)
{
   return 12000;
} //Ali-Rem End */

/**
 *  Return the total current used by the card (mA)
 *  (prototype in common/board.h)
 */
/*Ali-Rem Start int getCardCurrent(void)
{
   return 0;  // no current sensor on this card
} //Ali-Rem End */

/**
 *  Return the unique rear module id sensed by the card
 *  (prototype in common/board.h)
 */
/*Ali-Rem Start int getRearModuleId(void)
{
   return (getOptionCardType() << 8) | (getRearModuleType() & 0xFF);
} //Ali-Rem End */

