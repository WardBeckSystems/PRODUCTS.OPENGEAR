	.module CAN-05.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.blkb 49
	.area idata
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[50:50]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.blkb 49
	.area idata
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[50:50]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 133
; // CAN.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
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
; unsigned char message_test_buffer[50], message_index = 0;
; unsigned char MOB_test_buffer[50] = {0}, MOB_test_index = 0;
; unsigned char MOB_read_buffer[50] = {0}, source_test_index = 0;
; unsigned char canbus_status = FREE, canbus_status_page_hold = NO;
; unsigned char canbus_status_buffer[NO_MOb_buffers];
; unsigned char reboot_device = NO;
; 
; unsigned char pointer_index = 0;
; unsigned int interrupt_counter = 0;
; unsigned char dashboard_initializing = YES;
; unsigned int tx_interrupt_counter = 0;
; unsigned int can_data_rx = 0;
; unsigned int dashboard_counter_buffer[50];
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
; void CAN_setup(void);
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
	.dbline 134
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 135
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 136
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 137
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 138
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 139
;  TIMSK0 = BIT0; //enable timer0 overflow interrupt
	ldi R24,1
	sts 110,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _timer0_ovf_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbfunc e timer0_ovf_isr _timer0_ovf_isr fV
;           temp -> R20
	.even
_timer0_ovf_isr::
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
	st -y,R20
	.dbline -1
	.dbline 151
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
	.dbline 158
;  unsigned char temp;
;  #ifdef TIMER0_GENERATE_500HZ
;  TOGGLE_500HZ_PIN;
;  #endif
;  //PORTG ^= BIT0;
;  #ifdef SDI_RESET_ENABLED
;  SD_RESET();
	xcall _SD_RESET
	.dbline 160
; 
;  if ((sdi_format != NO_LOCK) && (sd_audio_stable_counter == 0))
	lds R2,_sdi_format
	tst R2
	breq L6
X0:
	lds R2,_sd_audio_stable_counter
	tst R2
	brne L6
X1:
	.dbline 161
;  	sd_audio_stable = YES;
	ldi R24,1
	sts _sd_audio_stable,R24
	xjmp L7
L6:
	.dbline 162
;  else{
	.dbline 163
;  	sd_audio_stable_counter--;
	lds R24,_sd_audio_stable_counter
	subi R24,1
	sts _sd_audio_stable_counter,R24
	.dbline 164
; 	sd_audio_stable = NO;
	clr R2
	sts _sd_audio_stable,R2
	.dbline 165
; 	}
L7:
	.dbline 168
;  #endif
;  
;  WDR();
	wdr
	.dbline 171
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X6
	xjmp L8
X6:
X2:
	.dbline 171
	.dbline 173
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R20,50
	.dbline 175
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
	.dbline 176
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R20
	brsh L10
X3:
	.dbline 177
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L11
L10:
	.dbline 179
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L11:
	.dbline 181
; 
; 	if (can_data_rx < DASHBOARD_INITIALIZATION_CONSTANT){
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L12
X4:
	.dbline 181
	.dbline 182
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 183
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L13
X5:
	.dbline 184
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 185
; 	   }
	xjmp L13
L12:
	.dbline 186
; 	else{
	.dbline 187
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 188
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 189
; 		}
L13:
	.dbline 191
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 192
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 193
; 	}
	xjmp L9
L8:
	.dbline 195
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L9:
	.dbline 197
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
	ldi R24,131
	out 0x26,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R20,y+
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
	.dbsym r temp 20 c
	.dbend
	.dbfunc e timer1_init _timer1_init fV
	.even
_timer1_init::
	.dbline -1
	.dbline 211
