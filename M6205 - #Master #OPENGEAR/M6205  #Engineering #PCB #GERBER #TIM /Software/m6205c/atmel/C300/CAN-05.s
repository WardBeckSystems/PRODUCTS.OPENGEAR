	.module CAN-05.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[100:100]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[100:100]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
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
	.dbline 161
;  #endif
;  
;  WDR();
	wdr
	.dbline 164
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X4
	xjmp L6
X4:
X0:
	.dbline 164
	.dbline 166
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R20,100
	.dbline 168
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
	.dbline 170
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R20
	brsh L8
X1:
	.dbline 171
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L9
L8:
	.dbline 173
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L9:
	.dbline 182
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
	brsh L10
X2:
	.dbline 182
	.dbline 183
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 184
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L11
X3:
	.dbline 185
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 186
; 	   }
	xjmp L11
L10:
	.dbline 187
; 	else{
	.dbline 188
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 189
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 190
; 		}
L11:
	.dbline 192
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 193
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 194
; 	}
	xjmp L7
L6:
	.dbline 196
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L7:
	.dbline 198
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
	.dbline 212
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
	.dbline 213
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 217
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0x9C;
;  
;  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
	.dbline 219
;  
;  OCR1AH = 0x00;
	clr R2
	sts 137,R2
	.dbline 220
;  OCR1AL = 0x64;
	ldi R24,100
	sts 136,R24
	.dbline 221
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 222
;  OCR1BL = 0x64;
	sts 138,R24
	.dbline 223
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 224
;  OCR1CL = 0x64;
	sts 140,R24
	.dbline 225
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 226
;  ICR1L  = 0x64;
	sts 134,R24
	.dbline 227
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 228
;  TCCR1B = 0x02; //start Timer
	ldi R24,2
	sts 129,R24
	.dbline 229
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e STARTUP_TIME _STARTUP_TIME fV
	.area  func_lit(rom, con, rel)
