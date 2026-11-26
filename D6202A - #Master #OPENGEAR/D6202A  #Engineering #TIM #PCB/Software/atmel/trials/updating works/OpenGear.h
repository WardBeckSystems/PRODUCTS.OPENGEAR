#ifndef __OPENGEAR_H
#define __OPENGEAR_H

/** Address map */
#define moduleAddress(address_data) (address_data + 0x10)
#define FRAME_CONTROLLER	0x10
#define GEAR_CONTROLLER		0x00

#define CANADDR_BCAST	0x3F	//broadcast from Gear Controller to all modules
#define CANADDR_UPGRADE	0x3E	//reserved for future use
#define CANADDR_PRINT	0x01	//debug messages broadcast from modules
#define CANADDR_TRAP	0x02	//status messages broadcast from modules


#endif
