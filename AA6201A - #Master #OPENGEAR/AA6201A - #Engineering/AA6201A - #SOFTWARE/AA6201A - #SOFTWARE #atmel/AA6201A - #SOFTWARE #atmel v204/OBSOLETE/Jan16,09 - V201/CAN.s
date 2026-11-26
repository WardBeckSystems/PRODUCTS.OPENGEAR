	.module CAN.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[100:100]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[100:100]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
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
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 131
; // CAN.C
; 
; //#include <iom128v.h>
; //#include <ioCAN128v.h>
; //#include <macros.h>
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
; #ifdef TIMER0_ENABLED
; unsigned char timer0_interrupt_occurred[NO_OF_TIMERS];
; #endif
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
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	.dbfunc e timer0_ovf_isr _timer0_ovf_isr fV
;           temp -> R16
;    timer_count -> R16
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
	.dbline 153
;  unsigned char temp;
;  unsigned char timer_count;
;  
;  WDR();
	wdr
	.dbline 159
;  #ifdef TIMER0_GENERATE_500HZ
;  TOGGLE_500HZ_PIN;
;  #endif
;  
;  #ifdef TIMER0_ENABLED
;  timer_count=0;
	clr R16
	xjmp L6
L5:
	.dbline 160
;  while(timer_count < NO_OF_TIMERS){
	.dbline 161
;  	timer0_interrupt_occurred[timer_count] = timer0_interrupt_occurred[timer_count] + 1;
	ldi R24,<_timer0_interrupt_occurred
	ldi R25,>_timer0_interrupt_occurred
	mov R2,R16
	clr R3
	add R2,R24
	adc R3,R25
	movw R30,R2
	ldd R24,z+0
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 162
; 	timer_count++;
	inc R16
	.dbline 163
; 	}
L6:
	.dbline 160
	cpi R16,2
	brlo L5
X0:
	.dbline 167
;  #endif
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X5
	xjmp L8
X5:
X1:
	.dbline 167
	.dbline 169
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R16,100
	.dbline 171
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
	.dbline 173
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R16
	brsh L10
X2:
	.dbline 174
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L11
L10:
	.dbline 176
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L11:
	.dbline 185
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
	brsh L12
X3:
	.dbline 185
	.dbline 186
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 187
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L13
X4:
	.dbline 188
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 189
; 	   }
	xjmp L13
L12:
	.dbline 190
; 	else{
	.dbline 191
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 192
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 193
; 		}
L13:
	.dbline 195
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 196
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 197
; 	}
	xjmp L9
L8:
	.dbline 199
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L9:
	.dbline 201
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
	.dbsym r timer_count 16 c
	.dbend
	.dbfunc e timer1_init _timer1_init fV
	.even
_timer1_init::
	.dbline -1
	.dbline 215
; }
; #define TX_ONE_SECOND		 10500
; //#define TX_THREE_SECONDS	 30000
; //#define TX_FIVE_SECONDS	 50000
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
	.dbline 216
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 220
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0xF4;
;  
;  TCNT1H = 0xD1; //setup
	ldi R24,209
	sts 133,R24
	.dbline 221
;  TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 223
;  
;  OCR1AH = 0x00;
	sts 137,R2
	.dbline 224
;  OCR1AL = 0x0C;
	ldi R24,12
	sts 136,R24
	.dbline 225
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 226
;  OCR1BL = 0x0C;
	sts 138,R24
	.dbline 227
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 228
;  OCR1CL = 0x0C;
	sts 140,R24
	.dbline 229
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 230
;  ICR1L  = 0x0C;
	sts 134,R24
	.dbline 231
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 232
;  TCCR1B = 0x03; //start Timer
	ldi R24,3
	sts 129,R24
	.dbline 233
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer1_ovf_isr
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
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
	.dbline 238
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 240
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 242
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 245
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L18
X6:
	.dbline 245
	.dbline 246
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 247
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 248
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 249
;  	if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L20
X7:
	.dbline 249
	.dbline 250
;    	   TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 251
;    	   TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 252
;    	   }
	xjmp L19
L20:
	.dbline 253
; 	else{
	.dbline 254
; 	   if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L22
X8:
	.dbline 254
	.dbline 255
;    	     TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 256
;    		 TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 257
;    		 }
	xjmp L19
L22:
	.dbline 258
