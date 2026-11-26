	.module CAN.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[100:100]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[100:100]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e MOB_error _MOB_error c
_rx_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbsym e rx_pointer_index _rx_pointer_index c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 131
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
; MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index);
; unsigned char rx_pointer_index = 0;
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
	.dbline 132
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 133
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 134
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 135
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 136
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 137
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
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
	.dbline 149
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
	.dbline 152
;  unsigned char temp;
;  
;  WDR();
	wdr
	.dbline 155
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
	.dbline 155
	.dbline 157
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R16,100
	.dbline 159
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
	.dbline 161
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R16
	brsh L7
X1:
	.dbline 162
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L8
L7:
	.dbline 164
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L8:
	.dbline 173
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
	.dbline 173
	.dbline 174
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 175
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L10
X3:
	.dbline 176
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 177
; 	   }
	xjmp L10
L9:
	.dbline 178
; 	else{
	.dbline 179
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 180
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 181
; 		}
L10:
	.dbline 183
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 184
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 185
; 	}
	xjmp L6
L5:
	.dbline 187
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L6:
	.dbline 189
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
	.dbline 203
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
	.dbline 204
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 208
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0xF4;
;  
;  TCNT1H = 0xD1; //setup
	ldi R24,209
	sts 133,R24
	.dbline 209
;  TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 211
;  
;  OCR1AH = 0x00;
	sts 137,R2
	.dbline 212
;  OCR1AL = 0x0C;
	ldi R24,12
	sts 136,R24
	.dbline 213
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 214
;  OCR1BL = 0x0C;
	sts 138,R24
	.dbline 215
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 216
;  OCR1CL = 0x0C;
	sts 140,R24
	.dbline 217
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 218
;  ICR1L  = 0x0C;
	sts 134,R24
	.dbline 219
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 220
;  TCCR1B = 0x03; //start Timer
	ldi R24,3
	sts 129,R24
	.dbline 221
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer1_ovf_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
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
	.dbline 226
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 228
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 230
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 233
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L15
X5:
	.dbline 233
	.dbline 234
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 235
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 236
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 237
;  	if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L17
X6:
	.dbline 237
	.dbline 238
;    	   TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 239
;    	   TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 240
;    	   }
	xjmp L16
L17:
	.dbline 241
; 	else{
	.dbline 242
; 	   if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L19
X7:
	.dbline 242
	.dbline 243
;    	     TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 244
;    		 TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 245
;    		 }
	xjmp L16
L19:
	.dbline 246
; 	   else{
	.dbline 247
; 	     TCNT1H = 0xD1; //reload counter high value
	ldi R24,209
	sts 133,R24
	.dbline 248
;          TCNT1L = 0x20; //reload counter low value
	ldi R24,32
	sts 132,R24
	.dbline 249
;    	   	 } 
	.dbline 250
; 	   }
	.dbline 251
; 	}
	xjmp L16
L15:
	.dbline 252
;  else if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L21
X8:
	.dbline 252
	.dbline 254
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 255
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 256
;    if (tx_interrupt_counter > TX_ONE_SECOND){
	ldi R24,10500
	ldi R25,41
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L23
X9:
	.dbline 256
	.dbline 257
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 258
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 259
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 260
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 261
;    	  }
	xjmp L22
L23:
	.dbline 262
;    else{
	.dbline 263
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 264
;    	  }
	.dbline 265
; 	}
	xjmp L22
L21:
	.dbline 266
;  else{
	.dbline 273
;    //96 ms
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0x83; //reload counter low value
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0xF4; //reload counter low value
;    //96ms
;    TCNT1H = 0xD1; //reload counter high value
	ldi R24,209
	sts 133,R24
	.dbline 274
;    TCNT1L = 0x20; //reload counter low value
	ldi R24,32
	sts 132,R24
	.dbline 276
;    
;    if (tx_interrupt_counter > TX_FIVE_SECONDS){
	ldi R24,1
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L25
X10:
	.dbline 276
	.dbline 277
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 278
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 279
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 281
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 282
;    	  }
	xjmp L26
L25:
	.dbline 283
;    else{
	.dbline 284
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 285
;    	  }
L26:
	.dbline 286
;    }
L22:
L16:
	.dbline 288
