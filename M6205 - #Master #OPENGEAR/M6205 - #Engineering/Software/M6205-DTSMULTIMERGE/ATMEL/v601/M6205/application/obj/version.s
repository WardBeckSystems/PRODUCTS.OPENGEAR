	.module version.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\v601\M6205\application\version.c
	.dbfunc e getSoftwareRevString _getSoftwareRevString fpc
;         buffer -> R10,R11
	.even
_getSoftwareRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 30
; /*******************************************************************************
;  * FILENAME:
;  *    version.c
;  *
;  * PROJECT:
;  *    M6205 3G
;  *
;  * FILE DESCRIPTION:
;  *    Version stamp for the software.
;  *    This implements the protoype defined in common/product.h
;  *    Note:  this should be updated for each software release.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (24 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  ******************************************************************************/
; 
; #include <stdio.h>
; #include "common/product.h"
; 
; #define MAJOR_REV     6
; #define MINOR_REV     01
; #define SOFTWARE_TAG  ""
; 
; #define SOFTWARE_REV  ((MAJOR_REV << 8) | MINOR_REV)
; 
; /** return the software revision */
; char* getSoftwareRevString(char* buffer)
; {
	.dbline 31
;    if (buffer != NULL)
	tst R10
	brne X0
	tst R11
	breq L2
X0:
	.dbline 32
;       csprintf(buffer, "%d.%02d%S", MAJOR_REV, MINOR_REV, SOFTWARE_TAG);
	ldi R24,<L5
	ldi R25,>L5
	std y+5,R25
	std y+4,R24
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,6
	std y+1,R25
	std y+0,R24
	ldi R18,<L4
	ldi R19,>L4
	movw R16,R10
	xcall _csprintf
L2:
	.dbline 33
;    return buffer;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,6
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
L5:
	.byte 0
L4:
	.byte 37,'d,46,37,48,50,'d,37,'S,0
; }