L39:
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
	.word `L38
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_STARTUP_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 233
; }
; /*********************************************************/
; void STARTUP_TIME(unsigned char address_of_slot)
; {
	.dbline 234
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X8
	xjmp L16
X8:
X5:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X9
	xjmp L16
X9:
X6:
	ldi R24,<L39
	ldi R25,>L39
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbline 234
L19:
	.dbline 236
;  	case 1:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 237
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 238
; 		break;
	xjmp L17
L20:
	.dbline 240
; 	case 2:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 241
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 242
; 		break;
	xjmp L17
L21:
	.dbline 244
; 	case 3:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 245
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 246
; 		break;
	xjmp L17
L22:
	.dbline 248
; 	case 4:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 249
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 250
; 		break;
	xjmp L17
L23:
	.dbline 252
; 	case 5:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 253
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 254
; 		break;
	xjmp L17
L24:
	.dbline 256
; 	case 6:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 257
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 258
; 		break;
	xjmp L17
L25:
	.dbline 260
; 	case 7:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 261
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 262
; 		break;
	xjmp L17
L26:
	.dbline 264
; 	case 8:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 265
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 266
; 		break;
	xjmp L17
L27:
	.dbline 268
; 	case 9:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 269
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 270
; 		break;
	xjmp L17
L28:
	.dbline 272
; 	case 10:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 273
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 274
; 		break;
	xjmp L17
L29:
	.dbline 276
; 	case 11:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 277
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 278
; 		break;
	xjmp L17
L30:
	.dbline 280
; 	case 12:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 281
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 282
; 		break;
	xjmp L17
L31:
	.dbline 284
; 	case 13:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 285
; 		TCNT1L = 0x20;
	sts 132,R24
	.dbline 286
; 		break;
	xjmp L17
L32:
	.dbline 288
; 	case 14:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 289
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 290
; 		break;
	xjmp L17
L33:
	.dbline 292
; 	case 15:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 293
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 294
; 		break;
	xjmp L17
L34:
	.dbline 296
; 	case 16:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 297
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 298
; 		break;
	xjmp L17
L35:
	.dbline 300
; 	case 17:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 301
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 302
; 		break;
	xjmp L17
L36:
	.dbline 304
; 	case 18:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 305
; 		TCNT1L = 0x70;
	sts 132,R24
	.dbline 306
; 		break;
	xjmp L17
L37:
	.dbline 308
; 	case 19:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 309
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 310
; 		break;
	xjmp L17
L38:
	.dbline 312
; 	case 20:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 313
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 314
; 		break;
	xjmp L17
L16:
	.dbline 316
; 	default:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 317
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 318
; 		}
L17:
	.dbline -2
L15:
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
	.dbline 323
; 
; }
; /*********************************************************/
; void HEARTBEAT_TIME(unsigned char address_of_slot)
; {
	.dbline 324
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L41
L41:
	.dbline 406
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
	.dbline 407
; 		TCNT1L = 0xC4;
	ldi R24,196
	sts 132,R24
	.dbline 408
; 		}
	.dbline -2
L40:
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
	.dbline 413
; 
; }
; /*********************************************************/
; void DASHBOARD_TIME(unsigned char address_of_slot)
; {
	.dbline 414
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L45
L45:
	.dbline 496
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
	.dbline 497
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 498
; 		}
	.dbline -2
L44:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.dbfunc e REFRESH_TIME _REFRESH_TIME fV
	.area  func_lit(rom, con, rel)
L72:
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
	.word `L63
	.word `L64
	.word `L65
	.word `L66
	.word `L67
	.word `L68
	.word `L69
	.word `L70
	.word `L71
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_REFRESH_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 503
; 
; }
; /*********************************************************/
; void REFRESH_TIME(unsigned char address_of_slot)
; {
	.dbline 504
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X13
	xjmp L49
X13:
X10:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L49
X14:
X11:
	ldi R24,<L72
	ldi R25,>L72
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
	.dbline 504
L52:
	.dbline 506
;  	case 1:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 507
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 508
; 		break;
	xjmp L50
L53:
	.dbline 510
; 	case 2:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 511
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 512
; 		break;
	xjmp L50
L54:
	.dbline 514
; 	case 3:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 515
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 516
; 		break;
	xjmp L50
L55:
	.dbline 518
; 	case 4:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 519
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 520
; 		break;
	xjmp L50
L56:
	.dbline 522
; 	case 5:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 523
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 524
; 		break;
	xjmp L50
L57:
	.dbline 526
; 	case 6:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 527
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 528
; 		break;
	xjmp L50
L58:
	.dbline 530
; 	case 7:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 531
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 532
; 		break;
	xjmp L50
L59:
	.dbline 534
; 	case 8:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 535
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 536
; 		break;
	xjmp L50
L60:
	.dbline 538
; 	case 9:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 539
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 540
; 		break;
	xjmp L50
L61:
	.dbline 542
; 	case 10:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 543
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 544
; 		break;
	xjmp L50
L62:
	.dbline 546
; 	case 11:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 547
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 548
; 		break;
	xjmp L50
L63:
	.dbline 550
; 	case 12:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 551
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 552
; 		break;
	xjmp L50
L64:
	.dbline 554
; 	case 13:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 555
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 556
; 		break;
	xjmp L50
L65:
	.dbline 558
; 	case 14:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 559
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 560
; 		break;
	xjmp L50
L66:
	.dbline 562
; 	case 15:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 563
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 564
; 		break;
	xjmp L50
L67:
	.dbline 566
; 	case 16:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 567
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 568
; 		break;
	xjmp L50
L68:
	.dbline 570
; 	case 17:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 571
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 572
; 		break;
	xjmp L50
L69:
	.dbline 574
; 	case 18:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 575
; 		TCNT1L = 0x70;
	ldi R24,112
	sts 132,R24
	.dbline 576
; 		break;
	xjmp L50
L70:
	.dbline 578
; 	case 19:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 579
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 580
; 		break;
	xjmp L50
L71:
	.dbline 582
; 	case 20:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 583
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 584
; 		break;
	xjmp L50
L49:
	.dbline 586
; 	default:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 587
; 		TCNT1L = 0xF4;
	ldi R24,244
	sts 132,R24
	.dbline 588
; 		}
L50:
	.dbline -2
L48:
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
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
	.dbline 594
; 
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 600
;  //#ifdef GENERATE_500HZ
;  //TOGGLE_500HZ_PIN;
;  //#endif
;  
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 602
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 603
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 606
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L74
X15:
	.dbline 606
	.dbline 607
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 608
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 609
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 610
; 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 612
;  
; 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L76
X16:
	.dbline 612
	.dbline 613
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 614
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 615
; 	   }
L76:
	.dbline 617
; 	
;  	if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L80
X17:
	lds R24,_parameter_refresh
	cpi R24,19
	breq L78
X18:
L80:
	.dbline 617
	.dbline 620
;    	   //TCNT1H = 0xFF; //reload counter high value
;    	   //TCNT1L = 0xF4; //reload counter low value
; 	   REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 621
;    	   }
	xjmp L75
L78:
	.dbline 623
; 		 
; 	else{
	.dbline 632
; /*	   if (dashboard_initializing == YES){
;    	     TCNT1H = 0xFF; //reload counter high value
;    		 TCNT1L = 0xF4; //reload counter low value
;    		 }
; 	*/   
; //	   else{
; 	     //TCNT1H = 0xEE; //reload counter high value
;          //TCNT1L = 0x20; //reload counter low value
; 		 HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 634
; //   	   	 } 
; 	   }
	.dbline 635
