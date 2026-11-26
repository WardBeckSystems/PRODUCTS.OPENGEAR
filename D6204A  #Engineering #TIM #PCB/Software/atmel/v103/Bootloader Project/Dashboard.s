	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Dashboard.c
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;           temp -> <dead>
;              j -> R22,R23
;              i -> R20,R21
;    message_crc -> R10,R11
;          index -> R20,R21
;      MOB_index -> R12
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgsetF0FC
	mov R12,R16
	sbiw R28,14
	.dbline -1
	.dbline 34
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
; unsigned char upgrade_state;
; //unsigned char upgrade_state = INITIAL;
; 
; //MultiFrameMessage Response_Upgrade;
; MultiFrameMessage Receive_Upgrade;
; char Receive_Upgrade_Message[40];
; //char Response_Upgrade_Message[40];
; UpgradeBuffer Upgrade;
; 
; MultiFrameMessage Response_Upgrade_Data;
; MultiFrameMessage Receive_Upgrade_Data;
; char Receive_Upgrade_Data_Message[260];
; char Response_Upgrade_Data_Message[260];
; //#pragma data:data
; 
; 							
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 36
;  unsigned int temp;
;  unsigned int i, j, index = 0;
	clr R20
	clr R21
	.dbline 37
;  unsigned int message_crc = 0;
	clr R10
	clr R11
	.dbline 39
;  
;   flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 41
;   //frame_count = 0;
;   NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 43
;   
; 	if (message_type == CANMSG_REBOOT){
	lds R24,_message_type
	cpi R24,67
	brne L5
X0:
	.dbline 43
	.dbline 44
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 45
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 47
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
	.dbline 48
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 49
; 		 }//break;
	xjmp L6
L5:
	.dbline 51
; 
; 	else if (message_type == CANMSG_START_UPGRADE){
	lds R24,_message_type
	cpi R24,64
	breq X19
	xjmp L8
X19:
X1:
	.dbline 51
	.dbline 52
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 53
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 55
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
	.dbline 57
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
	.dbline 57
	.dbline 58
; 		 	index = 0;
	clr R20
	clr R21
	xjmp L15
L14:
	.dbline 59
; 			while (index < sizeof(Receive_Upgrade_Message)){
	.dbline 60
; 			 	*(Receive_Upgrade_Message+index) = 0;
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 61
; 				index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 62
; 				} 
L15:
	.dbline 59
	cpi R20,40
	ldi R30,0
	cpc R21,R30
	brlo L14
X3:
	.dbline 64
; 					 
; 			Receive_Upgrade = MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_index].flags, MOB_index, sizeof(Receive_Upgrade_Message));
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
	ldi R16,6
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
	xcall _MultiFrameMessageReception
	.dbline 65
; 			}
	xjmp L9
L11:
	.dbline 67
