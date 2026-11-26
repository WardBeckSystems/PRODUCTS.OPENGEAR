	.module upgrade.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
_upgrade_state::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.dbsym e upgrade_state _upgrade_state c
_bootloader_CANTX_allowed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.dbsym e bootloader_CANTX_allowed _bootloader_CANTX_allowed c
_bootloader_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.dbsym e bootloader_reboot_device _bootloader_reboot_device c
_bootloader_init::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.dbsym e bootloader_init _bootloader_init c
_bootloader_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.dbsym e bootloader_mode _bootloader_mode c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
	.dbfunc e UPGRADE_main _UPGRADE_main fV
	.even
_UPGRADE_main::
	.dbline -1
	.dbline 52
; //#include <aioCAN128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "upgrade.h"
; 
; unsigned char upgrade_state = INITIAL;
; unsigned char Bootloader_MOb_buffer_free;
; CanBuffer Bootloader_MOb_buffer[NO_MOb_buffers];
; unsigned char bootloader_CANTX_allowed = NO, bootloader_reboot_device = NO;
; unsigned char bootloader_mod_address, bootloader_message_type_response;
; unsigned char bootloader_destination_address, bootloader_flags;
; unsigned char bootloader_completed_CAN_tx, bootloader_message_type;
; unsigned char bootloader_length, bootloader_rx_pointer_index, bootloader_init = 0;
; unsigned char bootloader_mode = NO;
; 
; MultiFrameMessage Response_Upgrade;
; MultiFrameMessage Receive_Upgrade;
; char Receive_Upgrade_Message[40];
; char Response_Upgrade_Message[40];
; UpgradeBuffer Upgrade;
; 
; MultiFrameMessage Response_Upgrade_Data;
; MultiFrameMessage Receive_Upgrade_Data;
; char Receive_Upgrade_Data_Message[260];
; char Response_Upgrade_Data_Message[260];
; 
; void canmsg_start_upgrade(unsigned char MOB_number);
; void canmsg_upgrade_page(unsigned char MOB_number);
; void canmsg_verify_upgrade(void);
; void canmsg_reboot(void);
; 
; void UPGRADE_main(void);
; void BOOTLOADER_RESPONSE_SETUP(unsigned char MOB_identifier);
; void BOOTLOADER_CANReset(void);
; int BOOTLOADER_getMessageCrc(char* data, int length, int crc);
; void BOOTLOADER_CANinit(void);
; void BOOTLOADER_CAN_TX(unsigned char MOB_identifier);
; void BOOTLOADER_CAN_RX(void);
; MultiFrameMessage Bootloader_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size);
; 
; /** Compute the CRC for a byte - private inline version */
; #define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
; 
; // Table used for computing the CRC
; extern const int crcTable[];
; 
; //#pragma text:bootloader
; /***********************************************************/
; void UPGRADE_main(void)
; {
	.dbline 56
;  //BOOTLOADER_CAN_RX();
;  //BOOTLOADER_CANReset();
;  //BOOTLOADER_CANinit();
;  BOOTLOADER_CAN_TX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _BOOTLOADER_CAN_TX
	xjmp L6
L5:
	.dbline 58
;    	
;  while(1){
	.dbline 59
;    WDR();
	wdr
	.dbline 61
;    //BOOTLOADER_CAN_RX();
;    }
L6:
	.dbline 58
	xjmp L5
X0:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e BOOTLOADER_CANReset _BOOTLOADER_CANReset fV
;              i -> R16
;              j -> R18
	.even
_BOOTLOADER_CANReset::
	.dbline -1
	.dbline 65
; }
; /***********************************************************************/
; void BOOTLOADER_CANReset(void)
; {
	.dbline 66
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 66
	clr R18
	xjmp L10
L9:
	.dbline 68
;  
;  while (i < 4){   //RX MObs (First Frame of Messages)
	.dbline 69
;      WDR();
	wdr
	.dbline 71
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 73
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 75
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 77
; 	 
; 	 Bootloader_MOb_buffer[i].length = 6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer
	ldi R25,>_Bootloader_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 78
; 	 Bootloader_MOb_buffer[i].flags = 2;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+4
	ldi R25,>_Bootloader_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 79
; 	 Bootloader_MOb_buffer[i].message_type = 0x10;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+5
	ldi R25,>_Bootloader_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 80
; 	 Bootloader_MOb_buffer[i].destination_address = bootloader_mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+1
	ldi R25,>_Bootloader_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_mod_address
	std z+0,R2
	.dbline 81
; 	 Bootloader_MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+2
	ldi R25,>_Bootloader_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 82
; 	 Bootloader_MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+3
	ldi R25,>_Bootloader_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 83
; 	 Bootloader_MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+14
	ldi R25,>_Bootloader_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 86
; 	 
; 	 // CAN Identifier Tag Registers
;  	 CANIDT2 = Bootloader_MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+1
	ldi R25,>_Bootloader_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 87
; 	 CANIDT4 = Bootloader_MOb_buffer[i].flags << 3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+4
	ldi R25,>_Bootloader_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	sts 240,R2
	.dbline 91
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFC;
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 92
; 	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 93
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 94
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 96
;  	 
; 	 WDR();
	wdr
	.dbline 99
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 100
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 102
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 103
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 105
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 106
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 108
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L23
L20:
	.dbline 109
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L21:
	.dbline 108
	inc R18
L23:
	.dbline 108
	cpi R18,8
	brlo L20
X1:
	.dbline 111
;  	 
; 	 i++;
	inc R16
	.dbline 113
; 	 //i = LAST_TRANSMIT_MOB_NUMBER;
; 	 }
L10:
	.dbline 68
	cpi R16,4
	brsh X7
	xjmp L9
X7:
X2:
	xjmp L25
L24:
	.dbline 115
;  
;  while (i <= LAST_TRANSMIT_MOB_NUMBER){  //TX MObs
	.dbline 116
;  	 WDR();
	wdr
	.dbline 118
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 120
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 122
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 124
;  	  
; 	 Bootloader_MOb_buffer[i].length = 6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer
	ldi R25,>_Bootloader_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 125
; 	 Bootloader_MOb_buffer[i].flags = 3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+4
	ldi R25,>_Bootloader_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 126
; 	 Bootloader_MOb_buffer[i].message_type = 0x10;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+5
	ldi R25,>_Bootloader_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 127
; 	 Bootloader_MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+1
	ldi R25,>_Bootloader_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 128
; 	 Bootloader_MOb_buffer[i].source_address = bootloader_mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+2
	ldi R25,>_Bootloader_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_mod_address
	std z+0,R2
	.dbline 129
; 	 Bootloader_MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+3
	ldi R25,>_Bootloader_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 130
; 	 Bootloader_MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+14
	ldi R25,>_Bootloader_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 135
; 	 //canbus_status_buffer[i] = FREE;
; 	 
; 	 // CAN Identifier Tag Registers
;  	 //Bootloader_MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	 CANIDT4 = (Bootloader_MOb_buffer[i].flags << 3);
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+4
	ldi R25,>_Bootloader_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	sts 240,R2
	.dbline 138
; 	  
; 	 //Bootloader_MOb_buffer[j].message_type = CANIDT3;
; 	 CANIDT3 = Bootloader_MOb_buffer[i].message_type;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+5
	ldi R25,>_Bootloader_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 141
; 	  
; 	 //Bootloader_MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	 CANIDT2 = Bootloader_MOb_buffer[i].destination_address | ((Bootloader_MOb_buffer[i].source_address & 0x03) << 6);
	ldi R24,15
	mul R24,R16
	ldi R24,<_Bootloader_MOb_buffer+2
	ldi R25,>_Bootloader_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,3
	mov R2,R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_Bootloader_MOb_buffer+1
	ldi R25,>_Bootloader_MOb_buffer+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	or R3,R2
	sts 242,R3
	.dbline 144
; 	  
; 	 //Bootloader_MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	 CANIDT1 = ((Bootloader_MOb_buffer[i].source_address & 0x3C) >> 2) | (Bootloader_MOb_buffer[i].priority << 6);
	ldi R24,15
	mul R24,R16
	ldi R24,<_Bootloader_MOb_buffer+3
	ldi R25,>_Bootloader_MOb_buffer+3
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_Bootloader_MOb_buffer+2
	ldi R25,>_Bootloader_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,60
	lsr R24
	lsr R24
	or R24,R2
	sts 243,R24
	.dbline 146
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 147
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 148
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 149
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 151
; 	 
; 	 WDR();
	wdr
	.dbline 154
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 155
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 157
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 158
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 160
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 161
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 163
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L42
L39:
	.dbline 164
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L40:
	.dbline 163
	inc R18
L42:
	.dbline 163
	cpi R18,8
	brlo L39
X3:
	.dbline 165
;      i++;
	inc R16
	.dbline 166
;  	 }
L25:
	.dbline 115
	ldi R24,13
	cp R24,R16
	brlo X8
	xjmp L24
X8:
X4:
	xjmp L44
L43:
	.dbline 168
; 
;   while (i == (NO_Bootloader_MOb_buffers-1)){  //RX MObs
	.dbline 169
;  	 WDR();
	wdr
	.dbline 171
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 173
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 175
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 177
;  	 
; 	 Bootloader_MOb_buffer[i].length = 6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer
	ldi R25,>_Bootloader_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 178
; 	 Bootloader_MOb_buffer[i].flags = 1;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+4
	ldi R25,>_Bootloader_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 179
; 	 Bootloader_MOb_buffer[i].message_type = 0x10;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+5
	ldi R25,>_Bootloader_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 181
; 	 //Bootloader_MOb_buffer[i].destination_address = mod_address;
; 	 Bootloader_MOb_buffer[i].destination_address = CANADDR_BCAST;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+1
	ldi R25,>_Bootloader_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldi R24,63
	std z+0,R24
	.dbline 182
; 	 Bootloader_MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+2
	ldi R25,>_Bootloader_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 183
; 	 Bootloader_MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+3
	ldi R25,>_Bootloader_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 184
; 	 Bootloader_MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+14
	ldi R25,>_Bootloader_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 188
; 	 //canbus_status_buffer[i] = FREE;
; 	 
; 	 // CAN Identifier Tag Registers
;  	 CANIDT2 = Bootloader_MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+1
	ldi R25,>_Bootloader_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 189
; 	 CANIDT4 = Bootloader_MOb_buffer[i].flags << 3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_Bootloader_MOb_buffer+4
	ldi R25,>_Bootloader_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	sts 240,R2
	.dbline 192
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 193
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 194
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 195
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 197
; 	 
; 	 WDR();
	wdr
	.dbline 200
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 201
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 203
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 204
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 206
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 207
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 209
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L57
L54:
	.dbline 210
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L55:
	.dbline 209
	inc R18
L57:
	.dbline 209
	cpi R18,8
	brlo L54
X5:
	.dbline 211
;      i++;
	inc R16
	.dbline 212
;  	 }
L44:
	.dbline 168
	cpi R16,14
	brne X9
	xjmp L43
X9:
X6:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e BOOTLOADER_CANinit _BOOTLOADER_CANinit fV
	.even
_BOOTLOADER_CANinit::
	.dbline -1
	.dbline 216
; }
; /***********************************************************************/
; void BOOTLOADER_CANinit(void)
; {
	.dbline 217
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 220
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 221
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 223
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 225
;  // CAN General Control Register
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 227
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 229
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 232
;  // CAN General Interrupt Enable Register
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1; //pg 253
;  CANGIE = 0;  // NO INTERRUPTS;
	sts 219,R2
	.dbline 234
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 235
;  CANBT2 = 0x04;
	sts 227,R24
	.dbline 236
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L58:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e BOOTLOADER_getMessageCrc _BOOTLOADER_getMessageCrc fI
;           temp -> R12
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R18,R19
;           data -> R16,R17
	.even
_BOOTLOADER_getMessageCrc::
	xcall push_xgset303C
	ldd R10,y+6
	ldd R11,y+7
	.dbline -1
	.dbline 241
;  
; }
; /***********************************************************************/
; int BOOTLOADER_getMessageCrc(char* data, int length, int crc)
; {
	.dbline 245
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L63
L60:
	.dbline 245
	.dbline 246
;  	 crc = updateCrc(data[ix], crc);
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	clr R3
	movw R30,R10
	eor R30,R2
	eor R31,R3
	andi R31,0
	lsl R30
	rol R31
	ldi R24,<_crcTable
	ldi R25,>_crcTable
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R24,R10
	mov R24,R25
	clr R25
	sbrc R24,7
	com R25
	andi R25,0
	movw R10,R24
	eor R10,R2
	eor R11,R3
	.dbline 247
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 248
; 	 }
L61:
	.dbline 245
	subi R20,255  ; offset = 1
	sbci R21,255