; 	   else{
	.dbline 259
; 	     TCNT1H = 0xD1; //reload counter high value
	ldi R24,209
	sts 133,R24
	.dbline 260
;          TCNT1L = 0x20; //reload counter low value
	ldi R24,32
	sts 132,R24
	.dbline 261
;    	   	 } 
	.dbline 262
; 	   }
	.dbline 263
; 	}
	xjmp L19
L18:
	.dbline 264
;  else if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L24
X9:
	.dbline 264
	.dbline 266
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 267
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 268
;    if (tx_interrupt_counter > TX_ONE_SECOND){
	ldi R24,10500
	ldi R25,41
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L26
X10:
	.dbline 268
	.dbline 269
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 270
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 271
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 272
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 273
;    	  }
	xjmp L25
L26:
	.dbline 274
;    else{
	.dbline 275
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 276
;    	  }
	.dbline 277
; 	}
	xjmp L25
L24:
	.dbline 278
;  else{
	.dbline 285
;    //96 ms
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0x83; //reload counter low value
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0xF4; //reload counter low value
;    //96ms
;    TCNT1H = 0xD1; //reload counter high value
	ldi R24,209
	sts 133,R24
	.dbline 286
;    TCNT1L = 0x20; //reload counter low value
	ldi R24,32
	sts 132,R24
	.dbline 288
;    
;    if (tx_interrupt_counter > TX_FIVE_SECONDS){
	ldi R24,1
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L28
X11:
	.dbline 288
	.dbline 289
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 290
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 291
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 293
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 294
;    	  }
	xjmp L29
L28:
	.dbline 295
;    else{
	.dbline 296
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 297
;    	  }
L29:
	.dbline 298
;    }
L25:
L19:
	.dbline 300
; 	
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L17:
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
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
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
	.dbline 308
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 311
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 313
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 314
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 316
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L31
X12:
	.dbline 316
	.dbline 318
;  	//COM_ACTIVITY_LED_OFF;
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 319
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L33
X13:
	.dbline 319
	.dbline 320
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 321
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 322
; 	   }
L33:
	.dbline 323
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L35
X14:
	.dbline 324
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L35:
	.dbline 325
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L37
X15:
	.dbline 326
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L37:
	.dbline 327
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L39
X16:
	.dbline 328
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L39:
	.dbline 329
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L41
X17:
	.dbline 330
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L41:
	.dbline 331
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L43
X18:
	.dbline 332
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L43:
	.dbline 333
; 	}
L31:
	.dbline 335
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L45
X19:
	.dbline 335
	.dbline 336
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 337
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L47
X20:
	.dbline 337
	.dbline 338
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 339
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 340
; 	   }
	xjmp L48
L47:
	.dbline 341
; 	else{
	.dbline 342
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
	.dbline 344
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L48:
	.dbline 346
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 347
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 349
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X61
	xjmp L46
X61:
X21:
	.dbline 350
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 351
; 	}
	xjmp L46
L45:
	.dbline 353
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L52
X22:
	.dbline 353
	.dbline 354
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 355
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L54
X23:
	.dbline 355
	.dbline 356
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 357
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 358
; 	   }
	xjmp L55
L54:
	.dbline 359
; 	else{
	.dbline 360
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 362
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L55:
	.dbline 363
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 364
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 366
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X62
	xjmp L53
X62:
X24:
	.dbline 367
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 368
; 	}
	xjmp L53
L52:
	.dbline 369
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L60
X25:
	.dbline 369
	.dbline 370
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 371
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L62
X26:
	.dbline 371
	.dbline 372
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 373
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 374
; 	   }
	xjmp L63
L62:
	.dbline 375
; 	else{
	.dbline 376
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 378
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L63:
	.dbline 380
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 381
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 383
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X63
	xjmp L61
X63:
X27:
	.dbline 384
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 385
; 	}
	xjmp L61
L60:
	.dbline 386
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L68
X28:
	.dbline 386
	.dbline 387
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 388
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L70
X29:
	.dbline 388
	.dbline 389
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 390
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 391
; 	   }
	xjmp L71
L70:
	.dbline 392
; 	else{
	.dbline 393
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 395
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L71:
	.dbline 397
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 398
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 400
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X64
	xjmp L69
X64:
X30:
	.dbline 401
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 402
; 	}
	xjmp L69