; 			
; 		 else{
	.dbline 68
; 		 	   Receive_Upgrade = MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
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
	ldi R16,6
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
	xcall _MultiFrameMessageReception
	.dbline 69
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
	.dbline 69
	.dbline 70
; 			      if (Receive_Upgrade.received_length != Receive_Upgrade.length){
	lds R2,_Receive_Upgrade
	lds R3,_Receive_Upgrade+1
	lds R4,_Receive_Upgrade+4
	lds R5,_Receive_Upgrade+4+1
	cp R4,R2
	cpc R5,R3
	breq L22
X5:
	.dbline 70
	.dbline 71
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
	.dbline 72
; 					 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 73
; 					 }
	xjmp L9
L22:
	.dbline 74
; 				  else{
	.dbline 75
; 				   message_crc = getMessageCrc1(Receive_Upgrade_Message, Receive_Upgrade.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive_Upgrade
	lds R19,_Receive_Upgrade+1
	ldi R16,<_Receive_Upgrade_Message
	ldi R17,>_Receive_Upgrade_Message
	xcall _getMessageCrc1
	movw R10,R16
	.dbline 76
;   			   	   if (message_crc == Receive_Upgrade.CRC){
	lds R2,_Receive_Upgrade+2
	lds R3,_Receive_Upgrade+2+1
	cp R16,R2
	cpc R17,R3
	breq X22
	xjmp L26
X22:
X6:
	.dbline 76
	.dbline 77
; 			   	  	 index = 0;
	clr R20
	clr R21
	xjmp L30
L29:
	.dbline 78
; 					 while (index < 16){
	.dbline 79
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
	.dbline 80
; 						index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 81
; 						} 
L30:
	.dbline 78
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlo L29
X7:
	.dbline 83
; 					 
; 					 Upgrade.type = Receive_Upgrade_Message[16];
	lds R2,_Receive_Upgrade_Message+16
	sts _Upgrade+16,R2
	.dbline 85
; 					 
; 					 Upgrade.revision[0] = Receive_Upgrade_Message[18];
	lds R2,_Receive_Upgrade_Message+18
	sts _Upgrade+17,R2
	.dbline 86
; 					 Upgrade.revision[1] = Receive_Upgrade_Message[19];
	lds R2,_Receive_Upgrade_Message+19
	sts _Upgrade+17+1,R2
	.dbline 98
; 					 
; 					 //Upgrade.compatibility = Receive_Upgrade_Message[20];
; 					 //Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[21];
; 					 //Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[22];
; 					 //Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[23];
; 					 					 
; 					 //Upgrade.date = Receive_Upgrade_Message[24];
; 					 //Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[25];
; 					 //Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[26];
; 					 //Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[27];
; 					 
; 					 Upgrade.length = Receive_Upgrade_Message[28];
	lds R2,_Receive_Upgrade_Message+28
	clr R3
	clr R4
	clr R5
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 99
; 					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[29];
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
	lds R6,_Receive_Upgrade_Message+29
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
	.dbline 100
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
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 101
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
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 103
; 					 
; 					 Upgrade.target = Receive_Upgrade_Message[32];
	lds R2,_Receive_Upgrade_Message+32
	clr R3
	clr R4
	clr R5
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 104
; 					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[33];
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
	lds R6,_Receive_Upgrade_Message+33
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
	.dbline 105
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
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 106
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
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 108
; 					 
; 					 Upgrade.CRC = Receive_Upgrade_Message[36];
	lds R2,_Receive_Upgrade_Message+36
	clr R3
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	.dbline 109
; 					 Upgrade.CRC = Upgrade.CRC << 8;
	lds R2,_Upgrade+27
	lds R3,_Upgrade+27+1
	mov R3,R2
	clr R2
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	.dbline 110
; 					 Upgrade.CRC = Upgrade.CRC | Receive_Upgrade_Message[37];
	lds R2,_Receive_Upgrade_Message+37
	clr R3
	lds R4,_Upgrade+27
	lds R5,_Upgrade+27+1
	or R4,R2
	or R5,R3
	sts _Upgrade+27+1,R5
	sts _Upgrade+27,R4
	.dbline 116
; 					 
; 					 //Upgrade.HCRC = Receive_Upgrade_Message[38];
; 					 //Upgrade.HCRC = Upgrade.HCRC << 8;
; 					 //Upgrade.HCRC = Upgrade.HCRC | Receive_Upgrade_Message[39];
; 					 
; 					 Upgrade.page[1] = 0;
	clr R2
	sts _Upgrade+29+1,R2
	.dbline 117
; 					 Upgrade.page[0] = 0;
	sts _Upgrade+29,R2
	.dbline 119
; 					 					 
; 					 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 122
; 					 //frame_count = 0;  // reset count
; 					 // return code
; 					 if (upgrade_state == INITIAL){
	lds R24,_upgrade_state
	cpi R24,1
	brne L71
X8:
	.dbline 122
	.dbline 123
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
	.dbline 124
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
	.dbline 125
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
	.dbline 126
; 					 	upgrade_state = WAIT;
	clr R2
	sts _upgrade_state,R2
	.dbline 127
; 					 	}
	xjmp L9
L71:
	.dbline 128
; 					 else if (upgrade_state == WAIT){
	lds R2,_upgrade_state
	tst R2
	breq X23
	xjmp L9
X23:
X9:
	.dbline 128
	.dbline 129
; 					 	length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 130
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
	.dbline 131
; 					 	upgrade_state = START;
	ldi R24,2
	sts _upgrade_state,R24
	.dbline 132
; 					 	}
	.dbline 133
; 					 } 
	xjmp L9
L26:
	.dbline 134
; 				   else{
	.dbline 135
; 				  	 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 136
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
	.dbline 137
; 					 }
	.dbline 138
; 					}
	.dbline 139
; 				  }
	.dbline 140
; 			 }
	.dbline 141