; 	}
	xjmp L75
L74:
	.dbline 656
; /* else if (dashboard_initializing == YES){
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
;    TCNT1L = 0xF4; //reload counter low value
;    if (tx_interrupt_counter > TX_ONE_SECOND){
;    	  time_elasped = YES;
; 	  CANTX_BUFFER_CHECK();
; 	  CAN_TX_TIMER();
; 	  
; 	  if (frame_count == 0){
; 	   parameter_tx_complete = YES;
; 	   parameter_change = NO;
; 	   }
; 	
;    	  tx_interrupt_counter = 0;
;    	  }
;    else{
;    	  tx_interrupt_counter++;
;    	  }
; 	}*/
;  else{
	.dbline 658
;    //96 ms
;    if (parameter_change == YES){
	lds R24,_parameter_change
	cpi R24,1
	brne L81
X19:
	.dbline 658
	.dbline 666
; 	 	//TCNT1H = 0xFF; //reload counter high value
;    	  	//TCNT1L = 0xFE; //reload counter low value
; 		
; 		//TCNT1H = 0xF0; //reload counter high value
;    	  	//TCNT1L = 0x20; //reload counter low value
; 		
; 		
; 		PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 667
;  	  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 668
; 	  	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 669
; 	  	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 671
; 		
; 		if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L83
X20:
	.dbline 671
	.dbline 672
; 	  	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 673
; 	   	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 674
; 	   	   }
L83:
	.dbline 677
; 	
; 	  	// for 1 ms use below
;    	  	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 679
;    	   	
; 		if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L87
X21:
	lds R24,_parameter_refresh
	cpi R24,19
	breq L85
X22:
L87:
	.dbline 679
	.dbline 682
;    	   	   //TCNT1H = 0xFF; //reload counter high value
;    	   	   //TCNT1L = 0xF4; //reload counter low value
; 		   REFRESH_TIME(slot_address);	 
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 684
;    	   
;    	   	   }
	xjmp L82
L85:
	.dbline 685
; 		else{
	.dbline 688
; 	       //TCNT1H = 0xEE; //reload counter high value
;            //TCNT1L = 0x20; //reload counter low value
; 	   	   HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 689
; 		   }
	.dbline 690
; 		}
	xjmp L82
L81:
	.dbline 691
; 	else{
	.dbline 700
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0x83; //reload counter low value
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0xF4; //reload counter low value
;    //96ms
;    //TCNT1H = 0xEE; //reload counter high value
;    //TCNT1L = 0x20; //reload counter low value
;    
;    if (start_parameter_dump)
	lds R2,_start_parameter_dump
	tst R2
	breq L88
X23:
	.dbline 701
;    	  HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	xjmp L89
L88:
	.dbline 703
;    else
;    	  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
L89:
	.dbline 705
; 	  
;    if (tx_interrupt_counter > TX_FIVE_SECONDS){
	ldi R24,10
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L90
X24:
	.dbline 705
	.dbline 706
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 707
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 708
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 709
; 	  PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 711
;  
; 	  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L92
X25:
	.dbline 711
	.dbline 712
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 713
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 714
; 	   }
L92:
	.dbline 717
; 	
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 718
;    	  }
	xjmp L91
L90:
	.dbline 719
;    else{
	.dbline 720
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 721
;    	  }
L91:
	.dbline 722
; 	 }
L82:
	.dbline 723
;    }
L75:
	.dbline 725
; 	
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L73:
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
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
	.dbline 733
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 736
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 738
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 739
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 741
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L95
X26:
	.dbline 741
	.dbline 742
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 743
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L97
X27:
	.dbline 743
	.dbline 744
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 745
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 746
; 	   }
L97:
	.dbline 747
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L99
X28:
	.dbline 748
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L99:
	.dbline 749
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L101
X29:
	.dbline 750
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L101:
	.dbline 751
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L103
X30:
	.dbline 752
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L103:
	.dbline 753
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L105
X31:
	.dbline 754
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L105:
	.dbline 755
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L107
X32:
	.dbline 756
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L107:
	.dbline 757
; 	}
L95:
	.dbline 759
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L109
X33:
	.dbline 759
	.dbline 760
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 761
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L111
X34:
	.dbline 761
	.dbline 762
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 763
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 764
; 	   }
	xjmp L112
L111:
	.dbline 765
; 	else{
	.dbline 766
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
	.dbline 768
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L112:
	.dbline 770
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 771
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 773
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X75
	xjmp L110
X75:
X35:
	.dbline 774
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 775
; 	}
	xjmp L110