L63:
	.dbline 245
	cp R20,R18
	cpc R21,R19
	brlt L60
X10:
	.dbline 249
;  return crc;
	movw R16,R10
	.dbline -2
L59:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r temp 12 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pc
	.dbend
	.dbfunc e BOOTLOADER_CAN_RX _BOOTLOADER_CAN_RX fV
	.even
_BOOTLOADER_CAN_RX::
	.dbline -1
	.dbline 253
; }
; /***********************************************************************/
; void BOOTLOADER_CAN_RX(void)
; {
	.dbline -2
L64:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e BOOTLOADER_RESPONSE_SETUP _BOOTLOADER_RESPONSE_SETUP fV
;           flag -> <dead>
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_BOOTLOADER_RESPONSE_SETUP::
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 305
; /* if (bootloader_init == YES){
;     bootloader_init = NO;
; 	BOOTLOADER_RESPONSE_SETUP(0);
; 	}
;  else if ((CANSTMOB & BIT5) != 0){
;    if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
;    	  CANPAGE = (0x00 << 4);		// select MOb0
;    	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	  	 //CANRX(0);
; 	 	 BOOTLOADER_RESPONSE_SETUP(0);
; 	 	 CANSTMOB = 0x00;   			// reset MOb0 status
; 	 	 CANCDMOB = 0x98;			// reception enable
; 	 	 }
; 	  }
;    
;   if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
;  	  CANPAGE = (0x01 << 4);		// select MOb1
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_RESPONSE_SETUP(1);
; 	  	 CANSTMOB = 0x00;   			// reset MOb1 status
; 	  	 CANCDMOB = 0x98;			// reception enable
; 	  	 }
;       }
;   
;   if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
;  	  CANPAGE = (0x02 << 4);		// select MOb2
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_RESPONSE_SETUP(2);
; 	  	 CANSTMOB = 0x00;   			// reset MOb2 status
; 	  	 CANCDMOB = 0x98;			// reception enable
; 	  	 }
; 	  }
;   
;   if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
;  	  CANPAGE = (0x03 << 4);		// select MOb3
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_RESPONSE_SETUP(3);
; 	  	 CANSTMOB = 0x00;   			// reset MOb3 status
; 	  	 CANCDMOB = 0x98;			// reception enable
; 	  	 }
;       }
;   
;      
;  if (bootloader_CANTX_allowed){
;  	bootloader_CANTX_allowed = NO;
; 	BOOTLOADER_CAN_TX(LAST_TRANSMIT_MOB_NUMBER);
;    	}
;  }*/
; }
; /***********************************************************************/
; void BOOTLOADER_RESPONSE_SETUP(unsigned char MOB_identifier)
; {
	.dbline 306
;  unsigned char message_length = 0;
	clr R22
	.dbline 307
;  unsigned char i = 0;
	clr R20
	.dbline 310
;  unsigned char flag;
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 311
;  MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 313
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == bootloader_mod_address)){
	tst R22
	brne X19
	xjmp L67
X19:
X11:
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_bootloader_mod_address
	cp R2,R3
	breq X20
	xjmp L67
X20:
X12:
	.dbline 313
	.dbline 316
;   	 //can_data_rx++;
;  
; 	 bootloader_completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _bootloader_completed_CAN_tx,R2
	.dbline 323
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 //command_response = YES;
; 	 //COM_ACTIVITY_LED_ON;
; 		 
; 	 MOb_buffer[MOB_identifier].length = message_length;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R22
	.dbline 325
; 	  
;   	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R24,240
	andi R24,248
	lsr R24
	lsr R24
	lsr R24
	std z+0,R24
	.dbline 326
;   	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,241
	std z+0,R2
	.dbline 327
;   	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 328
;   	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,192
	mov R2,R24
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lds R24,243
	andi R24,15
	lsl R24
	lsl R24
	or R24,R2
	std z+0,R24
	.dbline 329
; 	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	lds R24,243
	andi R24,192
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	std z+0,R24
	.dbline 331
; 	 	 
; 	 bootloader_destination_address = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _bootloader_destination_address,R2
	.dbline 332
; 	 bootloader_message_type = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _bootloader_message_type,R2
	.dbline 333
; 	 bootloader_flags = MOb_buffer[MOB_identifier].flags;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _bootloader_flags,R2
	.dbline 346
; 	 
; /*	 message_test_buffer.message_buffer[message_index] = message_type;
; 	 message_test_buffer.message_flag[message_index] = flag;
; 	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
; 	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
; 	 	 
; 	 //if (message_index < sizeof(message_test_buffer.message_buffer)-1)
; 	 if (message_index < 99)
; 	 	message_index++;
; 	 else
; 	 	 message_index = 0;*/
; 	 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	xjmp L81
L78:
	.dbline 346
	.dbline 347
; 	   	  WDR();
	wdr
	.dbline 348
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,15
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R20
	clr R31
	add R30,R2
	adc R31,R3
	clr R2
	std z+0,R2
	.dbline 349
; 		  }
L79:
	.dbline 346
	inc R20
