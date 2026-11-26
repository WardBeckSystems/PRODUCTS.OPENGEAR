	.module CAN.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[100:100]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[100:100]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbsym e MOB_error _MOB_error c
	.area lit(rom, con, rel)
_crcTable::
	.word 0
	.word 4489
	.word 8978
	.word 12955
	.word 17956
	.word 22445
	.word 25910
	.word 29887
	.word -29624
	.word -25151
	.word -20646
	.word -16685
	.word -13716
	.word -9243
	.word -5762
	.word -1801
	.word 4225
	.word 264
	.word 13203
	.word 8730
	.word 22181
	.word 18220
	.word 30135
	.word 25662
	.word -25399
	.word -29376
	.word -16421
	.word -20910
	.word -9491
	.word -13468
	.word -1537
	.word -6026
	.word 8450
	.word 12427
	.word 528
	.word 5017
	.word 26406
	.word 30383
	.word 17460
	.word 21949
	.word -21174
	.word -17213
	.word -29096
	.word -24623
	.word -5266
	.word -1305
	.word -14212
	.word -9739
	.word 12675
	.word 8202
	.word 4753
	.word 792
	.word 30631
	.word 26158
	.word 21685
	.word 17724
	.word -16949
	.word -21438
	.word -24871
	.word -28848
	.word -1041
	.word -5530
	.word -9987
	.word -13964
	.word 16900
	.word 21389
	.word 24854
	.word 28831
	.word 1056
	.word 5545
	.word 10034
	.word 14011
	.word -12724
	.word -8251
	.word -4770
	.word -809
	.word -30616
	.word -26143
	.word -21638
	.word -17677
	.word 21125
	.word 17164
	.word 29079
	.word 24606
	.word 5281
	.word 1320
	.word 14259
	.word 9786
	.word -8499
	.word -12476
	.word -545
	.word -5034
	.word -26391
	.word -30368
	.word -17413
	.word -21902
	.word 25350
	.word 29327
	.word 16404
	.word 20893
	.word 9506
	.word 13483
	.word 1584
	.word 6073
	.word -4274
	.word -313
	.word -13220
	.word -8747
	.word -22166
	.word -18205
	.word -30088
	.word -25615
	.word 29575
	.word 25102
	.word 20629
	.word 16668
	.word 13731
	.word 9258
	.word 5809
	.word 1848
	.word -49
	.word -4538
	.word -8995
	.word -12972
	.word -17941
	.word -22430
	.word -25863
	.word -29840
	.word -31736
	.word -27263
	.word -22758
	.word -18797
	.word -15828
	.word -11355
	.word -7874
	.word -3913
	.word 2112
	.word 6601
	.word 11090
	.word 15067
	.word 20068
	.word 24557
	.word 28022
	.word 31999
	.word -27511
	.word -31488
	.word -18533
	.word -23022
	.word -11603
	.word -15580
	.word -3649
	.word -8138
	.word 6337
	.word 2376
	.word 15315
	.word 10842
	.word 24293
	.word 20332
	.word 32247
	.word 27774
	.word -23286
	.word -19325
	.word -31208
	.word -26735
	.word -7378
	.word -3417
	.word -16324
	.word -11851
	.word 10562
	.word 14539
	.word 2640
	.word 7129
	.word 28518
	.word 32495
	.word 19572
	.word 24061
	.word -19061
	.word -23550
	.word -26983
	.word -30960
	.word -3153
	.word -7642
	.word -12099
	.word -16076
	.word 14787
	.word 10314
	.word 6865
	.word 2904
	.word 32743
	.word 28270
	.word 23797
	.word 19836
	.word -14836
	.word -10363
	.word -6882
	.word -2921
	.word -32728
	.word -28255
	.word -23750
	.word -19789
	.word 19012
	.word 23501
	.word 26966
	.word 30943
	.word 3168
	.word 7657
	.word 12146
	.word 16123
	.word -10611
	.word -14588
	.word -2657
	.word -7146
	.word -28503
	.word -32480
	.word -19525
	.word -24014
	.word 23237
	.word 19276
	.word 31191
	.word 26718
	.word 7393
	.word 3432
	.word 16371
	.word 11898
	.word -6386
	.word -2425
	.word -15332
	.word -10859
	.word -24278
	.word -20317
	.word -32200
	.word -27727
	.word 27462
	.word 31439
	.word 18516
	.word 23005
	.word 11618
	.word 15595
	.word 3696
	.word 8185
	.word -2161
	.word -6650
	.word -11107
	.word -15084
	.word -20053
	.word -24542
	.word -27975
	.word -31952
	.word 31687
	.word 27214
	.word 22741
	.word 18780
	.word 15843
	.word 11370
	.word 7921
	.word 3960
	.dbsym e crcTable _crcTable A[512:256]kI
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 134
; // CAN.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; 
; 
; #define BUS_OFF_MODE				BIT7
; #define TRANSMITTING				BIT6
; #define BIT_ERROR					BIT5
; #define STUFF_ERROR					BIT4
; #define CRC_ERROR					BIT3
; #define FORM_ERROR					BIT2
; #define ACKNOWLEDGE_ERROR			BIT1
; #define FREE	   					BIT0
; 
; ///////////////////////////////////////////////////////////
; 
; unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
; unsigned char flags = NO, frame_count = 0, mob_temp = 0;
; unsigned char allow_tx = NO, completed_CAN_tx = YES, command_response = NO, start_parameter_dump = NO;
; unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; unsigned char message_test_buffer[100], message_index = 0;
; unsigned char MOB_test_buffer[100] = {0}, MOB_test_index = 0;
; unsigned char MOB_read_buffer[100] = {0}, source_test_index = 0;
; unsigned char canbus_status = FREE, canbus_status_page_hold = NO;
; unsigned char canbus_status_buffer[NO_MOb_buffers];
; unsigned char reboot_device = NO;
; 
; unsigned char pointer_index = 0;
; unsigned int interrupt_counter = 0;
; unsigned char dashboard_initializing = YES;
; unsigned int tx_interrupt_counter = 0;
; unsigned int can_data_rx = 0;
; unsigned int dashboard_counter_buffer[100];
; unsigned char dashboard_index = 0;
; unsigned int MOB_error_counter = 0;
; unsigned char dashboard_count =0;
; 							
; extern unsigned char mod_address;
; unsigned char MOB_buffer_free = 2;
; unsigned char MOB_error = YES;
; unsigned char CANPAGE_temp;
; 
; CanBuffer MOb_buffer[NO_MOb_buffers];
; extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void STANDBY_MODE(void);
; void ENABLE_MODE(void);
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; 		 	  									const char *message_buffer, unsigned char frames_transmitted);
; 
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
; 		 	  									char *message_buffer, unsigned char frames_transmitted);
; 												
; void CANinit(void);
; void CANreset(void);
; #ifndef INTERRUPT
; void CANRX(void);
; #endif
; #ifdef INTERRUPT
; void CANRX(unsigned char MOB_identifier);
; #endif
; 
; //void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
; void CANTX(unsigned char MOB_identifier);
; //void CANTX(void);
; void CANTX_BUFFER_CHECK(void);
; //extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; //extern void DATA_SETUP(void);
; void CAN_FUNCTIONS(void);
; unsigned char MOB_ERROR_CHECKER(void);
; 
; extern void CAN_TX_TIMER(void);
; extern void PARAMETER_UPDATE(void);
; 
; void STARTUP_TIME(unsigned char address_of_slot);
; void REFRESH_TIME(unsigned char address_of_slot);
; void DASHBOARD_TIME(unsigned char address_of_slot);
; void HEARTBEAT_TIME(unsigned char address_of_slot);
; 
; // Table used for computing the CRC
; const int crcTable[] =
; {
;  0x0000, 0x1189, 0x2312, 0x329B, 0x4624, 0x57AD, 0x6536, 0x74BF,
;  0x8C48, 0x9DC1, 0xAF5A, 0xBED3, 0xCA6C, 0xDBE5, 0xE97E, 0xF8F7,
;  0x1081, 0x0108, 0x3393, 0x221A, 0x56A5, 0x472C, 0x75B7, 0x643E,
;  0x9CC9, 0x8D40, 0xBFDB, 0xAE52, 0xDAED, 0xCB64, 0xF9FF, 0xE876,
;  0x2102, 0x308B, 0x0210, 0x1399, 0x6726, 0x76AF, 0x4434, 0x55BD,
;  0xAD4A, 0xBCC3, 0x8E58, 0x9FD1, 0xEB6E, 0xFAE7, 0xC87C, 0xD9F5,
;  0x3183, 0x200A, 0x1291, 0x0318, 0x77A7, 0x662E, 0x54B5, 0x453C,
;  0xBDCB, 0xAC42, 0x9ED9, 0x8F50, 0xFBEF, 0xEA66, 0xD8FD, 0xC974,
;  0x4204, 0x538D, 0x6116, 0x709F, 0x0420, 0x15A9, 0x2732, 0x36BB,
;  0xCE4C, 0xDFC5, 0xED5E, 0xFCD7, 0x8868, 0x99E1, 0xAB7A, 0xBAF3,
;  0x5285, 0x430C, 0x7197, 0x601E, 0x14A1, 0x0528, 0x37B3, 0x263A,
;  0xDECD, 0xCF44, 0xFDDF, 0xEC56, 0x98E9, 0x8960, 0xBBFB, 0xAA72,
;  0x6306, 0x728F, 0x4014, 0x519D, 0x2522, 0x34AB, 0x0630, 0x17B9,
;  0xEF4E, 0xFEC7, 0xCC5C, 0xDDD5, 0xA96A, 0xB8E3, 0x8A78, 0x9BF1,
;  0x7387, 0x620E, 0x5095, 0x411C, 0x35A3, 0x242A, 0x16B1, 0x0738,
;  0xFFCF, 0xEE46, 0xDCDD, 0xCD54, 0xB9EB, 0xA862, 0x9AF9, 0x8B70,
;  0x8408, 0x9581, 0xA71A, 0xB693, 0xC22C, 0xD3A5, 0xE13E, 0xF0B7,
;  0x0840, 0x19C9, 0x2B52, 0x3ADB, 0x4E64, 0x5FED, 0x6D76, 0x7CFF,
;  0x9489, 0x8500, 0xB79B, 0xA612, 0xD2AD, 0xC324, 0xF1BF, 0xE036,
;  0x18C1, 0x0948, 0x3BD3, 0x2A5A, 0x5EE5, 0x4F6C, 0x7DF7, 0x6C7E,
;  0xA50A, 0xB483, 0x8618, 0x9791, 0xE32E, 0xF2A7, 0xC03C, 0xD1B5,
;  0x2942, 0x38CB, 0x0A50, 0x1BD9, 0x6F66, 0x7EEF, 0x4C74, 0x5DFD,
;  0xB58B, 0xA402, 0x9699, 0x8710, 0xF3AF, 0xE226, 0xD0BD, 0xC134,
;  0x39C3, 0x284A, 0x1AD1, 0x0B58, 0x7FE7, 0x6E6E, 0x5CF5, 0x4D7C,
;  0xC60C, 0xD785, 0xE51E, 0xF497, 0x8028, 0x91A1, 0xA33A, 0xB2B3,
;  0x4A44, 0x5BCD, 0x6956, 0x78DF, 0x0C60, 0x1DE9, 0x2F72, 0x3EFB,
;  0xD68D, 0xC704, 0xF59F, 0xE416, 0x90A9, 0x8120, 0xB3BB, 0xA232,
;  0x5AC5, 0x4B4C, 0x79D7, 0x685E, 0x1CE1, 0x0D68, 0x3FF3, 0x2E7A,
;  0xE70E, 0xF687, 0xC41C, 0xD595, 0xA12A, 0xB0A3, 0x8238, 0x93B1,
;  0x6B46, 0x7ACF, 0x4854, 0x59DD, 0x2D62, 0x3CEB, 0x0E70, 0x1FF9,
;  0xF78F, 0xE606, 0xD49D, 0xC514, 0xB1AB, 0xA022, 0x92B9, 0x8330,
;  0x7BC7, 0x6A4E, 0x58D5, 0x495C, 0x3DE3, 0x2C6A, 0x1EF1, 0x0F78
; };
; 
; 
; 
; /** Compute the CRC for a byte - private inline version */
; #define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
; 
; /*******************************************************/
; //TIMER0 initialize - prescale:64
; // WGM: Normal
; // desired value: 1mSec
; // actual value: 1.000mSec (0.0%)
; void timer0_init(void)
; {
	.dbline 135
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 136
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 137
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 138
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 139
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 140
;  TIMSK0 = BIT0; //enable timer0 overflow interrupt
	ldi R24,1
	sts 110,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _timer0_ovf_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbfunc e timer0_ovf_isr _timer0_ovf_isr fV
;           temp -> R16
	.even
_timer0_ovf_isr::
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R16
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R30
	st -y,R31
	in R1,0x3f
	st -y,R1
	.dbline -1
	.dbline 152
; }
; #define ONE_SECOND		 1000
; #define THREE_SECONDS	 3000
; #define TEN_SECONDS		 10000
; //#define DASHBOARD_INITIALIZATION_CONSTANT 30
; #define DASHBOARD_INITIALIZATION_CONSTANT 10
; #define DASHBOARD_COUNT_CONSTANT 3
; 
; /********************************************************/
; #pragma interrupt_handler timer0_ovf_isr:iv_TIMER0_OVF
; void timer0_ovf_isr(void)
; {
	.dbline 155
;  unsigned char temp;
;  
;  WDR();
	wdr
	.dbline 158
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X4
	xjmp L5
X4:
X0:
	.dbline 158
	.dbline 160
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R16,100
	.dbline 162
; 	
; 	dashboard_counter_buffer[dashboard_index] = can_data_rx;
	ldi R24,<_dashboard_counter_buffer
	ldi R25,>_dashboard_counter_buffer
	lds R30,_dashboard_index
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	lds R2,_can_data_rx
	lds R3,_can_data_rx+1
	std z+1,R3
	std z+0,R2
	.dbline 164
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R16
	brsh L7
X1:
	.dbline 165
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L8
L7:
	.dbline 167
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L8:
	.dbline 176
; 	
; 	//if (can_data_rx > DASHBOARD_INITIALIZATION_CONSTANT){
; 	//   dashboard_initializing = YES;
; 	//   }
; 	//else{
; 	//	dashboard_initializing = NO;
; 	//	}
; 	
; 	if (can_data_rx < DASHBOARD_INITIALIZATION_CONSTANT){
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L9
X2:
	.dbline 176
	.dbline 177
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 178
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L10
X3:
	.dbline 179
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 180
; 	   }
	xjmp L10
L9:
	.dbline 181
; 	else{
	.dbline 182
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 183
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 184
; 		}
L10:
	.dbline 186
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 187
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 188
; 	}
	xjmp L6