; 	
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L14:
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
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
	.dbline 296
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 299
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 301
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 302
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 304
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L28
X11:
	.dbline 304
	.dbline 305
;  	COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 306
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 307
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L30
X12:
	.dbline 307
	.dbline 308
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 309
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 310
; 	   }
L30:
	.dbline 311
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L32
X13:
	.dbline 312
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L32:
	.dbline 313
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L34
X14:
	.dbline 314
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L34:
	.dbline 315
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L36
X15:
	.dbline 316
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L36:
	.dbline 317
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L38
X16:
	.dbline 318
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L38:
	.dbline 319
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L40
X17:
	.dbline 320
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L40:
	.dbline 321
; 	}
L28:
	.dbline 323
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L42
X18:
	.dbline 323
	.dbline 324
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 325
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L44
X19:
	.dbline 325
	.dbline 326
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 327
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 328
; 	   }
	xjmp L45
L44:
	.dbline 329
; 	else{
	.dbline 330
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
	.dbline 332
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L45:
	.dbline 334
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 335
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 337
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X60
	xjmp L43
X60:
X20:
	.dbline 338
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 339
; 	}
	xjmp L43
L42:
	.dbline 341
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L49
X21:
	.dbline 341
	.dbline 342
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 343
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L51
X22:
	.dbline 343
	.dbline 344
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 345
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 346
; 	   }
	xjmp L52
L51:
	.dbline 347
; 	else{
	.dbline 348
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 350
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L52:
	.dbline 351
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 352
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 354
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X61
	xjmp L50
X61:
X23:
	.dbline 355
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 356
; 	}
	xjmp L50
L49:
	.dbline 357
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L57
X24:
	.dbline 357
	.dbline 358
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 359
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L59
X25:
	.dbline 359
	.dbline 360
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 361
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 362
; 	   }
	xjmp L60
L59:
	.dbline 363
; 	else{
	.dbline 364
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 366
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L60:
	.dbline 368
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 369
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 371
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X62
	xjmp L58
X62:
X26:
	.dbline 372
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 373
; 	}
	xjmp L58
L57:
	.dbline 374
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L65
X27:
	.dbline 374
	.dbline 375
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 376
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L67
X28:
	.dbline 376
	.dbline 377
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 378
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 379
; 	   }
	xjmp L68
L67:
	.dbline 380
; 	else{
	.dbline 381
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 383
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L68:
	.dbline 385
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 386
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 388
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X63
	xjmp L66
X63:
X29:
	.dbline 389
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 390
; 	}
	xjmp L66
L65:
	.dbline 391
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L73
X30:
	.dbline 391
	.dbline 392
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 393
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L75
X31:
	.dbline 393
	.dbline 394
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 395
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 396
; 	   }
	xjmp L76
L75:
	.dbline 397
; 	else{
	.dbline 398
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 400
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L76:
	.dbline 401
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 402
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 404
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X64
	xjmp L74
X64:
X32:
	.dbline 405
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 406
; 	}
	xjmp L74
L73:
	.dbline 407
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L81
X33:
	.dbline 407
	.dbline 408
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 409
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L83
X34:
	.dbline 409
	.dbline 410
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 411
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 412
; 	   }
	xjmp L84
L83:
	.dbline 413
; 	else{
	.dbline 414
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 416
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L84:
	.dbline 418
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 419
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 421
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X65
	xjmp L82
X65:
X35:
	.dbline 422
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 423
; 	}
	xjmp L82
L81:
	.dbline 424
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L89
X36:
	.dbline 424
	.dbline 425
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 426
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L91
X37:
	.dbline 427
; 	   NOP();
	nop
	xjmp L92
L91:
	.dbline 428
; 	else{
	.dbline 429
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 431
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L92:
	.dbline 433
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 434
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 435
; 	}
	xjmp L90