; }
; #define TX_ONE_SECOND		 10500
; //#define TX_THREE_SECONDS	 30000
; //#define TX_FIVE_SECONDS		 50000
; //#define TX_ONE_SECOND		 1
; //#define TX_THREE_SECONDS	 30
; #define TX_FIVE_SECONDS		 10
; /******************************************************************************/
; //TIMER1 initialize - prescale:8
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 100uSec
; // actual value: 100.000uSec (0.0%)
; void timer1_init(void)
; {
	.dbline 212
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 216
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0x9C;
;  
;  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
	.dbline 218
;  
;  OCR1AH = 0x00;
	clr R2
	sts 137,R2
	.dbline 219
;  OCR1AL = 0x64;
	ldi R24,100
	sts 136,R24
	.dbline 220
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 221
;  OCR1BL = 0x64;
	sts 138,R24
	.dbline 222
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 223
;  OCR1CL = 0x64;
	sts 140,R24
	.dbline 224
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 225
;  ICR1L  = 0x64;
	sts 134,R24
	.dbline 226
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 227
;  TCCR1B = 0x02; //start Timer
	ldi R24,2
	sts 129,R24
	.dbline 228
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e STARTUP_TIME _STARTUP_TIME fV
	.area  func_lit(rom, con, rel)
L41:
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
	.word `L38
	.word `L39
	.word `L40
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_STARTUP_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 232
; }
; /*********************************************************/
; void STARTUP_TIME(unsigned char address_of_slot)
; {
	.dbline 233
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X10
	xjmp L18
X10:
X7:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X11
	xjmp L18
X11:
X8:
	ldi R24,<L41
	ldi R25,>L41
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
X9:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbline 233
L21:
	.dbline 235
;  	case 1:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 236
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 237
; 		break;
	xjmp L19
L22:
	.dbline 239
; 	case 2:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 240
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 241
; 		break;
	xjmp L19
L23:
	.dbline 243
; 	case 3:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 244
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 245
; 		break;
	xjmp L19
L24:
	.dbline 247
; 	case 4:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 248
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 249
; 		break;
	xjmp L19
L25:
	.dbline 251
; 	case 5:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 252
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 253
; 		break;
	xjmp L19
L26:
	.dbline 255
; 	case 6:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 256
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 257
; 		break;
	xjmp L19
L27:
	.dbline 259
; 	case 7:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 260
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 261
; 		break;
	xjmp L19
L28:
	.dbline 263
; 	case 8:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 264
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 265
; 		break;
	xjmp L19
L29:
	.dbline 267
; 	case 9:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 268
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 269
; 		break;
	xjmp L19
L30:
	.dbline 271
; 	case 10:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 272
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 273
; 		break;
	xjmp L19
L31:
	.dbline 275
; 	case 11:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 276
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 277
; 		break;
	xjmp L19
L32:
	.dbline 279
; 	case 12:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 280
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 281
; 		break;
	xjmp L19
L33:
	.dbline 283
; 	case 13:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 284
; 		TCNT1L = 0x20;
	sts 132,R24
	.dbline 285
; 		break;
	xjmp L19
L34:
	.dbline 287
; 	case 14:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 288
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 289
; 		break;
	xjmp L19
L35:
	.dbline 291
; 	case 15:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 292
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 293
; 		break;
	xjmp L19
L36:
	.dbline 295
; 	case 16:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 296
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 297
; 		break;
	xjmp L19
L37:
	.dbline 299
; 	case 17:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 300
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 301
; 		break;
	xjmp L19
L38:
	.dbline 303
; 	case 18:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 304
; 		TCNT1L = 0x70;
	sts 132,R24
	.dbline 305
; 		break;
	xjmp L19
L39:
	.dbline 307
; 	case 19:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 308
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 309
; 		break;
	xjmp L19
L40:
	.dbline 311
; 	case 20:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 312
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 313
; 		break;
	xjmp L19
L18:
	.dbline 315
; 	default:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 316
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 317
; 		}
L19:
	.dbline -2
L17:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.dbfunc e HEARTBEAT_TIME _HEARTBEAT_TIME fV
; address_of_slot -> R16
	.even
_HEARTBEAT_TIME::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 322
; 
; }
; /*********************************************************/
; void HEARTBEAT_TIME(unsigned char address_of_slot)
; {
	.dbline 323
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L43
L43:
	.dbline 405
; /* 	case 1:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 2:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x40;
; 		break;
; 	case 3:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x60;
; 		break;
; 	case 4:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x80;
; 		break;
; 	case 5:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xa0;
; 		break;
; 	case 6:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xc0;
; 		break;
; 	case 7:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xe0;
; 		break;
; 	case 8:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x00;
; 		break;
; 	case 9:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 10:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 11:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 12:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 13:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 14:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 15:
; 		TCNT1H = 0xD0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 16:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x30;
; 		break;
; 	case 17:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x50;
; 		break;
; 	case 18:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x70;
; 		break;
; 	case 19:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x90;
; 		break;
; 	case 20:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xb0;
; 		break;*/
; 	default:
; 		TCNT1H = 0x1D; //setup
	ldi R24,29
	sts 133,R24
	.dbline 406
; 		TCNT1L = 0xC4;
	ldi R24,196
	sts 132,R24
	.dbline 407
; 		}
	.dbline -2
L42:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.dbfunc e DASHBOARD_TIME _DASHBOARD_TIME fV
; address_of_slot -> R16
	.even
_DASHBOARD_TIME::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 412
; 
; }
; /*********************************************************/
; void DASHBOARD_TIME(unsigned char address_of_slot)
; {
	.dbline 413
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L47
L47:
	.dbline 495
; /* 	case 1:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 2:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x40;
; 		break;
; 	case 3:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x60;
; 		break;
; 	case 4:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x80;
; 		break;
; 	case 5:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xa0;
; 		break;
; 	case 6:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xc0;
; 		break;
; 	case 7:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xe0;
; 		break;
; 	case 8:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x00;
; 		break;
; 	case 9:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 10:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 11:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 12:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 13:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 14:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 15:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x20;
; 		break;
; 	case 16:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x30;
; 		break;
; 	case 17:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x50;
; 		break;
; 	case 18:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x70;
; 		break;
; 	case 19:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0x90;
; 		break;
; 	case 20:
; 		TCNT1H = 0xC0; //setup
; 		TCNT1L = 0xb0;
; 		break;*/
; 	default:
; 		TCNT1H = 0xC0; //setup
	ldi R24,192
	sts 133,R24
	.dbline 496
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 497
; 		}
	.dbline -2
L46:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.dbfunc e REFRESH_TIME _REFRESH_TIME fV
	.area  func_lit(rom, con, rel)
L74:
	.word `L54
	.word `L55
	.word `L56
	.word `L57
	.word `L58
	.word `L59
	.word `L60
	.word `L61
	.word `L62
	.word `L63
	.word `L64
	.word `L65
	.word `L66
	.word `L67
	.word `L68
	.word `L69
	.word `L70
	.word `L71
	.word `L72
	.word `L73
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_REFRESH_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 502
; 
; }
; /*********************************************************/
; void REFRESH_TIME(unsigned char address_of_slot)
; {
	.dbline 503
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X15
	xjmp L51
X15:
X12:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X16
	xjmp L51
X16:
X13:
	ldi R24,<L74
	ldi R25,>L74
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
X14:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
	.dbline 503
L54:
	.dbline 505
;  	case 1:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 506
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 507
; 		break;
	xjmp L52
L55:
	.dbline 509
; 	case 2:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 510
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 511
; 		break;
	xjmp L52
L56:
	.dbline 513
; 	case 3:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 514
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 515
; 		break;
	xjmp L52
L57:
	.dbline 517
; 	case 4:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 518
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 519
; 		break;
	xjmp L52
L58:
	.dbline 521
; 	case 5:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 522
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 523
; 		break;
	xjmp L52
L59:
	.dbline 525
; 	case 6:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 526
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 527
; 		break;
	xjmp L52
L60:
	.dbline 529
; 	case 7:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 530
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 531
; 		break;
	xjmp L52
L61:
	.dbline 533
; 	case 8:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 534
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 535
; 		break;
	xjmp L52
L62:
	.dbline 537
; 	case 9:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 538
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 539
; 		break;
	xjmp L52
L63:
	.dbline 541
; 	case 10:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 542
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 543
; 		break;
	xjmp L52
L64:
	.dbline 545
; 	case 11:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 546
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 547
; 		break;
	xjmp L52
L65:
	.dbline 549
; 	case 12:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 550
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 551
; 		break;
	xjmp L52
L66:
	.dbline 553
; 	case 13:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 554
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 555
; 		break;
	xjmp L52
L67:
	.dbline 557
; 	case 14:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 558
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 559
; 		break;
	xjmp L52
L68:
	.dbline 561
; 	case 15:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 562
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 563
; 		break;
	xjmp L52
L69:
	.dbline 565
; 	case 16:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 566
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 567
; 		break;
	xjmp L52
L70:
	.dbline 569
; 	case 17:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 570
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 571
; 		break;
	xjmp L52
L71:
	.dbline 573
; 	case 18:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 574
; 		TCNT1L = 0x70;
	ldi R24,112
	sts 132,R24
	.dbline 575
; 		break;
	xjmp L52
L72:
	.dbline 577
; 	case 19:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 578
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 579
; 		break;
	xjmp L52
L73:
	.dbline 581
; 	case 20:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 582
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 583
; 		break;
	xjmp L52
L51:
	.dbline 585
; 	default:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 586
; 		TCNT1L = 0xF4;
	ldi R24,244
	sts 132,R24
	.dbline 587
; 		}
L52:
	.dbline -2
L50:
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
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
	.dbline 593
; 
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 599
;  //#ifdef GENERATE_500HZ
;  //TOGGLE_500HZ_PIN;
;  //#endif
;  
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 602
;  
;  //PORTC |= BIT5;
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 603
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 607
;  //PORTC &= ~BIT5;
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L76
X17:
	.dbline 607
	.dbline 608
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 609
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 610
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 611
; 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 613
;  
; 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L78
X18:
	.dbline 613
	.dbline 614
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 615
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 616
; 	   }
L78:
	.dbline 618
; 	
;  	if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L82
X19:
	lds R24,_parameter_refresh
	cpi R24,20
	breq L80
X20:
L82:
	.dbline 618
	.dbline 621
;    	   //TCNT1H = 0xFF; //reload counter high value
;    	   //TCNT1L = 0xF4; //reload counter low value
; 	   REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 622
;    	   }
	xjmp L77
L80:
	.dbline 624
; 		 
; 	else{
	.dbline 625
; 		 HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 626
; 	   }
	.dbline 627
; 	}
	xjmp L77
L76:
	.dbline 628
;  else{
	.dbline 630
;    //96 ms
;    if (parameter_change == YES){
	lds R24,_parameter_change
	cpi R24,1
	brne L83
X21:
	.dbline 630
	.dbline 631
; 		PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 632
;  	  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 633
; 	  	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 634
; 	  	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 636
; 		
; 		if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L85
X22:
	.dbline 636
	.dbline 637
; 	  	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 638
; 	   	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 639
; 	   	   }
L85:
	.dbline 642
; 	
; 	  	// for 1 ms use below
;    	  	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 644
;    	   	
; 		if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L89
X23:
	lds R24,_parameter_refresh
	cpi R24,20
	breq L87
X24:
L89:
	.dbline 644
	.dbline 645
; 		   REFRESH_TIME(slot_address);	 
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 647
;    	   
;    	   	   }
	xjmp L84
L87:
	.dbline 648
; 		else{
	.dbline 649
; 	   	   HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 650
; 		   }
	.dbline 651
; 		}
	xjmp L84
L83:
	.dbline 652
; 	else{
	.dbline 653
;    		 if (start_parameter_dump)
	lds R2,_start_parameter_dump
	tst R2
	breq L90
X25:
	.dbline 654
;    	  	 	HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	xjmp L91
L90:
	.dbline 656
;          else
;    	  	 	 STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
L91:
	.dbline 658
; 	  
;    	  	 if (tx_interrupt_counter > TX_FIVE_SECONDS){
	ldi R24,10
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L92
X26:
	.dbline 658
	.dbline 659
;    	  	 	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 660
; 	  	 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 661
; 	  	 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 662
; 	  	 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 664
;  
; 	  	 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L94
X27:
	.dbline 664
	.dbline 665
; 	   	 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 666
; 	   	 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 667
; 	   	 	   }
L94:
	.dbline 670
; 	
; 	  	 	// for 1 ms use below
;    	  	 	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 671
;    	  	 	}
	xjmp L93
L92:
	.dbline 672
;    		 else{
	.dbline 673
;    	  	 	tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 674
;    	  		}
L93:
	.dbline 675
; 	 	}
L84:
	.dbline 676
;    }
L77:
	.dbline 678
; 	
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L75:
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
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
	.dbline 686
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 689
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 690
;  PORTC ^= BIT5;
	ldi R24,32
	in R2,0x8
	eor R2,R24
	out 0x8,R2
	.dbline 692
; 		  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 693
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 695
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L97
X28:
	.dbline 695
	.dbline 696
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 697
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L99
X29:
	.dbline 697
	.dbline 698
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 699
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 700
; 	   }
L99:
	.dbline 701
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L101
X30:
	.dbline 702
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L101:
	.dbline 703
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L103
X31:
	.dbline 704
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L103:
	.dbline 705
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L105
X32:
	.dbline 706
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L105:
	.dbline 707
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L107
X33:
	.dbline 708
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L107:
	.dbline 709
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L109
X34:
	.dbline 710
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L109:
	.dbline 711
; 	}
L97:
	.dbline 713
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L111
X35:
	.dbline 713
	.dbline 714
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 715
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L113
X36:
	.dbline 715
	.dbline 716
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 717
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 718
; 	   }
	xjmp L114
L113:
	.dbline 719
; 	else{
	.dbline 720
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
	.dbline 722
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L114:
	.dbline 724
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 725
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 727
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X77
	xjmp L112
X77:
X37:
	.dbline 728
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 729
; 	}
	xjmp L112
L111:
	.dbline 731
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L118
X38:
	.dbline 731
	.dbline 732
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 733
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L120
X39:
	.dbline 733
	.dbline 734
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 735
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 736
; 	   }
	xjmp L121
L120:
	.dbline 737
; 	else{
	.dbline 738
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 740
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L121:
	.dbline 741
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 742
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 744
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X78
	xjmp L119
X78:
X40:
	.dbline 745
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 746
; 	}
	xjmp L119
L118:
	.dbline 747
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L126
X41:
	.dbline 747
	.dbline 748
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 749
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L128
X42:
	.dbline 749
	.dbline 750
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 751
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 752
; 	   }
	xjmp L129
L128:
	.dbline 753
; 	else{
	.dbline 754
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 756
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L129:
	.dbline 758
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 759
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 761
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X79
	xjmp L127
X79:
X43:
	.dbline 762
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 763
; 	}
	xjmp L127
L126:
	.dbline 764
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L134
X44:
	.dbline 764
	.dbline 765
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 766
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L136
X45:
	.dbline 766
	.dbline 767
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 768
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 769
; 	   }
	xjmp L137
L136:
	.dbline 770
; 	else{
	.dbline 771
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 773
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L137:
	.dbline 775
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 776
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 778
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X80
	xjmp L135
X80:
X46:
	.dbline 779
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 780
; 	}
	xjmp L135
L134:
	.dbline 781
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L142
X47:
	.dbline 781
	.dbline 782
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 783
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L144
X48:
	.dbline 783
	.dbline 784
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 785
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 786
; 	   }
	xjmp L145
L144:
	.dbline 787
; 	else{
	.dbline 788
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 790
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L145:
	.dbline 791
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 792
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 794
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X81
	xjmp L143
X81:
X49:
	.dbline 795
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 796
; 	}
	xjmp L143
L142:
	.dbline 797
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L150
X50:
	.dbline 797
	.dbline 798
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 799
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L152
X51:
	.dbline 799
	.dbline 800
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 801
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 802
; 	   }
	xjmp L153
L152:
	.dbline 803
; 	else{
	.dbline 804
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 806
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L153:
	.dbline 808
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 809
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 811
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X82
	xjmp L151
X82:
X52:
	.dbline 812
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 813
; 	}
	xjmp L151
L150:
	.dbline 814
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L158
X53:
	.dbline 814
	.dbline 815
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 816
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L160
X54:
	.dbline 817
; 	   NOP();
	nop
	xjmp L161
L160:
	.dbline 818
; 	else{
	.dbline 819
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 821
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L161:
	.dbline 823
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 824
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 825
; 	}
	xjmp L159
L158:
	.dbline 826
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L164
X55:
	.dbline 826
	.dbline 827
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 828
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L166
X56:
	.dbline 830
; 	   //CANRX(8);
; 	   NOP();
	nop
	xjmp L167
L166:
	.dbline 831
; 	else{
	.dbline 832
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 834
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L167:
	.dbline 836
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 837
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 839
; 	//CANTX(9);
; 	}
	xjmp L165
L164:
	.dbline 840
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L170
X57:
	.dbline 840
	.dbline 841
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 842
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L172
X58:
	.dbline 844
; 	   //CANRX(7);
; 	   NOP();	   
	nop
	xjmp L173
L172:
	.dbline 845
; 	else{
	.dbline 846
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 848
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L173:
	.dbline 849
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 850
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 852
; 	//CANTX(9);
; 	}
	xjmp L171
L170:
	.dbline 853
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L176
X59:
	.dbline 853
	.dbline 854
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 855
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L178
X60:
	.dbline 856
; 	   NOP();
	nop
	xjmp L179
L178:
	.dbline 857
; 	else{
	.dbline 858
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 860
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L179:
	.dbline 861
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 862
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 864
; 	//CANTX(9);
; 	}
	xjmp L177
L176:
	.dbline 865
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L182
X61:
	.dbline 865
	.dbline 866
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 867
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L184
X62:
	.dbline 868
; 	   NOP();
	nop
	xjmp L185
L184:
	.dbline 869
; 	else{
	.dbline 870
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 872
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L185:
	.dbline 873
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 874
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 876
; 	//CANTX(9);
; 	}
	xjmp L183
L182:
	.dbline 877
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L188
X63:
	.dbline 877
	.dbline 878
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 879
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L190
X64:
	.dbline 880
; 	   NOP();
	nop
	xjmp L191
L190:
	.dbline 881
; 	else{
	.dbline 882
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 884
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L191:
	.dbline 886
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 887
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 889
; 	//CANTX(9);
; 	}
	xjmp L189
L188:
	.dbline 890
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L194
X65:
	.dbline 890
	.dbline 891
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 892
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L196
X66:
	.dbline 893
; 	   NOP();
	nop
	xjmp L197
L196:
	.dbline 894
; 	else{
	.dbline 895
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 897
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L197:
	.dbline 899
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 900
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 902
; 	//CANTX(9);
; 	}
	xjmp L195
L194:
	.dbline 903
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L200
X67:
	.dbline 903
	.dbline 904
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 905
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L202
X68:
	.dbline 905
	.dbline 906
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 907
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 908
; 	   }
	xjmp L203
L202:
	.dbline 909
; 	else{
	.dbline 910
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 912
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L203:
	.dbline 914
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 915
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 917
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X83
	xjmp L201
X83:
X69:
	.dbline 918
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 920
; 	
; 	}
	xjmp L201
L200:
	.dbline 921
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L208
X70:
	.dbline 921
	.dbline 922
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 923
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L210
X71:
	.dbline 923
	.dbline 924
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 925
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 926
; 	   }
	xjmp L211
L210:
	.dbline 927
; 	else{
	.dbline 928
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 930
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L211:
	.dbline 932
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 933
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 935
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L209
X72:
	.dbline 936
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 937
; 	}
	xjmp L209
L208:
	.dbline 938
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L216
X73:
	.dbline 938
	.dbline 939
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 940
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L218
X74:
	.dbline 940
	.dbline 941
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 942
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 943
; 	   }
	xjmp L219
L218:
	.dbline 944
; 	else{
	.dbline 945
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 947
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L219:
	.dbline 949
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 950
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 952
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L221
X75:
	.dbline 953
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L221:
	.dbline 954
; 	}
L216:
L209:
L201:
L195:
L189:
L183:
L177:
L171:
L165:
L159:
L151:
L143:
L135:
L127:
L119:
L112:
	.dbline 956
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L223
X76:
	.dbline 956
	.dbline 959
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 960
; 	}
L223:
	.dbline 962
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L96:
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
; broadcast_message -> R20
; message_length -> R12
;              i -> R22
; MOB_identifier -> R10
	.even
_CANRX::
	xcall push_xgsetF03C
	mov R10,R16
	.dbline -1
	.dbline 968
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 969
;  unsigned char message_length = 0, broadcast_message = NO;
	.dbline 969
	clr R20
	.dbline 970
;  unsigned char i = 0;
	clr R22
	.dbline 972
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R12,R24
	.dbline 973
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
	.dbline 975
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R12
	brne X91
	xjmp L227
X91:
X84:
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
	breq X92
	xjmp L227
X92:
X85:
	.dbline 975
	.dbline 977
;  //if ((message_length != 0) && ((MOb_buffer[MOB_identifier].destination_address == mod_address) || (MOb_buffer[MOB_identifier].destination_address == 0x3F))){
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 979
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 982
; 
; 	 	 
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 984
; 	  
; 	 MOb_buffer[MOB_identifier].length = message_length;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 986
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
	.dbline 987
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
	.dbline 988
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
	.dbline 989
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
	.dbline 990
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
	.dbline 992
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
	.dbline 993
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
	.dbline 995
; 	 
; 	 if (MOb_buffer[MOB_identifier].destination_address == 0x3F)
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,63
	brne L237
X86:
	.dbline 999
; //	 	destination_address = 0x00;
; 	 
; //	 if ((message_type < 0x2F) || (message_type > 0x7F))
; 	 	broadcast_message = YES;
	ldi R20,1
L237:
	.dbline 1001
; 		
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_message_type
	std z+0,R2
	.dbline 1002
; 	 MOB_read_buffer[message_index] = MOb_buffer[MOB_identifier].destination_address;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_MOB_read_buffer
	ldi R25,>_MOB_read_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1003
; 	 MOB_test_buffer[message_index] = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_MOB_test_buffer
	ldi R25,>_MOB_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1004
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,50
	brsh L242
X87:
	.dbline 1005
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L243
L242:
	.dbline 1007
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L243:
	.dbline 1009
; 	  
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	xjmp L247
L244:
	.dbline 1009
	.dbline 1010
; 	   	  WDR();
	wdr
	.dbline 1011
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,15
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R22
	clr R31
	add R30,R2
	adc R31,R3
	clr R2
	std z+0,R2
	.dbline 1012
; 		  }
L245:
	.dbline 1009
	inc R22
L247:
	.dbline 1009
	cpi R22,8
	brlo L244
X88:
	.dbline 1013
; 	 for (i = 0; i < message_length; i++){
	clr R22
	xjmp L252
L249:
	.dbline 1013
	.dbline 1014
; 	   	  WDR();
	wdr
	.dbline 1015
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1016
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,15
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R22
	clr R31
	add R30,R2
	adc R31,R3
	lds R2,250
	std z+0,R2
	.dbline 1017
; 		  }
L250:
	.dbline 1013
	inc R22
L252:
	.dbline 1013
	cp R22,R12
	brlo L249
X89:
	.dbline 1019
; 	 
; 	 if (broadcast_message == NO)
	tst R20
	brne L254
X90:
	.dbline 1020
; 	 	DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	xjmp L228
L254:
	.dbline 1022
; 	 else
; 	    NOP();
	nop
	.dbline 1023
; 	 }
	xjmp L228
L227:
	.dbline 1025
;    else
;    	  NOP();
	nop
L228:
	.dbline -2
L225:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r broadcast_message 20 c
	.dbsym r message_length 12 c
	.dbsym r i 22 c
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
	.dbline 1039
; 	  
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
	.dbline 1043
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L260
L257:
	.dbline 1043
	.dbline 1044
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
	.dbline 1045
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1046
; 	 }
L258:
	.dbline 1043
	subi R20,255  ; offset = 1
	sbci R21,255
L260:
	.dbline 1043
	cp R20,R18
	cpc R21,R19
	brlt L257
X93:
	.dbline 1047
;  return crc;
	movw R16,R10
	.dbline -2
L256:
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
	.dbline 1051
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1055
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L265
L262:
	.dbline 1055
	.dbline 1056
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
	.dbline 1057
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1058
; 	 }
L263:
	.dbline 1055
	subi R20,255  ; offset = 1
	sbci R21,255
L265:
	.dbline 1055
	cp R20,R18
	cpc R21,R19
	brlt L262
X94:
	.dbline 1059
;  return crc;
	movw R16,R10
	.dbline -2
L261:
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
	.dbline 1064
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1065
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1065
	clr R18
	xjmp L268
L267:
	.dbline 1066
;  while (i < 2){   //RX MObs
	.dbline 1067
;  	 WDR();
	wdr
	.dbline 1069
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1071
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1073
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1076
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
	.dbline 1077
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
	.dbline 1078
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
	.dbline 1079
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
	.dbline 1080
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
	.dbline 1081
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1082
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
	.dbline 1083
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1086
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
	.dbline 1089
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1090
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1091
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1092
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1094
;  	 
; 	 WDR();
	wdr
	.dbline 1097
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1098
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1100
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1101
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1103
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1104
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1106
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L280
L277:
	.dbline 1107
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L278:
	.dbline 1106
	inc R18
L280:
	.dbline 1106
	cpi R18,8
	brlo L277
X95:
	.dbline 1108
;  	 i++;
	inc R16
	.dbline 1109
; 	 }
L268:
	.dbline 1066
	cpi R16,2
	brsh X103
	xjmp L267
X103:
X96:
	xjmp L282
L281:
	.dbline 1112
;  
;  #ifdef TRANSMIT_MOB
;  while (i < 10){  //TX MObs
	.dbline 1113
;  	 WDR();
	wdr
	.dbline 1115
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1117
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1119
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1121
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
	.dbline 1122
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
	.dbline 1123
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
	.dbline 1124
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1125
; 	 MOb_buffer[i].source_address = mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 1126
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1127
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
	.dbline 1128
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1132
; 	 
; 	 // CAN Identifier Tag Registers
;  	 //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	 CANIDT4 = (MOb_buffer[i].flags << 3);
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
	.dbline 1135
; 	  
; 	 //MOb_buffer[j].message_type = CANIDT3;
; 	 CANIDT3 = MOb_buffer[i].message_type;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 1138
; 	  
; 	 //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	 CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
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
	.dbline 1141
; 	  
; 	 //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	 CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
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
	.dbline 1143
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1144
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1145
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1146
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1148
; 	 
; 	 WDR();
	wdr
	.dbline 1151
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1152
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1154
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1155
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1157
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1158
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1160
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L299
L296:
	.dbline 1161
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L297:
	.dbline 1160
	inc R18
L299:
	.dbline 1160
	cpi R18,8
	brlo L296
X97:
	.dbline 1162
;      i++;
	inc R16
	.dbline 1163
;  	 }
L282:
	.dbline 1112
	cpi R16,10
	brsh X104
	xjmp L281
X104:
X98:
	xjmp L301
L300:
	.dbline 1166
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1167
;  	 WDR();
	wdr
	.dbline 1169
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1171
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1173
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1175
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
	.dbline 1176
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
	.dbline 1177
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
	.dbline 1178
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
	.dbline 1179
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
	.dbline 1180
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1181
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
	.dbline 1182
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1185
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
	.dbline 1189
; 	  	  
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1190
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1191
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1192
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1194
; 	 	 
; 	 WDR();
	wdr
	.dbline 1197
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1198
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1200
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1201
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1203
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1204
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1206
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L313
L310:
	.dbline 1207
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L311:
	.dbline 1206
	inc R18
L313:
	.dbline 1206
	cpi R18,8
	brlo L310
X99:
	.dbline 1208
;      i++;
	inc R16
	.dbline 1209
;  	 }
L301:
	.dbline 1166
	cpi R16,14
	brsh X105
	xjmp L300
X105:
X100:
	xjmp L315
L314:
	.dbline 1211
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1212
;  	 WDR();
	wdr
	.dbline 1214
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1216
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1218
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1220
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
	.dbline 1221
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
	.dbline 1222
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
	.dbline 1224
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
	.dbline 1225
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1226
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1227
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
	.dbline 1228
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1231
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
	.dbline 1234
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1235
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1236
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1237
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1239
; 	 
; 	 WDR();
	wdr
	.dbline 1242
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1243
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1245
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1246
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1248
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1249
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1251
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L327
L324:
	.dbline 1252
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L325:
	.dbline 1251
	inc R18
L327:
	.dbline 1251
	cpi R18,8
	brlo L324
X101:
	.dbline 1253
;      i++;
	inc R16
	.dbline 1254
;  	 }
L315:
	.dbline 1211
	cpi R16,14
	brne X106
	xjmp L314
X106:
X102:
	.dbline -2
L266:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CAN_setup _CAN_setup fV
	.even
_CAN_setup::
	.dbline -1
	.dbline 1259
; 
; }
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 1260
;  CANinit();
	xcall _CANinit
	.dbline 1262
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1263
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L328:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 1267
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1270
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1271
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1274
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1275
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1277
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1280
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1282
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1284
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1288
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1291
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1292
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1294
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L329:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbfunc e MultiFrameMessageTransmission _MultiFrameMessageTransmission fc
	.dbstruct 0 4 .2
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
	.dbline 1301
;  
;  //timer0_init();
;  //timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1304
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
	.dbline 1305
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X109
	xjmp L331
X109:
X107:
	.dbline 1305
	.dbline 1307
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X110
	xjmp L333
X110:
X108:
	.dbline 1307
	.dbline 1308
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1309
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1311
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
	.dbline 1312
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
	.dbline 1314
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
	.dbline 1315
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
	.dbline 1317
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
	.dbline 1318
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
	.dbline 1319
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
	.dbline 1320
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
	.dbline 1321
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1322
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1324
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
	.dbline 1325
; 		}
	xjmp L332
L333:
	.dbline 1326
; 	else{
	.dbline 1327
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1328
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1330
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
	.dbline 1331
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
	.dbline 1332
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
	.dbline 1333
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
	.dbline 1334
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
	.dbline 1335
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
	.dbline 1336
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
	.dbline 1337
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
	.dbline 1338
; 		frames_transmitted++;
	inc R20
	.dbline 1340
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1342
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
	.dbline 1343
; 		}
	.dbline 1344
; 	}
	xjmp L332
L331:
	.dbline 1346
; 	
;  else{
	.dbline 1347
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1348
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
	.dbline 1350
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
	.dbline 1351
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
	.dbline 1352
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
	.dbline 1353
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
	.dbline 1354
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
	.dbline 1355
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
	.dbline 1356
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
	.dbline 1357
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
	.dbline 1358
;    frames_transmitted = 0;
	clr R20
	.dbline 1360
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
	.dbline 1361
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1363
;    //COM_ACTIVITY_LED_OFF;
;    }
L332:
	.dbline 1365
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L330:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pkc
	.dbsym r MessageTemp 16 pS[.2]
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
	.dbline 1371
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1374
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
	.dbline 1375
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X113
	xjmp L381
X113:
X111:
	.dbline 1375
	.dbline 1376
;  	if (frames_transmitted == 0){
	tst R20
	breq X114
	xjmp L383
X114:
X112:
	.dbline 1376
	.dbline 1378
; 	   	//COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1379
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1381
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
	.dbline 1382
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
	.dbline 1384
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
	.dbline 1385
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
	.dbline 1387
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
	.dbline 1388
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
	.dbline 1389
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
	.dbline 1390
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
	.dbline 1391
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1392
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1394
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
	.dbline 1395
; 		}
	xjmp L382
L383:
	.dbline 1396
; 	else{
	.dbline 1397
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1398
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1400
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
	.dbline 1401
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
	.dbline 1402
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
	.dbline 1403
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
	.dbline 1404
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
	.dbline 1405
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
	.dbline 1406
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
	.dbline 1407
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
	.dbline 1408
; 		frames_transmitted++;
	inc R20
	.dbline 1410
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1412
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
	.dbline 1413
; 		}
	.dbline 1414
; 	}
	xjmp L382
L381:
	.dbline 1416
; 	
;  else{
	.dbline 1417
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1418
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
	.dbline 1420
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
	.dbline 1421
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
	.dbline 1422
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
	.dbline 1423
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
	.dbline 1424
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
	.dbline 1425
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
	.dbline 1426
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
	.dbline 1427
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
	.dbline 1428
;    frames_transmitted = 0;
	clr R20
	.dbline 1430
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
	.dbline 1431
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1433
;    //COM_ACTIVITY_LED_OFF;
;    }
L382:
	.dbline 1435
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L380:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pc
	.dbsym r MessageTemp 16 pS[.2]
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
	.dbline 1522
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
	.dbline 1523
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1524
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1524
	clr R12
	.dbline 1526
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L431
X115:
	.dbline 1526
	.dbline 1527
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1528
; 	}
	xjmp L432
L431:
	.dbline 1529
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
	breq X120
	xjmp L433
X120:
X116:
	.dbline 1529
	.dbline 1531
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X121
	xjmp L436
X121:
X117:
	.dbline 1531
	.dbline 1533
;  	 
; 	 WDR();
	wdr
	.dbline 1535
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
	.dbline 1536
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
	.dbline 1537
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
	.dbline 1538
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
	.dbline 1540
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
	.dbline 1541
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
	.dbline 1542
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
	.dbline 1545
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1547
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L447
L444:
	.dbline 1547
	.dbline 1548
; 	   	  WDR();
	wdr
	.dbline 1549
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
	.dbline 1550
; 	  	  }
L445:
	.dbline 1547
	inc R10
L447:
	.dbline 1547
	lds R2,_length
	cp R10,R2
	brlo L444
X118:
	.dbline 1553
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
	.dbline 1556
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
	.dbline 1559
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
	.dbline 1562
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
	.dbline 1567
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1568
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
	.dbline 1570
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1572
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1582
; //	  canbus_status_buffer[MOB_identifier] = TRANSMITTING;
; 		  
; 	  
; /*	  MOB_test_buffer[MOB_test_index] = MOB_identifier;
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)))
; 	 	MOB_test_index++;
; 	  else
; 	 	MOB_test_index = 0;*/
; 	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L455
X119:
	.dbline 1582
	.dbline 1583
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1584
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
	.dbline 1585
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1586
; 	  	 }
L455:
	.dbline 1587
; 	  }
L436:
	.dbline 1588
; 	}
L433:
L432:
	.dbline -2
L430:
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
	.dbline 1592
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1596
;  unsigned char i;
;   
;  //else{ 
;   i = 2;
	ldi R20,2
	xjmp L460
L459:
	.dbline 1597
;   while (i < 10){
	.dbline 1598
; 	WDR();
	wdr
	.dbline 1600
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
	breq L462
X122:
	.dbline 1600
	.dbline 1601
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1602
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L465
X123:
	.dbline 1602
	.dbline 1603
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
	.dbline 1604
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1605
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L468
X124:
	.dbline 1605
	.dbline 1606
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1608
; 			 //completed_CAN_tx = YES;
; 			 }
L468:
	.dbline 1609
; 		  }
L465:
	.dbline 1610
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L470
X125:
	.dbline 1610
	.dbline 1611
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1612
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
	.dbline 1613
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1614
; 		  }
L470:
	.dbline 1615
; 	  }
L462:
	.dbline 1616
; 	i++;
	inc R20
	.dbline 1617
; 	}
L460:
	.dbline 1597
	cpi R20,10
	brsh X129
	xjmp L459
X129:
X126:
	.dbline 1619
;  
;   i = 2;
	ldi R20,2
	xjmp L474
L473:
	.dbline 1620
;   while(i < 10){
	.dbline 1621
;     WDR();
	wdr
	.dbline 1623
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
	brne L476
X127:
	.dbline 1623
	.dbline 1624
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1625
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1626
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1627
; 	  	  }
L476:
	.dbline 1629
; 	//   }
; 	i++;
	inc R20
	.dbline 1630
; 	}
L474:
	.dbline 1620
	cpi R20,10
	brlo L473
X128:
	.dbline -2
L458:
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
	.dbline 1635
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1636
;  unsigned char error = 0;
	clr R16
	.dbline 1639
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L480
X130:
	.dbline 1639
	.dbline 1640
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1642
; 	//CANSTMOB != BIT4;
; 	}
L480:
	.dbline 1643
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L482
X131:
	.dbline 1643
	.dbline 1644
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1646
; 	//CANSTMOB != BIT3;
; 	}
L482:
	.dbline 1647
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L484
X132:
	.dbline 1647
	.dbline 1648
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1650
; 	//CANSTMOB != BIT2;
; 	}
L484:
	.dbline 1651
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L486
X133:
	.dbline 1651
	.dbline 1652
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1654
; 	//CANSTMOB != BIT1;
; 	}
L486:
	.dbline 1655
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L488
X134:
	.dbline 1655
	.dbline 1656
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1658
; 	//CANSTMOB != BIT0;
; 	}
L488:
	.dbline 1660
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1661
;  if (error == 0)
	tst R16
	brne L490
X135:
	.dbline 1662
;  	NOP();
	nop
L490:
	.dbline 1664
; 	
;  return error;
	.dbline -2
L479:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1668
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1669
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L492:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1673
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1674
;  unsigned char i=0;
	.dbline 1676
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1677
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1678
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1679
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1680
;  i = 2;
	ldi R16,2
	xjmp L495
L494:
	.dbline 1681
;  while (i < 10){
	.dbline 1682
; 	WDR();
	wdr
	.dbline 1683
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
	.dbline 1684
; 	i++;
	inc R16
	.dbline 1685
; 	}
L495:
	.dbline 1681
	cpi R16,10
	brlo L494
X136:
	.dbline 1686
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L493:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1690
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1697
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  //PARAMETER_UPDATE();
;  //PORTC ^= BIT5;
; 		  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L499
X137:
	.dbline 1697
	.dbline 1699
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1700
; 	}
L499:
	.dbline 1702
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L501
X138:
	.dbline 1702
	.dbline 1703
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1706
; 		
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1707
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1709
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1710
; 	}		
L501:
	.dbline 1712
;  		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L503
X139:
	.dbline 1712
	xjmp L506
L505:
	.dbline 1714
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L506:
	.dbline 1713
	xjmp L505
L503:
	.dbline -2
L498:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\CAN-05.c
_MOb_buffer::
	.blkb 225
	.dbstruct 0 15 .3
	.dbfield 0 length c
	.dbfield 1 destination_address c
	.dbfield 2 source_address c
	.dbfield 3 priority c
	.dbfield 4 flags c
	.dbfield 5 message_type c
	.dbfield 6 buffer A[8:8]c
	.dbfield 14 canbus_status c
	.dbend
	.dbsym e MOb_buffer _MOb_buffer A[225:15]S[.3]
_CANPAGE_temp::
	.blkb 1
	.dbsym e CANPAGE_temp _CANPAGE_temp c
_dashboard_counter_buffer::
	.blkb 100
	.dbsym e dashboard_counter_buffer _dashboard_counter_buffer A[100:50]i
_canbus_status_buffer::
	.blkb 15
	.dbsym e canbus_status_buffer _canbus_status_buffer A[15:15]c
_message_test_buffer::
	.blkb 50
	.dbsym e message_test_buffer _message_test_buffer A[50:50]c
; 	}
; }
; 			
; 	
