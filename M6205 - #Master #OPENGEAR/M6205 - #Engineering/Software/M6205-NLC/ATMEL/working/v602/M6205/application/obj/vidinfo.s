	.module vidinfo.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\vidinfo.c
; /*******************************************************************************
;  * FILENAME:
;  *    vidinfo.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Defines some useful structures for passing around info.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (30 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include <string.h>
; #include "vidinfo.h"
; 
; /** display the content of the structure */
; void displayVidInfo(VidInfo *info);
; 
; /** copy vidinfo from source to dest */
; /*Ali-Rem Start void copyVidInfo(VidInfo *dest, VidInfo *source)
; {
;    memcpy(dest, source, sizeof(VidInfo));
; } //Ali-Rem End */
; 
