	.module ogp.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\ogp.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\ogp.c
_sender:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\ogp.c
	.dbsym s sender _sender pfV
_localAddr:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\ogp.c
	.dbsym s localAddr _localAddr c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\ogp.c
	.dbfunc e setOgpLocalAddr _setOgpLocalAddr fV
;           addr -> R16
	.even
_setOgpLocalAddr::
	.dbline -1
	.dbline 61
; // Filename: ogp.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
; //                                                                          
; // Description:
; //      Functions to send OGP messages (openGear communications protocol).
; 
; 
; #include "common/types.h"
; #include "common/ogp.h"
; 
; // object used to send OGP messages
; static OgpHandler sender = NULL;
; 
; // the local address (source address for transmitted frames)
; static unsigned char localAddr = 0;
; 
; /**
;  *  \fn     void setOgpLocalAddr(unsigned char addr)
;  *  \brief  set the local address - source address for outgoing OGP messages.
;  *  \param  addr - the new value of the local address
;  *  \return void
;  */
; void setOgpLocalAddr(unsigned char addr)
; {
	.dbline 62
;    localAddr = addr & OGP_ADDRESS_MASK;
	mov R24,R16
	andi R24,63
	sts _localAddr,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r addr 16 c
	.dbend
	.dbfunc e getOgpLocalAddr _getOgpLocalAddr fc
	.even
_getOgpLocalAddr::
	.dbline -1
	.dbline 72
; }
; 
; /**
;  *  \fn     unsigned char getOgpLocalAddr(void)
;  *  \brief  get the local address - source address for outgoing OGP messages.
;  *  \param  void
;  *  \return the value of the local address
;  */
; unsigned char getOgpLocalAddr(void)
; {
	.dbline 73
;    return localAddr;
	lds R16,_localAddr
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isOgpLocalAddr _isOgpLocalAddr fc
;           addr -> R16
	.even
_isOgpLocalAddr::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 83
; }
; 
; /**
;  *  \fn     boolean isOgpLocalAddr(unsigned char addr)
;  *  \brief  Returns TRUE if the given address matches the local address
;  *  \param  addr - address to be checked
;  *  \return TRUE if addr is the local address, FALSE otherwise
;  */
; boolean isOgpLocalAddr(unsigned char addr)
; {
	.dbline 84
;    return (addr == localAddr);
	lds R2,_localAddr
	cp R16,R2
	brne L4
X0:
	ldi R20,1
	ldi R21,0
	xjmp L5
L4:
	clr R20
	clr R21
L5:
	mov R16,R20
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r addr 16 c
	.dbend
	.dbfunc e setOgpSender _setOgpSender fV
;        handler -> R16,R17
	.even
_setOgpSender::
	.dbline -1
	.dbline 94
; }
; 
; /**
;  *  \fn     void setOgpSender(OgpSender sender);
;  *  \brief  initialize the OGP interface by installing a send function
;  *  \param  handler - function to send OGP messages
;  *  \return void
;  */
; void setOgpSender(OgpHandler handler)
; {
	.dbline 95
;    sender = handler;
	sts _sender+1,R17
	sts _sender,R16
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbfunc e ogpInit _ogpInit fV
;        handler -> R10,R11
;           addr -> R12
	.even
_ogpInit::
	xcall push_xgset003C
	movw R10,R18
	mov R12,R16
	.dbline -1
	.dbline 106
; }
; 
; /**
;  *  \fn     void ogpInit(unsigned char addr, OgpHandler handler)
;  *  \brief  convenience function to initialize the OGP interface
;  *  \param  addr - source address for outgoing messages
;  *  \param  handler - function to send OGP messages
;  *  \return void
;  */
; void ogpInit(unsigned char addr, OgpHandler handler)
; {
	.dbline 107
;    setOgpLocalAddr(addr);
	mov R16,R12
	xcall _setOgpLocalAddr
	.dbline 108
;    setOgpSender(handler);
	movw R16,R10
	xcall _setOgpSender
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r handler 10 pfV
	.dbsym r addr 12 c
	.dbend
	.dbfunc e ogpSendMessage _ogpSendMessage fV
;           data -> y+10
;            len -> y+8
;            msg -> R12
;           dest -> R10
	.even
_ogpSendMessage::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 127
; }
; 
; /**
;  *  \fn     void ogpSendMessage(unsigned char dest,
;  *                              unsigned char msg,
;  *                              unsigned int len,
;  *                              unsigned char *data);
;  *  \brief  sends an OGP message via the configured interface
;  *  \param  dest - destination address for the message
;  *  \param  msg - message type
;  *  \param  len - content length
;  *  \param  data - content data
;  *  \return void
;  */
; void ogpSendMessage(unsigned char dest,
;                     unsigned char msg,
;                     unsigned int len,
;                     unsigned char *data)
; {
	.dbline 128
;    if (sender != NULL)
	lds R2,_sender
	lds R3,_sender+1
	tst R2
	brne X1
	tst R3
	breq L9
X1:
	.dbline 129
;    {
	.dbline 130
;       sender(localAddr, dest, msg, len, data);
	ldd R0,y+10
	ldd R1,y+11
	std y+5,R1
	std y+4,R0
	ldd R0,y+8
	ldd R1,y+9
	std y+3,R1
	std y+2,R0
	std y+0,R12
	mov R18,R10
	lds R16,_localAddr
	movw R30,R2
	xcall xicallx
	.dbline 131
;    }
L9:
	.dbline -2
L8:
	.dbline 0 ; func end
	adiw R28,6
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l data 10 pc
	.dbsym l len 8 i
	.dbsym r msg 12 c
	.dbsym r dest 10 c
	.dbend
	.dbfunc e ogpSendReply _ogpSendReply fV
;             rc -> y+14
;           data -> R12,R13
;            len -> y+10
;            msg -> R20
;           dest -> R10
	.even
_ogpSendReply::
	xcall push_xgset303C
	mov R20,R18
	mov R10,R16
	sbiw R28,4
	ldd R12,y+12
	ldd R13,y+13
	.dbline -1
	.dbline 153
; }
; 
; /**
;  *  \fn     void ogpSendReply(unsigned char dest,
;  *                            unsigned char msg,
;  *                            unsigned int len,
;  *                            unsigned char* data,
;  *                            unsigned char rc);
;  *  \brief  sends an OGP reply message via the configured interface
;  *  \param  dest - destination address for the message
;  *  \param  msg - original message type
;  *  \param  len - content length
;  *  \param  data - content data
;  *  \param  rc - return code (to be stuffed into data[0]
;  *  \return void
;  */
; void ogpSendReply(unsigned char dest,
;                   unsigned char msg,
;                   unsigned int len,
;                   unsigned char* data,
;                   unsigned char rc)
; {
	.dbline 154
;    data[OGP_RC_LOC] = rc;
	movw R30,R12
	ldd R0,y+14
	std z+0,R0
	.dbline 155
;    ogpSendMessage(dest, msg | OGP_RESPONSE, len, data);
	std y+3,R13
	std y+2,R12
	ldd R0,y+10
	ldd R1,y+11
	std y+1,R1
	std y+0,R0
	mov R18,R20
	ori R18,128
	mov R16,R10
	xcall _ogpSendMessage
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset303C
	.dbsym l rc 14 c
	.dbsym r data 12 pc
	.dbsym l len 10 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbend
	.dbfunc e ogpSendErrorMessage _ogpSendErrorMessage fV
;             rc -> y+6
;            msg -> R12
;           dest -> R10
	.even
_ogpSendErrorMessage::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 171
; }
; 
; /**
;  *  \fn     void ogpSendErrorMessage(unsigned char dest,
;  *                                   unsigned char msg,
;  *                                   unsigned char rc)
;  *  \brief  sends a one-byte OGP error message
;  *  \param  dest - destination address for the message
;  *  \param  msg - message type
;  *  \param  rc - return code
;  *  \return void
;  */
; void ogpSendErrorMessage(unsigned char dest,
;                          unsigned char msg,
;                          unsigned char rc)
; {
	.dbline 172
;    ogpSendMessage(dest, msg, 1, &rc);
	movw R24,R28
	adiw R24,6
	std y+3,R25
	std y+2,R24
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendMessage
	.dbline -2
L12:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l rc 6 c
	.dbsym r msg 12 c
	.dbsym r dest 10 c
	.dbend
	.dbfunc e ogpSendTrap _ogpSendTrap fV
;            len -> R10,R11
;        content -> R12,R13
	.even
_ogpSendTrap::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 183
; }
; 
; /**
;  *  \fn     void ogpSendTrap(unsigned char *content, unsigned int len);
;  *  \brief  sends an OGP_TRAP message with the given content
;  *  \param  content - message content
;  *  \param  len - content length
;  *  \return void
;  */
; void ogpSendTrap(unsigned char *content, unsigned int len)
; {
	.dbline 184
;    ogpSendMessage(OGP_ADDR_TRAP, OGP_TRAP, len, content);
	std y+3,R13
	std y+2,R12
	std y+1,R11
	std y+0,R10
	ldi R18,17
	ldi R16,2
	xcall _ogpSendMessage
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset003C
	.dbsym r len 10 i
	.dbsym r content 12 pc
	.dbend
	.dbfunc e ogpSendRestartTrap _ogpSendRestartTrap fV
;       trapCode -> y+0
	.even
_ogpSendRestartTrap::
	sbiw R28,1
	.dbline -1
	.dbline 195
; }
; 
; /**
;  *  \fn     void ogpSendRestartTrap(void);
;  *  \brief  sends an OGP_TRAP message with value OGP_RESTART
;  *  \param  void
;  *  \return void
;  */
; /** Send an OGP_TRAP message with value OGP_RESTART. */
; void ogpSendRestartTrap(void)
; {
	.dbline 196
;    char trapCode = OGP_RESTART;
	ldi R24,1
	std y+0,R24
	.dbline 197
;    ogpSendTrap(&trapCode, 1);
	ldi R18,1
	ldi R19,0
	movw R16,R28
	xcall _ogpSendTrap
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,1
	ret
	.dbsym l trapCode 0 c
	.dbend
; }