; 		 }
	xjmp L9
L8:
	.dbline 142
; 	else if (message_type == CANMSG_UPGRADE_PAGE){
	lds R24,_message_type
	cpi R24,65
	breq X24
	xjmp L82
X24:
X10:
	.dbline 142
	.dbline 143
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 145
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
	xjmp L84
X25:
X11:
	.dbline 145
	.dbline 146
; 		 	index = 0;
	clr R20
	clr R21
	xjmp L88
L87:
	.dbline 147
; 			while (index < sizeof(Receive_Upgrade_Data_Message)){
	.dbline 148
; 			 	WDR();
	wdr
	.dbline 149
; 				*(Receive_Upgrade_Data_Message+index) = 0;
	ldi R24,<_Receive_Upgrade_Data_Message
	ldi R25,>_Receive_Upgrade_Data_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 150
; 				index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 151
; 				} 
L88:
	.dbline 147
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L87
X12:
	.dbline 153
; 					 
; 			Receive_Upgrade_Data = MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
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
	ldi R16,6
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
	xcall _MultiFrameMessageReception
	.dbline 154
; 			}
	xjmp L83
L84:
	.dbline 156
; 			
; 		 else{
	.dbline 157
; 		 	   Receive_Upgrade_Data = MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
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
	ldi R16,6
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
	xcall _MultiFrameMessageReception
	.dbline 158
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
	xjmp L83
X26:
X13:
	.dbline 158
	.dbline 168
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
	lds R4,_Receive_Upgrade_Data+4
	lds R5,_Receive_Upgrade_Data+4+1
	cp R4,R2
	cpc R5,R3
	breq L95
X14:
	.dbline 168
	.dbline 169
; 				  	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 170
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
	.dbline 171
; 					 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 172
; 					 upgrade_state = INITIAL;
	sts _upgrade_state,R24
	.dbline 173
; 					 reboot_device = YES;
	sts _reboot_device,R24
	.dbline 174
; 					 }
	xjmp L83
L95:
	.dbline 175