L89:
	.dbline 436
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L95
X38:
	.dbline 436
	.dbline 437
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 438
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L97
X39:
	.dbline 440
; 	   //CANRX(8);
; 	   NOP();
	nop
	xjmp L98
L97:
	.dbline 441
; 	else{
	.dbline 442
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 444
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L98:
	.dbline 446
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 447
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 449
; 	//CANTX(9);
; 	}
	xjmp L96
L95:
	.dbline 450
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L101
X40:
	.dbline 450
	.dbline 451
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 452
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L103
X41:
	.dbline 454
; 	   //CANRX(7);
; 	   NOP();	   
	nop
	xjmp L104
L103:
	.dbline 455
; 	else{
	.dbline 456
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 458
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L104:
	.dbline 459
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 460
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 462
; 	//CANTX(9);
; 	}
	xjmp L102
L101:
	.dbline 463
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L107
X42:
	.dbline 463
	.dbline 464
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 465
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L109
X43:
	.dbline 466
; 	   NOP();
	nop
	xjmp L110
L109:
	.dbline 467
; 	else{
	.dbline 468
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 470
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L110:
	.dbline 471
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 472
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 474
; 	//CANTX(9);
; 	}
	xjmp L108
L107:
	.dbline 475
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L113
X44:
	.dbline 475
	.dbline 476
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 477
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L115
X45:
	.dbline 478
; 	   NOP();
	nop
	xjmp L116
L115:
	.dbline 479
; 	else{
	.dbline 480
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 482
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L116:
	.dbline 483
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 484
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 486
; 	//CANTX(9);
; 	}
	xjmp L114
L113:
	.dbline 487
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L119
X46:
	.dbline 487
	.dbline 488
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 489
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L121
X47:
	.dbline 490
; 	   NOP();
	nop
	xjmp L122
L121:
	.dbline 491
; 	else{
	.dbline 492
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 494
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L122:
	.dbline 496
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 497
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 499
; 	//CANTX(9);
; 	}
	xjmp L120
L119:
	.dbline 500
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L125
X48:
	.dbline 500
	.dbline 501
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 502
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L127
X49:
	.dbline 503
; 	   NOP();
	nop
	xjmp L128
L127:
	.dbline 504
; 	else{
	.dbline 505
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 507
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L128:
	.dbline 509
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 510
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 512
; 	//CANTX(9);
; 	}
	xjmp L126
L125:
	.dbline 513
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L131
X50:
	.dbline 513
	.dbline 514
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 515
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L133
X51:
	.dbline 515
	.dbline 516
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 517
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 518
; 	   }
	xjmp L134
L133:
	.dbline 519
; 	else{
	.dbline 520
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 522
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L134:
	.dbline 524
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 525
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 527
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X66
	xjmp L132
X66:
X52:
	.dbline 528
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 530
; 	
; 	}
	xjmp L132
L131:
	.dbline 531
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L139
X53:
	.dbline 531
	.dbline 532
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 533
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L141
X54:
	.dbline 533
	.dbline 534
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 535
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 536
; 	   }
	xjmp L142
L141:
	.dbline 537
; 	else{
	.dbline 538
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 540
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L142:
	.dbline 542
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 543
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 545
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L140
X55:
	.dbline 546
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 547
; 	}
	xjmp L140
L139:
	.dbline 548
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L147
X56:
	.dbline 548
	.dbline 549
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 550
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L149
X57:
	.dbline 550
	.dbline 551
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 552
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 553
; 	   }
	xjmp L150
L149:
	.dbline 554
; 	else{
	.dbline 555
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 557
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L150:
	.dbline 559
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 560
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 562
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L152
X58:
	.dbline 563
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L152:
	.dbline 564
; 	}
L147:
L140:
L132:
L126:
L120:
L114:
L108:
L102:
L96:
L90:
L82:
L74:
L66:
L58:
L50:
L43:
	.dbline 566
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L154
X59:
	.dbline 566
	.dbline 569
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 570
; 	}
L154:
	.dbline 572
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L27:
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
	.dbline 578
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 579
;  unsigned char message_length = 0;
	clr R22
	.dbline 580