L68:
	.dbline 403
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L76
X31:
	.dbline 403
	.dbline 404
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 405
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L78
X32:
	.dbline 405
	.dbline 406
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 407
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 408
; 	   }
	xjmp L79
L78:
	.dbline 409
; 	else{
	.dbline 410
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 412
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L79:
	.dbline 413
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 414
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 416
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X65
	xjmp L77
X65:
X33:
	.dbline 417
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 418
; 	}
	xjmp L77
L76:
	.dbline 419
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L84
X34:
	.dbline 419
	.dbline 420
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 421
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L86
X35:
	.dbline 421
	.dbline 422
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 423
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 424
; 	   }
	xjmp L87
L86:
	.dbline 425
; 	else{
	.dbline 426
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 428
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L87:
	.dbline 430
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 431
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 433
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X66
	xjmp L85
X66:
X36:
	.dbline 434
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 435
; 	}
	xjmp L85
L84:
	.dbline 436
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L92
X37:
	.dbline 436
	.dbline 437
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 438
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L94
X38:
	.dbline 439
; 	   NOP();
	nop
	xjmp L95
L94:
	.dbline 440
; 	else{
	.dbline 441
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 443
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L95:
	.dbline 445
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 446
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 447
; 	}
	xjmp L93
L92:
	.dbline 448
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L98
X39:
	.dbline 448
	.dbline 449
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 450
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L100
X40:
	.dbline 452
; 	   //CANRX(8);
; 	   NOP();
	nop
	xjmp L101
L100:
	.dbline 453
; 	else{
	.dbline 454
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 456
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L101:
	.dbline 458
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 459
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 461
; 	//CANTX(9);
; 	}
	xjmp L99
L98:
	.dbline 462
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L104
X41:
	.dbline 462
	.dbline 463
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 464
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L106
X42:
	.dbline 466
; 	   //CANRX(7);
; 	   NOP();	   
	nop
	xjmp L107
L106:
	.dbline 467
; 	else{
	.dbline 468
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 470
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L107:
	.dbline 471
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 472
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 474
; 	//CANTX(9);
; 	}
	xjmp L105
L104:
	.dbline 475
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L110
X43:
	.dbline 475
	.dbline 476
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 477
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L112
X44:
	.dbline 478
; 	   NOP();
	nop
	xjmp L113
L112:
	.dbline 479
; 	else{
	.dbline 480
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 482
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L113:
	.dbline 483
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 484
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 486
; 	//CANTX(9);
; 	}
	xjmp L111
L110:
	.dbline 487
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L116
X45:
	.dbline 487
	.dbline 488
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 489
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L118
X46:
	.dbline 490
; 	   NOP();
	nop
	xjmp L119
L118:
	.dbline 491
; 	else{
	.dbline 492
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 494
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L119:
	.dbline 495
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 496
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 498
; 	//CANTX(9);
; 	}
	xjmp L117
L116:
	.dbline 499
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L122
X47:
	.dbline 499
	.dbline 500
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 501
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L124
X48:
	.dbline 502
; 	   NOP();
	nop
	xjmp L125
L124:
	.dbline 503
; 	else{
	.dbline 504
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 506
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L125:
	.dbline 508
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 509
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 511
; 	//CANTX(9);
; 	}
	xjmp L123
L122:
	.dbline 512
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L128
X49:
	.dbline 512
	.dbline 513
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 514
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L130
X50:
	.dbline 515
; 	   NOP();
	nop
	xjmp L131
L130:
	.dbline 516
; 	else{
	.dbline 517
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 519
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L131:
	.dbline 521
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 522
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 524
; 	//CANTX(9);
; 	}
	xjmp L129
L128:
	.dbline 525
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L134
X51:
	.dbline 525
	.dbline 526
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 527
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L136
X52:
	.dbline 527
	.dbline 528
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 529
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 530
; 	   }
	xjmp L137
L136:
	.dbline 531
; 	else{
	.dbline 532
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 534
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L137:
	.dbline 536
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 537
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 539
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X67
	xjmp L135
X67:
X53:
	.dbline 540
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 542
; 	
; 	}
	xjmp L135
L134:
	.dbline 543
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L142
X54:
	.dbline 543
	.dbline 544
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 545
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L144
X55:
	.dbline 545
	.dbline 546
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 547
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 548
; 	   }
	xjmp L145
