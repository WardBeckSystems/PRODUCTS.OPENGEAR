/*******************************************************************************
 * FILENAME:
 *    ogpmisc.c
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This provides a card-specific implementation of message handlers
 *    for the following OGP messages types:
 *        OGP_REPORT_PARAM (broadcast from other cards)
 *        OGP_TIME         (time broadcast from other cards)
 *    In the current implementation, both of these are ignored.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/
#include <stdio.h> //Ali-Add

#include "common/binio.h"
#include "common/checkarg.h"
#include "common/ogpdef.h"
#include "common/candrv.h" //Ali-Add
/**
 *  handle the OGP_REPORT_PARAM message
 */
void rxParamReport(uint8 source, uint8 dest, uint8 msg,
                   unsigned int len, unsigned char *data)
{
   flagUnusedArgument(source);
   flagUnusedArgument(msg);
   
   if (dest == OGP_ADDR_BCAST && len >= 5)
   {
      uint16 oid = readUint(&data[1]);
      uint8 size = data[3];
      // TODO: handle the message if it is relevant
   }  
}

/**
 * handle the broadcast time message
 */
void rxOgpTime (uint8 source, uint8 dest, uint8 msg, uint16 len,
                unsigned char *data)
{
   flagUnusedArgument(source);
   flagUnusedArgument(msg);
   
   if (dest == OGP_ADDR_BCAST && len == 8)
   {
      uint32 longsecs = readUlong(&data[0]);
	  uint16 millisecs = readUint(&data[4]);
//Ali-Add Start
	  //uint8 flags = data[6];
	  //uint16 secs2 = longsecs >> 16;
	  
	  //cprintf("seconds = 0x%X%X , millisecs = 0x%X , flags = 0x%X\n", longsecs, secs2, millisecs, flags);

      /*canSend(0x1E,    // source address
              0x00,      // destination address
              msg,       // message type
              len,        // message length
              data);    // message body*/
//Ali-Add End	   
      // TODO: do something with the time
   }
}