;  unsigned char i = 0;
	clr R20
	.dbline 582
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 583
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
	.dbline 585
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X73
	xjmp L158
X73:
X67:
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
	breq X74
	xjmp L158
X74:
X68:
	.dbline 585
	.dbline 586
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 588
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 592
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 595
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
	.dbline 597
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
	.dbline 598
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
	.dbline 599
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
	.dbline 600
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
	.dbline 601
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
	.dbline 603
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
	.dbline 604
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
	.dbline 606
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 607
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L168
X69:
	.dbline 608
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L169
L168:
	.dbline 610
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L169:
	.dbline 612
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
	.dbline 613
; 	 if (source_test_index < (sizeof(MOB_read_buffer)))
	lds R24,_source_test_index
	cpi R24,100
	brsh L171
X70:
	.dbline 614
; 	 	source_test_index++;
	subi R24,255    ; addi 1
	sts _source_test_index,R24
	xjmp L172
L171:
	.dbline 616
; 	 else
; 	 	 source_test_index = 0;
	clr R2
	sts _source_test_index,R2
L172:
	.dbline 618
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L176
L173:
	.dbline 618
	.dbline 619
; 	   	  WDR();
	wdr
	.dbline 620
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
	.dbline 621
; 		  }
L174:
	.dbline 618
	inc R20
L176:
	.dbline 618
	cpi R20,8
	brlo L173
X71:
	.dbline 622
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L181
L178:
	.dbline 622
	.dbline 623
; 	   	  WDR();
	wdr
	.dbline 624
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 625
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
	.dbline 626
; 		  }
L179:
	.dbline 622
	inc R20
L181:
	.dbline 622
	cp R20,R22
	brlo L178
X72:
	.dbline 628
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 629
; 	 }
L158:
	.dbline -2
L156:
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
	.dbline 642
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
	.dbline 646
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L187
L184:
	.dbline 646
	.dbline 647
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
	.dbline 648
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 649
; 	 }
L185:
	.dbline 646
	subi R20,255  ; offset = 1
	sbci R21,255
L187:
	.dbline 646
	cp R20,R18
	cpc R21,R19
	brlt L184
X75:
	.dbline 650
;  return crc;
	movw R16,R10
	.dbline -2
L183:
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
	.dbline 654
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 658
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L192
L189:
	.dbline 658
	.dbline 659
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
	.dbline 660
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 661
; 	 }
L190:
	.dbline 658
	subi R20,255  ; offset = 1
	sbci R21,255
L192:
	.dbline 658
	cp R20,R18
	cpc R21,R19
	brlt L189
X76:
	.dbline 662
;  return crc;
	movw R16,R10
	.dbline -2
L188:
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
	.dbline 667
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 668
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 668
	clr R18
	xjmp L195
L194:
	.dbline 669
;  while (i < 2){   //RX MObs
	.dbline 670
;  	 WDR();
	wdr
	.dbline 672
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 674
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 676
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 679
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
	.dbline 680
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
	.dbline 681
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
	.dbline 682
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
	.dbline 683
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
	.dbline 684
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 685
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
	.dbline 686
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 689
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
	.dbline 692
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 693
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 694
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 695
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 697
;  	 
; 	 WDR();
	wdr
	.dbline 700
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 701
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 703
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 704
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 706
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 707
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 709
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L207
L204:
	.dbline 710
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L205:
	.dbline 709
	inc R18
L207:
	.dbline 709
	cpi R18,8
	brlo L204
X77:
	.dbline 711
;  	 i++;
	inc R16
	.dbline 712
; 	 }
L195:
	.dbline 669
	cpi R16,2
	brsh X85
	xjmp L194
X85:
X78:
	xjmp L209
L208:
	.dbline 715