L144:
	.dbline 549
; 	else{
	.dbline 550
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 552
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L145:
	.dbline 554
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 555
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 557
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L143
X56:
	.dbline 558
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 559
; 	}
	xjmp L143
L142:
	.dbline 560
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L150
X57:
	.dbline 560
	.dbline 561
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 562
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L152
X58:
	.dbline 562
	.dbline 563
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 564
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 565
; 	   }
	xjmp L153
L152:
	.dbline 566
; 	else{
	.dbline 567
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 569
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L153:
	.dbline 571
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 572
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 574
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L155
X59:
	.dbline 575
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L155:
	.dbline 576
; 	}
L150:
L143:
L135:
L129:
L123:
L117:
L111:
L105:
L99:
L93:
L85:
L77:
L69:
L61:
L53:
L46:
	.dbline 578
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L157
X60:
	.dbline 578
	.dbline 581
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 582
; 	}
L157:
	.dbline 584
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L30:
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
	.dbline 590
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 591
;  unsigned char message_length = 0;
	clr R22
	.dbline 592
;  unsigned char i = 0;
	clr R20
	.dbline 594
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 595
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
	.dbline 597
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X74
	xjmp L161
X74:
X68:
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
	breq X75
	xjmp L161
X75:
X69:
	.dbline 597
	.dbline 598
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 600
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 604
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 607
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
	.dbline 609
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
	.dbline 610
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
	.dbline 611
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
	.dbline 612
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
	.dbline 613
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
	.dbline 615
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
	.dbline 616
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
	.dbline 618
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 619
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L171
X70:
	.dbline 620
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L172
L171:
	.dbline 622
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L172:
	.dbline 624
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
	.dbline 625
; 	 if (source_test_index < (sizeof(MOB_read_buffer)))
	lds R24,_source_test_index
	cpi R24,100
	brsh L174
X71:
	.dbline 626
; 	 	source_test_index++;
	subi R24,255    ; addi 1
	sts _source_test_index,R24
	xjmp L175
L174:
	.dbline 628
; 	 else
; 	 	 source_test_index = 0;
	clr R2
	sts _source_test_index,R2
L175:
	.dbline 630
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L179
L176:
	.dbline 630
	.dbline 631
; 	   	  WDR();
	wdr
	.dbline 632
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
	.dbline 633
; 		  }
L177:
	.dbline 630
	inc R20
L179:
	.dbline 630
	cpi R20,8
	brlo L176
X72:
	.dbline 634
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L184
L181:
	.dbline 634
	.dbline 635
; 	   	  WDR();
	wdr
	.dbline 636
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 637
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
	.dbline 638
; 		  }
L182:
	.dbline 634
	inc R20
L184:
	.dbline 634
	cp R20,R22
	brlo L181
X73:
	.dbline 640
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 641
; 	 }
L161:
	.dbline -2
L159:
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
	.dbline 654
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
	.dbline 658
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L190
L187:
	.dbline 658
	.dbline 659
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
	.dbline 660
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 661
; 	 }
L188:
	.dbline 658
	subi R20,255  ; offset = 1
	sbci R21,255
L190:
	.dbline 658
	cp R20,R18
	cpc R21,R19
	brlt L187
X76:
	.dbline 662
;  return crc;
	movw R16,R10
	.dbline -2
L186:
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
	.dbline 666
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 670
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L195
L192:
	.dbline 670
	.dbline 671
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
	.dbline 672
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 673
; 	 }
L193:
	.dbline 670
	subi R20,255  ; offset = 1
	sbci R21,255
L195:
	.dbline 670
	cp R20,R18
	cpc R21,R19
	brlt L192
X77:
	.dbline 674
;  return crc;
	movw R16,R10
	.dbline -2
L191:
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
	.dbline 679
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 680
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 680
	clr R18
	xjmp L198
L197:
	.dbline 681
;  while (i < 2){   //RX MObs
	.dbline 682
;  	 WDR();
	wdr
	.dbline 684
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 686
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 688
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 691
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
	.dbline 692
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
	.dbline 693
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
	.dbline 694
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
	.dbline 695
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
	.dbline 696
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 697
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
	.dbline 698
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 701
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
	.dbline 704
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 705
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 706
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 707
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 709
;  	 
; 	 WDR();
	wdr
	.dbline 712
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 713
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 715
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 716
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 718
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 719
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 721
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L210
L207:
	.dbline 722
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L208:
	.dbline 721
	inc R18
L210:
	.dbline 721
	cpi R18,8
	brlo L207
X78:
	.dbline 723
;  	 i++;
	inc R16
	.dbline 724
; 	 }
L198:
	.dbline 681
	cpi R16,2
	brsh X86
	xjmp L197
