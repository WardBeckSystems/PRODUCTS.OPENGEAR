	.module Bootloader_Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader_Dashboard.c
	.dbfunc e BOOTLOADER_DASHBOARD_RESPONSE_SETUP _BOOTLOADER_DASHBOARD_RESPONSE_SETUP fV
;           temp -> <dead>
;              j -> R22,R23
;              i -> R20,R21
;    message_crc -> R10,R11
;          index -> R20,R21
;      MOB_index -> R12
	.even
_BOOTLOADER_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgsetF0FC
	mov R12,R16
	sbiw R28,15
	.dbline -1
	.dbline 38
; // Dashboard.c
;  
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; 
; #define INITIAL			  1
; #define START			  2
; 
; //#pragma data:mydata
; 
; extern unsigned char upgrade_state;
; //unsigned char upgrade_state = INITIAL;
; 
; //MultiFrameMessage Response_Upgrade;
; extern MultiFrameMessage Receive_Upgrade;
; extern char Receive_Upgrade_Message[40];
; //char Response_Upgrade_Message[40];
; extern UpgradeBuffer Upgrade;
; 
; extern MultiFrameMessage Response_Upgrade_Data;
; extern MultiFrameMessage Receive_Upgrade_Data;
; extern char Receive_Upgrade_Data_Message[260];
; extern char Response_Upgrade_Data_Message[260];
; //#pragma data:data
; extern MultiFrameMessage BOOTLOADER_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size);
; extern int BOOTLOADER_getMessageCrc1(char* data, int length, int crc);
; 
; //#pragma text:bootloader
; /**********************************************************************/
; void BOOTLOADER_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 40
;  unsigned int temp;
;  unsigned int i, j, index = 0;
	clr R20
	clr R21
	.dbline 41
;  unsigned int message_crc = 0;
	clr R10
	clr R11
	.dbline 43
;  
;   flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 46
;   //frame_count = 0;
;   
; 	if (message_type == CANMSG_REBOOT){
	lds R24,_message_type
	cpi R24,67
	brne L5
X0:
	.dbline 46
	.dbline 47
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 48
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 50
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 51
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 52
; 		 }//break;
	xjmp L6
L5:
	.dbline 54
; 
; 	else if (message_type == CANMSG_START_UPGRADE){
	lds R24,_message_type
	cpi R24,64
	breq X19
	xjmp L8
X19:
X1:
	.dbline 54
	.dbline 55
; 		 EQ_LED_ON;
	sbi 0xe,3
	.dbline 56
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 57
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 59
; 		  
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 61
; 		 
; 		 if (MOb_buffer[MOB_index].flags == 0x02){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X20
	xjmp L11
X20:
X2:
	.dbline 61
	.dbline 62
; 		 	index = 0;
	clr R20
	clr R21
	xjmp L15
L14:
	.dbline 63
; 			while (index < sizeof(Receive_Upgrade_Message)){
	.dbline 64
; 			 	*(Receive_Upgrade_Message+index) = 0;
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 65
; 				index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 66
; 				} 
L15:
	.dbline 63
	cpi R20,40
	ldi R30,0
	cpc R21,R30
	brlo L14
X3:
	.dbline 68
; 					 
; 			Receive_Upgrade = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_index].flags, MOB_index, sizeof(Receive_Upgrade_Message));
	ldi R24,40
	ldi R25,0
	std y+7,R25
	std y+6,R24
	mov R2,R12
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive_Upgrade
	ldi R25,>_Receive_Upgrade
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive_Upgrade
	ldi R17,>_Receive_Upgrade
	xcall _BOOTLOADER_MultiFrameMessageReception
	.dbline 69
; 			}
	xjmp L9
L11:
	.dbline 71