;  
;  #ifdef TRANSMIT_MOB
;  while (i < 10){  //TX MObs
	.dbline 716
;  	 WDR();
	wdr
	.dbline 718
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 720
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 722
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 724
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
	.dbline 725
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
	.dbline 726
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
	.dbline 727
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 728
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
	.dbline 729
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
	.dbline 730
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
	.dbline 731
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 735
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
	.dbline 738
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
	.dbline 741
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
	.dbline 744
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
	.dbline 746
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 747
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 748
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 749
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 751
; 	 
; 	 WDR();
	wdr
	.dbline 754
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 755
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 757
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 758
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 760
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 761
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 763
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L226
L223:
	.dbline 764
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L224:
	.dbline 763
	inc R18
L226:
	.dbline 763
	cpi R18,8
	brlo L223
X79:
	.dbline 765
;      i++;
	inc R16
	.dbline 766
;  	 }
L209:
	.dbline 715
	cpi R16,10
	brsh X86
	xjmp L208
X86:
X80:
	xjmp L228
L227:
	.dbline 769
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 770
;  	 WDR();
	wdr
	.dbline 772
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 774
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 776
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 778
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
	.dbline 779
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
	.dbline 780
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
	.dbline 781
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
	.dbline 782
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
	.dbline 783
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 784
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
	.dbline 785
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 788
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
	.dbline 792
; 	  	  
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 793
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 794
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 795
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 797
; 	 	 
; 	 WDR();
	wdr
	.dbline 800
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 801
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 803
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 804
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 806
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 807
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 809
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L240
L237:
	.dbline 810
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L238:
	.dbline 809
	inc R18
L240:
	.dbline 809
	cpi R18,8
	brlo L237
X81:
	.dbline 811
;      i++;
	inc R16
	.dbline 812
;  	 }
L228:
	.dbline 769
	cpi R16,14
	brsh X87
	xjmp L227
X87:
X82:
	xjmp L242
L241:
	.dbline 814
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 815
;  	 WDR();
	wdr
	.dbline 817
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 819
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 821
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 823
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
	.dbline 824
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
	.dbline 825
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
	.dbline 827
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
	.dbline 828
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 829
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 830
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
	.dbline 831
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 834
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
	.dbline 837
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 838
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 839
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 840
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 842
; 	 
; 	 WDR();
	wdr
	.dbline 845
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 846
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 848
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 849
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 851
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 852
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 854
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L254
L251:
	.dbline 855
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L252:
	.dbline 854
	inc R18
L254:
	.dbline 854
	cpi R18,8
	brlo L251
X83:
	.dbline 856
;      i++;
	inc R16
	.dbline 857
;  	 }
L242:
	.dbline 814
	cpi R16,14
	brne X88
	xjmp L241
X88:
X84:
	.dbline -2
L193:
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
	.dbline 862
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 865
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 866
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 869
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 870
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 872
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 875
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 877
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 879
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 883
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 886
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 887
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 889
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 891
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 892
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L255:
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
	.dbline 896
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 899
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
	.dbline 900
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X91
	xjmp L257
X91:
X89:
	.dbline 900
	.dbline 901
;  	COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 902
; 	if (frames_transmitted == 0){
	tst R20
	breq X92
	xjmp L259
X92:
X90:
	.dbline 902
	.dbline 903
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 904
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 906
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
	.dbline 907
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
	.dbline 909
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
	.dbline 910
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
	.dbline 912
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
	.dbline 913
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
	.dbline 914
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
	.dbline 915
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
	.dbline 916
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 917
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 919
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
	.dbline 920
; 		}
	xjmp L258
L259:
	.dbline 921
; 	else{
	.dbline 922
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 923
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 925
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
	.dbline 926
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
	.dbline 927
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
	.dbline 928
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
	.dbline 929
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
	.dbline 930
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
	.dbline 931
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
	.dbline 932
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
	.dbline 933
; 		frames_transmitted++;
	inc R20
	.dbline 935
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 937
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
	.dbline 938
; 		}
	.dbline 939
; 	}
	xjmp L258
L257:
	.dbline 941