L109:
	.dbline 777
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L116
X36:
	.dbline 777
	.dbline 778
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 779
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L118
X37:
	.dbline 779
	.dbline 780
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 781
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 782
; 	   }
	xjmp L119
L118:
	.dbline 783
; 	else{
	.dbline 784
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 786
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L119:
	.dbline 787
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 788
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 790
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X76
	xjmp L117
X76:
X38:
	.dbline 791
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 792
; 	}
	xjmp L117
L116:
	.dbline 793
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L124
X39:
	.dbline 793
	.dbline 794
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 795
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L126
X40:
	.dbline 795
	.dbline 796
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 797
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 798
; 	   }
	xjmp L127
L126:
	.dbline 799
; 	else{
	.dbline 800
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 802
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L127:
	.dbline 804
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 805
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 807
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X77
	xjmp L125
X77:
X41:
	.dbline 808
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 809
; 	}
	xjmp L125
L124:
	.dbline 810
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L132
X42:
	.dbline 810
	.dbline 811
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 812
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L134
X43:
	.dbline 812
	.dbline 813
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 814
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 815
; 	   }
	xjmp L135
L134:
	.dbline 816
; 	else{
	.dbline 817
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 819
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L135:
	.dbline 821
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 822
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 824
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X78
	xjmp L133
X78:
X44:
	.dbline 825
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 826
; 	}
	xjmp L133
L132:
	.dbline 827
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L140
X45:
	.dbline 827
	.dbline 828
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 829
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L142
X46:
	.dbline 829
	.dbline 830
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 831
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 832
; 	   }
	xjmp L143
L142:
	.dbline 833
; 	else{
	.dbline 834
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 836
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L143:
	.dbline 837
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 838
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 840
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X79
	xjmp L141
X79:
X47:
	.dbline 841
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 842
; 	}
	xjmp L141
L140:
	.dbline 843
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L148
X48:
	.dbline 843
	.dbline 844
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 845
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L150
X49:
	.dbline 845
	.dbline 846
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 847
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 848
; 	   }
	xjmp L151
L150:
	.dbline 849
; 	else{
	.dbline 850
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 852
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L151:
	.dbline 854
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 855
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 857
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X80
	xjmp L149
X80:
X50:
	.dbline 858
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 859
; 	}
	xjmp L149
L148:
	.dbline 860
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L156
X51:
	.dbline 860
	.dbline 861
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 862
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L158
X52:
	.dbline 863
; 	   NOP();
	nop
	xjmp L159
L158:
	.dbline 864
; 	else{
	.dbline 865
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 867
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L159:
	.dbline 869
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 870
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 871
; 	}
	xjmp L157
L156:
	.dbline 872
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L162
X53:
	.dbline 872
	.dbline 873
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 874
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L164
X54:
	.dbline 876
; 	   //CANRX(8);
; 	   NOP();
	nop
	xjmp L165
L164:
	.dbline 877
; 	else{
	.dbline 878
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 880
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L165:
	.dbline 882
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 883
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 885
; 	//CANTX(9);
; 	}
	xjmp L163
L162:
	.dbline 886
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L168
X55:
	.dbline 886
	.dbline 887
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 888
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L170
X56:
	.dbline 890
; 	   //CANRX(7);
; 	   NOP();	   
	nop
	xjmp L171
L170:
	.dbline 891
; 	else{
	.dbline 892
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 894
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L171:
	.dbline 895
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 896
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 898
; 	//CANTX(9);
; 	}
	xjmp L169
L168:
	.dbline 899
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L174
X57:
	.dbline 899
	.dbline 900
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 901
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L176
X58:
	.dbline 902
; 	   NOP();
	nop
	xjmp L177
L176:
	.dbline 903
; 	else{
	.dbline 904
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 906
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L177:
	.dbline 907
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 908
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 910
; 	//CANTX(9);
; 	}
	xjmp L175
L174:
	.dbline 911
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L180
X59:
	.dbline 911
	.dbline 912
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 913
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L182
X60:
	.dbline 914
; 	   NOP();
	nop
	xjmp L183
L182:
	.dbline 915
; 	else{
	.dbline 916
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 918
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L183:
	.dbline 919
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 920
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 922
; 	//CANTX(9);
; 	}
	xjmp L181
L180:
	.dbline 923
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L186
X61:
	.dbline 923
	.dbline 924
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 925
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L188
X62:
	.dbline 926
; 	   NOP();
	nop
	xjmp L189
L188:
	.dbline 927
; 	else{
	.dbline 928
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 930
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L189:
	.dbline 932
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 933
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 935
; 	//CANTX(9);
; 	}
	xjmp L187
L186:
	.dbline 936
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L192
X63:
	.dbline 936
	.dbline 937
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 938
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L194
X64:
	.dbline 939