L5:
	.dbline 190
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L6:
	.dbline 192
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
	ldi R24,131
	out 0x26,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R1,y+
	out 0x3f,R1
	ld R31,y+
	ld R30,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R16,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	reti
	.dbsym r temp 16 c
	.dbend
	.dbfunc e timer1_init _timer1_init fV
	.even
_timer1_init::
	.dbline -1
	.dbline 206
; }
; #define TX_ONE_SECOND		 10500
; //#define TX_THREE_SECONDS	 30000
; //#define TX_FIVE_SECONDS		 50000
; //#define TX_ONE_SECOND		 1
; //#define TX_THREE_SECONDS	 30
; #define TX_FIVE_SECONDS		 1
; /**************************************************/
; //TIMER1 initialize - prescale:64
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 100uSec
; // actual value: 96.000uSec (4.0%)
; void timer1_init(void)
; {
	.dbline 207
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 213
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0xF4;
;  
;  //TCNT1H = 0xD1; //setup
;  //TCNT1L = 0x20;
;  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
	.dbline 215
;  
;  OCR1AH = 0x00;
	clr R2
	sts 137,R2
	.dbline 216
;  OCR1AL = 0x0C;
	ldi R24,12
	sts 136,R24
	.dbline 217
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 218
;  OCR1BL = 0x0C;
	sts 138,R24
	.dbline 219
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 220
;  OCR1CL = 0x0C;
	sts 140,R24
	.dbline 221
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 222
;  ICR1L  = 0x0C;
	sts 134,R24
	.dbline 223
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 224
;  TCCR1B = 0x03; //start Timer
	ldi R24,3
	sts 129,R24
	.dbline 225
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e STARTUP_TIME _STARTUP_TIME fV
	.area  func_lit(rom, con, rel)
L38:
	.word `L18
	.word `L19
	.word `L20
	.word `L21
	.word `L22
	.word `L23
	.word `L24
	.word `L25
	.word `L26
	.word `L27
	.word `L28
	.word `L29
	.word `L30
	.word `L31
	.word `L32
	.word `L33
	.word `L34
	.word `L35
	.word `L36
	.word `L37
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_STARTUP_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 229
; }
; /*********************************************************/
; void STARTUP_TIME(unsigned char address_of_slot)
; {
	.dbline 230
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X8
	xjmp L15
X8:
X5:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X9
	xjmp L15
X9:
X6:
	ldi R24,<L38
	ldi R25,>L38
	movw R30,R20
	sbiw R30,1
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X7:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbline 230
L18:
	.dbline 232
;  	case 1:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 233
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 234
; 		break;
	xjmp L16
L19:
	.dbline 236
; 	case 2:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 237
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 238
; 		break;
	xjmp L16
L20:
	.dbline 240
; 	case 3:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 241
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 242
; 		break;
	xjmp L16
L21:
	.dbline 244
; 	case 4:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 245
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 246
; 		break;
	xjmp L16
L22:
	.dbline 248
; 	case 5:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 249
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 250
; 		break;
	xjmp L16
L23:
	.dbline 252
; 	case 6:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 253
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 254
; 		break;
	xjmp L16
L24:
	.dbline 256
; 	case 7:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 257
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 258
; 		break;
	xjmp L16
L25:
	.dbline 260
; 	case 8:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 261
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 262
; 		break;
	xjmp L16
L26:
	.dbline 264
; 	case 9:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 265
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 266
; 		break;
	xjmp L16
L27:
	.dbline 268
; 	case 10:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 269
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 270
; 		break;
	xjmp L16
L28:
	.dbline 272
; 	case 11:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 273
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 274
; 		break;
	xjmp L16
L29:
	.dbline 276
; 	case 12:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 277
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 278
; 		break;
	xjmp L16
L30:
	.dbline 280
; 	case 13:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 281
; 		TCNT1L = 0x20;
	sts 132,R24
	.dbline 282
; 		break;
	xjmp L16
L31:
	.dbline 284
; 	case 14:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 285
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 286
; 		break;
	xjmp L16
L32:
	.dbline 288
; 	case 15:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 289
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 290
; 		break;
	xjmp L16
L33:
	.dbline 292
; 	case 16:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 293
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 294
; 		break;
	xjmp L16
L34:
	.dbline 296
; 	case 17:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 297
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 298
; 		break;
	xjmp L16
L35:
	.dbline 300
; 	case 18:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 301
; 		TCNT1L = 0x70;
	sts 132,R24
	.dbline 302
; 		break;
	xjmp L16
L36:
	.dbline 304
; 	case 19:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 305
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 306
; 		break;
	xjmp L16
L37:
	.dbline 308
; 	case 20:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 309
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 310
; 		break;
	xjmp L16
L15:
	.dbline 312
; 	default:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 313
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 314
; 		}
L16:
	.dbline -2