X86:
X79:
	xjmp L212
L211:
	.dbline 727
;  
;  #ifdef TRANSMIT_MOB
;  while (i < 10){  //TX MObs
	.dbline 728
;  	 WDR();
	wdr
	.dbline 730
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 732
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 734
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 736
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
	.dbline 737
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
	.dbline 738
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
	.dbline 739
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 740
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
	.dbline 741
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
	.dbline 742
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
	.dbline 743
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 747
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
	.dbline 750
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
	.dbline 753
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
	.dbline 756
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
	.dbline 758
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 759
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 760
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 761
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 763
; 	 
; 	 WDR();
	wdr
	.dbline 766
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 767
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 769
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 770
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 772
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 773
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 775
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L229
L226:
	.dbline 776
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L227:
	.dbline 775
	inc R18
L229:
	.dbline 775
	cpi R18,8
	brlo L226
X80:
	.dbline 777
;      i++;
	inc R16
	.dbline 778
;  	 }
L212:
	.dbline 727
	cpi R16,10
	brsh X87
	xjmp L211
X87:
X81:
	xjmp L231
L230:
	.dbline 781
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 782
;  	 WDR();
	wdr
	.dbline 784
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 786
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 788
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 790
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
	.dbline 791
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
	.dbline 792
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
	.dbline 793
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
	.dbline 794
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
	.dbline 795
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 796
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
	.dbline 797
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 800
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
	.dbline 804
; 	  	  
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 805
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 806
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 807
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 809
; 	 	 
; 	 WDR();
	wdr
	.dbline 812
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 813
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 815
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 816
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 818
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 819
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 821
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L243
L240:
	.dbline 822
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L241:
	.dbline 821
	inc R18
L243:
	.dbline 821
	cpi R18,8
	brlo L240
X82:
	.dbline 823
;      i++;
	inc R16
	.dbline 824
;  	 }
L231:
	.dbline 781
	cpi R16,14
	brsh X88
	xjmp L230
X88:
X83:
	xjmp L245
L244:
	.dbline 826
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 827
;  	 WDR();
	wdr
	.dbline 829
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 831
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 833
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 835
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
	.dbline 836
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
	.dbline 837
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
	.dbline 839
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
	.dbline 840
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 841
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 842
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
	.dbline 843
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 846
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
	.dbline 849
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 850
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 851
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 852
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 854
; 	 
; 	 WDR();
	wdr
	.dbline 857
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 858
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 860
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 861
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 863
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 864
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 866
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L257
L254:
	.dbline 867
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L255:
	.dbline 866
	inc R18
L257:
	.dbline 866
	cpi R18,8
	brlo L254
X84:
	.dbline 868
;      i++;
	inc R16
	.dbline 869
;  	 }
L245:
	.dbline 826
	cpi R16,14
	brne X89
	xjmp L244
X89:
X85:
	.dbline -2
L196:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CAN_setup _CAN_setup fV
	.even
_CAN_setup::
	.dbline -1
	.dbline 874
; 
; }
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 875
;  CANinit();
	xcall _CANinit
	.dbline 877
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 878
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L258:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 882
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 885
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 886
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 889
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 890
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 892
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 895
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 897
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 899
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 903
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 906
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 907
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 909
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L259:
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
	.dbline 916
;  
;  //timer0_init();
;  //timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 919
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
	.dbline 920
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X92
	xjmp L261
X92:
X90:
	.dbline 920
	.dbline 922
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X93
	xjmp L263
X93:
X91:
	.dbline 922
	.dbline 923
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 924
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 926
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
	.dbline 927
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
	.dbline 929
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
	.dbline 930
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
	.dbline 932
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
	.dbline 933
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
	.dbline 934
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
	.dbline 935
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
	.dbline 936
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 937
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 939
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
	.dbline 940
; 		}
	xjmp L262
L263:
	.dbline 941