; 			
; 		 else{
	.dbline 72
; 		 	   Receive_Upgrade = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R12
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R12
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive_Upgrade
	ldi R25,>_Receive_Upgrade
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive_Upgrade
	ldi R17,>_Receive_Upgrade
	xcall _BOOTLOADER_MultiFrameMessageReception
	.dbline 73
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X21
	xjmp L9
X21:
X4:
	.dbline 73
	.dbline 74
; 			      if (Receive_Upgrade.received_length != Receive_Upgrade.length){
	lds R2,_Receive_Upgrade
	lds R3,_Receive_Upgrade+1
	lds R4,_Receive_Upgrade+5
	lds R5,_Receive_Upgrade+5+1
	cp R4,R2
	cpc R5,R3
	breq L22
X5:
	.dbline 74
	.dbline 75
; 				  	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 76
; 					 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 77
; 					 }
	xjmp L9
L22:
	.dbline 78
; 				  else{
	.dbline 79
; 				   message_crc = BOOTLOADER_getMessageCrc1(Receive_Upgrade_Message, Receive_Upgrade.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive_Upgrade
	lds R19,_Receive_Upgrade+1
	ldi R16,<_Receive_Upgrade_Message
	ldi R17,>_Receive_Upgrade_Message
	xcall _BOOTLOADER_getMessageCrc1
	movw R10,R16
	.dbline 80
;   			   	   if (message_crc == Receive_Upgrade.CRC){
	lds R2,_Receive_Upgrade+2
	lds R3,_Receive_Upgrade+2+1
	cp R16,R2
	cpc R17,R3
	breq X22
	xjmp L26
X22:
X6:
	.dbline 80
	.dbline 81
; 			   	  	 index = 0;
	clr R20
	clr R21
	xjmp L30
L29:
	.dbline 82
; 					 while (index < 16){
	.dbline 83
; 					 	*(Upgrade.Product_Name+index) = *(Receive_Upgrade_Message+index);
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_Upgrade
	ldi R25,>_Upgrade
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 84
; 						index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 85
; 						} 
L30:
	.dbline 82
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlo L29
X7:
	.dbline 87
; 					 
; 					 Upgrade.type = Receive_Upgrade_Message[16];
	lds R2,_Receive_Upgrade_Message+16
	sts _Upgrade+16,R2
	.dbline 89
; 					 
; 					 Upgrade.revision[0] = Receive_Upgrade_Message[18];
	lds R2,_Receive_Upgrade_Message+18
	sts _Upgrade+17,R2
	.dbline 90
; 					 Upgrade.revision[1] = Receive_Upgrade_Message[19];
	lds R2,_Receive_Upgrade_Message+19
	sts _Upgrade+17+1,R2
	.dbline 92
; 					 
; 					 Upgrade.compatibility = Receive_Upgrade_Message[20];
	lds R2,_Receive_Upgrade_Message+20
	clr R3
	clr R4
	clr R5
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 93
; 					 Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[21];
	ldi R24,8
	ldi R25,0
	lds R18,_Upgrade+19+2
	lds R19,_Upgrade+19+2+1
	lds R16,_Upgrade+19
	lds R17,_Upgrade+19+1
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+21
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 94
; 					 Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[22];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+22
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 95
; 					 Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[23];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+23
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 97
; 					 					 
; 					 Upgrade.date = Receive_Upgrade_Message[24];
	lds R2,_Receive_Upgrade_Message+24
	clr R3
	clr R4
	clr R5
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 98
; 					 Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[25];
	ldi R24,8
	ldi R25,0
	lds R18,_Upgrade+23+2
	lds R19,_Upgrade+23+2+1
	lds R16,_Upgrade+23
	lds R17,_Upgrade+23+1
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+25
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 99
; 					 Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[26];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+26
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 100
; 					 Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[27];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+27
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 102
; 					 
; 					 Upgrade.length = Receive_Upgrade_Message[28];
	lds R2,_Receive_Upgrade_Message+28
	clr R3
	clr R4
	clr R5
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	sts _Upgrade+27+2+1,R5
	sts _Upgrade+27+2,R4
	.dbline 103
; 					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[29];
	ldi R24,8
	ldi R25,0
	lds R18,_Upgrade+27+2
	lds R19,_Upgrade+27+2+1
	lds R16,_Upgrade+27
	lds R17,_Upgrade+27+1
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+29
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	sts _Upgrade+27+2+1,R5
	sts _Upgrade+27+2,R4
	.dbline 104
; 					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[30];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+30
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	sts _Upgrade+27+2+1,R5
	sts _Upgrade+27+2,R4
	.dbline 105
; 					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[31];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+31
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	sts _Upgrade+27+2+1,R5
	sts _Upgrade+27+2,R4
	.dbline 107
; 					 
; 					 Upgrade.target = Receive_Upgrade_Message[32];
	lds R2,_Receive_Upgrade_Message+32
	clr R3
	clr R4
	clr R5
	sts _Upgrade+31+1,R3
	sts _Upgrade+31,R2
	sts _Upgrade+31+2+1,R5
	sts _Upgrade+31+2,R4
	.dbline 108
; 					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[33];
	ldi R24,8
	ldi R25,0
	lds R18,_Upgrade+31+2
	lds R19,_Upgrade+31+2+1
	lds R16,_Upgrade+31
	lds R17,_Upgrade+31+1
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+33
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+31+1,R3
	sts _Upgrade+31,R2
	sts _Upgrade+31+2+1,R5
	sts _Upgrade+31+2,R4
	.dbline 109
; 					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[34];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+34
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+31+1,R3
	sts _Upgrade+31,R2
	sts _Upgrade+31+2+1,R5
	sts _Upgrade+31+2,R4
	.dbline 110
; 					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[35];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Receive_Upgrade_Message+35
	clr R7
	clr R8
	clr R9
	or R2,R6
	or R3,R7
	or R4,R8
	or R5,R9
	sts _Upgrade+31+1,R3
	sts _Upgrade+31,R2
	sts _Upgrade+31+2+1,R5
	sts _Upgrade+31+2,R4
	.dbline 112
; 					 
; 					 Upgrade.CRC = Receive_Upgrade_Message[36];
	lds R2,_Receive_Upgrade_Message+36
	clr R3
	sts _Upgrade+35+1,R3
	sts _Upgrade+35,R2
	.dbline 113
; 					 Upgrade.CRC = Upgrade.CRC << 8;
	lds R2,_Upgrade+35
	lds R3,_Upgrade+35+1
	mov R3,R2
	clr R2
	sts _Upgrade+35+1,R3
	sts _Upgrade+35,R2
	.dbline 114
; 					 Upgrade.CRC = Upgrade.CRC | Receive_Upgrade_Message[37];
	lds R2,_Receive_Upgrade_Message+37
	clr R3
	lds R4,_Upgrade+35
	lds R5,_Upgrade+35+1
	or R4,R2
	or R5,R3
	sts _Upgrade+35+1,R5
	sts _Upgrade+35,R4
	.dbline 116
; 					 
; 					 Upgrade.HCRC = Receive_Upgrade_Message[38];
	lds R2,_Receive_Upgrade_Message+38
	clr R3
	sts _Upgrade+37+1,R3
	sts _Upgrade+37,R2
	.dbline 117
; 					 Upgrade.HCRC = Upgrade.HCRC << 8;
	lds R2,_Upgrade+37
	lds R3,_Upgrade+37+1
	mov R3,R2
	clr R2
	sts _Upgrade+37+1,R3
	sts _Upgrade+37,R2
	.dbline 118
; 					 Upgrade.HCRC = Upgrade.HCRC | Receive_Upgrade_Message[39];
	lds R2,_Receive_Upgrade_Message+39
	clr R3
	lds R4,_Upgrade+37
	lds R5,_Upgrade+37+1
	or R4,R2
	or R5,R3
	sts _Upgrade+37+1,R5
	sts _Upgrade+37,R4
	.dbline 120
; 					 
; 					 Upgrade.page[1] = 0;
	clr R2
	sts _Upgrade+39+1,R2
	.dbline 121
; 					 Upgrade.page[0] = 0;
	sts _Upgrade+39,R2
	.dbline 123
; 					 				 
; 					 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 126
; 					 //frame_count = 0;  // reset count
; 					 // return code
; 					 if (upgrade_state == INITIAL){
	lds R24,_upgrade_state
	cpi R24,1
	brne L100
X8:
	.dbline 126
	.dbline 127
; 					 	MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,20
	std z+0,R24
	.dbline 128
; 					 	MOb_buffer[MOB_buffer_free].buffer[1] = 0x13; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,19
	std z+0,R24
	.dbline 129
; 					 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x88; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,136
	std z+0,R24
	.dbline 130
; 					 	upgrade_state = WAIT;
	clr R2
	sts _upgrade_state,R2
	.dbline 131
; 					 	}
	xjmp L9
L100:
	.dbline 132
; 					 else if (upgrade_state == WAIT){
	lds R2,_upgrade_state
	tst R2
	breq X23
	xjmp L9
X23:
X9:
	.dbline 132
	.dbline 133
; 					 	length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 134
; 					 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 135
; 					 	upgrade_state = START;
	ldi R24,2
	sts _upgrade_state,R24
	.dbline 136
; 					 	}
	.dbline 137
; 					 } 
	xjmp L9
L26:
	.dbline 138
; 				   else{
	.dbline 139
; 				  	 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 140
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 141
; 					 }
	.dbline 142
; 					}
	.dbline 143
; 				  }
	.dbline 144
; 			 }
	.dbline 145