L14:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.dbfunc e REFRESH_TIME _REFRESH_TIME fV
	.area  func_lit(rom, con, rel)
L63:
	.word `L43
	.word `L44
	.word `L45
	.word `L46
	.word `L47
	.word `L48
	.word `L49
	.word `L50
	.word `L51
	.word `L52
	.word `L53
	.word `L54
	.word `L55
	.word `L56
	.word `L57
	.word `L58
	.word `L59
	.word `L60
	.word `L61
	.word `L62
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_REFRESH_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 319
; 
; }
; /*********************************************************/
; void REFRESH_TIME(unsigned char address_of_slot)
; {
	.dbline 320
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X13
	xjmp L40
X13:
X10:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L40
X14:
X11:
	ldi R24,<L63
	ldi R25,>L63
	movw R30,R20
	sbiw R30,1
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X12:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbline 320
L43:
	.dbline 322
;  	case 1:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 323
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 324
; 		break;
	xjmp L41
L44:
	.dbline 326
; 	case 2:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 327
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 328
; 		break;
	xjmp L41
L45:
	.dbline 330
; 	case 3:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 331
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 332
; 		break;
	xjmp L41
L46:
	.dbline 334
; 	case 4:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 335
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 336
; 		break;
	xjmp L41
L47:
	.dbline 338
; 	case 5:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 339
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 340
; 		break;
	xjmp L41
L48:
	.dbline 342
; 	case 6:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 343
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 344
; 		break;
	xjmp L41
L49:
	.dbline 346
; 	case 7:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 347
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 348
; 		break;
	xjmp L41
L50:
	.dbline 350
; 	case 8:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 351
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 352
; 		break;
	xjmp L41
L51:
	.dbline 354
; 	case 9:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 355
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 356
; 		break;
	xjmp L41
L52:
	.dbline 358
; 	case 10:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 359
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 360
; 		break;
	xjmp L41
L53:
	.dbline 362
; 	case 11:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 363
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 364
; 		break;
	xjmp L41
L54:
	.dbline 366
; 	case 12:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 367
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 368
; 		break;
	xjmp L41
L55:
	.dbline 370
; 	case 13:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 371
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 372
; 		break;
	xjmp L41
L56:
	.dbline 374
; 	case 14:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 375
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 376
; 		break;
	xjmp L41
L57:
	.dbline 378
; 	case 15:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 379
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 380
; 		break;
	xjmp L41
L58:
	.dbline 382
; 	case 16:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 383
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 384
; 		break;
	xjmp L41
L59:
	.dbline 386
; 	case 17:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 387
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 388
; 		break;
	xjmp L41
L60:
	.dbline 390
; 	case 18:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 391
; 		TCNT1L = 0x70;
	ldi R24,112
	sts 132,R24
	.dbline 392
; 		break;
	xjmp L41
L61:
	.dbline 394
; 	case 19:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 395
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 396
; 		break;
	xjmp L41
L62:
	.dbline 398
; 	case 20:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 399
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 400
; 		break;
	xjmp L41
L40:
	.dbline 402
; 	default:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 403
; 		TCNT1L = 0xF4;
	ldi R24,244
	sts 132,R24
	.dbline 404
; 		}
L41:
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer1_ovf_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbfunc e timer1_ovf_isr _timer1_ovf_isr fV
	.even
_timer1_ovf_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 410
; 
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 412
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 414
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 417
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	brne X27
	xjmp L65
X27:
X15:
	.dbline 417
	.dbline 418
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 419
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 420
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 423
; 
; 	//added 19 jan 09
;  	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L67
X16:
	.dbline 423
	.dbline 424
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 425
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 426
; 	   }
L67:
	.dbline 428
; 	
; 	if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L69
X17:
	.dbline 428
	.dbline 431
;    	   //TCNT1H = 0xFF; //reload counter high value
;    	   //TCNT1L = 0xF4; //reload counter low value
; 	   REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 432
;    	   }
	xjmp L66
L69:
	.dbline 433