; 				  else{
	.dbline 176
; 				     message_crc = getMessageCrc1(Receive_Upgrade_Data_Message, Receive_Upgrade_Data.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive_Upgrade_Data
	lds R19,_Receive_Upgrade_Data+1
	ldi R16,<_Receive_Upgrade_Data_Message
	ldi R17,>_Receive_Upgrade_Data_Message
	xcall _getMessageCrc1
	movw R12,R16
	movw R10,R12
	.dbline 177
;   			   	   	 if (message_crc == Receive_Upgrade_Data.CRC){
	lds R2,_Receive_Upgrade_Data+2
	lds R3,_Receive_Upgrade_Data+2+1
	cp R16,R2
	cpc R17,R3
	breq X27
	xjmp L99
X27:
X15:
	.dbline 177
	.dbline 178
; 			   	  	  	if (Upgrade.type == Receive_Upgrade_Data_Message[1]){
	lds R2,_Receive_Upgrade_Data_Message+1
	lds R3,_Upgrade+16
	cp R3,R2
	breq X28
	xjmp L83
X28:
X16:
	.dbline 178
	.dbline 179
; 					 	   message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 180
; 		 				   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 184
; 		 				   // return code
; 		 				   //frame_count = 0;
; 		 		   
; 						   Upgrade.page[0] = Receive_Upgrade_Data_Message[2];
	lds R2,_Receive_Upgrade_Data_Message+2
	sts _Upgrade+29,R2
	.dbline 185
; 						   Upgrade.page[1] = Receive_Upgrade_Data_Message[3];
	lds R2,_Receive_Upgrade_Data_Message+3
	sts _Upgrade+29+1,R2
	.dbline 187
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
	.dbline 188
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
	.dbline 189
; 		 				   MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+29
	std z+0,R2
	.dbline 190
; 		 				   MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+29+1
	std z+0,R2
	.dbline 192
; 					 	 	
; 					 	   i = 4;
	ldi R20,4
	ldi R21,0
	.dbline 193
; 						   j = 0;
	clr R22
	clr R23
	xjmp L123
L122:
	.dbline 194
; 						   while (i < (sizeof(Receive_Upgrade_Data_Message))){
	.dbline 195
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
	.dbline 196
; 							  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 197
; 							  j++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 198
; 							  }
L123:
	.dbline 194
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L122
X17:
	.dbline 199
; 					       }
	.dbline 201
; 					     
; 						 } 
	xjmp L83
L99:
	.dbline 202
; 				      else{
	.dbline 203
; 				  	     length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 204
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
	.dbline 205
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
	.dbline 206
; 					 	 MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+29
	std z+0,R2
	.dbline 207
; 					 	 MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+29+1
	std z+0,R2
	.dbline 208
; 						 }
	.dbline 209
; 					  }
	.dbline 210
; 				  }
	.dbline 211
; 			 }
	.dbline 212
; 		 }
	xjmp L83
L82:
	.dbline 213
; 	else if (message_type == CANMSG_VERIFY_UPGRADE){
	lds R24,_message_type
	cpi R24,66
	brne L136
X18:
	.dbline 213
	.dbline 214
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	ori R24,128
	sts _message_type_response,R24
	.dbline 215
; 		length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 216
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
	.dbline 217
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
	.dbline 218
; 		}
	xjmp L137
L136:
	.dbline 219
; 	else{
	.dbline 220
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 221
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 222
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
	.dbline 223
; 		}
L137:
L83:
L9:
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,14
	xjmp pop_xgsetF0FC
	.dbsym l temp 9 i
	.dbsym r j 22 i
	.dbsym r i 20 i
	.dbsym r message_crc 10 i
	.dbsym r index 20 i
	.dbsym r MOB_index 12 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Dashboard.c
_Receive_Upgrade_Data::
	.blkb 6
	.dbstruct 0 6 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 received_length i
	.dbend
	.dbsym e Receive_Upgrade_Data _Receive_Upgrade_Data S[.1]
_Response_Upgrade_Data::
	.blkb 6
	.dbsym e Response_Upgrade_Data _Response_Upgrade_Data S[.1]
_Upgrade::
	.blkb 31
	.dbstruct 0 31 .3
	.dbfield 0 Product_Name A[16:16]c
	.dbfield 16 type c
	.dbfield 17 revision A[2:2]c
	.dbfield 19 length l
	.dbfield 23 target l
	.dbfield 27 CRC i
	.dbfield 29 page A[2:2]c
	.dbend
	.dbsym e Upgrade _Upgrade S[.3]
_Receive_Upgrade::
	.blkb 6
	.dbsym e Receive_Upgrade _Receive_Upgrade S[.1]
_upgrade_state::
	.blkb 1
	.dbsym e upgrade_state _upgrade_state c
_Response_Upgrade_Data_Message::
	.blkb 260
	.dbsym e Response_Upgrade_Data_Message _Response_Upgrade_Data_Message A[260:260]c
_Receive_Upgrade_Data_Message::
	.blkb 260
	.dbsym e Receive_Upgrade_Data_Message _Receive_Upgrade_Data_Message A[260:260]c
_Receive_Upgrade_Message::
	.blkb 40
	.dbsym e Receive_Upgrade_Message _Receive_Upgrade_Message A[40:40]c
; }
; /***************************************************************************/		