; 	else{
	.dbline 942
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 943
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 945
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
	.dbline 946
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
	.dbline 947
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
	.dbline 948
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
	.dbline 949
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
	.dbline 950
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
	.dbline 951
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
	.dbline 952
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
	.dbline 953
; 		frames_transmitted++;
	inc R20
	.dbline 955
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 957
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
	.dbline 958
; 		}
	.dbline 959
; 	}
	xjmp L262
L261:
	.dbline 961
; 	
;  else{
	.dbline 962
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 963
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
	.dbline 965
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
	.dbline 966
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
	.dbline 967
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
	.dbline 968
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
	.dbline 969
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
	.dbline 970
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
	.dbline 971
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
	.dbline 972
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
	.dbline 973
;    frames_transmitted = 0;
	clr R20
	.dbline 975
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
	.dbline 976
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 978
; //   COM_ACTIVITY_LED_OFF;
;    }
L262:
	.dbline 980
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L260:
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
	.dbline 986
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 989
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
	.dbline 990
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X96
	xjmp L311
X96:
X94:
	.dbline 990
	.dbline 991
;  	if (frames_transmitted == 0){
	tst R20
	breq X97
	xjmp L313
X97:
X95:
	.dbline 991
	.dbline 993
; //	   	COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 994
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 996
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
	.dbline 997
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
	.dbline 999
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
	.dbline 1000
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
	.dbline 1002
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
	.dbline 1003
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
	.dbline 1004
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
	.dbline 1005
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
	.dbline 1006
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1007
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1009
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
	.dbline 1010
; 		}
	xjmp L312
L313:
	.dbline 1011
; 	else{
	.dbline 1012
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1013
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1015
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
	.dbline 1016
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
	.dbline 1017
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
	.dbline 1018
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
	.dbline 1019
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
	.dbline 1020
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
	.dbline 1021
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
	.dbline 1022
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
	.dbline 1023
; 		frames_transmitted++;
	inc R20
	.dbline 1025
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1027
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
	.dbline 1028
; 		}
	.dbline 1029
; 	}
	xjmp L312
L311:
	.dbline 1031
; 	
;  else{
	.dbline 1032
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1033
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
	.dbline 1035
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
	.dbline 1036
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
	.dbline 1037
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
	.dbline 1038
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
	.dbline 1039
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
	.dbline 1040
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
	.dbline 1041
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
	.dbline 1042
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
	.dbline 1043
;    frames_transmitted = 0;
	clr R20
	.dbline 1045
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
	.dbline 1046
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1048
; //   COM_ACTIVITY_LED_OFF;
;    }
L312:
	.dbline 1050
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L310:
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
	.dbline 1137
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
	.dbline 1138
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1139
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1139
	clr R12
	.dbline 1141
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L361
X98:
	.dbline 1141
	.dbline 1142
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1143
; 	}
	xjmp L362
L361:
	.dbline 1144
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
	breq X104
	xjmp L363
X104:
X99:
	.dbline 1144
	.dbline 1146
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X105
	xjmp L366
X105:
X100:
	.dbline 1146
	.dbline 1149
;  	// COM_ACTIVITY_LED_ON;
; 	 
; 	 WDR();
	wdr
	.dbline 1151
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
	.dbline 1152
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
	.dbline 1153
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
	.dbline 1154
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
	.dbline 1156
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
	.dbline 1157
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
	.dbline 1158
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
	.dbline 1161
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1163
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L377
L374:
	.dbline 1163
	.dbline 1164
; 	   	  WDR();
	wdr
	.dbline 1165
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
	.dbline 1166
; 	  	  }
L375:
	.dbline 1163
	inc R10
L377:
	.dbline 1163
	lds R2,_length
	cp R10,R2
	brlo L374
X101:
	.dbline 1169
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
	.dbline 1172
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
	.dbline 1175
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
	.dbline 1178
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
	.dbline 1183
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1184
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
	.dbline 1186
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1188
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1192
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
	.dbline 1193
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)))
	lds R24,_MOB_test_index
	cpi R24,100
	brsh L385
X102:
	.dbline 1194
; 	 	MOB_test_index++;
	subi R24,255    ; addi 1
	sts _MOB_test_index,R24
	xjmp L386
L385:
	.dbline 1196
; 	  else
; 	 	MOB_test_index = 0;
	clr R2
	sts _MOB_test_index,R2
L386:
	.dbline 1198