; 	else{
	.dbline 434
; 	   if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L71
X18:
	.dbline 434
	.dbline 437
;    	     //TCNT1H = 0xFF; //reload counter high value
;    		 //TCNT1L = 0xF4; //reload counter low value
; 		 REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 438
;    		 }
	xjmp L66
L71:
	.dbline 439
; 	   else{
	.dbline 440
; 	     if (start_parameter_dump){
	lds R2,_start_parameter_dump
	tst R2
	breq L73
X19:
	.dbline 440
	.dbline 441
;    	  	 	TCNT1H = 0xF1; //reload counter high value
	ldi R24,241
	sts 133,R24
	.dbline 442
;          	TCNT1L = 0x20; //reload counter low value
	ldi R24,32
	sts 132,R24
	.dbline 443
; 		 	}
	xjmp L66
L73:
	.dbline 445
;          else
;    	  	 	 STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
	.dbline 447
; 	  
;    	   	 } 
	.dbline 448
; 	   }
	.dbline 449
; 	}
	xjmp L66
L65:
	.dbline 450
;  else if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	breq X28
	xjmp L75
X28:
X20:
	.dbline 450
	.dbline 452
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 453
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 454
;    if (tx_interrupt_counter > TX_ONE_SECOND){
	ldi R24,10500
	ldi R25,41
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L77
X21:
	.dbline 454
	.dbline 455
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 456
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 457
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 458
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 460
; 	  //added 19 jan 09
; 	  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X29
	xjmp L76
X29:
X22:
	.dbline 460
	.dbline 461
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 462
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 463
; 	   }
	.dbline 465
; 	
;    	  }
	xjmp L76
L77:
	.dbline 466
;    else{
	.dbline 467
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 468
;    	  }
	.dbline 469
; 	}
	xjmp L76
L75:
	.dbline 470
;  else{
	.dbline 471
;    if (parameter_change == YES){
	lds R24,_parameter_change
	cpi R24,1
	brne L81
X23:
	.dbline 471
	.dbline 480
; 	 	//TCNT1H = 0xFF; //reload counter high value
;    	  	//TCNT1L = 0xFE; //reload counter low value
; 		
; 		//TCNT1H = 0xF0; //reload counter high value
;    	  	//TCNT1L = 0x20; //reload counter low value
; 		
; 		
; 		//PORTC ^= BIT7;
;  	  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 481
; 	  	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 482
; 	  	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 484
; 		
; 		if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L83
X24:
	.dbline 484
	.dbline 485
; 	  	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 486
; 	   	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 487
; 	   	   }
L83:
	.dbline 490
; 	
; 	  	// for 1 ms use below
;    	  	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 494
;    	   	
; 		//TCNT1H = 0xFF; //reload counter high value
;    	   	//TCNT1L = 0xF4; //reload counter low value
; 		REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 496
;    		 
; 		}
	xjmp L82
L81:
	.dbline 497
;    else{
	.dbline 506
;    		//96 ms
;    		//TCNT1H = 0xFF; //reload counter high value
;    		//TCNT1L = 0x83; //reload counter low value
;    		//TCNT1H = 0xFF; //reload counter high value
;    		//TCNT1L = 0xF4; //reload counter low value
;    		//96ms
;    		//TCNT1H = 0xF1; //reload counter high value
;    		//TCNT1L = 0x20; //reload counter low value
; 		REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 509
;    	   
;    
;    		if (tx_interrupt_counter > TX_FIVE_SECONDS){
	ldi R24,1
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L85
X25:
	.dbline 509
	.dbline 510
;    	  	   time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 511
; 	  	   CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 512
; 	  	   CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 514
; 	  	   // for 1 ms use below
;    	  	   tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 517
; 	  
; 	  	   // 19 jan 09
; 	  	   if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L86
X26:
	.dbline 517
	.dbline 518
; 	   	   	  parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 519
; 	   		  parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 520
; 	   		  }
	.dbline 522
; 	
;    	  	   }
	xjmp L86
L85:
	.dbline 523
;    		else{
	.dbline 524
;    	  		 tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 525
;    	  		 }
L86:
	.dbline 526
;    		}
L82:
	.dbline 527
;   	}
L76:
L66:
	.dbline 528
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L64:
	.dbline 0 ; func end
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _can_rx_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
	.dbfunc e can_rx_isr _can_rx_isr fV
;              i -> <dead>
	.even
_can_rx_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	st -y,R10
	.dbline -1
	.dbline 536
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 539
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 541
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 542
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 544
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L90
X30:
	.dbline 544
	.dbline 546
;  	//COM_ACTIVITY_LED_OFF;
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 547
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L92
X31:
	.dbline 547
	.dbline 548
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 549
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 550
; 	   }
L92:
	.dbline 551
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L94
X32:
	.dbline 552
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L94:
	.dbline 553
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L96
X33:
	.dbline 554
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L96:
	.dbline 555
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L98
X34:
	.dbline 556
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L98:
	.dbline 557
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L100
X35:
	.dbline 558
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L100:
	.dbline 559
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L102
X36:
	.dbline 560
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L102:
	.dbline 561
; 	}
L90:
	.dbline 563
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L104
X37:
	.dbline 563
	.dbline 564
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 565
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L106
X38:
	.dbline 565
	.dbline 566
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 567
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 568
; 	   }
	xjmp L107
L106:
	.dbline 569
; 	else{
	.dbline 570
; 		MOb_buffer[CANPAGE >> 4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	lds R24,237
	swap R24
	andi R24,#0x0F
	ldi R25,15
	mul R25,R24
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 572
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L107:
	.dbline 574
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 575
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 577
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X79
	xjmp L105
X79:
X39:
	.dbline 578
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 579
; 	}
	xjmp L105
L104:
	.dbline 581
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L111
X40:
	.dbline 581
	.dbline 582
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 583
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L113
X41:
	.dbline 583
	.dbline 584
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 585
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 586
; 	   }
	xjmp L114
L113:
	.dbline 587
; 	else{
	.dbline 588
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 590
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L114:
	.dbline 591
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 592
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 594
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X80
	xjmp L112
X80:
X42:
	.dbline 595
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 596
; 	}
	xjmp L112
L111:
	.dbline 597
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L119
X43:
	.dbline 597
	.dbline 598
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 599
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L121
X44:
	.dbline 599
	.dbline 600
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 601
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 602
; 	   }
	xjmp L122
L121:
	.dbline 603
; 	else{
	.dbline 604
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 606
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L122:
	.dbline 608
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 609
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 611
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X81
	xjmp L120
X81:
X45:
	.dbline 612
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 613
; 	}
	xjmp L120
L119:
	.dbline 614
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L127
X46:
	.dbline 614
	.dbline 615
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 616
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L129
X47:
	.dbline 616
	.dbline 617
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 618
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 619
; 	   }
	xjmp L130
L129:
	.dbline 620
; 	else{
	.dbline 621
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 623
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L130:
	.dbline 625
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 626
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 628
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X82
	xjmp L128
X82:
X48:
	.dbline 629
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 630
; 	}
	xjmp L128
L127:
	.dbline 631
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L135
X49:
	.dbline 631
	.dbline 632
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 633
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L137
X50:
	.dbline 633
	.dbline 634
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 635
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 636
; 	   }
	xjmp L138
L137:
	.dbline 637
; 	else{
	.dbline 638
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 640
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L138:
	.dbline 641
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 642
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 644
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X83
	xjmp L136
X83:
X51:
	.dbline 645
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 646
; 	}
	xjmp L136
L135:
	.dbline 647
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L143
X52:
	.dbline 647
	.dbline 648
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 649
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L145
X53:
	.dbline 649
	.dbline 650
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 651
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 652
; 	   }
	xjmp L146
L145:
	.dbline 653
; 	else{
	.dbline 654
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 656
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L146:
	.dbline 658
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 659
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 661
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X84
	xjmp L144
X84:
X54:
	.dbline 662
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 663
; 	}
	xjmp L144
