	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\leveler\M6205A.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\leveler\M6205A.c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\leveler\M6205A.c
	.dbsym e board_revision _board_revision c
; // M6205A.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "M6205.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Dashboard1.h"
; 
; /**************************************************************/
; //    VARIABLES
; /**************************************************************/
; 
; /***************************************************************/
; //    PROTOTYPES
; /***************************************************************/
; 
; unsigned char board_revision = SPACE;
; 