L81:
	.dbline 346
	cpi R20,8
	brlo L78
X13:
	.dbline 350
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L86
L83:
	.dbline 350
	.dbline 351
; 	   	  WDR();
	wdr
	.dbline 352
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 353
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,15
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R20
	clr R31
	add R30,R2
	adc R31,R3
	lds R2,250
	std z+0,R2
	.dbline 354
; 		  }
L84:
	.dbline 350
	inc R20
L86:
	.dbline 350
	cp R20,R22
	brlo L83
X14:
	.dbline 360
;  	 
; 	 //if (MOb_buffer[MOB_identifier].flags == 3)
; 	 //	rx_pointer_index = 0;
; 		
; 	 //DASHBOARD_RESPONSE_SETUP(MOB_identifier);
; 	 if (bootloader_message_type == CANMSG_START_UPGRADE){
	lds R24,_bootloader_message_type
	cpi R24,64
	brne L88
X15:
	.dbline 360
	.dbline 361
; 	    canmsg_start_upgrade(MOB_identifier);
	mov R16,R10
	xcall _canmsg_start_upgrade
	.dbline 362
; 	 	}
	xjmp L89
L88:
	.dbline 363
; 	 else if (bootloader_message_type == CANMSG_UPGRADE_PAGE){
	lds R24,_bootloader_message_type
	cpi R24,65
	brne L90
X16:
	.dbline 363
	.dbline 364
; 	    canmsg_upgrade_page(MOB_identifier);
	mov R16,R10
	xcall _canmsg_upgrade_page
	.dbline 365
; 	 	}
	xjmp L91
L90:
	.dbline 366
; 	 else if (bootloader_message_type == CANMSG_VERIFY_UPGRADE){
	lds R24,_bootloader_message_type
	cpi R24,66
	brne L92
X17:
	.dbline 366
	.dbline 367
; 	    canmsg_verify_upgrade();
	xcall _canmsg_verify_upgrade
	.dbline 368
; 		}
	xjmp L93
L92:
	.dbline 369
; 	 else if (bootloader_message_type == CANMSG_REBOOT){
	lds R24,_bootloader_message_type
	cpi R24,67
	brne L94
X18:
	.dbline 369
	.dbline 370
; 	    canmsg_reboot();
	xcall _canmsg_reboot
	.dbline 371
; 		}
	xjmp L95
L94:
	.dbline 372
; 	 else{
	.dbline 373
; 	    canmsg_reboot();
	xcall _canmsg_reboot
	.dbline 374
; 		}
L95:
L93:
L91:
L89:
	.dbline 375
; 	 }
L67:
	.dbline -2
L65:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym l flag 1 c
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e BOOTLOADER_CAN_TX _BOOTLOADER_CAN_TX fV
;              j -> R12
; message_length -> R20
;              i -> R10
; MOB_identifier -> R16
	.even
_BOOTLOADER_CAN_TX::
	xcall push_xgset303C
	.dbline -1
	.dbline 380
; 
; }
; /***********************************************************************/
; void BOOTLOADER_CAN_TX(unsigned char MOB_identifier)
; {
	.dbline 381
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 382
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 382
	clr R12
	.dbline 384
; 
;  if (MOb_buffer[MOB_identifier].canbus_status == FREE){
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X25
	xjmp L97
X25:
X21:
	.dbline 384
	.dbline 385
;  	if (bootloader_completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_bootloader_completed_CAN_tx
	tst R2
	breq X26
	xjmp L100
X26:
X22:
	.dbline 385
	.dbline 387
;  	 
; 	 WDR();
	wdr
	.dbline 389
; 	 
; 	 MOb_buffer[MOB_identifier].length = bootloader_length;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_length
	std z+0,R2
	.dbline 390
; 	 MOb_buffer[MOB_identifier].flags = bootloader_flags;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_flags
	std z+0,R2
	.dbline 391
; 	 MOb_buffer[MOB_identifier].message_type = bootloader_message_type_response;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_message_type_response
	std z+0,R2
	.dbline 392
; 	 MOb_buffer[MOB_identifier].destination_address = bootloader_destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_destination_address
	std z+0,R2
	.dbline 394
; 	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
; 	 MOb_buffer[MOB_identifier].source_address = bootloader_mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_bootloader_mod_address
	std z+0,R2
	.dbline 395
; 	 MOb_buffer[MOB_identifier].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 396
; 	 MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,64
	std z+0,R24
	.dbline 399
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 401
; 	 
;    	  for (i = 0; i < bootloader_length; i++){
	xjmp L111
L108:
	.dbline 401
	.dbline 402
; 	   	  WDR();
	wdr
	.dbline 403
; 		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	ldi R24,15
	mul R24,R16
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R10
	clr R31
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	sts 250,R2
	.dbline 404
; 	  	  }
L109:
	.dbline 401
	inc R10
L111:
	.dbline 401
	lds R2,_bootloader_length
	cp R10,R2
	brlo L108
X23:
	.dbline 407
; 	
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	sts 240,R2
	.dbline 410
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 413
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	ldi R24,15
	mul R24,R16
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,3
	mov R2,R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	or R3,R2
	sts 242,R3
	.dbline 416
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	ldi R24,15
	mul R24,R16
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,60
	lsr R24
	lsr R24
	or R24,R2
	sts 243,R24
	.dbline 421
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 422
; 	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R24,239
	or R24,R2
	ori R24,64
	sts 239,R24
	.dbline 424
; 	  
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L119
X24:
	.dbline 424
	.dbline 425
; 	  	 bootloader_completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _bootloader_completed_CAN_tx,R24
	.dbline 426
; 	  	 MOb_buffer[MOB_identifier].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 427
; 	  	 }
L119:
	.dbline 428
; 	  }
L100:
	.dbline 429
; 	}
L97:
	.dbline -2