L143:
	.dbline 664
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L151
X55:
	.dbline 664
	.dbline 665
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 666
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L153
X56:
	.dbline 667
; 	   NOP();
	nop
	xjmp L154
L153:
	.dbline 668
; 	else{
	.dbline 669
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 671
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L154:
	.dbline 673
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 674
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 675
; 	}
	xjmp L152
L151:
	.dbline 676
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L157
X57:
	.dbline 676
	.dbline 677
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 678
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L159
X58:
	.dbline 680
; 	   //CANRX(8);
; 	   NOP();
	nop
	xjmp L160
L159:
	.dbline 681
; 	else{
	.dbline 682
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 684
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L160:
	.dbline 686
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 687
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 689
; 	//CANTX(9);
; 	}
	xjmp L158
L157:
	.dbline 690
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L163
X59:
	.dbline 690
	.dbline 691
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 692
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L165
X60:
	.dbline 694
; 	   //CANRX(7);
; 	   NOP();	   
	nop
	xjmp L166
L165:
	.dbline 695
; 	else{
	.dbline 696
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 698
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L166:
	.dbline 699
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 700
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 702
; 	//CANTX(9);
; 	}
	xjmp L164
L163:
	.dbline 703
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L169
X61:
	.dbline 703
	.dbline 704
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 705
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L171
X62:
	.dbline 706
; 	   NOP();
	nop
	xjmp L172
L171:
	.dbline 707
; 	else{
	.dbline 708
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 710
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L172:
	.dbline 711
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 712
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 714
; 	//CANTX(9);
; 	}
	xjmp L170
L169:
	.dbline 715
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L175
X63:
	.dbline 715
	.dbline 716
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 717
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L177
X64:
	.dbline 718
; 	   NOP();
	nop
	xjmp L178
L177:
	.dbline 719
; 	else{
	.dbline 720
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 722
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L178:
	.dbline 723
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 724
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 726
; 	//CANTX(9);
; 	}
	xjmp L176
L175:
	.dbline 727
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L181
X65:
	.dbline 727
	.dbline 728
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 729
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L183
X66:
	.dbline 730
; 	   NOP();
	nop
	xjmp L184
L183:
	.dbline 731
; 	else{
	.dbline 732
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 734
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L184:
	.dbline 736
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 737
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 739
; 	//CANTX(9);
; 	}
	xjmp L182
L181:
	.dbline 740
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L187
X67:
	.dbline 740
	.dbline 741
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 742
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L189
X68:
	.dbline 743
; 	   NOP();
	nop
	xjmp L190
L189:
	.dbline 744
; 	else{
	.dbline 745
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 747
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L190:
	.dbline 749
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 750
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 752
; 	//CANTX(9);
; 	}
	xjmp L188
L187:
	.dbline 753
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L193
X69:
	.dbline 753
	.dbline 754
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 755
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L195
X70:
	.dbline 755
	.dbline 756
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 757
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 758
; 	   }
	xjmp L196
L195:
	.dbline 759
; 	else{
	.dbline 760
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 762
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L196:
	.dbline 764
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 765
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 767
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X85
	xjmp L194
X85:
X71:
	.dbline 768
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 770
; 	
; 	}
	xjmp L194
L193:
	.dbline 771
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L201
X72:
	.dbline 771
	.dbline 772
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 773
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L203
X73:
	.dbline 773
	.dbline 774
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 775
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 776
; 	   }
	xjmp L204
L203:
	.dbline 777
; 	else{
	.dbline 778
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 780
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L204:
	.dbline 782
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 783
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 785
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L202
X74:
	.dbline 786
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 787
; 	}
	xjmp L202
L201:
	.dbline 788
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L209
X75:
	.dbline 788
	.dbline 789
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 790
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L211
X76:
	.dbline 790
	.dbline 791
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 792
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 793
; 	   }
	xjmp L212
L211:
	.dbline 794
; 	else{
	.dbline 795
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 797
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L212:
	.dbline 799
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 800
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 802
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L214
X77:
	.dbline 803
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L214:
	.dbline 804
; 	}
L209:
L202:
L194:
L188:
L182:
L176:
L170:
L164:
L158:
L152:
L144:
L136:
L128:
L120:
L112:
L105:
	.dbline 806
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L216
X78:
	.dbline 806
	.dbline 809
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 810
; 	}
L216:
	.dbline 812
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L89:
	.dbline 0 ; func end
	ld R10,y+
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbsym l i 1 c
	.dbend
	.dbfunc e CANRX _CANRX fV
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_CANRX::
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 818
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 819
;  unsigned char message_length = 0;
	clr R22
	.dbline 820
;  unsigned char i = 0;
	clr R20
	.dbline 822
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 823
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
	.dbline 825
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X92
	xjmp L220
X92:
X86:
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_mod_address
	cp R2,R3
	breq X93
	xjmp L220
X93:
X87:
	.dbline 825
	.dbline 826
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 828
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 832
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 835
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
	.dbline 837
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
	.dbline 838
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
	.dbline 839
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
	.dbline 840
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
	.dbline 841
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
	.dbline 843
; 	 	 
; 	 destination_address = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _destination_address,R2
	.dbline 844
; 	 message_type = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _message_type,R2
	.dbline 846
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 847
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L230
X88:
	.dbline 848
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L231
L230:
	.dbline 850
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L231:
	.dbline 852
; 	 
; 	 MOB_read_buffer[source_test_index] = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_MOB_read_buffer
	ldi R25,>_MOB_read_buffer
	lds R30,_source_test_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 853
; 	 if (source_test_index < (sizeof(MOB_read_buffer)))
	lds R24,_source_test_index
	cpi R24,100
	brsh L233
X89:
	.dbline 854
; 	 	source_test_index++;
	subi R24,255    ; addi 1
	sts _source_test_index,R24
	xjmp L234
L233:
	.dbline 856
; 	 else
; 	 	 source_test_index = 0;
	clr R2
	sts _source_test_index,R2
L234:
	.dbline 858
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L238
L235:
	.dbline 858
	.dbline 859
; 	   	  WDR();
	wdr
	.dbline 860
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
	.dbline 861
; 		  }
L236:
	.dbline 858
	inc R20
L238:
	.dbline 858
	cpi R20,8
	brlo L235
X90:
	.dbline 862
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L243
L240:
	.dbline 862
	.dbline 863
; 	   	  WDR();
	wdr
	.dbline 864
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 865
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
	.dbline 866
; 		  }
L241:
	.dbline 862
	inc R20
L243:
	.dbline 862
	cp R20,R22
	brlo L240
X91:
	.dbline 868
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 869
; 	 }
L220:
	.dbline -2
L218:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e getMessageCrc _getMessageCrc fI
;           temp -> R12
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R18,R19
;           data -> R16,R17
	.even
_getMessageCrc::
	xcall push_xgset303C
	ldd R10,y+6
	ldd R11,y+7
	.dbline -1
	.dbline 882
; }
; 
; #endif
; 
; /************************************************************
; * Compute the CRC for a message (array of bytes).
; * @param data - byte array to process
; * @param length - number of bytes to process
; * @param crc - the starting crc value
; * @return - the updated crc value
; */
; int getMessageCrc(const char* data, int length, int crc)
; {
	.dbline 886
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L249
L246:
	.dbline 886
	.dbline 887
;  	 crc = updateCrc(data[ix], crc);
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R2,Z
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
	.dbline 888
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 889
; 	 }
L247:
	.dbline 886
	subi R20,255  ; offset = 1
	sbci R21,255
L249:
	.dbline 886
	cp R20,R18
	cpc R21,R19
	brlt L246
X94:
	.dbline 890
;  return crc;
	movw R16,R10
	.dbline -2
L245:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r temp 12 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pkc
	.dbend
	.dbfunc e getMessageCrc1 _getMessageCrc1 fI
;           temp -> R12
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R18,R19
;           data -> R16,R17
	.even
