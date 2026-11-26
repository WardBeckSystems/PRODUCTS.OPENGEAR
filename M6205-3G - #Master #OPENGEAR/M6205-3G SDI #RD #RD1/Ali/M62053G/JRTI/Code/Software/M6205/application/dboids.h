/*******************************************************************************
 * FILENAME:
 *    dboids.h
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This defines the card-specific parameter OIDs for the M6205.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/

#ifndef __CARDOIDS_H
#define __CARDOIDS_H

#include "params/oids.h"

// the following are standard OID definitions
//#define OID_SUPPLIER            CREATE_OID(0x01, 0x02)
//#define OID_PRODUCT_NAME        CREATE_OID(0x01, 0x05)
//#define OID_SOFTWARE_REV        CREATE_OID(0x01, 0x0B)

#define OID_WEBITE_URL          CREATE_OID(0x01, 0x04)
#define OID_FULLCARDNAME        CREATE_OID(0x01, 0x06)

#define OID_SDI_STATUS          CREATE_OID(0x02, 0x04)
#define OID_SDI_STANDARD        CREATE_OID(0x02, 0x04)
#define OID_SDI_FORMAT          CREATE_OID(0x02, 0x05)
#define OID_EAUDIO_STATUS       CREATE_OID(0x02, 0x0F)
#define OID_DOLBY_STATUS        CREATE_OID(0x07, 0x04)
#define OID_DSP_AUDIO           CREATE_OID(0x07, 0x05)

// DEBUG ONLY
#define OID_RUN_STATUS          CREATE_OID(0x08, 0x01)
#define OID_SDO_FORMAT          CREATE_OID(0x08, 0x02)

#define OID_AUDIO_GROUPS        CREATE_OID(0x09, 0x01)
#define OID_DOLBY_AUDIO_SOURCE  CREATE_OID(0x09, 0x02)
#define OID_SDO_3GLEVEL         CREATE_OID(0x09, 0x03)
#define OID_DIALNORM_SELECT     CREATE_OID(0x07, 0x03)
#define OID_PCM_SELECTOR        CREATE_OID(0x07, 0x0A)
#define OID_AES_AUDIO_SOURCE    CREATE_OID(0x07, 0x0B)
#define OID_SDO_AUDIO_SOURCE    CREATE_OID(0x07, 0x0C)

#define OID_AES_AUDIO_HEADER    CREATE_OID(0x07, 0x8B)
#define OID_SDO_AUDIO_HEADER    CREATE_OID(0x07, 0x8C)

#endif

