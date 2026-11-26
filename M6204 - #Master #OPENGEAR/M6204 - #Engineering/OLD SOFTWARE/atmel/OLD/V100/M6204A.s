	.module M6204A.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
_group_sel1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e group_sel1 _group_sel1 c
_group_sel2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e group_sel2 _group_sel2 c
_cascade::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e cascade _cascade c
_aes1_output::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes1_output _aes1_output c
_aes2_output::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes2_output _aes2_output c
_aes3_output::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes3_output _aes3_output c
_aes4_output::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes4_output _aes4_output c
_aes5_output::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes5_output _aes5_output c
_aes6_output::
	.blkb 1
	.area idata
	.byte 6
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes6_output _aes6_output c
_aes7_output::
	.blkb 1
	.area idata
	.byte 7
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes7_output _aes7_output c
_aes8_output::
	.blkb 1
	.area idata
	.byte 8
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e aes8_output _aes8_output c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\M6204A.c
	.dbsym e board_revision _board_revision c
; // M6204A.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "M6204.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; /**************************************************************/
; //    VARIABLES
; /**************************************************************/
; unsigned char group_sel1 = 0, group_sel2 = 0;
; unsigned char cascade=0, aes1_output=1, aes2_output=2, aes3_output=3, aes4_output=4;
; unsigned char aes5_output=5, aes6_output=6, aes7_output=7, aes8_output=8;
; 
; extern void wait(int time);
; unsigned char board_revision = SPACE;
; 							
; 