; 		 }
	xjmp L9
L8:
	.dbline 146
; 	else if (message_type == CANMSG_UPGRADE_PAGE){
	lds R24,_message_type
	cpi R24,65
	breq X24
	xjmp L111
X24:
X10:
	.dbline 146
	.dbline 147
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 149
; 		 
; 		 if (MOb_buffer[MOB_index].flags == 0x02){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X25
	xjmp L113
X25:
X11:
	.dbline 149
	.dbline 150
; 		 	index = 0;
	clr R20
	clr R21
	xjmp L117
L116:
	.dbline 151
; 			while (index < sizeof(Receive_Upgrade_Data_Message)){
	.dbline 152
; 			 	WDR();
	wdr
	.dbline 153
; 				*(Receive_Upgrade_Data_Message+index) = 0;
	ldi R24,<_Receive_Upgrade_Data_Message
	ldi R25,>_Receive_Upgrade_Data_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 154
; 				index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 155
; 				} 
L117:
	.dbline 151
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L116
X12:
	.dbline 157
; 					 
; 			Receive_Upgrade_Data = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R12
	movw R14,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R14
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R12
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R14
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive_Upgrade_Data_Message
	ldi R25,>_Receive_Upgrade_Data_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive_Upgrade_Data
	ldi R25,>_Receive_Upgrade_Data
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive_Upgrade_Data
	ldi R17,>_Receive_Upgrade_Data
	xcall _BOOTLOADER_MultiFrameMessageReception
	.dbline 158
; 			}
	xjmp L112
L113:
	.dbline 160
; 			
; 		 else{
	.dbline 161
; 		 	   Receive_Upgrade_Data = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R12
	movw R14,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R14
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R12
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R14
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive_Upgrade_Data_Message
	ldi R25,>_Receive_Upgrade_Data_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive_Upgrade_Data
	ldi R25,>_Receive_Upgrade_Data
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive_Upgrade_Data
	ldi R17,>_Receive_Upgrade_Data
	xcall _BOOTLOADER_MultiFrameMessageReception
	.dbline 162
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X26
	xjmp L112
X26:
X13:
	.dbline 162
	.dbline 172
; 			      
; /*				  i = 4;
; 				  j = 0;
; 				  while (i < (sizeof(Receive_Upgrade_Data_Message))){
; 					  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
; 					  i++;
; 					  j++;
; 					  }
; 					       */
; 				  if (Receive_Upgrade_Data.received_length != Receive_Upgrade_Data.length){
	lds R2,_Receive_Upgrade_Data
	lds R3,_Receive_Upgrade_Data+1
	lds R4,_Receive_Upgrade_Data+5
	lds R5,_Receive_Upgrade_Data+5+1
	cp R4,R2
	cpc R5,R3
	breq L124
X14:
	.dbline 172
	.dbline 173
; 				  	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 174
; 		 			 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 175
; 					 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 176
; 					 upgrade_state = INITIAL;
	sts _upgrade_state,R24
	.dbline 177
; 					 reboot_device = YES;
	sts _reboot_device,R24
	.dbline 178
; 					 }
	xjmp L112
L124:
	.dbline 179
; 				  else{
	.dbline 180
; 				     message_crc = BOOTLOADER_getMessageCrc1(Receive_Upgrade_Data_Message, Receive_Upgrade_Data.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive_Upgrade_Data
	lds R19,_Receive_Upgrade_Data+1
	ldi R16,<_Receive_Upgrade_Data_Message
	ldi R17,>_Receive_Upgrade_Data_Message
	xcall _BOOTLOADER_getMessageCrc1
	movw R12,R16
	movw R10,R12
	.dbline 181
;   			   	   	 if (message_crc == Receive_Upgrade_Data.CRC){
	lds R2,_Receive_Upgrade_Data+2
	lds R3,_Receive_Upgrade_Data+2+1
	cp R16,R2
	cpc R17,R3
	breq X27
	xjmp L128
X27:
X15:
	.dbline 181
	.dbline 182
; 			   	  	  	if (Upgrade.type == Receive_Upgrade_Data_Message[1]){
	lds R2,_Receive_Upgrade_Data_Message+1
	lds R3,_Upgrade+16
	cp R3,R2
	breq X28
	xjmp L112
X28:
X16:
	.dbline 182
	.dbline 183
; 					 	   NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 186
;   
; 						   
; 						   message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 187
; 		 				   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 191
; 		 				   // return code
; 		 				   //frame_count = 0;
; 		 		   
; 						   Upgrade.page[0] = Receive_Upgrade_Data_Message[2];
	lds R2,_Receive_Upgrade_Data_Message+2
	sts _Upgrade+39,R2
	.dbline 192
; 						   Upgrade.page[1] = Receive_Upgrade_Data_Message[3];
	lds R2,_Receive_Upgrade_Data_Message+3
	sts _Upgrade+39+1,R2
	.dbline 194
; 						   						   
; 		 				   MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 195
; 		 				   MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+16
	std z+0,R2
	.dbline 196
; 		 				   MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39
	std z+0,R2
	.dbline 197
; 		 				   MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39+1
	std z+0,R2
	.dbline 199
; 					 	 	
; 					 	   i = 4;
	ldi R20,4
	ldi R21,0
	.dbline 200
; 						   j = 0;
	clr R22
	clr R23
	xjmp L152
L151:
	.dbline 201
; 						   while (i < (sizeof(Receive_Upgrade_Data_Message))){
	.dbline 202
; 					 		  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
	ldi R24,<_Receive_Upgrade_Data_Message
	ldi R25,>_Receive_Upgrade_Data_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_Response_Upgrade_Data_Message
	ldi R25,>_Response_Upgrade_Data_Message
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 203
; 							  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 204
; 							  j++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 205
; 							  }
L152:
	.dbline 201
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L151
X17:
	.dbline 206
; 					       }
	.dbline 208
; 					     
; 						 } 
	xjmp L112
L128:
	.dbline 209
; 				      else{
	.dbline 210
; 				  	     length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 211
; 					 	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_STATE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,19
	std z+0,R24
	.dbline 212
; 					 	 MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+16
	std z+0,R2
	.dbline 213
; 					 	 MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39
	std z+0,R2
	.dbline 214
; 					 	 MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39+1
	std z+0,R2
	.dbline 215
; 						 }
	.dbline 216
; 					  }
	.dbline 217
; 				  }
	.dbline 218
; 			 }
	.dbline 219
; 		 }
	xjmp L112
L111:
	.dbline 220
; 	else if (message_type == CANMSG_VERIFY_UPGRADE){
	lds R24,_message_type
	cpi R24,66
	brne L165
X18:
	.dbline 220
	.dbline 221
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 222
; 		length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 223
; 		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 224
; 		MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+16
	std z+0,R2
	.dbline 225
; 		}
	xjmp L166
L165:
	.dbline 226
; 	else{
	.dbline 227
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 228
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 229
; 		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 230
; 		}
L166:
L112:
L9:
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,15
	xjmp pop_xgsetF0FC
	.dbsym l temp 9 i
	.dbsym r j 22 i
	.dbsym r i 20 i
	.dbsym r message_crc 10 i
	.dbsym r index 20 i
	.dbsym r MOB_index 12 c
	.dbend
; }
; /***************************************************************************/
; //#pragma text:text
; 		