; 	   NOP();
	nop
	xjmp L195
L194:
	.dbline 940
; 	else{
	.dbline 941
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 943
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L195:
	.dbline 945
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 946
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 948
; 	//CANTX(9);
; 	}
	xjmp L193
L192:
	.dbline 949
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L198
X65:
	.dbline 949
	.dbline 950
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 951
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L200
X66:
	.dbline 951
	.dbline 952
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 953
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 954
; 	   }
	xjmp L201
L200:
	.dbline 955
; 	else{
	.dbline 956
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 958
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L201:
	.dbline 960
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 961
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 963
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X81
	xjmp L199
X81:
X67:
	.dbline 964
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 966
; 	
; 	}
	xjmp L199
L198:
	.dbline 967
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L206
X68:
	.dbline 967
	.dbline 968
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 969
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L208
X69:
	.dbline 969
	.dbline 970
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 971
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 972
; 	   }
	xjmp L209
L208:
	.dbline 973
; 	else{
	.dbline 974
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 976
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L209:
	.dbline 978
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 979
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 981
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L207
X70:
	.dbline 982
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 983
; 	}
	xjmp L207
L206:
	.dbline 984
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L214
X71:
	.dbline 984
	.dbline 985
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 986
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L216
X72:
	.dbline 986
	.dbline 987
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 988
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 989
; 	   }
	xjmp L217
L216:
	.dbline 990
; 	else{
	.dbline 991
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 993
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L217:
	.dbline 995
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 996
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 998
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L219
X73:
	.dbline 999
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L219:
	.dbline 1000
; 	}
L214:
L207:
L199:
L193:
L187:
L181:
L175:
L169:
L163:
L157:
L149:
L141:
L133:
L125:
L117:
L110:
	.dbline 1002
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L221
X74:
	.dbline 1002
	.dbline 1005
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 1006
; 	}
L221:
	.dbline 1008
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L94:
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
	.dbline 1014
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 1015
;  unsigned char message_length = 0, broadcast_message = NO;
	.dbline 1015
	clr R20
	.dbline 1016
;  unsigned char i = 0;
	clr R22
	.dbline 1018
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R12,R24
	.dbline 1019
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
	.dbline 1021
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R12
	brne X89
	xjmp L225
X89:
X82:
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
	breq X90
	xjmp L225
X90:
X83:
	.dbline 1021
	.dbline 1023
;  //if ((message_length != 0) && ((MOb_buffer[MOB_identifier].destination_address == mod_address) || (MOb_buffer[MOB_identifier].destination_address == 0x3F))){
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 1025
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 1028
; 
; 	 	 
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 1030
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
	.dbline 1032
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
	.dbline 1033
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
	.dbline 1034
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
	.dbline 1035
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
	.dbline 1036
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
	.dbline 1038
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
	.dbline 1039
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
	.dbline 1041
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
	brne L235
X84:
	.dbline 1045
; //	 	destination_address = 0x00;
; 	 
; //	 if ((message_type < 0x2F) || (message_type > 0x7F))
; 	 	broadcast_message = YES;
	ldi R20,1
L235:
	.dbline 1047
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
	.dbline 1048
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
	.dbline 1049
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
	.dbline 1050
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L240
X85:
	.dbline 1051
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L241
L240:
	.dbline 1053
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L241:
	.dbline 1055
; 	  
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	xjmp L245
L242:
	.dbline 1055
	.dbline 1056
; 	   	  WDR();
	wdr
	.dbline 1057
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
	.dbline 1058
; 		  }
L243:
	.dbline 1055
	inc R22
L245:
	.dbline 1055
	cpi R22,8
	brlo L242
X86:
	.dbline 1059
; 	 for (i = 0; i < message_length; i++){
	clr R22
	xjmp L250
L247:
	.dbline 1059
	.dbline 1060
; 	   	  WDR();
	wdr
	.dbline 1061
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1062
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
	.dbline 1063
; 		  }
L248:
	.dbline 1059
	inc R22
L250:
	.dbline 1059
	cp R22,R12
	brlo L247
X87:
	.dbline 1065
; 	 
; 	 if (broadcast_message == NO)
	tst R20
	brne L252
X88:
	.dbline 1066
; 	 	DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	xjmp L226
L252:
	.dbline 1068
; 	 else
; 	    NOP();
	nop
	.dbline 1069
; 	 }
	xjmp L226
L225:
	.dbline 1071
;    else
;    	  NOP();
	nop
L226:
	.dbline -2
L223:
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
	.dbline 1085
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
	.dbline 1089
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L258
L255:
	.dbline 1089
	.dbline 1090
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
	.dbline 1091
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1092
; 	 }
L256:
	.dbline 1089
	subi R20,255  ; offset = 1
	sbci R21,255