_getMessageCrc1::
	xcall push_xgset303C
	ldd R10,y+6
	ldd R11,y+7
	.dbline -1
	.dbline 894
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 898
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L254
L251:
	.dbline 898
	.dbline 899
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
	.dbline 900
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 901
; 	 }
L252:
	.dbline 898
	subi R20,255  ; offset = 1
	sbci R21,255
L254:
	.dbline 898
	cp R20,R18
	cpc R21,R19
	brlt L251
X95:
	.dbline 902
;  return crc;
	movw R16,R10
	.dbline -2
L250:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r temp 12 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pc
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 907
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 908
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 908
	clr R18
	xjmp L257
L256:
	.dbline 909
;  while (i < 2){   //RX MObs
	.dbline 910
;  	 WDR();
	wdr
	.dbline 912
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 914
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 916
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 919
; 	 //CANCDMOB = 0x91;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 920
; 	 MOb_buffer[i].flags = 3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 921
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 922
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 923
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 924
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 925
; 	 MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 926
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 929
; 	 
; 	 // CAN Identifier Tag Registers
;  	 CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 932
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 933
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 934
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 935
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 937
;  	 
; 	 WDR();
	wdr
	.dbline 940
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 941
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 943
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 944
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 946
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 947
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 949
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L269
L266:
	.dbline 950
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L267:
	.dbline 949
	inc R18
L269:
	.dbline 949
	cpi R18,8
	brlo L266
X96:
	.dbline 951
;  	 i++;
	inc R16
	.dbline 952
; 	 }
L257:
	.dbline 909
	cpi R16,2
	brsh X102
	xjmp L256
X102:
X97:
	xjmp L271
L270:
	.dbline 1009
;  
;  #ifdef TRANSMIT_MOB
;  while (i < 10){  //TX MObs
;  	 WDR();
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
;  	  
; 	 MOb_buffer[i].length = 6;
; 	 MOb_buffer[i].flags = 3;
; 	 MOb_buffer[i].message_type = 0x10;
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
; 	 MOb_buffer[i].source_address = mod_address;
; 	 MOb_buffer[i].priority = 0x00;
; 	 MOb_buffer[i].canbus_status = FREE;
; 	 canbus_status_buffer[i] = FREE;
; 	 
; 	 // CAN Identifier Tag Registers
;  	 //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	 CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	 //MOb_buffer[j].message_type = CANIDT3;
; 	 CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	 //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	 CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
; 	  
; 	 //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	 CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
; 	 CANIDM4 = 0x00;
;  	 CANIDM3 = 0x00;
;  	 CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
; 	 
; 	 WDR();
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
; 	 	 CANMSG = 0;
;      i++;
;  	 }
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1010
;  	 WDR();
	wdr
	.dbline 1012
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1014
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1016
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1018
;  	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1019
; 	 MOb_buffer[i].flags = 3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1020
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 1021
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 1022
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1023
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1024
; 	 MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1025
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1028
; 	 
; 	 // CAN Identifier Tag Registers
;  	 CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 1032
; 	  	  
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1033
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1034
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1035
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1037
; 	 	 
; 	 WDR();
	wdr
	.dbline 1040
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1041
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1043
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1044
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1046
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1047
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1049
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L283
L280:
	.dbline 1050
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L281:
	.dbline 1049
	inc R18
L283:
	.dbline 1049
	cpi R18,8
	brlo L280
X98:
	.dbline 1051
;      i++;
	inc R16
	.dbline 1052
;  	 }
L271:
	.dbline 1009
	cpi R16,14
	brsh X103
	xjmp L270
X103:
X99:
	xjmp L285
L284:
	.dbline 1054
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1055
;  	 WDR();
	wdr
	.dbline 1057
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1059
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1061
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1063
;  	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1064
; 	 MOb_buffer[i].flags = 3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1065
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 1067
; 	 //MOb_buffer[i].destination_address = mod_address;
; 	 MOb_buffer[i].destination_address = CANADDR_BCAST;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldi R24,63
	std z+0,R24
	.dbline 1068
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1069
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1070
; 	 MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1071
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1074
; 	 
; 	 // CAN Identifier Tag Registers
;  	 CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 1077
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1078
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1079
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1080
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1082
; 	 
; 	 WDR();
	wdr
	.dbline 1085
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1086
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1088
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1089
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1091
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1092
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1094
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L297
L294:
	.dbline 1095
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L295:
	.dbline 1094
	inc R18
L297:
	.dbline 1094
	cpi R18,8
	brlo L294
X100:
	.dbline 1096
;      i++;
	inc R16
	.dbline 1097
;  	 }
L285:
	.dbline 1054
	cpi R16,14
	brne X104
	xjmp L284
X104:
X101:
	.dbline -2
L255:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 1102
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1105
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1106
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1109
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1110
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1112
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1115
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1117
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1119
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1123
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1126
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1127
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1129
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 1131
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1132
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L298:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbfunc e MultiFrameMessageTransmission _MultiFrameMessageTransmission fc
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
;   no_of_frames -> R10
; frames_transmitted -> R20
; message_buffer -> R18,R19
;    MessageTemp -> R16,R17
	.even
_MultiFrameMessageTransmission::
	xcall push_xgset300C
	ldd R20,y+4
	.dbline -1
	.dbline 1136
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1139
;  unsigned char no_of_frames;
;  
;  no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
	movw R30,R16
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
	.dbline 1140
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X107
	xjmp L300
X107:
X105:
	.dbline 1140
	.dbline 1142
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X108
	xjmp L302
X108:
X106:
	.dbline 1142
	.dbline 1143
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1144
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1146
; 		// message_length
; 		MOb_buffer[MOB_buffer_free].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	movw R26,R16
	ld R24,x+
	ld R25,x
	sbiw R26,1
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 1147
; 		MOb_buffer[MOB_buffer_free].buffer[1] = (MessageTemp.length & 0x00FF);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ld R24,x+
	ld R25,x
	sbiw R26,1
	andi R25,0
	std z+0,R24
	.dbline 1149
; 		// message CRC
; 		MOb_buffer[MOB_buffer_free].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	adiw R26,2
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 1150
; 		MOb_buffer[MOB_buffer_free].buffer[3] = (MessageTemp.CRC & 0x00FF);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	movw R26,R16
	adiw R26,2
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1152
; 		// return code
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+0);   //0x00
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	movw R26,R18
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1153
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+1); //0x00
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	adiw R26,1
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1154
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+2); //0x01
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	movw R26,R18
	adiw R26,2
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1155
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+3);   //13
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	movw R26,R18
	adiw R26,3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1156
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1157
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1159
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,8
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1160
; 		}
	xjmp L301
L302:
	.dbline 1161
; 	else{
	.dbline 1162
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1163
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1165
; 
; 		MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1166
; 		MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,1
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1167
; 		MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,2
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1168
; 		MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1169
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,4
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1170
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,5
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1171
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,6
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1172
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,7
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1173
; 		frames_transmitted++;
	inc R20
	.dbline 1175
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1177
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,8
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1178
; 		}
	.dbline 1179
; 	}
	xjmp L301
L300:
	.dbline 1181
; 	
;  else{
	.dbline 1182
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1183
;    length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
	mov R24,R20
	clr R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	sbiw R24,4
	movw R30,R16
	ldd R2,z+0
	ldd R3,z+1
	sub R2,R24
	sbc R3,R25
	sts _length,R2
	.dbline 1185
; 	  
;    MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1186
;    MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,1
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1187
;    MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,2
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1188
;    MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1189
;    MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,4
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1190
;    MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,5
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1191
;    MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,6
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1192
;    MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,7
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1193
;    frames_transmitted = 0;
	clr R20
	.dbline 1195
; 		
;    timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,8
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1196
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1197
;    COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 1198
;    }
L301:
	.dbline 1200
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L299:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pkc
	.dbsym r MessageTemp 16 pS[.1]
	.dbend
	.dbfunc e MultiFrameMessageTransmission1 _MultiFrameMessageTransmission1 fc