; 	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L387
X103:
	.dbline 1198
	.dbline 1199
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1200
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
	.dbline 1201
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1204
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L387:
	.dbline 1205
; 	  }
L366:
	.dbline 1206
; 	}
L363:
L362:
	.dbline -2
L360:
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
	.dbline 1210
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1214
;  unsigned char i;
;   
;  //else{ 
;   i = 2;
	ldi R20,2
	xjmp L392
L391:
	.dbline 1215
;   while (i < 10){
	.dbline 1216
; 	WDR();
	wdr
	.dbline 1218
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
	breq L394
X106:
	.dbline 1218
	.dbline 1219
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1220
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L397
X107:
	.dbline 1220
	.dbline 1221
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
	.dbline 1222
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1223
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L400
X108:
	.dbline 1223
	.dbline 1224
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1226
; 			 //completed_CAN_tx = YES;
; 			 }
L400:
	.dbline 1227
; 		  }
L397:
	.dbline 1228
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L402
X109:
	.dbline 1228
	.dbline 1229
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1230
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
	.dbline 1231
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1232
; 		  }
L402:
	.dbline 1233
; 	  }
L394:
	.dbline 1234
; 	i++;
	inc R20
	.dbline 1235
; 	}
L392:
	.dbline 1215
	cpi R20,10
	brsh X113
	xjmp L391
X113:
X110:
	.dbline 1237
;  
;   i = 2;
	ldi R20,2
	xjmp L406
L405:
	.dbline 1238
;   while(i < 10){
	.dbline 1239
;     WDR();
	wdr
	.dbline 1241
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
	brne L408
X111:
	.dbline 1241
	.dbline 1242
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1243
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1244
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1245
; 	  	  }
L408:
	.dbline 1247
; 	//   }
; 	i++;
	inc R20
	.dbline 1248
; 	}
L406:
	.dbline 1238
	cpi R20,10
	brlo L405
X112:
	.dbline -2
L390:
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
	.dbline 1253
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1254
;  unsigned char error = 0;
	clr R16
	.dbline 1257
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L412
X114:
	.dbline 1257
	.dbline 1258
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1260
; 	//CANSTMOB != BIT4;
; 	}
L412:
	.dbline 1261
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L414
X115:
	.dbline 1261
	.dbline 1262
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1264
; 	//CANSTMOB != BIT3;
; 	}
L414:
	.dbline 1265
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L416
X116:
	.dbline 1265
	.dbline 1266
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1268
; 	//CANSTMOB != BIT2;
; 	}
L416:
	.dbline 1269
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L418
X117:
	.dbline 1269
	.dbline 1270
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1272
; 	//CANSTMOB != BIT1;
; 	}
L418:
	.dbline 1273
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L420
X118:
	.dbline 1273
	.dbline 1274
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1276
; 	//CANSTMOB != BIT0;
; 	}
L420:
	.dbline 1278
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1279
;  if (error == 0)
	tst R16
	brne L422
X119:
	.dbline 1280
;  	NOP();
	nop
L422:
	.dbline 1282
; 	
;  return error;
	.dbline -2
L411:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1286
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1287
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L424:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1291
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1292
;  unsigned char i=0;
	.dbline 1294
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1295
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1296
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1297
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1298
;  i = 2;
	ldi R16,2
	xjmp L427
L426:
	.dbline 1299
;  while (i < 10){
	.dbline 1300
; 	WDR();
	wdr
	.dbline 1301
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
	.dbline 1302
; 	i++;
	inc R16
	.dbline 1303
; 	}
L427:
	.dbline 1299
	cpi R16,10
	brlo L426
X120:
	.dbline 1304
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L425:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1308
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1312
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 1314
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L431
X121:
	.dbline 1314
	.dbline 1316
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1317
; 	}
L431:
	.dbline 1319
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L433
X122:
	.dbline 1319
	.dbline 1320
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1323
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1324
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1326
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1327
; 	}			
L433:
	.dbline 1328
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L435
X123:
	.dbline 1328
	xjmp L438
L437:
	.dbline 1330
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L438:
	.dbline 1329
	xjmp L437
L435:
	.dbline -2
L430:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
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
_timer0_interrupt_occurred::
	.blkb 2
	.dbsym e timer0_interrupt_occurred _timer0_interrupt_occurred A[2:2]c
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