L258:
	.dbline 1089
	cp R20,R18
	cpc R21,R19
	brlt L255
X91:
	.dbline 1093
;  return crc;
	movw R16,R10
	.dbline -2
L254:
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
	.dbline 1097
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1101
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L263
L260:
	.dbline 1101
	.dbline 1102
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
	.dbline 1103
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1104
; 	 }
L261:
	.dbline 1101
	subi R20,255  ; offset = 1
	sbci R21,255
L263:
	.dbline 1101
	cp R20,R18
	cpc R21,R19
	brlt L260
X92:
	.dbline 1105
;  return crc;
	movw R16,R10
	.dbline -2
L259:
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
	.dbline 1110
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1111
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1111
	clr R18
	xjmp L266
L265:
	.dbline 1112
;  while (i < 2){   //RX MObs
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
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1122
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
	.dbline 1123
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
	.dbline 1124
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
	.dbline 1125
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
	.dbline 1126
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
	.dbline 1127
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1128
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
	.dbline 1129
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
	.dbline 1135
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1136
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1137
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1138
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1140
;  	 
; 	 WDR();
	wdr
	.dbline 1143
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1144
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1146
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1147
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1149
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1150
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1152
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L278
L275:
	.dbline 1153
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L276:
	.dbline 1152
	inc R18
L278:
	.dbline 1152
	cpi R18,8
	brlo L275
X93:
	.dbline 1154
;  	 i++;
	inc R16
	.dbline 1155
; 	 }
L266:
	.dbline 1112
	cpi R16,2
	brsh X101
	xjmp L265
X101:
X94:
	xjmp L280
L279:
	.dbline 1158
;  
;  #ifdef TRANSMIT_MOB
;  while (i < 10){  //TX MObs
	.dbline 1159
;  	 WDR();
	wdr
	.dbline 1161
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1163
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1165
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1167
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
	.dbline 1168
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
	.dbline 1169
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
	.dbline 1170
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1171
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
	.dbline 1172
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
	.dbline 1173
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
	.dbline 1174
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1178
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
	.dbline 1181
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
	.dbline 1184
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
	.dbline 1187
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
	.dbline 1189
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1190
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1191
;  	 CANIDM2 = 0x00;
	sts 246,R2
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
	xjmp L297
L294:
	.dbline 1207
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L295:
	.dbline 1206
	inc R18
L297:
	.dbline 1206
	cpi R18,8
	brlo L294
X95:
	.dbline 1208
;      i++;
	inc R16
	.dbline 1209
;  	 }
L280:
	.dbline 1158
	cpi R16,10
	brsh X102
	xjmp L279
X102:
X96:
	xjmp L299
L298:
	.dbline 1212
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1213
;  	 WDR();
	wdr
	.dbline 1215
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1217
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1219
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1221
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
	.dbline 1222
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
	.dbline 1223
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
	.dbline 1225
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
	.dbline 1235
; 	  	  
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1236
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1237
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1238
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1240
; 	 	 
; 	 WDR();
	wdr
	.dbline 1243
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1244
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1246
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1247
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1249
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1250
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1252
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L311
L308:
	.dbline 1253
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L309:
	.dbline 1252
	inc R18
L311:
	.dbline 1252
	cpi R18,8
	brlo L308
X97:
	.dbline 1254
;      i++;
	inc R16
	.dbline 1255
;  	 }
L299:
	.dbline 1212
	cpi R16,14
	brsh X103
	xjmp L298
X103:
X98:
	xjmp L313
L312:
	.dbline 1257
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1258
;  	 WDR();
	wdr
	.dbline 1260
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1262
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1264
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1266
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
	.dbline 1267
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
	.dbline 1268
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
	.dbline 1270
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
	.dbline 1271
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1272
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1273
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
	.dbline 1274
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1277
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
	.dbline 1280
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1281
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1282
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1283
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1285
; 	 
; 	 WDR();
	wdr
	.dbline 1288
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1289
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1291
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1292
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1294
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1295
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1297
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L325
L322:
	.dbline 1298
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L323:
	.dbline 1297
	inc R18
L325:
	.dbline 1297
	cpi R18,8
	brlo L322
X99:
	.dbline 1299
;      i++;
	inc R16
	.dbline 1300
;  	 }
L313:
	.dbline 1257
	cpi R16,14
	brne X104
	xjmp L312
X104:
X100:
	.dbline -2
L264:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CAN_setup _CAN_setup fV
	.even
_CAN_setup::
	.dbline -1
	.dbline 1305