;   no_of_frames -> R10
; frames_transmitted -> R20
; message_buffer -> R18,R19
;    MessageTemp -> R16,R17
	.even
_MultiFrameMessageTransmission1::
	xcall push_xgset300C
	ldd R20,y+4
	.dbline -1
	.dbline 1206
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1209
;  unsigned char no_of_frames;
;  
;  no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
	movw R30,R16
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
	.dbline 1210
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X111
	xjmp L350
X111:
X109:
	.dbline 1210
	.dbline 1211
;  	if (frames_transmitted == 0){
	tst R20
	breq X112
	xjmp L352
X112:
X110:
	.dbline 1211
	.dbline 1213
; 	   	//COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1214
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1216
; 		// message_length
; 		MOb_buffer[MOB_buffer_free].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	movw R26,R16
	ld R24,x+
	ld R25,x
	sbiw R26,1
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 1217
; 		MOb_buffer[MOB_buffer_free].buffer[1] = (MessageTemp.length & 0x00FF);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ld R24,x+
	ld R25,x
	sbiw R26,1
	andi R25,0
	std z+0,R24
	.dbline 1219
; 		// message CRC
; 		MOb_buffer[MOB_buffer_free].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	adiw R26,2
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 1220
; 		MOb_buffer[MOB_buffer_free].buffer[3] = (MessageTemp.CRC & 0x00FF);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	movw R26,R16
	adiw R26,2
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1222
; 		// return code
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+0);   //0x00
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	movw R26,R18
	ld R2,x
	std z+0,R2
	.dbline 1223
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+1); //0x00
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	adiw R26,1
	ld R2,x
	std z+0,R2
	.dbline 1224
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+2); //0x01
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	movw R26,R18
	adiw R26,2
	ld R2,x
	std z+0,R2
	.dbline 1225
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+3);   //13
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	movw R26,R18
	adiw R26,3
	ld R2,x
	std z+0,R2
	.dbline 1226
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1227
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1229
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,8
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1230
; 		}
	xjmp L351
L352:
	.dbline 1231
; 	else{
	.dbline 1232
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1233
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1235
; 
; 		MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	ld R2,x
	std z+0,R2
	.dbline 1236
; 		MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,1
	ld R2,x
	std z+0,R2
	.dbline 1237
; 		MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,2
	ld R2,x
	std z+0,R2
	.dbline 1238
; 		MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,3
	ld R2,x
	std z+0,R2
	.dbline 1239
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,4
	ld R2,x
	std z+0,R2
	.dbline 1240
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,5
	ld R2,x
	std z+0,R2
	.dbline 1241
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,6
	ld R2,x
	std z+0,R2
	.dbline 1242
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,7
	ld R2,x
	std z+0,R2
	.dbline 1243
; 		frames_transmitted++;
	inc R20
	.dbline 1245
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1247
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,8
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1248
; 		}
	.dbline 1249
; 	}
	xjmp L351
L350:
	.dbline 1251
; 	
;  else{
	.dbline 1252
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1253
;    length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
	mov R24,R20
	clr R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	sbiw R24,4
	movw R30,R16
	ldd R2,z+0
	ldd R3,z+1
	sub R2,R24
	sbc R3,R25
	sts _length,R2
	.dbline 1255
; 	  
;    MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	ld R2,x
	std z+0,R2
	.dbline 1256
;    MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,1
	ld R2,x
	std z+0,R2
	.dbline 1257
;    MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,2
	ld R2,x
	std z+0,R2
	.dbline 1258
;    MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,3
	ld R2,x
	std z+0,R2
	.dbline 1259
;    MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,4
	ld R2,x
	std z+0,R2
	.dbline 1260
;    MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,5
	ld R2,x
	std z+0,R2
	.dbline 1261
;    MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,6
	ld R2,x
	std z+0,R2
	.dbline 1262
;    MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	lds R26,_pointer_index
	clr R27
	add R26,R18
	adc R27,R19
	adiw R26,7
	ld R2,x
	std z+0,R2
	.dbline 1263
;    frames_transmitted = 0;
	clr R20
	.dbline 1265
; 		
;    timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,8
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1266
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1267
;    COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 1268
;    }
L351:
	.dbline 1270
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L349:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pc
	.dbsym r MessageTemp 16 pS[.1]
	.dbend
	.dbfunc e CANTX _CANTX fV
;              j -> R12
; message_length -> R22
;              i -> R10
; MOB_identifier -> R20
	.even
_CANTX::
	xcall push_xgsetF03C
	mov R20,R16
	.dbline -1
	.dbline 1357
; }
;  
; #ifndef INTERRUPT
; /**********************************************************/
; void CANRX(void)
; {
;  unsigned char message_length = 0;
;  unsigned char i = 0, j = NO_TX_MObs;
;   
;  while (j < NO_MOb_buffers){
;  	 WDR();
; 	 // CAN Page MOb Register
;  	 //CANPAGE = (0x00 | j);
; 	 CANPAGE = (j << 4);
; 	 
;  	 if ((CANSTMOB & BIT5) != 0){
;  	   if ((CANSTMOB & BIT7) != 0){
; 	   	  CANSTMOB = 0x00;
; 		  NOP();
; 		  }
; 	   else{
; 	   	  //CANSTMOB = 0x00;
; 		  message_length = (CANCDMOB & 0x0F);
; 	  	  if (message_length != 0){
; 		  	 MOb_buffer[j].length = message_length;
; 		  
; 		  	 //MOb_buffer[j].idtag4 = ((CANIDT4 & 0xF8) >> 3);
; 		  	 //MOb_buffer[j].idtag3 = CANIDT3;
; 		  	 //MOb_buffer[j].idtag2 = CANIDT2;
; 		  	 //MOb_buffer[j].idtag1 = CANIDT1;
; 		  
; 		  	 MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 		  	 MOb_buffer[j].message_type = CANIDT3;
; 		  	 MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 		  	 MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
; 			 MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 		  	 
; 		  
; 		  	 for (i = 0; i < BUFFER_SIZE; i++){
; 	  	  	  WDR();
; 			  MOb_buffer[j].buffer[i] = 0x00;
; 		  	  }
; 	      	 for (i = 0; i < message_length; i++){
; 	  	  	  WDR();
; 			  CANPAGE = (CANPAGE | i);
; 			  MOb_buffer[j].buffer[i] = CANMSG;
; 		  	  }
; 	      	 //CANreset();
; 	  	  	 //CANPAGE = 0x00;
;  	  	  	 }
; 			}
; 	   }
; 	j++;
; 	}
; }
; #endif
; 
; /**********************************************************
; Priority b15,b14 of CAN_HIGH
; Version b13,b12 of CAN_HIGH =0
; Source Add b11-b6 of CAN_HIGH
; Dest. Add b5-b0 of CAN_HIGH
; 
; Mess. Type b15-b8 of CAN_LOW
; Flags      b7-b0 of CAN_LOW
; *
; void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type)
; {
;  CAN_FRAME_ID_HIGH = 0;
;  CAN_FRAME_ID_LOW = 0;
;  
;  // add source address to CAN FRAME
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | mod_address;
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH << 6;
;  
;  // add destination address to CAN FRAME
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | destination;
;  
;  // add message type to CAN FRAME
;  CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW | message_type;
;  CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW << 8;
;  
; }
; /**********************************************************/
; void CANTX(unsigned char MOB_identifier)
; //void CANTX(void)
; {
	.dbline 1358
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1359
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1359
	clr R12
	.dbline 1361
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L400
X113:
	.dbline 1361
	.dbline 1362
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1363
; 	}
	xjmp L401
L400:
	.dbline 1364