; 	
;  else{
	.dbline 942
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 943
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
	.dbline 945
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
	.dbline 946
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
	.dbline 947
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
	.dbline 948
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
	.dbline 949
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
	.dbline 950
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
	.dbline 951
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
	.dbline 952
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
	.dbline 953
;    frames_transmitted = 0;
	clr R20
	.dbline 955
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
	.dbline 956
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 957
;    COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 958
;    }
L258:
	.dbline 960
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L256:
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
	.dbline 966
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 969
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
	.dbline 970
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X95
	xjmp L307
X95:
X93:
	.dbline 970
	.dbline 971
;  	if (frames_transmitted == 0){
	tst R20
	breq X96
	xjmp L309
X96:
X94:
	.dbline 971
	.dbline 972
; 	   	COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 973
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 974
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 976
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
	.dbline 977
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
	.dbline 979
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
	.dbline 980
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
	.dbline 982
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
	.dbline 983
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
	.dbline 984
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
	.dbline 985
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
	.dbline 986
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 987
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 989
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
	.dbline 990
; 		}
	xjmp L308
L309:
	.dbline 991
; 	else{
	.dbline 992
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 993
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 995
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
	.dbline 996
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
	.dbline 997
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
	.dbline 998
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
	.dbline 999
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
	.dbline 1000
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
	.dbline 1001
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
	.dbline 1002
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
	.dbline 1003
; 		frames_transmitted++;
	inc R20
	.dbline 1005
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1007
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
	.dbline 1008
; 		}
	.dbline 1009
; 	}
	xjmp L308
L307:
	.dbline 1011
; 	
;  else{
	.dbline 1012
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1013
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
	.dbline 1015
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
	.dbline 1016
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
	.dbline 1017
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
	.dbline 1018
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
	.dbline 1019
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
	.dbline 1020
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
	.dbline 1021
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
	.dbline 1022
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
	.dbline 1023
;    frames_transmitted = 0;
	clr R20
	.dbline 1025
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
	.dbline 1026
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1027
;    COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1028
;    }
L308:
	.dbline 1030
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L306:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pc
	.dbsym r MessageTemp 16 pS[.1]
	.dbend
	.dbfunc e MultiFrameMessageReception _MultiFrameMessageReception fS[.1]
;      MOB_index -> R12,R13
;          flags -> R14
; message_buffer -> R22,R23
;    MessageTemp -> R20,R21
	.even
_MultiFrameMessageReception::
	xcall push_xgsetF0FC
	movw R20,R18
	movw R10,R16
	ldd R22,y+10
	ldd R23,y+11
	ldd R14,y+12
	ldd R12,y+14
	ldd R13,y+15
	.dbline -1
	.dbline 1036