; 
; }
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 1306
;  CANinit();
	xcall _CANinit
	.dbline 1308
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1309
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L326:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 1313
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1316
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1317
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1320
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1321
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1323
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1326
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1328
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1330
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1334
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1337
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1338
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1340
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L327:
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
	.dbline 1347
;  
;  //timer0_init();
;  //timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1350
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
	.dbline 1351
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X107
	xjmp L329
X107:
X105:
	.dbline 1351
	.dbline 1353
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X108
	xjmp L331
X108:
X106:
	.dbline 1353
	.dbline 1354
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1355
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1357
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
	.dbline 1358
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
	.dbline 1360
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
	.dbline 1361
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
	.dbline 1363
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
	.dbline 1364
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
	.dbline 1365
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
	.dbline 1366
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
	.dbline 1367
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1368
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1370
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
	.dbline 1371
; 		}
	xjmp L330
L331:
	.dbline 1372
; 	else{
	.dbline 1373
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1374
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1376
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
	.dbline 1377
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
	.dbline 1378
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
	.dbline 1379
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
	.dbline 1380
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
	.dbline 1381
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
	.dbline 1382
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
	.dbline 1383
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
	.dbline 1384
; 		frames_transmitted++;
	inc R20
	.dbline 1386
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1388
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
	.dbline 1389
; 		}
	.dbline 1390
; 	}
	xjmp L330
L329:
	.dbline 1392
; 	
;  else{
	.dbline 1393
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1394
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
	.dbline 1396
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
	.dbline 1397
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
	.dbline 1398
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
	.dbline 1399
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
	.dbline 1400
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
	.dbline 1401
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
	.dbline 1402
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
	.dbline 1403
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
	.dbline 1404
;    frames_transmitted = 0;
	clr R20
	.dbline 1406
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
	.dbline 1407
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1409
;    //COM_ACTIVITY_LED_OFF;
;    }
L330:
	.dbline 1411
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L328:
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
	.dbline 1417
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1420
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
	.dbline 1421
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X111
	xjmp L379
X111:
X109:
	.dbline 1421
	.dbline 1422
;  	if (frames_transmitted == 0){
	tst R20
	breq X112
	xjmp L381
X112:
X110:
	.dbline 1422
	.dbline 1424
; 	   	//COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1425
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1427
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
	.dbline 1428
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
	.dbline 1430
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
	.dbline 1431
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
	.dbline 1433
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
	.dbline 1434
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
	.dbline 1435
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
	.dbline 1436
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
	.dbline 1437
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1438
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1440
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
	.dbline 1441
; 		}
	xjmp L380
L381:
	.dbline 1442
; 	else{
	.dbline 1443
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1444
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1446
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
	.dbline 1447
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
	.dbline 1448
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
	.dbline 1449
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
	.dbline 1450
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
	.dbline 1451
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
	.dbline 1452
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
	.dbline 1453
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
	.dbline 1454
; 		frames_transmitted++;
	inc R20
	.dbline 1456
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1458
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
	.dbline 1459
; 		}
	.dbline 1460
; 	}
	xjmp L380
L379:
	.dbline 1462
; 	
;  else{
	.dbline 1463
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1464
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
	.dbline 1466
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
	.dbline 1467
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
	.dbline 1468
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
	.dbline 1469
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
	.dbline 1470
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
	.dbline 1471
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
	.dbline 1472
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
	.dbline 1473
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
	.dbline 1474
;    frames_transmitted = 0;
	clr R20
	.dbline 1476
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
	.dbline 1477
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1479
;    //COM_ACTIVITY_LED_OFF;
;    }
L380:
	.dbline 1481
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L378:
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
	.dbline 1568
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
	.dbline 1569
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1570
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1570
	clr R12
	.dbline 1572
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L429
X113:
	.dbline 1572
	.dbline 1573
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1574
; 	}
	xjmp L430
L429:
	.dbline 1575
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
	breq X118
	xjmp L431
X118:
X114:
	.dbline 1575
	.dbline 1577
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X119
	xjmp L434
X119:
X115:
	.dbline 1577
	.dbline 1579
;  	 
; 	 WDR();
	wdr
	.dbline 1581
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
	.dbline 1582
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
	.dbline 1583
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
	.dbline 1584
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
	.dbline 1586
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
	.dbline 1587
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
	.dbline 1588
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
	.dbline 1591
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1593
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L445
L442:
	.dbline 1593
	.dbline 1594
; 	   	  WDR();
	wdr
	.dbline 1595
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
	.dbline 1596
; 	  	  }
L443:
	.dbline 1593
	inc R10
L445:
	.dbline 1593
	lds R2,_length
	cp R10,R2
	brlo L442
X116:
	.dbline 1599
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
	.dbline 1602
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
	.dbline 1605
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
	.dbline 1608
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
	.dbline 1613
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1614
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
	.dbline 1616
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1618
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1628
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
	rjmp L453