; else if (MOb_buffer[MOB_identifier].canbus_status == FREE){
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X119
	xjmp L402
X119:
X114:
	.dbline 1364
	.dbline 1366
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X120
	xjmp L405
X120:
X115:
	.dbline 1366
	.dbline 1369
;  	// COM_ACTIVITY_LED_ON;
; 	 
; 	 WDR();
	wdr
	.dbline 1371
; 	 
; 	 MOb_buffer[MOB_identifier].length = length;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	lds R2,_length
	std z+0,R2
	.dbline 1372
; 	 MOb_buffer[MOB_identifier].flags = flags;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R2,_flags
	std z+0,R2
	.dbline 1373
; 	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,_message_type_response
	std z+0,R2
	.dbline 1374
; 	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_destination_address
	std z+0,R2
	.dbline 1376
; 	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
; 	 MOb_buffer[MOB_identifier].source_address = mod_address;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 1377
; 	 MOb_buffer[MOB_identifier].priority = 0x00;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1378
; 	 MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,64
	std z+0,R24
	.dbline 1381
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1383
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L416
L413:
	.dbline 1383
	.dbline 1384
; 	   	  WDR();
	wdr
	.dbline 1385
; 		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	ldi R24,15
	mul R24,R20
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
	.dbline 1386
; 	  	  }
L414:
	.dbline 1383
	inc R10
L416:
	.dbline 1383
	lds R2,_length
	cp R10,R2
	brlo L413
X116:
	.dbline 1389
; 	
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	ldi R24,15
	mul R24,R20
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
	.dbline 1392
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 1395
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	ldi R24,15
	mul R24,R20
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
	.dbline 1398
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	ldi R24,15
	mul R24,R20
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
	.dbline 1403
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1404
; 	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	ldi R24,15
	mul R24,R20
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
	.dbline 1406
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1408
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1412
; //	  canbus_status_buffer[MOB_identifier] = TRANSMITTING;
; 		  
; 	  
; 	  MOB_test_buffer[MOB_test_index] = MOB_identifier;
	ldi R24,<_MOB_test_buffer
	ldi R25,>_MOB_test_buffer
	lds R30,_MOB_test_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1413
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)))
	lds R24,_MOB_test_index
	cpi R24,100
	brsh L424
X117:
	.dbline 1414
; 	 	MOB_test_index++;
	subi R24,255    ; addi 1
	sts _MOB_test_index,R24
	xjmp L425
L424:
	.dbline 1416
; 	  else
; 	 	MOB_test_index = 0;
	clr R2
	sts _MOB_test_index,R2
L425:
	.dbline 1418
; 	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L426
X118:
	.dbline 1418
	.dbline 1419
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1420
; 	  	 MOb_buffer[MOB_identifier].canbus_status = FREE;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1421
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1424
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L426:
	.dbline 1425
; 	  }
L405:
	.dbline 1426
; 	}
L402:
L401:
	.dbline -2
L399:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r j 12 c
	.dbsym r message_length 22 c
	.dbsym r i 10 c
	.dbsym r MOB_identifier 20 c
	.dbend
	.dbfunc e CANTX_BUFFER_CHECK _CANTX_BUFFER_CHECK fV
;              i -> R20
	.even
_CANTX_BUFFER_CHECK::
	st -y,R20
	.dbline -1
	.dbline 1430
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1434
;  unsigned char i;
;   
;  //else{ 
;   i = 2;
	ldi R20,2
	xjmp L431
L430:
	.dbline 1435
;   while (i < 10){
	.dbline 1436
; 	WDR();
	wdr
	.dbline 1438
; 	//if (MOb_buffer[i].canbus_status == TRANSMITTING){
; 	if (MOb_buffer[i].canbus_status != FREE){
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq L433
X121:
	.dbline 1438
	.dbline 1439
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1440
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L436
X122:
	.dbline 1440
	.dbline 1441
; 	   	  MOb_buffer[i].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1442
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1443
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L439
X123:
	.dbline 1443
	.dbline 1444
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1446
; 			 //completed_CAN_tx = YES;
; 			 }
L439:
	.dbline 1447
; 		  }
L436:
	.dbline 1448
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L441
X124:
	.dbline 1448
	.dbline 1449
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1450
; 	  	  MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1451
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1452
; 		  }
L441:
	.dbline 1453
; 	  }
L433:
	.dbline 1454
; 	i++;
	inc R20
	.dbline 1455
; 	}
L431:
	.dbline 1435
	cpi R20,10
	brsh X128
	xjmp L430
X128:
X125:
	.dbline 1457
;  
;   i = 2;
	ldi R20,2
	xjmp L445
L444:
	.dbline 1458
;   while(i < 10){
	.dbline 1459
;     WDR();
	wdr
	.dbline 1461
; 	//if (canbus_status != TRANSMITTING){
; 	   if (MOb_buffer[i].canbus_status == FREE){
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L447
X126:
	.dbline 1461
	.dbline 1462
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1463
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1464
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1465
; 	  	  }
L447:
	.dbline 1467
; 	//   }
; 	i++;
	inc R20
	.dbline 1468
; 	}
L445:
	.dbline 1458
	cpi R20,10
	brlo L444
X127:
	.dbline -2
L429:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbend
	.dbfunc e MOB_ERROR_CHECKER _MOB_ERROR_CHECKER fc
;          error -> R16
	.even
_MOB_ERROR_CHECKER::
	.dbline -1
	.dbline 1473
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1474
;  unsigned char error = 0;
	clr R16
	.dbline 1477
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L451
X129:
	.dbline 1477
	.dbline 1478
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1480
; 	//CANSTMOB != BIT4;
; 	}
L451:
	.dbline 1481
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L453
X130:
	.dbline 1481
	.dbline 1482
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1484
; 	//CANSTMOB != BIT3;
; 	}
L453:
	.dbline 1485
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L455
X131:
	.dbline 1485
	.dbline 1486
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1488
; 	//CANSTMOB != BIT2;
; 	}
L455:
	.dbline 1489
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L457
X132:
	.dbline 1489
	.dbline 1490
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1492
; 	//CANSTMOB != BIT1;
; 	}
L457:
	.dbline 1493
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L459
X133:
	.dbline 1493
	.dbline 1494
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1496
; 	//CANSTMOB != BIT0;
; 	}
L459:
	.dbline 1498
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1499
;  if (error == 0)
	tst R16
	brne L461
X134:
	.dbline 1500
;  	NOP();
	nop
L461:
	.dbline 1502
; 	
;  return error;
	.dbline -2
L450:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1506
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1507
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L463:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1511
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1512
;  unsigned char i=0;
	.dbline 1514
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1515
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1516
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1517
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1518
;  i = 2;
	ldi R16,2
	xjmp L466
L465:
	.dbline 1519
;  while (i < 10){
	.dbline 1520
; 	WDR();
	wdr
	.dbline 1521
; 	MOb_buffer[i].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1522
; 	i++;
	inc R16
	.dbline 1523
; 	}
L466:
	.dbline 1519
	cpi R16,10
	brlo L465
X135:
	.dbline 1524
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L464:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1528
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1532
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 1534
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L470
X136:
	.dbline 1534
	.dbline 1536
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1537
; 	}
L470:
	.dbline 1539
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L472
X137:
	.dbline 1539
	.dbline 1540
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1543
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1544
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1546
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1547
; 	}			
L472:
	.dbline 1548
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L474
X138:
	.dbline 1548
	xjmp L477
L476:
	.dbline 1550
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L477:
	.dbline 1549
	xjmp L476
L474:
	.dbline -2
L469:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\CAN.c
_CANPAGE_temp::
	.blkb 1
	.dbsym e CANPAGE_temp _CANPAGE_temp c
_dashboard_counter_buffer::
	.blkb 200
	.dbsym e dashboard_counter_buffer _dashboard_counter_buffer A[200:100]i
_canbus_status_buffer::
	.blkb 15
	.dbsym e canbus_status_buffer _canbus_status_buffer A[15:15]c
_message_test_buffer::
	.blkb 100
	.dbsym e message_test_buffer _message_test_buffer A[100:100]c
_MOb_buffer::
	.blkb 225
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
	.dbsym e MOb_buffer _MOb_buffer A[225:15]S[.2]
; 	}
; }
; 			
; 	