L96:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r j 12 c
	.dbsym r message_length 20 c
	.dbsym r i 10 c
	.dbsym r MOB_identifier 16 c
	.dbend
	.dbfunc e canmsg_start_upgrade _canmsg_start_upgrade fV
;              j -> <dead>
;              i -> <dead>
;           temp -> <dead>
;    message_crc -> R10,R11
;          index -> R20,R21
;     MOB_number -> R12
	.even
_canmsg_start_upgrade::
	xcall push_xgset303C
	mov R12,R16
	sbiw R28,15
	.dbline -1
	.dbline 433
; }
; /***********************************************************************/
; void canmsg_start_upgrade(unsigned char MOB_number)
; {
	.dbline 436
;  
;  unsigned int temp;
;  unsigned int i, j, index = 0;
	clr R20
	clr R21
	.dbline 437
;  unsigned int message_crc = 0;
	clr R10
	clr R11
	.dbline 439
;  
;  bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
	lds R24,_bootloader_message_type
	ori R24,128
	sts _bootloader_message_type_response,R24
	.dbline 440
;  bootloader_length = 1;
	ldi R24,1
	sts _bootloader_length,R24
	.dbline 444
;  // return code
;  //frame_count = 0;
; 		 
;  MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 446
; 		 
;  if (MOb_buffer[MOB_number].flags == 0x02){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X36
	xjmp L124
X36:
X27:
	.dbline 446
	.dbline 447
;  	index = 0;
	xjmp L128
L127:
	.dbline 448
; 	while (index < sizeof(Receive_Upgrade_Message)){
	.dbline 449
; 	 	*(Receive_Upgrade_Message+index) = 0;
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 450
; 		index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 451
; 		} 
L128:
	.dbline 448
	cpi R20,40
	ldi R30,0
	cpc R21,R30
	brlo L127
X28:
	.dbline 453
; 				 
; 	Receive_Upgrade = Bootloader_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_number].flags, MOB_number, sizeof(Receive_Upgrade_Message));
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
	xcall _Bootloader_MultiFrameMessageReception
	.dbline 457
; 	//Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 	//CANreset();
; 					 
; 	}
	xjmp L125
L124:
	.dbline 459