; }
; 
; /**************************************************************/
; MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index)
; {
	.dbline 1037
;  	if (flags == 2){
	mov R24,R14
	cpi R24,2
	breq X100
	xjmp L358
X100:
X97:
	.dbline 1037
	.dbline 1038
; 	   	COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 1040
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
	.dbline 1041
; 		MessageTemp.length = (MessageTemp.length << 8);  
	mov R3,R2
	clr R2
	std z+1,R3
	std z+0,R2
	.dbline 1042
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
	.dbline 1044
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
	.dbline 1045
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
	.dbline 1046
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
	.dbline 1048
; 		// return code
; 		*(message_buffer+0+rx_pointer_index) = MOb_buffer[MOB_index].buffer[4];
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 1049
; 		*(message_buffer+1+rx_pointer_index) = MOb_buffer[MOB_index].buffer[5];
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1050
; 		*(message_buffer+2+rx_pointer_index) = MOb_buffer[MOB_index].buffer[6];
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1051
; 		*(message_buffer+3+rx_pointer_index) = MOb_buffer[MOB_index].buffer[7];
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1052
; 		rx_pointer_index = 4;
	ldi R24,4
	sts _rx_pointer_index,R24
	.dbline 1053
; 		}
	xjmp L359
L358:
	.dbline 1054
; 	else if (flags == 0){
	tst R14
	breq X101
	xjmp L375
X101:
X98:
	.dbline 1054
	.dbline 1055
; 	   	*(message_buffer+rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 1056
; 		*(message_buffer+rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+1,R2
	.dbline 1057
; 		*(message_buffer+rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+2,R2
	.dbline 1058
; 		*(message_buffer+rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+3,R2
	.dbline 1059
; 		*(message_buffer+rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+4,R2
	.dbline 1060
; 		*(message_buffer+rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+5,R2
	.dbline 1061
; 		*(message_buffer+rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+6,R2
	.dbline 1062
; 		*(message_buffer+rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+7,R2
	.dbline 1063
; 		rx_pointer_index = rx_pointer_index + 8;
	lds R24,_rx_pointer_index
	subi R24,248    ; addi 8
	sts _rx_pointer_index,R24
	.dbline 1064
; 		}
	xjmp L376
L375:
	.dbline 1065
;    else if (flags == 1){
	mov R24,R14
	cpi R24,1
	breq X102
	xjmp L392
X102:
X99:
	.dbline 1065
	.dbline 1066
;    		*(message_buffer+rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 1067
; 		*(message_buffer+rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+1,R2
	.dbline 1068
; 		*(message_buffer+rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+2,R2
	.dbline 1069
; 		*(message_buffer+rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+3,R2
	.dbline 1070
; 		*(message_buffer+rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+4,R2
	.dbline 1071
; 		*(message_buffer+rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+5,R2
	.dbline 1072
; 		*(message_buffer+rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+6,R2
	.dbline 1073
; 		*(message_buffer+rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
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
	lds R30,_rx_pointer_index
	clr R31
	add R30,R22
	adc R31,R23
	std z+7,R2
	.dbline 1074
; 		rx_pointer_index = 0;
	clr R2
	sts _rx_pointer_index,R2
	.dbline 1075
;    		COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1076
;    		}
L392:
L376:
L359:
	.dbline 1078
; 	  
;   return MessageTemp;
	ldi R16,4
	ldi R17,0
	st -y,R11
	st -y,R10
	st -y,R21
	st -y,R20
	xcall asgnblk
	.dbline -2
L356:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r MOB_index 12 i
	.dbsym r flags 14 c
	.dbsym r message_buffer 22 pc
	.dbsym r MessageTemp 20 pS[.1]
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
	.dbline 1165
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
	.dbline 1166
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1167
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1167
	clr R12
	.dbline 1169
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L410
X103:
	.dbline 1169
	.dbline 1170
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1171
; 	}
	xjmp L411
L410:
	.dbline 1172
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
	breq X109
	xjmp L412
X109:
X104:
	.dbline 1172
	.dbline 1174
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X110
	xjmp L415
X110:
X105:
	.dbline 1174
	.dbline 1177
;  	// COM_ACTIVITY_LED_ON;
; 	 
; 	 WDR();
	wdr
	.dbline 1179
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
	.dbline 1180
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
	.dbline 1181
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
	.dbline 1182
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
	.dbline 1184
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
	.dbline 1185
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
	.dbline 1186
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
	.dbline 1189
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1191
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L426
L423:
	.dbline 1191
	.dbline 1192
; 	   	  WDR();
	wdr
	.dbline 1193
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
	.dbline 1194
; 	  	  }
L424:
	.dbline 1191
	inc R10
L426:
	.dbline 1191
	lds R2,_length
	cp R10,R2
	brlo L423
X106:
	.dbline 1197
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
	.dbline 1200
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
	.dbline 1203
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
	.dbline 1206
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
	.dbline 1211
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1212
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
	.dbline 1214
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1216
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1220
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
	.dbline 1221
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)))
	lds R24,_MOB_test_index
	cpi R24,100
	brsh L434
X107:
	.dbline 1222
; 	 	MOB_test_index++;
	subi R24,255    ; addi 1
	sts _MOB_test_index,R24
	xjmp L435
L434:
	.dbline 1224
; 	  else
; 	 	MOB_test_index = 0;
	clr R2
	sts _MOB_test_index,R2
L435:
	.dbline 1226
; 	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L436
X108:
	.dbline 1226
	.dbline 1227
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1228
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
	.dbline 1229
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1232
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L436:
	.dbline 1233
; 	  }
L415:
	.dbline 1234
; 	}
L412:
L411:
	.dbline -2
L409:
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
	.dbline 1238
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1242
;  unsigned char i;
;   
;  //else{ 
;   i = 2;
	ldi R20,2
	xjmp L441
L440:
	.dbline 1243
;   while (i < 10){
	.dbline 1244
; 	WDR();
	wdr
	.dbline 1246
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
	breq L443
X111:
	.dbline 1246
	.dbline 1247
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1248
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L446
X112:
	.dbline 1248
	.dbline 1249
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
	.dbline 1250
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1251
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L449
X113:
	.dbline 1251
	.dbline 1252
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1254
; 			 //completed_CAN_tx = YES;
; 			 }
L449:
	.dbline 1255
; 		  }
L446:
	.dbline 1256
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L451
X114:
	.dbline 1256
	.dbline 1257
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1258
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
	.dbline 1259
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1260
; 		  }
L451:
	.dbline 1261
; 	  }
L443:
	.dbline 1262
; 	i++;
	inc R20
	.dbline 1263
; 	}
L441:
	.dbline 1243
	cpi R20,10
	brsh X118
	xjmp L440
X118:
X115:
	.dbline 1265
;  
;   i = 2;
	ldi R20,2
	xjmp L455
L454:
	.dbline 1266
;   while(i < 10){
	.dbline 1267
;     WDR();
	wdr
	.dbline 1269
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
	brne L457
X116:
	.dbline 1269
	.dbline 1270
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1271
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1272
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1273
; 	  	  }
L457:
	.dbline 1275
; 	//   }
; 	i++;
	inc R20
	.dbline 1276
; 	}
L455:
	.dbline 1266
	cpi R20,10
	brlo L454
X117:
	.dbline -2
L439:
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
	.dbline 1281
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1282
;  unsigned char error = 0;
	clr R16
	.dbline 1284
;  
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1285
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L461
X119:
	.dbline 1285
	.dbline 1286
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1288
; 	//CANSTMOB != BIT4;
; 	}
L461:
	.dbline 1289
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L463
X120:
	.dbline 1289
	.dbline 1290
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1292
; 	//CANSTMOB != BIT3;
; 	}
L463:
	.dbline 1293
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L465
X121:
	.dbline 1293
	.dbline 1294
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1296
; 	//CANSTMOB != BIT2;
; 	}
L465:
	.dbline 1297
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L467
X122:
	.dbline 1297
	.dbline 1298
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1300
; 	//CANSTMOB != BIT1;
; 	}
L467:
	.dbline 1301
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L469
X123:
	.dbline 1301
	.dbline 1302
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1304
; 	//CANSTMOB != BIT0;
; 	}
L469:
	.dbline 1306
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1307
;  if (error == 0)
	tst R16
	brne L471
X124:
	.dbline 1308
;  	NOP();
	nop
L471:
	.dbline 1310
; 	
;  return error;
	.dbline -2
L460:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1314
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1315
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L473:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1319
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1320
;  unsigned char i=0;
	.dbline 1322
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1323
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1324
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1325
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1326
;  i = 2;
	ldi R16,2
	xjmp L476
L475:
	.dbline 1327
;  while (i < 10){
	.dbline 1328
; 	WDR();
	wdr
	.dbline 1329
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
	.dbline 1330
; 	i++;
	inc R16
	.dbline 1331
; 	}
L476:
	.dbline 1327
	cpi R16,10
	brlo L475
X125:
	.dbline 1332
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L474:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1336
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1340
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 1342
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L480
X126:
	.dbline 1342
	.dbline 1344
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1345
; 	}
L480:
	.dbline 1347
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L482
X127:
	.dbline 1347
	.dbline 1348
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1351
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1352
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1354
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1355
; 	}			
L482:
	.dbline 1356
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L484
X128:
	.dbline 1356
	xjmp L487
L486:
	.dbline 1358
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L487:
	.dbline 1357
	xjmp L486
L484:
	.dbline -2
L479:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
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
