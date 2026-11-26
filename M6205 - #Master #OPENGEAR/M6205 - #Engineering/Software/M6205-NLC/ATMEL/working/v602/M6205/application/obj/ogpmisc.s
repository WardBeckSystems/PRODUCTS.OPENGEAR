	.module ogpmisc.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\ogpmisc.c
	.dbfunc e rxParamReport _rxParamReport fV
;           size -> R10
;            oid -> R10,R11
;           data -> R20,R21
;            len -> y+8
;            msg -> y+6
;           dest -> R22
;         source -> R10
	.even
_rxParamReport::
	xcall push_xgsetF00C
	mov R22,R18
	mov R10,R16
	ldd R20,y+10
	ldd R21,y+11
	.dbline -1
	.dbline 31
; /*******************************************************************************
;  * FILENAME:
;  *    ogpmisc.c
;  *
;  * PROJECT:
;  *    M6205 3G
;  *
;  * FILE DESCRIPTION:
;  *    This provides a card-specific implementation of message handlers
;  *    for the following OGP messages types:
;  *        OGP_REPORT_PARAM (broadcast from other cards)
;  *        OGP_TIME         (time broadcast from other cards)
;  *    In the current implementation, both of these are ignored.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  ******************************************************************************/
; #include <stdio.h> //Ali-Add
; 
; #include "common/binio.h"
; #include "common/checkarg.h"
; #include "common/ogpdef.h"
; #include "common/candrv.h" //Ali-Add
; /**
;  *  handle the OGP_REPORT_PARAM message
;  */
; void rxParamReport(uint8 source, uint8 dest, uint8 msg,
;                    unsigned int len, unsigned char *data)
; {
	.dbline 32
;    flagUnusedArgument(source);
	mov R16,R10
	clr R17
	xcall _flagUnusedArgument
	.dbline 33
;    flagUnusedArgument(msg);
	ldd R16,y+6
	clr R17
	xcall _flagUnusedArgument
	.dbline 35
;    
;    if (dest == OGP_ADDR_BCAST && len >= 5)
	cpi R22,63
	brne L2
X0:
	ldd R24,y+8
	ldd R25,y+9
	cpi R24,5
	ldi R30,0
	cpc R25,R30
	brlo L2
X1:
	.dbline 36
;    {
	.dbline 37
;       uint16 oid = readUint(&data[1]);
	movw R16,R20
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	.dbline 38
;       uint8 size = data[3];
	movw R30,R20
	ldd R10,z+3
	.dbline 40
;       // TODO: handle the message if it is relevant
;    }  
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r size 10 c
	.dbsym r oid 10 i
	.dbsym r data 20 pc
	.dbsym l len 8 i
	.dbsym l msg 6 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rxOgpTime _rxOgpTime fV
;      millisecs -> R10,R11
;       longsecs -> y+0
;           data -> R20,R21
;            len -> y+12
;            msg -> y+10
;           dest -> R22
;         source -> R10
	.even
_rxOgpTime::
	xcall push_xgsetF00C
	mov R22,R18
	mov R10,R16
	sbiw R28,4
	ldd R20,y+14
	ldd R21,y+15
	.dbline -1
	.dbline 48
; }
; 
; /**
;  * handle the broadcast time message
;  */
; void rxOgpTime (uint8 source, uint8 dest, uint8 msg, uint16 len,
;                 unsigned char *data)
; {
	.dbline 49
;    flagUnusedArgument(source);
	mov R16,R10
	clr R17
	xcall _flagUnusedArgument
	.dbline 50
;    flagUnusedArgument(msg);
	ldd R16,y+10
	clr R17
	xcall _flagUnusedArgument
	.dbline 52
;    
;    if (dest == OGP_ADDR_BCAST && len == 8)
	cpi R22,63
	brne L5
X2:
	ldd R24,y+12
	ldd R25,y+13
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brne L5
X3:
	.dbline 53
;    {
	.dbline 54
;       uint32 longsecs = readUlong(&data[0]);
	movw R16,R20
	xcall _readUlong
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 55
; 	  uint16 millisecs = readUint(&data[4]);
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 69
; //Ali-Add Start
; 	  //uint8 flags = data[6];
; 	  //uint16 secs2 = longsecs >> 16;
; 	  
; 	  //cprintf("seconds = 0x%X%X , millisecs = 0x%X , flags = 0x%X\n", longsecs, secs2, millisecs, flags);
; 
;       /*canSend(0x1E,    // source address
;               0x00,      // destination address
;               msg,       // message type
;               len,        // message length
;               data);    // message body*/
; //Ali-Add End	   
;       // TODO: do something with the time
;    }
L5:
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF00C
	.dbsym r millisecs 10 i
	.dbsym l longsecs 0 l
	.dbsym r data 20 pc
	.dbsym l len 12 i
	.dbsym l msg 10 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
; }
; 