; 			
;  else{
	.dbline 460
; 	Receive_Upgrade = Bootloader_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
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
	xcall _Bootloader_MultiFrameMessageReception
	.dbline 461
; 	if (MOb_buffer[MOB_number].flags == 1){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X37
	xjmp L132
X37:
X29:
	.dbline 461
	.dbline 468
; 			      
; 		//length_test_buffer[length_index] = Receive_Upgrade.received_length;
; 	 	//if (length_index < sizeof(length_test_buffer))
; 	 	//	 length_index++;
; 	 	//else
; 	 	//	  length_index = 0;
; 	    bootloader_CANTX_allowed = YES;
	ldi R24,1
	sts _bootloader_CANTX_allowed,R24
	.dbline 470
; 				  
; 		if (Receive_Upgrade.received_length != Receive_Upgrade.length){
	lds R2,_Receive_Upgrade
	lds R3,_Receive_Upgrade+1
	lds R4,_Receive_Upgrade+5
	lds R5,_Receive_Upgrade+5+1
	cp R4,R2
	cpc R5,R3
	breq L135
X30:
	.dbline 470
	.dbline 471
; 		  	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 474
; 			 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 			 //CANreset();
; 			 bootloader_reboot_device = YES;
	ldi R24,1
	sts _bootloader_reboot_device,R24
	.dbline 475
; 			 }
	xjmp L136
L135:
	.dbline 476
; 		else{
	.dbline 477
; 		   message_crc = BOOTLOADER_getMessageCrc(Receive_Upgrade_Message, Receive_Upgrade.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive_Upgrade
	lds R19,_Receive_Upgrade+1
	ldi R16,<_Receive_Upgrade_Message
	ldi R17,>_Receive_Upgrade_Message
	xcall _BOOTLOADER_getMessageCrc
	movw R10,R16
	.dbline 478
;   		   if (message_crc == Receive_Upgrade.CRC){
	lds R2,_Receive_Upgrade+2
	lds R3,_Receive_Upgrade+2+1
	cp R16,R2
	cpc R17,R3
	breq X38
	xjmp L139
X38:
X31:
	.dbline 478
	.dbline 479
; 		 	 Response_Upgrade.CRC = Receive_Upgrade.CRC;
	sts _Response_Upgrade+2+1,R3
	sts _Response_Upgrade+2,R2
	.dbline 480
; 			 Response_Upgrade.length = Receive_Upgrade.length;
	lds R2,_Receive_Upgrade
	lds R3,_Receive_Upgrade+1
	sts _Response_Upgrade+1,R3
	sts _Response_Upgrade,R2
	.dbline 482
; 			 
; 			 index = 0;
	clr R20
	clr R21
	xjmp L145
L144:
	.dbline 483
; 			 while (index < sizeof(Receive_Upgrade_Message)){
	.dbline 484
; 			 	*(Response_Upgrade_Message+index) = *(Receive_Upgrade_Message+index);
	ldi R24,<_Receive_Upgrade_Message
	ldi R25,>_Receive_Upgrade_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_Response_Upgrade_Message
	ldi R25,>_Response_Upgrade_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 485
; 				index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 486
; 				} 
L145:
	.dbline 483
	cpi R20,40
	ldi R30,0
	cpc R21,R30
	brlo L144
X32:
	.dbline 488
; 					 
; 			 index = 0;
	clr R20
	clr R21
	xjmp L148
L147:
	.dbline 489
; 			 while (index < 16){
	.dbline 490
; 			 	*(Upgrade.Product_Name+index) = *(Response_Upgrade_Message+index);
	ldi R24,<_Response_Upgrade_Message
	ldi R25,>_Response_Upgrade_Message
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
	.dbline 491
; 				index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 492
; 				} 
L148:
	.dbline 489
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlo L147
X33:
	.dbline 494
; 					 
; 			 Upgrade.type = Response_Upgrade_Message[16];
	lds R2,_Response_Upgrade_Message+16
	sts _Upgrade+16,R2
	.dbline 496
; 				 
; 			 Upgrade.revision[0] = Response_Upgrade_Message[18];
	lds R2,_Response_Upgrade_Message+18
	sts _Upgrade+17,R2
	.dbline 497
; 			 Upgrade.revision[1] = Response_Upgrade_Message[19];
	lds R2,_Response_Upgrade_Message+19
	sts _Upgrade+17+1,R2
	.dbline 499
; 					 
; 			 Upgrade.compatibility = Response_Upgrade_Message[20];
	lds R2,_Response_Upgrade_Message+20
	clr R3
	clr R4
	clr R5
	sts _Upgrade+19+1,R3
	sts _Upgrade+19,R2
	sts _Upgrade+19+2+1,R5
	sts _Upgrade+19+2,R4
	.dbline 500
; 			 Upgrade.compatibility = (Upgrade.compatibility << 8) | Response_Upgrade_Message[21];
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
	lds R6,_Response_Upgrade_Message+21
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
	.dbline 501
; 			 Upgrade.compatibility = (Upgrade.compatibility << 8) | Response_Upgrade_Message[22];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+22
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
	.dbline 502
; 			 Upgrade.compatibility = (Upgrade.compatibility << 8) | Response_Upgrade_Message[23];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+23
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
	.dbline 504
; 					 					 
; 			 Upgrade.date = Response_Upgrade_Message[24];
	lds R2,_Response_Upgrade_Message+24
	clr R3
	clr R4
	clr R5
	sts _Upgrade+23+1,R3
	sts _Upgrade+23,R2
	sts _Upgrade+23+2+1,R5
	sts _Upgrade+23+2,R4
	.dbline 505
; 			 Upgrade.date = (Upgrade.date << 8) | Response_Upgrade_Message[25];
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
	lds R6,_Response_Upgrade_Message+25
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
	.dbline 506
; 			 Upgrade.date = (Upgrade.date << 8) | Response_Upgrade_Message[26];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+26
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
	.dbline 507
; 			 Upgrade.date = (Upgrade.date << 8) | Response_Upgrade_Message[27];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+27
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
	.dbline 509
; 					 
; 			 Upgrade.length = Response_Upgrade_Message[28];
	lds R2,_Response_Upgrade_Message+28
	clr R3
	clr R4
	clr R5
	sts _Upgrade+27+1,R3
	sts _Upgrade+27,R2
	sts _Upgrade+27+2+1,R5
	sts _Upgrade+27+2,R4
	.dbline 510
; 			 Upgrade.length = (Upgrade.length << 8) | Response_Upgrade_Message[29];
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
	lds R6,_Response_Upgrade_Message+29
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
	.dbline 511
; 			 Upgrade.length = (Upgrade.length << 8) | Response_Upgrade_Message[30];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+30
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
	.dbline 512
; 			 Upgrade.length = (Upgrade.length << 8) | Response_Upgrade_Message[31];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+31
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
	.dbline 514
; 					 
; 			 Upgrade.target = Response_Upgrade_Message[32];
	lds R2,_Response_Upgrade_Message+32
	clr R3
	clr R4
	clr R5
	sts _Upgrade+31+1,R3
	sts _Upgrade+31,R2
	sts _Upgrade+31+2+1,R5
	sts _Upgrade+31+2,R4
	.dbline 515
; 			 Upgrade.target = (Upgrade.target << 8) | Response_Upgrade_Message[33];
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
	lds R6,_Response_Upgrade_Message+33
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
	.dbline 516
; 			 Upgrade.target = (Upgrade.target << 8) | Response_Upgrade_Message[34];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+34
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
	.dbline 517
; 			 Upgrade.target = (Upgrade.target << 8) | Response_Upgrade_Message[35];
	ldi R24,8
	ldi R25,0
	movw R16,R2
	movw R18,R4
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	lds R6,_Response_Upgrade_Message+35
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
	.dbline 519
; 					 
; 			 Upgrade.CRC = Response_Upgrade_Message[36];
	lds R2,_Response_Upgrade_Message+36
	clr R3
	sts _Upgrade+35+1,R3
	sts _Upgrade+35,R2
	.dbline 520
; 			 Upgrade.CRC = Upgrade.CRC << 8;
	lds R2,_Upgrade+35
	lds R3,_Upgrade+35+1
	mov R3,R2
	clr R2
	sts _Upgrade+35+1,R3
	sts _Upgrade+35,R2
	.dbline 521
; 			 Upgrade.CRC = Upgrade.CRC | Response_Upgrade_Message[37];
	lds R2,_Response_Upgrade_Message+37
	clr R3
	lds R4,_Upgrade+35
	lds R5,_Upgrade+35+1
	or R4,R2
	or R5,R3
	sts _Upgrade+35+1,R5
	sts _Upgrade+35,R4
	.dbline 523
; 					 
; 			 Upgrade.HCRC = Response_Upgrade_Message[38];
	lds R2,_Response_Upgrade_Message+38
	clr R3
	sts _Upgrade+37+1,R3
	sts _Upgrade+37,R2
	.dbline 524
; 			 Upgrade.HCRC = Upgrade.HCRC << 8;
	lds R2,_Upgrade+37
	lds R3,_Upgrade+37+1
	mov R3,R2
	clr R2
	sts _Upgrade+37+1,R3
	sts _Upgrade+37,R2
	.dbline 525
; 			 Upgrade.HCRC = Upgrade.HCRC | Response_Upgrade_Message[39];
	lds R2,_Response_Upgrade_Message+39
	clr R3
	lds R4,_Upgrade+37
	lds R5,_Upgrade+37+1
	or R4,R2
	or R5,R3
	sts _Upgrade+37+1,R5
	sts _Upgrade+37,R4
	.dbline 527
; 					 
; 			 Upgrade.page[1] = 0;
	clr R2
	sts _Upgrade+39+1,R2
	.dbline 528
; 			 Upgrade.page[0] = 0;
	sts _Upgrade+39,R2
	.dbline 534
; 					 
; 			 //Last_Fragmented_Frame_MOB_Number = UPGRADE_LAST_FRAGMENT_FRAME_MOB_NUMBER;
; 			 //Upgrade_CANreset();
; 			 //CANreset();
; 					 
; 			 bootloader_length = 3;
	ldi R24,3
	sts _bootloader_length,R24
	.dbline 537
; 			 //frame_count = 0;  // reset count
; 			 // return code
; 			 if (upgrade_state == INITIAL){
	lds R24,_upgrade_state
	cpi R24,1
	brne L218
X34:
	.dbline 537
	.dbline 538
; 			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_UPGRADE_WAIT; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,20
	std z+0,R24
	.dbline 539
; 			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = 0x07; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 540
; 			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = 0xD0; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,208
	std z+0,R24
	.dbline 541
; 			 	upgrade_state = WAIT;
	clr R2
	sts _upgrade_state,R2
	.dbline 542
; 			 	}
	xjmp L140
L218:
	.dbline 543
; 			 else if (upgrade_state == WAIT){
	lds R2,_upgrade_state
	tst R2
	brne L140
X35:
	.dbline 543
	.dbline 544
; 			 	bootloader_length = 1;
	ldi R24,1
	sts _bootloader_length,R24
	.dbline 545
; 			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 546
; 			 	upgrade_state = START;
	ldi R24,2
	sts _upgrade_state,R24
	.dbline 547
; 			 	}
	.dbline 548
; 			 } 
	xjmp L140
L139:
	.dbline 549
; 		   else{
	.dbline 554
; 		  	 //OID_check1 = 0;
; 	   	  	 //OID_check0 = 0;
; 		  	 //frame_tx = NO;
; 		  	 //ERROR_LED_ON;
; 			 bootloader_length = 1;
	ldi R24,1
	sts _bootloader_length,R24
	.dbline 557
; 			 //frame_count = 0;  // reset count
; 			 // return code
; 			 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 562
; 				 
; 			 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 			 //CANreset();
; 					  	 
; 			 }
L140:
	.dbline 563
; 			}
L136:
	.dbline 564
; 		  }
L132:
	.dbline 565
; 	 }
L125:
	.dbline -2
L122:
	.dbline 0 ; func end
	adiw R28,15
	xjmp pop_xgset303C
	.dbsym l j 9 i
	.dbsym l i 9 i
	.dbsym l temp 9 i
	.dbsym r message_crc 10 i
	.dbsym r index 20 i
	.dbsym r MOB_number 12 c
	.dbend
	.dbfunc e canmsg_upgrade_page _canmsg_upgrade_page fV
;           temp -> <dead>
;    message_crc -> R10,R11
;              j -> R22,R23
;              i -> R20,R21
;          index -> R20,R21
;     MOB_number -> R12
	.even
_canmsg_upgrade_page::
	xcall push_xgsetF03C
	mov R12,R16
	sbiw R28,15
	.dbline -1
	.dbline 570
; 		 
; }
; /****************************************************************************/
; void canmsg_upgrade_page(unsigned char MOB_number)
; {
	.dbline 572
;  unsigned int temp;
;  unsigned int i, j, index = 0;
	clr R20
	clr R21
	.dbline 573
;  unsigned int message_crc = 0;
	clr R10
	clr R11
	.dbline 575
;  
;  if (MOb_buffer[MOB_number].flags == 0x02){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X47
	xjmp L230
X47:
X39:
	.dbline 575
	.dbline 576
;  	index = 0;
	xjmp L234
L233:
	.dbline 577
; 	while (index < sizeof(Receive_Upgrade_Data_Message)){
	.dbline 578
; 	 	WDR();
	wdr
	.dbline 579
; 		*(Receive_Upgrade_Data_Message+index) = 0;
	ldi R24,<_Receive_Upgrade_Data_Message
	ldi R25,>_Receive_Upgrade_Data_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 580
; 		index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 581
; 		} 
L234:
	.dbline 577
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L233
X40:
	.dbline 583
; 					 
; 	Receive_Upgrade_Data = Bootloader_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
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
	xcall _Bootloader_MultiFrameMessageReception
	.dbline 584
; 	}
	xjmp L231
L230:
	.dbline 586
; 	
;  else{
	.dbline 587
;    Receive_Upgrade_Data = Bootloader_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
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
	xcall _Bootloader_MultiFrameMessageReception
	.dbline 588
;    if (MOb_buffer[MOB_number].flags == 1){
	ldi R24,15
	mul R24,R12
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X48
	xjmp L238
X48:
X41:
	.dbline 588
	.dbline 598
; 			      
;   //length_test_buffer[length_index] = Receive_Upgrade_Data.received_length;
;   //page_buffer[length_index] = Receive_Upgrade_Data_Message[3];
; 			  
; /* if (length_index < (sizeof(length_test_buffer)/2))
; 	 length_index++;
;   else
;  	  length_index = 0;
; */	        	  
;   i = 4;
	ldi R20,4
	ldi R21,0
	.dbline 599
;   j = 0;
	clr R22
	clr R23
	xjmp L242
L241:
	.dbline 600
;   while (i < (sizeof(Receive_Upgrade_Data_Message))){
	.dbline 601
; 	  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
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
	.dbline 602
; 	  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 603
; 	  j++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 604
; 	  }
L242:
	.dbline 600
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L241
X42:
	.dbline 606
; 					       
;   if (Receive_Upgrade_Data.received_length != Receive_Upgrade_Data.length){
	lds R2,_Receive_Upgrade_Data
	lds R3,_Receive_Upgrade_Data+1
	lds R4,_Receive_Upgrade_Data+5
	lds R5,_Receive_Upgrade_Data+5+1
	cp R4,R2
	cpc R5,R3
	breq L244
X43:
	.dbline 606
	.dbline 607
;   	 bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
	lds R24,_bootloader_message_type
	ori R24,128
	sts _bootloader_message_type_response,R24
	.dbline 608
; 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 609
; 	 bootloader_length = 1;
	ldi R24,1
	sts _bootloader_length,R24
	.dbline 615
; 	 //MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = 0; 
; 	 //MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = 0; 
; 	 //length = 1;
; 	 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 	 //CANreset();
; 	 upgrade_state = INITIAL;
	sts _upgrade_state,R24
	.dbline 616
; 	 bootloader_reboot_device = YES;
	sts _bootloader_reboot_device,R24
	.dbline 618
; 	 //asm("jmp _main");
; 	 }
	xjmp L245
L244:
	.dbline 619
;   else{
	.dbline 620
;      message_crc = BOOTLOADER_getMessageCrc(Receive_Upgrade_Data_Message, Receive_Upgrade_Data.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive_Upgrade_Data
	lds R19,_Receive_Upgrade_Data+1
	ldi R16,<_Receive_Upgrade_Data_Message
	ldi R17,>_Receive_Upgrade_Data_Message
	xcall _BOOTLOADER_getMessageCrc
	movw R12,R16
	movw R10,R12
	.dbline 621
;    	 if (message_crc == Receive_Upgrade_Data.CRC){
	lds R2,_Receive_Upgrade_Data+2
	lds R3,_Receive_Upgrade_Data+2+1
	cp R16,R2
	cpc R17,R3
	breq X49
	xjmp L248
X49:
X44:
	.dbline 621
	.dbline 622
;   	  	if (Upgrade.type == Receive_Upgrade_Data_Message[1]){
	lds R2,_Receive_Upgrade_Data_Message+1
	lds R3,_Upgrade+16
	cp R3,R2
	breq X50
	xjmp L249
X50:
X45:
	.dbline 622
	.dbline 623
; 	 	   bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
	lds R24,_bootloader_message_type
	ori R24,128
	sts _bootloader_message_type_response,R24
	.dbline 624
; 		   bootloader_length = 4;
	ldi R24,4
	sts _bootloader_length,R24
	.dbline 628
; 		   // return code
; 		   //frame_count = 0;
; 	 		   
; 		   Upgrade.page[0] = Receive_Upgrade_Data_Message[2];
	lds R2,_Receive_Upgrade_Data_Message+2
	sts _Upgrade+39,R2
	.dbline 629
; 		   Upgrade.page[1] = Receive_Upgrade_Data_Message[3];
	lds R2,_Receive_Upgrade_Data_Message+3
	sts _Upgrade+39+1,R2
	.dbline 631
; 						   						   
; 		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 632
; 		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = Upgrade.type; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+16
	std z+0,R2
	.dbline 633
; 		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = Upgrade.page[0]; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39
	std z+0,R2
	.dbline 634
; 		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[3] = Upgrade.page[1]; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39+1
	std z+0,R2
	.dbline 636
; 					 	 	
; 	 	   i = 4;
	ldi R20,4
	ldi R21,0
	.dbline 637
; 		   j = 0;
	clr R22
	clr R23
	xjmp L272
L271:
	.dbline 638
; 		   while (i < (sizeof(Receive_Upgrade_Data_Message))){
	.dbline 639
; 	 		  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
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
	.dbline 640
; 			  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 641
; 			  j++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 642
; 			  }
L272:
	.dbline 638
	cpi R20,4
	ldi R30,1
	cpc R21,R30
	brlo L271
X46:
	.dbline 643
; 	       }
	.dbline 647
; 					     
; 		 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 	 	 //CANreset();
; 	  	 } 
	xjmp L249
L248:
	.dbline 648
;       else{
	.dbline 653
;   	     //OID_check1 = 0;
;   	 	 //OID_check0 = 0;
;   	 	 //frame_tx = NO;
;   	 	 //ERROR_LED_ON;
; 	 	 bootloader_length = 4;
	ldi R24,4
	sts _bootloader_length,R24
	.dbline 656
; 	 	 //frame_count = 0;  // reset count
; 	 	 // return code
; 	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_INVALID_STATE; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,19
	std z+0,R24
	.dbline 657
; 	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = Upgrade.type; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+16
	std z+0,R2
	.dbline 658
; 	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = Upgrade.page[0]; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39
	std z+0,R2
	.dbline 659
; 	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[3] = Upgrade.page[1]; 
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+39+1
	std z+0,R2
	.dbline 664
; 						 
; 		 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 	 	 //CANreset();
; 					  	 
; 	 	 }
L249:
	.dbline 665
; 	  }
L245:
	.dbline 666
;   }
L238:
	.dbline 667
;  }
L231:
	.dbline -2
L229:
	.dbline 0 ; func end
	adiw R28,15
	xjmp pop_xgsetF03C
	.dbsym l temp 9 i
	.dbsym r message_crc 10 i
	.dbsym r j 22 i
	.dbsym r i 20 i
	.dbsym r index 20 i
	.dbsym r MOB_number 12 c
	.dbend
	.dbfunc e canmsg_verify_upgrade _canmsg_verify_upgrade fV
;              j -> <dead>
;              i -> <dead>
;           temp -> <dead>
;    message_crc -> R16,R17
;          index -> R16,R17
	.even
_canmsg_verify_upgrade::
	.dbline -1
	.dbline 671
; }
; /****************************************************************************/
; void canmsg_verify_upgrade(void)
; {
	.dbline 673
;  unsigned int temp;
;  unsigned int i, j, index = 0;
	.dbline 674
;  unsigned int message_crc = 0;
	clr R16
	clr R17
	.dbline 676
;  	
;  bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
	lds R24,_bootloader_message_type
	ori R24,128
	sts _bootloader_message_type_response,R24
	.dbline 677
;  bootloader_length = 2;
	ldi R24,2
	sts _bootloader_length,R24
	.dbline 680
;  //frame_count = 0;  // reset count
;  // return code
;  MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK;
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 681
;  MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = Upgrade.type;
	lds R2,_Bootloader_MOb_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R2,_Upgrade+16
	std z+0,R2
	.dbline -2
L285:
	.dbline 0 ; func end
	ret
	.dbsym l j 1 i
	.dbsym l i 1 i
	.dbsym l temp 1 i
	.dbsym r message_crc 16 i
	.dbsym r index 16 i
	.dbend
	.dbfunc e canmsg_reboot _canmsg_reboot fV
	.even
_canmsg_reboot::
	.dbline -1
	.dbline 685
; }
; /****************************************************************************/
; void canmsg_reboot(void)
; {
	xjmp L292
L291:
	.dbline 687
;  while(1)
;   CLI();
	cli
L292:
	.dbline 686
	xjmp L291
X51:
	.dbline -2
L290:
	.dbline 0 ; func end
	ret
	.dbend
	.dbstruct 0 7 .2
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 message_error c
	.dbfield 5 received_length i
	.dbend
	.dbfunc e Bootloader_MultiFrameMessageReception _Bootloader_MultiFrameMessageReception fS[.2]
;           temp -> <dead>
; last_frame_data -> R10
;   no_of_frames -> R10
;    buffer_size -> y+20
;      MOB_index -> R12,R13
;          flags -> R14
; message_buffer -> R22,R23
;    MessageTemp -> R20,R21
	.even
_Bootloader_MultiFrameMessageReception::
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R20,R18
	ldd R22,y+14
	ldd R23,y+15
	ldd R14,y+16
	ldd R12,y+18
	ldd R13,y+19
	.dbline -1
	.dbline 693
; }
; /****************************************************************************/
; MultiFrameMessage Bootloader_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size)
; {
	.dbline 698
;  	
; 	unsigned char last_frame_data, no_of_frames;
;     unsigned int temp;
; 	
;  	no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
	movw R30,R20
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,4
	movw R10,R24
	lsr R11
	ror R10
	lsr R11
	ror R10
	lsr R11
	ror R10
	.dbline 699
;     last_frame_data = (((no_of_frames)*BYTES_IN_FRAME)+4) - MessageTemp.length;
	ldd R2,z+0
	ldd R3,z+1
	mov R24,R10
	clr R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	adiw R24,4
	mov R10,R24
	sub R10,R2
	sbc R11,R3
	.dbline 702
; 		
; 	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
; 	 if (flags == 2){
	mov R24,R14
	cpi R24,2
	breq X56
	xjmp L296
X56:
X52:
	.dbline 702
	.dbline 703
; 	   	COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 705
; 		//fragmented_frame = YES;
; 		bootloader_rx_pointer_index = 0;
	clr R2
	sts _bootloader_rx_pointer_index,R2
	.dbline 706
; 		MessageTemp.message_error = NO;
	std z+4,R2
	.dbline 708
; 		// message_length
; 		MessageTemp.length = MOb_buffer[MOB_index].buffer[0]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R30,R20
	std z+1,R3
	std z+0,R2
	.dbline 709
; 		MessageTemp.length = (MessageTemp.length << 8);  
	mov R3,R2
	clr R2
	std z+1,R3
	std z+0,R2
	.dbline 710
; 		MessageTemp.length = MessageTemp.length | MOb_buffer[MOB_index].buffer[1];
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R30,R20
	ldd R4,z+0
	ldd R5,z+1
	or R4,R2
	or R5,R3
	std z+1,R5
	std z+0,R4
	.dbline 712
; 		// message CRC
; 		MessageTemp.CRC = MOb_buffer[MOB_index].buffer[2];  
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R30,R20
	std z+3,R3
	std z+2,R2
	.dbline 713
; 		MessageTemp.CRC = (MessageTemp.CRC << 8);  
	movw R24,R30
	adiw R24,2
	movw R30,R24
	ldd R2,z+0
	ldd R3,z+1
	mov R3,R2
	clr R2
	std z+1,R3
	std z+0,R2
	.dbline 714
; 		MessageTemp.CRC = MessageTemp.CRC | MOb_buffer[MOB_index].buffer[3];
	movw R24,R20
	adiw R24,2
	movw R6,R24
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R30,R6
	ldd R4,z+0
	ldd R5,z+1
	or R4,R2
	or R5,R3
	std z+1,R5
	std z+0,R4
	.dbline 716
; 		// return code
; 		*(message_buffer+0+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[4];
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 717
; 		*(message_buffer+1+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[5];
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R22
	adiw R24,1
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 718
; 		*(message_buffer+2+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[6];
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R22
	adiw R24,2
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 719
; 		*(message_buffer+3+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[7];
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R22
	adiw R24,3
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 720
; 		bootloader_rx_pointer_index = 4;
	ldi R24,4
	sts _bootloader_rx_pointer_index,R24
	.dbline 721
; 		}
	xjmp L297
L296:
	.dbline 722
; 	 else if (flags == 0){
	tst R14
	breq X57
	xjmp L313
X57:
X53:
	.dbline 722
	.dbline 723
; 	   	*(message_buffer+bootloader_rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 724
; 		*(message_buffer+bootloader_rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+1,R2
	.dbline 725
; 		*(message_buffer+bootloader_rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+2,R2
	.dbline 726
; 		*(message_buffer+bootloader_rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+3,R2
	.dbline 727
; 		*(message_buffer+bootloader_rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+4,R2
	.dbline 728
; 		*(message_buffer+bootloader_rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+5,R2
	.dbline 729
; 		*(message_buffer+bootloader_rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+6,R2
	.dbline 730
; 		*(message_buffer+bootloader_rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+7,R2
	.dbline 731
; 		bootloader_rx_pointer_index = bootloader_rx_pointer_index + 8;
	lds R24,_bootloader_rx_pointer_index
	subi R24,248    ; addi 8
	sts _bootloader_rx_pointer_index,R24
	.dbline 737
; 		//if ((MessageTemp.length - bootloader_rx_pointer_index) < (last_frame_data+1))
; 		//   permit_last_frame = YES;
; 		//else
; 		//   permit_last_frame = NO;
; 		   
; 		}
	xjmp L314
L313:
	.dbline 738
;     else if (flags == 1){
	mov R24,R14
	cpi R24,1
	breq X58
	xjmp L330
X58:
X54:
	.dbline 738
	.dbline 740
; 		//fragmented_frame = NO;
; 		*(message_buffer+bootloader_rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 741
; 		*(message_buffer+bootloader_rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+1,R2
	.dbline 742
; 		*(message_buffer+bootloader_rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+2,R2
	.dbline 743
; 		*(message_buffer+bootloader_rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+3,R2
	.dbline 744
; 		*(message_buffer+bootloader_rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+4,R2
	.dbline 745
; 		*(message_buffer+bootloader_rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+5,R2
	.dbline 746
; 		*(message_buffer+bootloader_rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+6,R2
	.dbline 747
; 		*(message_buffer+bootloader_rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
	ldi R16,15
	ldi R17,0
	movw R18,R12
	xcall empy16s
	movw R30,R16
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R30,_bootloader_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+7,R2
	.dbline 750
; 		//if (bootloader_rx_pointer_index == 256)
; 		//bootloader_rx_pointer_index = bootloader_rx_pointer_index + last_frame_data;
; 		bootloader_rx_pointer_index = bootloader_rx_pointer_index + buffer_size;
	lds R2,_bootloader_rx_pointer_index
	clr R3
	ldd R0,y+20
	ldd R1,y+21
	add R2,R0
	adc R3,R1
	sts _bootloader_rx_pointer_index,R2
	.dbline 752
; 				   
;    		if (bootloader_rx_pointer_index != MessageTemp.length){
	movw R30,R20
	ldd R2,z+0
	ldd R3,z+1
	lds R4,_bootloader_rx_pointer_index
	clr R5
	cp R4,R2
	cpc R5,R3
	breq L347
X55:
	.dbline 752
	.dbline 753
; 		   MessageTemp.message_error = YES;
	ldi R24,1
	std z+4,R24
	.dbline 754
; 		   }
L347:
	.dbline 755
; 		MessageTemp.received_length = bootloader_rx_pointer_index;
	lds R2,_bootloader_rx_pointer_index
	clr R3
	movw R30,R20
	std z+6,R3
	std z+5,R2
	.dbline 757
; 		//bootloader_rx_pointer_index = 0;
;    		COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 758
;    		}
L330:
L314:
L297:
	.dbline 764
; 	 //}
; 	//else{
; 	// bootloader_rx_pointer_index = 0;
; 	// }
; 	  
;   return MessageTemp;
	ldd R2,y+10
	ldd R3,y+11
	ldi R16,7
	ldi R17,0
	st -y,R3
	st -y,R2
	st -y,R21
	st -y,R20
	xcall asgnblk
	.dbline -2
L294:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l temp 1 i
	.dbsym r last_frame_data 10 c
	.dbsym r no_of_frames 10 c
	.dbsym l buffer_size 20 i
	.dbsym r MOB_index 12 i
	.dbsym r flags 14 c
	.dbsym r message_buffer 22 pc
	.dbsym r MessageTemp 20 pS[.2]
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c
_Receive_Upgrade_Data::
	.blkb 7
	.dbsym e Receive_Upgrade_Data _Receive_Upgrade_Data S[.2]
_Response_Upgrade_Data::
	.blkb 7
	.dbsym e Response_Upgrade_Data _Response_Upgrade_Data S[.2]
_Upgrade::
	.blkb 41
	.dbstruct 0 41 .3
	.dbfield 0 Product_Name A[16:16]c
	.dbfield 16 type c
	.dbfield 17 revision A[2:2]c
	.dbfield 19 compatibility l
	.dbfield 23 date l
	.dbfield 27 length l
	.dbfield 31 target l
	.dbfield 35 CRC i
	.dbfield 37 HCRC i
	.dbfield 39 page A[2:2]c
	.dbend
	.dbsym e Upgrade _Upgrade S[.3]
_Receive_Upgrade::
	.blkb 7
	.dbsym e Receive_Upgrade _Receive_Upgrade S[.2]
_Response_Upgrade::
	.blkb 7
	.dbsym e Response_Upgrade _Response_Upgrade S[.2]
_bootloader_rx_pointer_index::
	.blkb 1
	.dbsym e bootloader_rx_pointer_index _bootloader_rx_pointer_index c
_bootloader_length::
	.blkb 1
	.dbsym e bootloader_length _bootloader_length c
_bootloader_message_type::
	.blkb 1
	.dbsym e bootloader_message_type _bootloader_message_type c
_bootloader_completed_CAN_tx::
	.blkb 1
	.dbsym e bootloader_completed_CAN_tx _bootloader_completed_CAN_tx c
_bootloader_flags::
	.blkb 1
	.dbsym e bootloader_flags _bootloader_flags c
_bootloader_destination_address::
	.blkb 1
	.dbsym e bootloader_destination_address _bootloader_destination_address c
_bootloader_message_type_response::
	.blkb 1
	.dbsym e bootloader_message_type_response _bootloader_message_type_response c
_Bootloader_MOb_buffer::
	.blkb 225
	.dbstruct 0 15 .1
	.dbfield 0 length c
	.dbfield 1 destination_address c
	.dbfield 2 source_address c
	.dbfield 3 priority c
	.dbfield 4 flags c
	.dbfield 5 message_type c
	.dbfield 6 buffer A[8:8]c
	.dbfield 14 canbus_status c
	.dbend
	.dbsym e Bootloader_MOb_buffer _Bootloader_MOb_buffer A[225:15]S[.1]
_Bootloader_MOb_buffer_free::
	.blkb 1
	.dbsym e Bootloader_MOb_buffer_free _Bootloader_MOb_buffer_free c
_bootloader_mod_address::
	.blkb 1
	.dbsym e bootloader_mod_address _bootloader_mod_address c
_Response_Upgrade_Data_Message::
	.blkb 260
	.dbsym e Response_Upgrade_Data_Message _Response_Upgrade_Data_Message A[260:260]c
_Receive_Upgrade_Data_Message::
	.blkb 260
	.dbsym e Receive_Upgrade_Data_Message _Receive_Upgrade_Data_Message A[260:260]c
_Response_Upgrade_Message::
	.blkb 40
	.dbsym e Response_Upgrade_Message _Response_Upgrade_Message A[40:40]c
_Receive_Upgrade_Message::
	.blkb 40
	.dbsym e Receive_Upgrade_Message _Receive_Upgrade_Message A[40:40]c
; }
; /****************************************************************************
; void BOOTLOADER_FUNCTIONS(void)
; {
;  if (reboot_device){
; 	while(1){
; 	 CLI(); //disable all interrupts
; 	 }
; 	}
; }
; 
; /****************************************************************************/	
; //#pragma text:text