X117:
	.dbline 1628
	.dbline 1629
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1630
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
	.dbline 1631
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1632
; 	  	 }
L453:
	.dbline 1633
; 	  }
L434:
	.dbline 1634
; 	}
L431:
L430:
	.dbline -2
L428:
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
	.dbline 1638
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1642
;  unsigned char i;
;   
;  //else{ 
;   i = 2;
	ldi R20,2
	xjmp L458
L457:
	.dbline 1643
;   while (i < 10){
	.dbline 1644
; 	WDR();
	wdr
	.dbline 1646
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
	breq L460
X120:
	.dbline 1646
	.dbline 1647
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1648
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L463
X121:
	.dbline 1648
	.dbline 1649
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
	.dbline 1650
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1651
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L466
X122:
	.dbline 1651
	.dbline 1652
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1654
; 			 //completed_CAN_tx = YES;
; 			 }
L466:
	.dbline 1655
; 		  }
L463:
	.dbline 1656
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L468
X123:
	.dbline 1656
	.dbline 1657
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1658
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
	.dbline 1659
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1660
; 		  }
L468:
	.dbline 1661
; 	  }
L460:
	.dbline 1662
; 	i++;
	inc R20
	.dbline 1663
; 	}
L458:
	.dbline 1643
	cpi R20,10
	brsh X127
	xjmp L457
X127:
X124:
	.dbline 1665
;  
;   i = 2;
	ldi R20,2
	xjmp L472
L471:
	.dbline 1666
;   while(i < 10){
	.dbline 1667
;     WDR();
	wdr
	.dbline 1669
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
	brne L474
X125:
	.dbline 1669
	.dbline 1670
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1671
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1672
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1673
; 	  	  }
L474:
	.dbline 1675
; 	//   }
; 	i++;
	inc R20
	.dbline 1676
; 	}
L472:
	.dbline 1666
	cpi R20,10
	brlo L471
X126:
	.dbline -2
L456:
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
	.dbline 1681
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1682
;  unsigned char error = 0;
	clr R16
	.dbline 1685
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L478
X128:
	.dbline 1685
	.dbline 1686
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1688
; 	//CANSTMOB != BIT4;
; 	}
L478:
	.dbline 1689
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L480
X129:
	.dbline 1689
	.dbline 1690
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1692
; 	//CANSTMOB != BIT3;
; 	}
L480:
	.dbline 1693
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L482
X130:
	.dbline 1693
	.dbline 1694
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1696
; 	//CANSTMOB != BIT2;
; 	}
L482:
	.dbline 1697
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L484
X131:
	.dbline 1697
	.dbline 1698
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1700
; 	//CANSTMOB != BIT1;
; 	}
L484:
	.dbline 1701
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L486
X132:
	.dbline 1701
	.dbline 1702
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1704
; 	//CANSTMOB != BIT0;
; 	}
L486:
	.dbline 1706
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1707
;  if (error == 0)
	tst R16
	brne L488
X133:
	.dbline 1708
;  	NOP();
	nop
L488:
	.dbline 1710
; 	
;  return error;
	.dbline -2
L477:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1714
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1715
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L490:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1719
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1720
;  unsigned char i=0;
	.dbline 1722
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1723
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1724
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1725
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1726
;  i = 2;
	ldi R16,2
	xjmp L493
L492:
	.dbline 1727
;  while (i < 10){
	.dbline 1728
; 	WDR();
	wdr
	.dbline 1729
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
	.dbline 1730
; 	i++;
	inc R16
	.dbline 1731
; 	}
L493:
	.dbline 1727
	cpi R16,10
	brlo L492
X134:
	.dbline 1732
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L491:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1736
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1742
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  //PARAMETER_UPDATE();
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L497
X135:
	.dbline 1742
	.dbline 1744
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1745
; 	}
L497:
	.dbline 1747
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L499
X136:
	.dbline 1747
	.dbline 1748
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1751
; 		
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1752
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1754
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1755
; 	}		
L499:
	.dbline 1757
;  		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L501
X137:
	.dbline 1757
	xjmp L504
L503:
	.dbline 1759
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L504:
	.dbline 1758
	xjmp L503
L501:
	.dbline -2
L496:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\CAN-05.c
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
	.blkb 200
	.dbsym e dashboard_counter_buffer _dashboard_counter_buffer A[200:100]i
_canbus_status_buffer::
	.blkb 15
	.dbsym e canbus_status_buffer _canbus_status_buffer A[15:15]c
_message_test_buffer::
	.blkb 100
	.dbsym e message_test_buffer _message_test_buffer A[100:100]c
; 	}
; }
; 			
; 	
