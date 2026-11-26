	.module vidinfo.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\vidinfo.c
	.dbfunc e copyVidInfo _copyVidInfo fV
	.dbstruct 0 12 _VidInfo
	.dbfield 0 standard c
	.dbfield 1 format c
	.dbfield 2 mValue c
	.dbfield 3 interlaced c
	.dbfield 4 activeWords i
	.dbfield 6 totalWords i
	.dbfield 8 activeLines i
	.dbfield 10 totalLines i
	.dbend
;         source -> R12,R13
;           dest -> R10,R11
	.even
_copyVidInfo::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 24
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
; void copyVidInfo(VidInfo *dest, VidInfo *source)
; {
	.dbline 25
;    memcpy(dest, source, sizeof(VidInfo));
	ldi R24,12
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R12
	movw R16,R10
	xcall _memcpy
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r source 12 pS[_VidInfo]
	.dbsym r dest 10 pS[_VidInfo]
	.dbend
; }
; 
