	.module memory.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e mod_address _mod_address c
_ad_result::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e ad_result _ad_result i
_ad_flag::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e ad_flag _ad_flag c
_ad_counter::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e ad_counter _ad_counter i
_counter::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e counter _counter c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e mob_temp _mob_temp c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e message_index _message_index c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e pointer_index _pointer_index c
_index_mob::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e index_mob _index_mob c
_mob_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e mob_counter _mob_counter c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 10
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e MOB_error _MOB_error c
_Last_Fragmented_Frame_MOB_Number::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e Last_Fragmented_Frame_MOB_Number _Last_Fragmented_Frame_MOB_Number c
_rx_pointer_index::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e rx_pointer_index _rx_pointer_index i
_upgrade_state::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
	.dbsym e upgrade_state _upgrade_state c
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c
_Receive_Upgrade_Data::
	.blkb 7
	.dbstruct 0 7 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 message_error c
	.dbfield 5 received_length i
	.dbend
	.dbsym e Receive_Upgrade_Data _Receive_Upgrade_Data S[.1]
_Response_Upgrade_Data::
	.blkb 7
	.dbsym e Response_Upgrade_Data _Response_Upgrade_Data S[.1]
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
	.dbsym e Receive_Upgrade _Receive_Upgrade S[.1]
_INITIAL::
	.blkb 2
	.dbsym e INITIAL _INITIAL I
_CANPAGE_temp::
	.blkb 1
	.dbsym e CANPAGE_temp _CANPAGE_temp c
_canbus_status_buffer::
	.blkb 15
	.dbsym e canbus_status_buffer _canbus_status_buffer A[15:15]c
_buffer_MOb::
	.blkb 600
	.dbstruct 0 15 .2
	.dbfield 0 length c
	.dbfield 1 destination_address c
	.dbfield 2 source_address c
	.dbfield 3 priority c
	.dbfield 4 flags c
	.dbfield 5 message_type c
	.dbfield 6 buffer A[8:8]c
	.dbfield 14 canbus_status c
	.dbend
	.dbsym e buffer_MOb _buffer_MOb A[600:40]S[.2]
_MOb_buffer::
	.blkb 225
	.dbsym e MOb_buffer _MOb_buffer A[225:15]S[.2]
_Response_Upgrade_Data_Message::
	.blkb 260
	.dbsym e Response_Upgrade_Data_Message _Response_Upgrade_Data_Message A[260:260]c
_Receive_Upgrade_Data_Message::
	.blkb 260
	.dbsym e Receive_Upgrade_Data_Message _Receive_Upgrade_Data_Message A[260:260]c
_Receive_Upgrade_Message::
	.blkb 40
	.dbsym e Receive_Upgrade_Message _Receive_Upgrade_Message A[40:40]c
; //Memory.c
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char mod_address = 0;
; 
; unsigned int ad_result = 0;
; unsigned char ad_flag = READ;
; unsigned int ad_counter = AD_CONVERTER_CONSTANT;
; unsigned char counter = COUNTER_CONSTANT;
; 
; unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
; unsigned char flags = NO, frame_count = 0, mob_temp = 0;
; unsigned char completed_CAN_tx = YES;
; //unsigned char allow_tx = NO, completed_CAN_tx = YES;//, command_response = NO, start_parameter_dump = NO;
; //unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; /*typedef struct {
; 		unsigned char message_buffer[100];
; 		unsigned char message_flag[100];
; 		unsigned char MOB_test_buffer[100];
; 		unsigned char MOB_read_buffer[100];
; 		} test_buffer;
; 
; test_buffer message_test_buffer;*/
; //CanBuffer buffer_MOb[100];
; CanBuffer buffer_MOb[40];
; 
; unsigned char message_index = 0;//, flag_index = 0;
; //unsigned char canbus_status = FREE;//, canbus_status_page_hold = NO;
; unsigned char canbus_status_buffer[NO_MOb_buffers];
; unsigned char reboot_device = NO;
; //unsigned char fragmented_frame = NO;
; 
; unsigned char pointer_index = 0;
; //unsigned int interrupt_counter = 0;
; //unsigned char dashboard_initializing = YES;
; //unsigned int tx_interrupt_counter = 0;
; //unsigned int can_data_rx = 0;
; //unsigned int dashboard_counter_buffer[100];
; //unsigned char dashboard_index = 0;
; //unsigned int MOB_error_counter = 0;
; //unsigned char dashboard_count =0;
; unsigned char index_mob = 0;	
; unsigned char mob_counter = 0;
; 						
; unsigned char MOB_buffer_free = FIRST_TRANSMIT_MOB_NUMBER;
; unsigned char MOB_error = YES;
; unsigned char CANPAGE_temp;
; unsigned char Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
; 
; unsigned int rx_pointer_index = 0;
; //unsigned char permit_last_frame = YES;
; 
; CanBuffer MOb_buffer[NO_MOb_buffers];
;  
; unsigned char upgrade_state = INITIAL;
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
