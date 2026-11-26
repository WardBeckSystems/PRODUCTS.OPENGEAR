	.module CAN-05.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.blkb 49
	.area idata
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[50:50]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.blkb 49
	.area idata
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[50:50]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e reboot_device _reboot_device c
_upgrade_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e upgrade_device _upgrade_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbfunc e getCANFileUploadType _getCANFileUploadType fc
	.even
_getCANFileUploadType::
	.dbline -1
	.dbline 153
; // CAN.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "Ross Video/process.h"
; #include "Ross Video/eeprom.h"
; #include "AlteraActiveSerialDriver/as.h"
; #include "Dashboard.h"
; #include "CAN.h"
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
; struct CANFILEUploadPage{
; 	   unsigned char message_type;
; 	   unsigned char revisionMajor;
; 	   unsigned char revisionMinor;
; 	   unsigned int index;
; 	   unsigned int length;		  // actual length
; 	   unsigned int rlength;	  // received length from header
; 	   unsigned int CRC;		  // actual calculated CRC
; 	   unsigned int rCRC;		  // received CRC from header
; 	   unsigned int rFileCRC;	  // received File CRC from header
; 	   unsigned int fileCRC;	  // actual calculated File CRC
; 	   unsigned int pageNumber;	  // actual pageNumber
; 	   unsigned int rPageNumber;  // calculated pageNumber
; 	   unsigned char rFileType;	  // received File Type from header
; 	   unsigned long rFileSize;	  // received File Size from header
; 	   unsigned char fileSizeRemainder;		  // the calulated number of bytes remaining on the last page
; 	   unsigned char buffer[260];
; 	   //unsigned int fileSizes[350];
; 	   //unsigned char testBuffer[256];
; 	   unsigned int pageCount;
; 	   unsigned char verifyOK;
; 	   unsigned char verifyCount;
; 	   unsigned char verifyFailure;
; 	   unsigned char compatibility;
; 	   } CANFileUploadPage;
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
; unsigned char upgrade_device = NO;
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
; unsigned char getCANFileUploadType(void){
	.dbline 154
; 		 return CANFileUploadPage.rFileType;
	lds R16,_CANFileUploadPage+21
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFileUploadBufferFileType _getFileUploadBufferFileType fc
	.even
_getFileUploadBufferFileType::
	.dbline -1
	.dbline 157
; }		 
; 
; unsigned char getFileUploadBufferFileType(void){
	.dbline 158
; 		 return CANFileUploadPage.buffer[1];
	lds R16,_CANFileUploadPage+27+1
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFileUploadBufferPageNumberMSB _getFileUploadBufferPageNumberMSB fc
	.even
_getFileUploadBufferPageNumberMSB::
	.dbline -1
	.dbline 161
; }		 
; 
; unsigned char getFileUploadBufferPageNumberMSB(void){
	.dbline 162
; 		 return CANFileUploadPage.buffer[2];
	lds R16,_CANFileUploadPage+27+2
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFileUploadBufferPageNumberLSB _getFileUploadBufferPageNumberLSB fc
	.even
_getFileUploadBufferPageNumberLSB::
	.dbline -1
	.dbline 165
; }		 
; 
; unsigned char getFileUploadBufferPageNumberLSB(void){
	.dbline 166
; 		 return CANFileUploadPage.buffer[3];
	lds R16,_CANFileUploadPage+27+3
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFileUploadBufferPageNumber _getFileUploadBufferPageNumber fi
	.even
_getFileUploadBufferPageNumber::
	.dbline -1
	.dbline 169
; }		 
; 
; unsigned int getFileUploadBufferPageNumber(void){
	.dbline 170
; 		 return CANFileUploadPage.pageNumber;
	lds R16,_CANFileUploadPage+17
	lds R17,_CANFileUploadPage+17+1
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCANFileUploadCompatibility _getCANFileUploadCompatibility fc
	.even
_getCANFileUploadCompatibility::
	.dbline -1
	.dbline 173
; }
; 
; unsigned char getCANFileUploadCompatibility(void){
	.dbline 174
; 		 return CANFileUploadPage.compatibility;
	lds R16,_CANFileUploadPage+292
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setFileUploadBufferPageNumber _setFileUploadBufferPageNumber fV
	.even
_setFileUploadBufferPageNumber::
	.dbline -1
	.dbline 177
; }
; 		 		 
; void setFileUploadBufferPageNumber(void){
	.dbline 178
; 		 CANFileUploadPage.pageNumber = CANFileUploadPage.buffer[2];
	lds R2,_CANFileUploadPage+27+2
	clr R3
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 179
; 		 CANFileUploadPage.pageNumber = CANFileUploadPage.pageNumber << 8;
	lds R2,_CANFileUploadPage+17
	lds R3,_CANFileUploadPage+17+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 180
; 		 CANFileUploadPage.pageNumber = CANFileUploadPage.pageNumber | CANFileUploadPage.buffer[3];
	lds R2,_CANFileUploadPage+27+3
	clr R3
	lds R4,_CANFileUploadPage+17
	lds R5,_CANFileUploadPage+17+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+17+1,R5
	sts _CANFileUploadPage+17,R4
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e checkCANUploadFileCRCOK _checkCANUploadFileCRCOK fc
	.even
_checkCANUploadFileCRCOK::
	.dbline -1
	.dbline 183
; }
; 
; unsigned char checkCANUploadFileCRCOK(void){
	.dbline 184
; 		 if (CANFileUploadPage.fileCRC == CANFileUploadPage.rFileCRC) 	return YES;
	lds R2,_CANFileUploadPage+13
	lds R3,_CANFileUploadPage+13+1
	lds R4,_CANFileUploadPage+15
	lds R5,_CANFileUploadPage+15+1
	cp R4,R2
	cpc R5,R3
	brne L30
X0:
	.dbline 184
	ldi R16,1
	xjmp L29
L30:
	.dbline 185
; 		 else return NO;
	clr R16
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e compareBuffers _compareBuffers fc
;         result -> <dead>
;              i -> R20,R21
;   bytesPerPage -> y+2
; alteraConfigData1 -> R18,R19
; alteraConfigData -> R16,R17
	.even
_compareBuffers::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 188
; }
; 
; unsigned char compareBuffers( char alteraConfigData[], char alteraConfigData1[], int bytesPerPage ){
	xjmp L36
L35:
	.dbline 193
; 
; 	unsigned char result;
; 	unsigned int i;
; 	
; 	while (i < bytesPerPage){
	.dbline 194
; 		  if (*(alteraConfigData+i) != *(alteraConfigData1+i))
	movw R30,R20
	add R30,R18
	adc R31,R19
	ldd R2,z+0
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R3,z+0
	cp R3,R2
	breq L38
X1:
	.dbline 195
; 	   	  	 return 0;
	clr R16
	xjmp L34
L38:
	.dbline 196
; 		  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 197
; 		  }	
L36:
	.dbline 193
	ldd R0,y+2
	ldd R1,y+3
	cp R20,R0
	cpc R21,R1
	brlo L35
X2:
	.dbline 199
; 	
; 	return 1;
	ldi R16,1
	.dbline -2
L34:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym l result 1 c
	.dbsym r i 20 i
	.dbsym l bytesPerPage 2 I
	.dbsym r alteraConfigData1 18 pc
	.dbsym r alteraConfigData 16 pc
	.dbend
	.dbfunc e setFPGASoftwareRevision _setFPGASoftwareRevision fV
;          minor -> y+4
;          major -> y+2
;          build -> R10
;         letter -> R12
	.even
_setFPGASoftwareRevision::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 202
; }
; 
; void setFPGASoftwareRevision( char letter, char build, char major, char minor){
	.dbline 203
; 	 eepromWriteByte(FPGA_LETTER, letter);
	mov R18,R12
	ldi R16,4080
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 204
; 	 eepromWriteByte(FPGA_BUILD, build);
	mov R18,R10
	ldi R16,4081
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 205
; 	 eepromWriteByte(FPGA_MAJOR, major);
	ldd R18,y+2
	ldi R16,4082
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 206
; 	 eepromWriteByte(FPGA_MINOR, minor);
	ldd R18,y+4
	ldi R16,4083
	ldi R17,15
	xcall _eepromWriteByte
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l minor 4 c
	.dbsym l major 2 c
	.dbsym r build 10 c
	.dbsym r letter 12 c
	.dbend
	.dbfunc e getFPGASoftwareRevisionMajor _getFPGASoftwareRevisionMajor fc
	.even
_getFPGASoftwareRevisionMajor::
	.dbline -1
	.dbline 209
; }
; 
; unsigned char getFPGASoftwareRevisionMajor(void){
	.dbline 210
; 	 return eepromReadByte(FPGA_MAJOR);
	ldi R16,4082
	ldi R17,15
	xcall _eepromReadByte
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFPGASoftwareRevisionMinor _getFPGASoftwareRevisionMinor fc
	.even
_getFPGASoftwareRevisionMinor::
	.dbline -1
	.dbline 213
; }
; 
; unsigned char getFPGASoftwareRevisionMinor(void){
	.dbline 214
; 	 return eepromReadByte(FPGA_MINOR);
	ldi R16,4083
	ldi R17,15
	xcall _eepromReadByte
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFPGASoftwareRevisionLetter _getFPGASoftwareRevisionLetter fc
	.even
_getFPGASoftwareRevisionLetter::
	.dbline -1
	.dbline 217
; }
; 
; unsigned char getFPGASoftwareRevisionLetter(void){
	.dbline 218
; 	 return eepromReadByte(FPGA_LETTER);
	ldi R16,4080
	ldi R17,15
	xcall _eepromReadByte
	.dbline -2
L43:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getFPGASoftwareRevisionBuild _getFPGASoftwareRevisionBuild fc
	.even
_getFPGASoftwareRevisionBuild::
	.dbline -1
	.dbline 221
; }
; 
; unsigned char getFPGASoftwareRevisionBuild(void){
	.dbline 222
; 	 return eepromReadByte(FPGA_BUILD);
	ldi R16,4081
	ldi R17,15
	xcall _eepromReadByte
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCANUploadVerifyFailure _getCANUploadVerifyFailure fc
	.even
_getCANUploadVerifyFailure::
	.dbline -1
	.dbline 225
; }
; 
; unsigned char getCANUploadVerifyFailure(void){
	.dbline 226
; 	 return CANFileUploadPage.verifyFailure;
	lds R16,_CANFileUploadPage+291
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e clearCANFileUploadHeader _clearCANFileUploadHeader fV
	.even
_clearCANFileUploadHeader::
	.dbline -1
	.dbline 229
; }
; 
; void clearCANFileUploadHeader(void){
	.dbline 230
;     CANFileUploadPage.message_type = 0;
	clr R2
	sts _CANFileUploadPage,R2
	.dbline 231
; 	CANFileUploadPage.index = 0;
	clr R3
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 232
; 	CANFileUploadPage.length = 0;		  // actual length
	sts _CANFileUploadPage+5+1,R3
	sts _CANFileUploadPage+5,R2
	.dbline 233
; 	CANFileUploadPage.rlength = 0;	  	  // received length from header
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 234
; 	CANFileUploadPage.CRC = 0;		  	  // actual calculated CRC
	sts _CANFileUploadPage+9+1,R3
	sts _CANFileUploadPage+9,R2
	.dbline 235
; 	CANFileUploadPage.rCRC = 0;		  	  // received CRC from header
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 236
; 	CANFileUploadPage.rFileCRC = 0;	  	  // received File CRC from header
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 237
; 	CANFileUploadPage.fileCRC = 0;	  	  // actual calculated File CRC
	sts _CANFileUploadPage+15+1,R3
	sts _CANFileUploadPage+15,R2
	.dbline 238
; 	CANFileUploadPage.pageNumber = 0;	  // actual pageNumber
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 239
; 	CANFileUploadPage.rPageNumber= 0;  	  // calculated pageNumber
	sts _CANFileUploadPage+19+1,R3
	sts _CANFileUploadPage+19,R2
	.dbline 240
; 	CANFileUploadPage.rFileType = 0;	  // received File Type from header
	sts _CANFileUploadPage+21,R2
	.dbline 241
; 	CANFileUploadPage.rFileSize = 0;	  // received File Size from header
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _CANFileUploadPage+22+1,R25
	sts _CANFileUploadPage+22,R24
	sts _CANFileUploadPage+22+2+1,R27
	sts _CANFileUploadPage+22+2,R26
	.dbline 242
; 	CANFileUploadPage.fileSizeRemainder = 0;		  // the calulated number of bytes remaining on the last page
	sts _CANFileUploadPage+26,R2
	.dbline 243
; 	CANFileUploadPage.verifyFailure = NO;
	sts _CANFileUploadPage+291,R2
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 257
; 	  
; }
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
	.dbline 258
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 259
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 260
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 261
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 262
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 263
;  TIMSK0 = BIT0; //enable timer0 overflow interrupt
	ldi R24,1
	sts 110,R24
	.dbline -2
L61:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _timer0_ovf_isr
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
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
	.dbline 275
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
	.dbline 282
;  unsigned char temp;
;  #ifdef TIMER0_GENERATE_500HZ
;  TOGGLE_500HZ_PIN;
;  #endif
;  //PORTG ^= BIT0;
;  #ifdef SDI_RESET_ENABLED
;  SD_RESET();
	xcall _SD_RESET
	.dbline 284
; 
;  if ((sdi_format != NO_LOCK) && (sd_audio_stable_counter == 0))
	lds R2,_sdi_format
	tst R2
	breq L63
X3:
	lds R2,_sd_audio_stable_counter
	lds R3,_sd_audio_stable_counter+1
	tst R2
	brne L63
	tst R3
	brne L63
X4:
	.dbline 285
;  	sd_audio_stable = YES;
	ldi R24,1
	sts _sd_audio_stable,R24
	xjmp L64
L63:
	.dbline 286
;  else{
	.dbline 287
;  	sd_audio_stable_counter--;
	lds R24,_sd_audio_stable_counter
	lds R25,_sd_audio_stable_counter+1
	sbiw R24,1
	sts _sd_audio_stable_counter+1,R25
	sts _sd_audio_stable_counter,R24
	.dbline 288
; 	sd_audio_stable = NO;
	clr R2
	sts _sd_audio_stable,R2
	.dbline 289
; 	}
L64:
	.dbline 292
;  #endif
;  
;  WDR();
	wdr
	.dbline 295
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X9
	xjmp L65
X9:
X5:
	.dbline 295
	.dbline 297
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R20,100
	.dbline 299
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
	.dbline 301
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R20
	brsh L67
X6:
	.dbline 302
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L68
L67:
	.dbline 304
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L68:
	.dbline 313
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
	brsh L69
X7:
	.dbline 313
	.dbline 314
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 315
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L70
X8:
	.dbline 316
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 317
; 	   }
	xjmp L70
L69:
	.dbline 318
; 	else{
	.dbline 319
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 320
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 321
; 		}
L70:
	.dbline 323
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 324
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 325
; 	}
	xjmp L66
L65:
	.dbline 327
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L66:
	.dbline 329
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
	ldi R24,131
	out 0x26,R24
	.dbline -2
L62:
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
	.dbline 343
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
	.dbline 344
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 348
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0x9C;
;  
;  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
	.dbline 350
;  
;  OCR1AH = 0x00;
	clr R2
	sts 137,R2
	.dbline 351
;  OCR1AL = 0x64;
	ldi R24,100
	sts 136,R24
	.dbline 352
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 353
;  OCR1BL = 0x64;
	sts 138,R24
	.dbline 354
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 355
;  OCR1CL = 0x64;
	sts 140,R24
	.dbline 356
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 357
;  ICR1L  = 0x64;
	sts 134,R24
	.dbline 358
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 359
;  TCCR1B = 0x02; //start Timer
	ldi R24,2
	sts 129,R24
	.dbline 360
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L73:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e STARTUP_TIME _STARTUP_TIME fV
	.area  func_lit(rom, con, rel)
L98:
	.word `L78
	.word `L79
	.word `L80
	.word `L81
	.word `L82
	.word `L83
	.word `L84
	.word `L85
	.word `L86
	.word `L87
	.word `L88
	.word `L89
	.word `L90
	.word `L91
	.word `L92
	.word `L93
	.word `L94
	.word `L95
	.word `L96
	.word `L97
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_STARTUP_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 364
; }
; /*********************************************************/
; void STARTUP_TIME(unsigned char address_of_slot)
; {
	.dbline 365
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X13
	xjmp L75
X13:
X10:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L75
X14:
X11:
	ldi R24,<L98
	ldi R25,>L98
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbline 365
L78:
	.dbline 367
;  	case 1:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 368
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 369
; 		break;
	xjmp L76
L79:
	.dbline 371
; 	case 2:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 372
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 373
; 		break;
	xjmp L76
L80:
	.dbline 375
; 	case 3:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 376
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 377
; 		break;
	xjmp L76
L81:
	.dbline 379
; 	case 4:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 380
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 381
; 		break;
	xjmp L76
L82:
	.dbline 383
; 	case 5:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 384
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 385
; 		break;
	xjmp L76
L83:
	.dbline 387
; 	case 6:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 388
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 389
; 		break;
	xjmp L76
L84:
	.dbline 391
; 	case 7:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 392
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 393
; 		break;
	xjmp L76
L85:
	.dbline 395
; 	case 8:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 396
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 397
; 		break;
	xjmp L76
L86:
	.dbline 399
; 	case 9:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 400
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 401
; 		break;
	xjmp L76
L87:
	.dbline 403
; 	case 10:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 404
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 405
; 		break;
	xjmp L76
L88:
	.dbline 407
; 	case 11:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 408
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 409
; 		break;
	xjmp L76
L89:
	.dbline 411
; 	case 12:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 412
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 413
; 		break;
	xjmp L76
L90:
	.dbline 415
; 	case 13:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 416
; 		TCNT1L = 0x20;
	sts 132,R24
	.dbline 417
; 		break;
	xjmp L76
L91:
	.dbline 419
; 	case 14:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 420
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 421
; 		break;
	xjmp L76
L92:
	.dbline 423
; 	case 15:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 424
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 425
; 		break;
	xjmp L76
L93:
	.dbline 427
; 	case 16:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 428
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 429
; 		break;
	xjmp L76
L94:
	.dbline 431
; 	case 17:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 432
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 433
; 		break;
	xjmp L76
L95:
	.dbline 435
; 	case 18:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 436
; 		TCNT1L = 0x70;
	sts 132,R24
	.dbline 437
; 		break;
	xjmp L76
L96:
	.dbline 439
; 	case 19:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 440
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 441
; 		break;
	xjmp L76
L97:
	.dbline 443
; 	case 20:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 444
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 445
; 		break;
	xjmp L76
L75:
	.dbline 447
; 	default:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 448
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 449
; 		}
L76:
	.dbline -2
L74:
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
	.dbline 454
; 
; }
; /*********************************************************/
; void HEARTBEAT_TIME(unsigned char address_of_slot)
; {
	.dbline 455
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L100
L100:
	.dbline 537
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
	.dbline 538
; 		TCNT1L = 0xC4;
	ldi R24,196
	sts 132,R24
	.dbline 539
; 		}
	.dbline -2
L99:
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
	.dbline 544
; 
; }
; /*********************************************************/
; void DASHBOARD_TIME(unsigned char address_of_slot)
; {
	.dbline 545
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L104
L104:
	.dbline 627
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
	.dbline 628
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 629
; 		}
	.dbline -2
L103:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r address_of_slot 16 c
	.dbend
	.dbfunc e REFRESH_TIME _REFRESH_TIME fV
	.area  func_lit(rom, con, rel)
L131:
	.word `L111
	.word `L112
	.word `L113
	.word `L114
	.word `L115
	.word `L116
	.word `L117
	.word `L118
	.word `L119
	.word `L120
	.word `L121
	.word `L122
	.word `L123
	.word `L124
	.word `L125
	.word `L126
	.word `L127
	.word `L128
	.word `L129
	.word `L130
	.area text(rom, con, rel)
; address_of_slot -> R16
	.even
_REFRESH_TIME::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 634
; 
; }
; /*********************************************************/
; void REFRESH_TIME(unsigned char address_of_slot)
; {
	.dbline 635
;  switch(address_of_slot){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X18
	xjmp L108
X18:
X15:
	ldi R24,20
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X19
	xjmp L108
X19:
X16:
	ldi R24,<L131
	ldi R25,>L131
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
X17:
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
	.dbline 635
L111:
	.dbline 637
;  	case 1:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 638
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 639
; 		break;
	xjmp L109
L112:
	.dbline 641
; 	case 2:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 642
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 643
; 		break;
	xjmp L109
L113:
	.dbline 645
; 	case 3:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 646
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 647
; 		break;
	xjmp L109
L114:
	.dbline 649
; 	case 4:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 650
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 651
; 		break;
	xjmp L109
L115:
	.dbline 653
; 	case 5:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 654
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 655
; 		break;
	xjmp L109
L116:
	.dbline 657
; 	case 6:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 658
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 659
; 		break;
	xjmp L109
L117:
	.dbline 661
; 	case 7:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 662
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 663
; 		break;
	xjmp L109
L118:
	.dbline 665
; 	case 8:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 666
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 667
; 		break;
	xjmp L109
L119:
	.dbline 669
; 	case 9:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 670
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 671
; 		break;
	xjmp L109
L120:
	.dbline 673
; 	case 10:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 674
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 675
; 		break;
	xjmp L109
L121:
	.dbline 677
; 	case 11:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 678
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 679
; 		break;
	xjmp L109
L122:
	.dbline 681
; 	case 12:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 682
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 683
; 		break;
	xjmp L109
L123:
	.dbline 685
; 	case 13:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 686
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 687
; 		break;
	xjmp L109
L124:
	.dbline 689
; 	case 14:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 690
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 691
; 		break;
	xjmp L109
L125:
	.dbline 693
; 	case 15:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 694
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 695
; 		break;
	xjmp L109
L126:
	.dbline 697
; 	case 16:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 698
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 699
; 		break;
	xjmp L109
L127:
	.dbline 701
; 	case 17:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 702
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 703
; 		break;
	xjmp L109
L128:
	.dbline 705
; 	case 18:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 706
; 		TCNT1L = 0x70;
	ldi R24,112
	sts 132,R24
	.dbline 707
; 		break;
	xjmp L109
L129:
	.dbline 709
; 	case 19:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 710
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 711
; 		break;
	xjmp L109
L130:
	.dbline 713
; 	case 20:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 714
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 715
; 		break;
	xjmp L109
L108:
	.dbline 717
; 	default:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 718
; 		TCNT1L = 0xF4;
	ldi R24,244
	sts 132,R24
	.dbline 719
; 		}
L109:
	.dbline -2
L107:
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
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
	.dbline 725
; 
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 731
;  //#ifdef GENERATE_500HZ
;  //TOGGLE_500HZ_PIN;
;  //#endif
;  
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 733
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 734
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 737
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L133
X20:
	.dbline 737
	.dbline 738
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 739
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 740
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 741
; 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 743
;  
; 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L135
X21:
	.dbline 743
	.dbline 744
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 745
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 746
; 	   }
L135:
	.dbline 748
; 	
;  	if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L139
X22:
	lds R24,_parameter_refresh
	cpi R24,9
	breq L137
X23:
L139:
	.dbline 748
	.dbline 751
;    	   //TCNT1H = 0xFF; //reload counter high value
;    	   //TCNT1L = 0xF4; //reload counter low value
; 	   REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 752
;    	   }
	xjmp L134
L137:
	.dbline 754
; 		 
; 	else{
	.dbline 763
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
	.dbline 765
; //   	   	 } 
; 	   }
	.dbline 766
; 	}
	xjmp L134
L133:
	.dbline 787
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
	.dbline 789
;    //96 ms
;    if (parameter_change == YES){
	lds R24,_parameter_change
	cpi R24,1
	brne L140
X24:
	.dbline 789
	.dbline 797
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
	.dbline 798
;  	  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 799
; 	  	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 800
; 	  	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 802
; 		
; 		if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L142
X25:
	.dbline 802
	.dbline 803
; 	  	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 804
; 	   	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 805
; 	   	   }
L142:
	.dbline 808
; 	
; 	  	// for 1 ms use below
;    	  	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 810
;    	   	
; 		if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L146
X26:
	lds R24,_parameter_refresh
	cpi R24,9
	breq L144
X27:
L146:
	.dbline 810
	.dbline 813
;    	   	   //TCNT1H = 0xFF; //reload counter high value
;    	   	   //TCNT1L = 0xF4; //reload counter low value
; 		   REFRESH_TIME(slot_address);	 
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 815
;    	   
;    	   	   }
	xjmp L141
L144:
	.dbline 816
; 		else{
	.dbline 819
; 	       //TCNT1H = 0xEE; //reload counter high value
;            //TCNT1L = 0x20; //reload counter low value
; 	   	   HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 820
; 		   }
	.dbline 821
; 		}
	xjmp L141
L140:
	.dbline 822
; 	else{
	.dbline 831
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
	breq L147
X28:
	.dbline 832
;    	  HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	xjmp L148
L147:
	.dbline 834
;    else
;    	  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
L148:
	.dbline 836
; 	  
;    if (tx_interrupt_counter > TX_FIVE_SECONDS){
	ldi R24,10
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L149
X29:
	.dbline 836
	.dbline 837
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 838
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 839
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 840
; 	  PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 842
;  
; 	  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L151
X30:
	.dbline 842
	.dbline 843
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 844
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 845
; 	   }
L151:
	.dbline 848
; 	
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 849
;    	  }
	xjmp L150
L149:
	.dbline 850
;    else{
	.dbline 851
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 852
;    	  }
L150:
	.dbline 853
; 	 }
L141:
	.dbline 854
;    }
L134:
	.dbline 856
; 	
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L132:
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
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
	.dbline 864
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 867
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 869
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 870
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 872
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L154
X31:
	.dbline 872
	.dbline 874
;  	//COM_ACTIVITY_LED_OFF;
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 875
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L156
X32:
	.dbline 875
	.dbline 876
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 877
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 878
; 	   }
L156:
	.dbline 879
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L158
X33:
	.dbline 880
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L158:
	.dbline 881
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L160
X34:
	.dbline 882
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L160:
	.dbline 883
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L162
X35:
	.dbline 884
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L162:
	.dbline 885
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L164
X36:
	.dbline 886
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L164:
	.dbline 887
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L166
X37:
	.dbline 888
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L166:
	.dbline 889
; 	}
L154:
	.dbline 891
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L168
X38:
	.dbline 891
	.dbline 892
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 893
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L170
X39:
	.dbline 893
	.dbline 894
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 895
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 896
; 	   }
	xjmp L171
L170:
	.dbline 897
; 	else{
	.dbline 898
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
	.dbline 900
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L171:
	.dbline 902
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 903
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 905
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X86
	xjmp L169
X86:
X40:
	.dbline 906
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 907
; 	}
	xjmp L169
L168:
	.dbline 909
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L175
X41:
	.dbline 909
	.dbline 910
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 911
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L177
X42:
	.dbline 911
	.dbline 912
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 913
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 914
; 	   }
	xjmp L178
L177:
	.dbline 915
; 	else{
	.dbline 916
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 918
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L178:
	.dbline 919
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 920
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 922
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X87
	xjmp L176
X87:
X43:
	.dbline 923
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 924
; 	}
	xjmp L176
L175:
	.dbline 925
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L183
X44:
	.dbline 925
	.dbline 926
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 927
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L185
X45:
	.dbline 927
	.dbline 928
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 929
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 930
; 	   }
	xjmp L186
L185:
	.dbline 931
; 	else{
	.dbline 932
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 934
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L186:
	.dbline 936
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 937
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 939
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X88
	xjmp L184
X88:
X46:
	.dbline 940
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 941
; 	}
	xjmp L184
L183:
	.dbline 942
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L191
X47:
	.dbline 942
	.dbline 943
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 944
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L193
X48:
	.dbline 944
	.dbline 945
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 946
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 947
; 	   }
	xjmp L194
L193:
	.dbline 948
; 	else{
	.dbline 949
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 951
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L194:
	.dbline 953
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 954
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 956
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X89
	xjmp L192
X89:
X49:
	.dbline 957
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 958
; 	}
	xjmp L192
L191:
	.dbline 959
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L199
X50:
	.dbline 959
	.dbline 960
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 961
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L201
X51:
	.dbline 961
	.dbline 962
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 963
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 964
; 	   }
	xjmp L202
L201:
	.dbline 965
; 	else{
	.dbline 966
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 968
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L202:
	.dbline 969
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 970
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 972
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X90
	xjmp L200
X90:
X52:
	.dbline 973
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 974
; 	}
	xjmp L200
L199:
	.dbline 975
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L207
X53:
	.dbline 975
	.dbline 976
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 977
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L209
X54:
	.dbline 977
	.dbline 978
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 979
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 980
; 	   }
	xjmp L210
L209:
	.dbline 981
; 	else{
	.dbline 982
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 984
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L210:
	.dbline 986
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 987
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 989
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X91
	xjmp L208
X91:
X55:
	.dbline 990
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 991
; 	}
	xjmp L208
L207:
	.dbline 992
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L215
X56:
	.dbline 992
	.dbline 993
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 994
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L217
X57:
	.dbline 994
	.dbline 995
; 	   CANRX(9);
	ldi R16,9
	xcall _CANRX
	.dbline 996
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 997
; 	   }
	xjmp L218
L217:
	.dbline 998
; 	else{
	.dbline 999
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 1001
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L218:
	.dbline 1003
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 1004
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1005
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X92
	xjmp L216
X92:
X58:
	.dbline 1006
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1007
; 	}
	xjmp L216
L215:
	.dbline 1008
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L223
X59:
	.dbline 1008
	.dbline 1009
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 1010
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L225
X60:
	.dbline 1010
	.dbline 1011
; 	   CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 1012
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1013
; 	   }
	xjmp L226
L225:
	.dbline 1014
; 	else{
	.dbline 1015
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 1017
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L226:
	.dbline 1019
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 1020
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1021
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X93
	xjmp L224
X93:
X61:
	.dbline 1022
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1023
; 	}
	xjmp L224
L223:
	.dbline 1024
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L231
X62:
	.dbline 1024
	.dbline 1025
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 1026
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L233
X63:
	.dbline 1026
	.dbline 1027
; 	   CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 1028
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1029
; 	   }	   
	xjmp L234
L233:
	.dbline 1030
; 	else{
	.dbline 1031
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 1033
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L234:
	.dbline 1034
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 1035
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1036
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X94
	xjmp L232
X94:
X64:
	.dbline 1037
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1038
; 	}
	xjmp L232
L231:
	.dbline 1039
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L239
X65:
	.dbline 1039
	.dbline 1040
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 1041
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L241
X66:
	.dbline 1041
	.dbline 1042
; 	   CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 1043
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1044
; 	   }
	xjmp L242
L241:
	.dbline 1045
; 	else{
	.dbline 1046
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 1048
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L242:
	.dbline 1049
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 1050
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1051
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X95
	xjmp L240
X95:
X67:
	.dbline 1052
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1053
; 	}
	xjmp L240
L239:
	.dbline 1054
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L247
X68:
	.dbline 1054
	.dbline 1055
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 1056
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L249
X69:
	.dbline 1056
	.dbline 1057
; 	   CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 1058
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1059
; 	   }
	xjmp L250
L249:
	.dbline 1060
; 	else{
	.dbline 1061
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 1063
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L250:
	.dbline 1064
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 1065
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1066
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X96
	xjmp L248
X96:
X70:
	.dbline 1067
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1068
; 	}
	xjmp L248
L247:
	.dbline 1069
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L255
X71:
	.dbline 1069
	.dbline 1070
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 1071
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L257
X72:
	.dbline 1072
; 	   CANRX(4);
	ldi R16,4
	xcall _CANRX
	xjmp L258
L257:
	.dbline 1074
; 	   
; 	else{
	.dbline 1075
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 1077
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L258:
	.dbline 1079
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 1080
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1082
; 	//CANTX(9);
; 	}
	xjmp L256
L255:
	.dbline 1083
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L261
X73:
	.dbline 1083
	.dbline 1084
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 1085
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L263
X74:
	.dbline 1085
	.dbline 1086
; 	   CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 1087
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1088
; 	   }
	xjmp L264
L263:
	.dbline 1089
; 	else{
	.dbline 1090
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 1092
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L264:
	.dbline 1094
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 1095
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1096
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X97
	xjmp L262
X97:
X75:
	.dbline 1097
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1098
; 	}
	xjmp L262
L261:
	.dbline 1099
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L269
X76:
	.dbline 1099
	.dbline 1100
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 1101
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L271
X77:
	.dbline 1101
	.dbline 1102
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 1103
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1104
; 	   }
	xjmp L272
L271:
	.dbline 1105
; 	else{
	.dbline 1106
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 1108
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L272:
	.dbline 1110
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 1111
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1113
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X98
	xjmp L270
X98:
X78:
	.dbline 1114
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1116
; 	
; 	}
	xjmp L270
L269:
	.dbline 1117
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L277
X79:
	.dbline 1117
	.dbline 1118
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 1119
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L279
X80:
	.dbline 1119
	.dbline 1120
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 1121
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1122
; 	   }
	xjmp L280
L279:
	.dbline 1123
; 	else{
	.dbline 1124
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 1126
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L280:
	.dbline 1128
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 1129
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1131
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L278
X81:
	.dbline 1132
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1133
; 	}
	xjmp L278
L277:
	.dbline 1134
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L285
X82:
	.dbline 1134
	.dbline 1135
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 1136
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L287
X83:
	.dbline 1136
	.dbline 1137
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 1138
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1139
; 	   }
	xjmp L288
L287:
	.dbline 1140
; 	else{
	.dbline 1141
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 1143
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L288:
	.dbline 1145
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 1146
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1148
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L290
X84:
	.dbline 1149
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L290:
	.dbline 1150
; 	}
L285:
L278:
L270:
L262:
L256:
L248:
L240:
L232:
L224:
L216:
L208:
L200:
L192:
L184:
L176:
L169:
	.dbline 1152
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L292
X85:
	.dbline 1152
	.dbline 1155
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 1156
; 	}
L292:
	.dbline 1158
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L153:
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
;           temp -> y+2
;      programOK -> R14
; broadcast_message -> R12
; message_length -> R10
;              i -> R22
; MOB_identifier -> R20
	.even
_CANRX::
	xcall push_xgsetF0FC
	mov R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 1166
;  
; }
; #define MOB_TX_BUFFER_LAST_FRAME 0
; #define MOB_TX_BUFFER_FIRST_FRAME 1
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 1167
;  unsigned char message_length = 0, broadcast_message = NO;
	.dbline 1167
	clr R12
	.dbline 1168
;  unsigned char i = 0;
	clr R22
	.dbline 1169
;  unsigned char programOK = YES, temp[2];
	clr R14
	inc R14
	.dbline 1171
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R10,R24
	.dbline 1172
;  MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 1174
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R10
	brne X142
	xjmp L296
X142:
X99:
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_mod_address
	cp R2,R3
	breq X143
	xjmp L296
X143:
X100:
	.dbline 1174
	.dbline 1175
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 1177
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 1180
; 
; 	 	 
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 1182
; 	  
; 	 MOb_buffer[MOB_identifier].length = message_length;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1184
; 	  
;   	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
	ldi R24,15
	mul R24,R20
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
	.dbline 1185
;   	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,241
	std z+0,R2
	.dbline 1186
;   	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 1187
;   	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	ldi R24,15
	mul R24,R20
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
	.dbline 1188
; 	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	ldi R24,15
	mul R24,R20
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
	.dbline 1190
; 	 	 
; 	 destination_address = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _destination_address,R2
	.dbline 1191
; 	 message_type = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _message_type,R2
	.dbline 1193
; 	 
; 	 if (MOb_buffer[MOB_identifier].destination_address == 0x3F)
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,63
	brne L306
X101:
	.dbline 1197
; //	 	destination_address = 0x00;
; 	 
; //	 if ((message_type < 0x2F) || (message_type > 0x7F))
; 	 	broadcast_message = YES;
	clr R12
	inc R12
L306:
	.dbline 1199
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
	.dbline 1200
; 	 MOB_read_buffer[message_index] = MOb_buffer[MOB_identifier].destination_address;
	ldi R24,15
	mul R24,R20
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
	.dbline 1201
; 	 MOB_test_buffer[message_index] = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R20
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
	.dbline 1202
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,50
	brsh L311
X102:
	.dbline 1203
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L312
L311:
	.dbline 1205
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L312:
	.dbline 1207
; 	  
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	xjmp L316
L313:
	.dbline 1207
	.dbline 1208
; 	   	  WDR();
	wdr
	.dbline 1209
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,15
	mul R24,R20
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
	.dbline 1210
; 		  }
L314:
	.dbline 1207
	inc R22
L316:
	.dbline 1207
	cpi R22,8
	brlo L313
X103:
	.dbline 1212
; 	  
; 	 if (MOb_buffer[MOB_identifier].message_type == CANMSG_START_UPGRADE){
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,64
	breq X144
	xjmp L318
X144:
X104:
	.dbline 1212
	.dbline 1213
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X145
	xjmp L321
X145:
X105:
	.dbline 1213
	.dbline 1214
; 	 	   CANFileUploadPage.message_type = CANMSG_START_UPGRADE;
	ldi R24,64
	sts _CANFileUploadPage,R24
	.dbline 1215
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L326
L323:
	.dbline 1215
	.dbline 1216
; 	   	   	  WDR();
	wdr
	.dbline 1217
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1218
; 		  	  if (i < 2) {
	cpi R22,2
	brsh L327
X106:
	.dbline 1218
	.dbline 1219
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 1220
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 1221
; 				 }
	xjmp L328
L327:
	.dbline 1222
; 			  else if (i < 4){
	cpi R22,4
	brsh L333
X107:
	.dbline 1222
	.dbline 1223
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 1224
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 1225
; 				 }
	xjmp L334
L333:
	.dbline 1226
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+27-4
	ldi R25,>_CANFileUploadPage+27-4
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L334:
L328:
	.dbline 1227
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1230
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L324:
	.dbline 1215
	inc R22
L326:
	.dbline 1215
	cp R22,R10
	brsh X146
	xjmp L323
X146:
X108:
	.dbline 1231
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L319
L321:
	.dbline 1231
	tst R20
	breq X147
	xjmp L342
X147:
X109:
	.dbline 1231
	.dbline 1232
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L347
L344:
	.dbline 1232
	.dbline 1233
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1234
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1235
; 		  	  		   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1236
; 			  		   }
L345:
	.dbline 1232
	inc R22
L347:
	.dbline 1232
	cp R22,R10
	brlo L344
X110:
	.dbline 1238
; 		  			
; 					CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	mov R2,R10
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 1239
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 1240
; 					CANFileUploadPage.rFileType = CANFileUploadPage.buffer[16];
	lds R2,_CANFileUploadPage+27+16
	sts _CANFileUploadPage+21,R2
	.dbline 1241
; 					if (CANFileUploadPage.rFileType == 1){
	mov R24,R2
	cpi R24,1
	breq X148
	xjmp L356
X148:
X111:
	.dbline 1241
	.dbline 1242
; 					   CANFileUploadPage.compatibility = YES;
	ldi R24,1
	sts _CANFileUploadPage+292,R24
	.dbline 1245
; 					   //temp[0] = getFPGASoftwareRevisionBuild();
; 					   //temp[1] = (getFPGASoftwareRevisionMajor() << 4) | (getFPGASoftwareRevisionMinor());
; 					   temp[0] = SOFTWARE_BUILD;
	ldi R24,2
	std y+2,R24
	.dbline 1246
; 					   temp[1] = SOFTWARE_MAJOR;
	clr R2
	std y+3,R2
	.dbline 1247
; 					   temp[1] = temp[1] << 4;
	mov R24,R2
	andi R24,#0x0F
	swap R24
	std y+3,R24
	.dbline 1248
; 					   temp[1] = temp[1] | SOFTWARE_VERSION;
	ori R24,6
	std y+3,R24
	.dbline 1249
; 					   for (i = 0; i < 2; i++){
	clr R22
	xjmp L368
L365:
	.dbline 1249
	.dbline 1250
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 1251
; 		  	  		   	   if (temp[i] < CANFileUploadPage.buffer[20+i])
	ldi R24,<_CANFileUploadPage+27+20
	ldi R25,>_CANFileUploadPage+27+20
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R28
	adiw R24,2
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	brsh L369
X112:
	.dbline 1252
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L369:
	.dbline 1253
; 					   }
L366:
	.dbline 1249
	inc R22
L368:
	.dbline 1249
	cpi R22,2
	brlo L365
X113:
	.dbline 1255
; 		  			
; 					   for (i = 0; i < 2; i++){
	clr R22
	xjmp L377
L374:
	.dbline 1255
	.dbline 1256
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 1257
; 		  	  		   	   if (temp[i] > CANFileUploadPage.buffer[22+i])
	ldi R24,<_CANFileUploadPage+27+22
	ldi R25,>_CANFileUploadPage+27+22
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R24,R28
	adiw R24,2
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R4,z+0
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L378
X114:
	.dbline 1258
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L378:
	.dbline 1259
; 					   }
L375:
	.dbline 1255
	inc R22
L377:
	.dbline 1255
	cpi R22,2
	brlo L374
X115:
	.dbline 1261
; 		  			
; 					   for (i = 0; i < 16; i++){
	clr R22
	xjmp L386
L383:
	.dbline 1261
	.dbline 1262
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 1263
; 		  	  		   	   if (productName[i] != CANFileUploadPage.buffer[i])
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_productName
	ldi R25,>_productName
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L387
X116:
	.dbline 1264
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L387:
	.dbline 1265
; 					   }
L384:
	.dbline 1261
	inc R22
L386:
	.dbline 1261
	cpi R22,16
	brlo L383
X117:
	.dbline 1266
; 		  			}
L356:
	.dbline 1268
; 					
; 					CANFileUploadPage.revisionMajor = CANFileUploadPage.buffer[18];
	lds R2,_CANFileUploadPage+27+18
	sts _CANFileUploadPage+1,R2
	.dbline 1269
; 					CANFileUploadPage.revisionMinor = CANFileUploadPage.buffer[19];
	lds R2,_CANFileUploadPage+27+19
	sts _CANFileUploadPage+2,R2
	.dbline 1271
; 					
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.buffer[28];
	lds R2,_CANFileUploadPage+27+28
	clr R3
	clr R4
	clr R5
	sts _CANFileUploadPage+22+1,R3
	sts _CANFileUploadPage+22,R2
	sts _CANFileUploadPage+22+2+1,R5
	sts _CANFileUploadPage+22+2,R4
	.dbline 1273
; 					
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize << 8;
	ldi R24,8
	ldi R25,0
	lds R18,_CANFileUploadPage+22+2
	lds R19,_CANFileUploadPage+22+2+1
	lds R16,_CANFileUploadPage+22
	lds R17,_CANFileUploadPage+22+1
	st -y,R24
	xcall lsl32
	sts _CANFileUploadPage+22+1,R17
	sts _CANFileUploadPage+22,R16
	sts _CANFileUploadPage+22+2+1,R19
	sts _CANFileUploadPage+22+2,R18
	.dbline 1274
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize | CANFileUploadPage.buffer[29];
	lds R2,_CANFileUploadPage+27+29
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _CANFileUploadPage+22+1,R7
	sts _CANFileUploadPage+22,R6
	sts _CANFileUploadPage+22+2+1,R9
	sts _CANFileUploadPage+22+2,R8
	.dbline 1275
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize << 8;
	ldi R24,8
	ldi R25,0
	movw R16,R6
	movw R18,R8
	st -y,R24
	xcall lsl32
	sts _CANFileUploadPage+22+1,R17
	sts _CANFileUploadPage+22,R16
	sts _CANFileUploadPage+22+2+1,R19
	sts _CANFileUploadPage+22+2,R18
	.dbline 1276
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize | CANFileUploadPage.buffer[30];
	lds R2,_CANFileUploadPage+27+30
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _CANFileUploadPage+22+1,R7
	sts _CANFileUploadPage+22,R6
	sts _CANFileUploadPage+22+2+1,R9
	sts _CANFileUploadPage+22+2,R8
	.dbline 1277
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize << 8;
	ldi R24,8
	ldi R25,0
	movw R16,R6
	movw R18,R8
	st -y,R24
	xcall lsl32
	sts _CANFileUploadPage+22+1,R17
	sts _CANFileUploadPage+22,R16
	sts _CANFileUploadPage+22+2+1,R19
	sts _CANFileUploadPage+22+2,R18
	.dbline 1278
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize | CANFileUploadPage.buffer[31];
	lds R2,_CANFileUploadPage+27+31
	clr R3
	clr R4
	clr R5
	movw R6,R16
	movw R8,R18
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	sts _CANFileUploadPage+22+1,R7
	sts _CANFileUploadPage+22,R6
	sts _CANFileUploadPage+22+2+1,R9
	sts _CANFileUploadPage+22+2,R8
	.dbline 1280
; 					
; 					CANFileUploadPage.rPageNumber = CANFileUploadPage.rFileSize / 256;
	ldi R24,8
	ldi R25,0
	movw R16,R6
	movw R18,R8
	st -y,R24
	xcall lsr32
	sts _CANFileUploadPage+19+1,R17
	sts _CANFileUploadPage+19,R16
	.dbline 1281
; 					CANFileUploadPage.fileSizeRemainder = CANFileUploadPage.rFileSize - (CANFileUploadPage.rPageNumber*256);
	movw R18,R16
	ldi R16,256
	ldi R17,1
	xcall empy16s
	movw R2,R16
	clr R4
	clr R5
	lds R8,_CANFileUploadPage+22+2
	lds R9,_CANFileUploadPage+22+2+1
	lds R6,_CANFileUploadPage+22
	lds R7,_CANFileUploadPage+22+1
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	sts _CANFileUploadPage+26,R6
	.dbline 1283
; 					
; 		  			CANFileUploadPage.rFileCRC = CANFileUploadPage.buffer[36];
	lds R2,_CANFileUploadPage+27+36
	clr R3
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 1284
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC << 8;
	lds R2,_CANFileUploadPage+13
	lds R3,_CANFileUploadPage+13+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 1285
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC | CANFileUploadPage.buffer[37];
	lds R2,_CANFileUploadPage+27+37
	clr R3
	lds R4,_CANFileUploadPage+13
	lds R5,_CANFileUploadPage+13+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+13+1,R5
	sts _CANFileUploadPage+13,R4
	.dbline 1287
; 					
;   		 			CANFileUploadPage.CRC = getMessageCrc1(CANFileUploadPage.buffer, CANFileUploadPage.rlength, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+7
	lds R19,_CANFileUploadPage+7+1
	ldi R16,<_CANFileUploadPage+27
	ldi R17,>_CANFileUploadPage+27
	xcall _getMessageCrc1
	sts _CANFileUploadPage+9+1,R17
	sts _CANFileUploadPage+9,R16
	.dbline 1288
;   		 			if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	brne L435
X118:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	cp R16,R2
	cpc R17,R3
	brne L435
X119:
	.dbline 1289
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
L435:
	.dbline 1290
; 		  			if (upgrade_device != YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne X149
	xjmp L319
X149:
X120:
	.dbline 1290
	.dbline 1291
; 					   for (i = 0; i <= CANFileUploadPage.rlength; i++){
	clr R22
	xjmp L446
L443:
	.dbline 1291
	.dbline 1292
; 	   	  	  			   WDR();
	wdr
	.dbline 1293
; 			  			   CANFileUploadPage.buffer[i] = 0x00;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1294
; 			  			   }
L444:
	.dbline 1291
	inc R22
L446:
	.dbline 1291
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R4,R22
	clr R5
	cp R2,R4
	cpc R3,R5
	brsh L443
X121:
	.dbline 1295
; 					   }
	.dbline 1296
; 	    } else {
	xjmp L319
L342:
	.dbline 1296
	.dbline 1297
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L452
L449:
	.dbline 1297
	.dbline 1298
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1299
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1300
; 		  	  	   	   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1301
; 			 	   	   }
L450:
	.dbline 1297
	inc R22
L452:
	.dbline 1297
	cp R22,R10
	brlo L449
X122:
	.dbline 1302
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1303
; 	 	}
	.dbline 1304
; 	 } else if (MOb_buffer[MOB_identifier].message_type == CANMSG_UPGRADE_PAGE){
	xjmp L319
L318:
	.dbline 1304
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,65
	breq X150
	xjmp L456
X150:
X123:
	.dbline 1304
	.dbline 1305
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X151
	xjmp L459
X151:
X124:
	.dbline 1305
	.dbline 1306
; 	 	   CANFileUploadPage.message_type = CANMSG_UPGRADE_PAGE;
	ldi R24,65
	sts _CANFileUploadPage,R24
	.dbline 1307
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L464
L461:
	.dbline 1307
	.dbline 1308
; 	   	   	  WDR();
	wdr
	.dbline 1309
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1310
; 		  	  if (i < 2) {
	cpi R22,2
	brsh L465
X125:
	.dbline 1310
	.dbline 1311
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 1312
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 1313
; 				 }
	xjmp L466
L465:
	.dbline 1314
; 			  else if (i < 4){
	cpi R22,4
	brsh L471
X126:
	.dbline 1314
	.dbline 1315
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 1316
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 1317
; 				 }
	xjmp L472
L471:
	.dbline 1318
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+27-4
	ldi R25,>_CANFileUploadPage+27-4
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L472:
L466:
	.dbline 1319
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1322
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L462:
	.dbline 1307
	inc R22
L464:
	.dbline 1307
	cp R22,R10
	brsh X152
	xjmp L461
X152:
X127:
	.dbline 1323
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L457
L459:
	.dbline 1323
	tst R20
	breq X153
	xjmp L480
X153:
X128:
	.dbline 1323
	.dbline 1324
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L485
L482:
	.dbline 1324
	.dbline 1325
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1326
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1327
; 		  	  		   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1328
; 			  		   }
L483:
	.dbline 1324
	inc R22
L485:
	.dbline 1324
	cp R22,R10
	brlo L482
X129:
	.dbline 1329
; 		  			CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	mov R2,R10
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 1330
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 1331
; 		  			CANFileUploadPage.CRC = getMessageCrc1(CANFileUploadPage.buffer, CANFileUploadPage.rlength, 0);
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+7
	lds R19,_CANFileUploadPage+7+1
	ldi R16,<_CANFileUploadPage+27
	ldi R17,>_CANFileUploadPage+27
	xcall _getMessageCrc1
	sts _CANFileUploadPage+9+1,R17
	sts _CANFileUploadPage+9,R16
	.dbline 1333
;   		 			
; 					setFileUploadBufferPageNumber();
	xcall _setFileUploadBufferPageNumber
	.dbline 1334
; 					if (CANFileUploadPage.rPageNumber == CANFileUploadPage.pageNumber){
	lds R2,_CANFileUploadPage+17
	lds R3,_CANFileUploadPage+17+1
	lds R4,_CANFileUploadPage+19
	lds R5,_CANFileUploadPage+19+1
	cp R4,R2
	cpc R5,R3
	breq X154
	xjmp L494
X154:
X130:
	.dbline 1334
	.dbline 1337
; 					   //CANFileUploadPage.fileSizes[CANFileUploadPage.pageNumber] = CANFileUploadPage.fileSizeRemainder;
; 
; 					   CANFileUploadPage.fileCRC = getMessageCrc1(CANFileUploadPage.buffer+4, CANFileUploadPage.fileSizeRemainder, CANFileUploadPage.fileCRC);
	lds R2,_CANFileUploadPage+15
	lds R3,_CANFileUploadPage+15+1
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+26
	clr R19
	ldi R16,<_CANFileUploadPage+27+4
	ldi R17,>_CANFileUploadPage+27+4
	xcall _getMessageCrc1
	movw R14,R16
	sts _CANFileUploadPage+15+1,R15
	sts _CANFileUploadPage+15,R14
	.dbline 1338
; 					   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+289,R2
	.dbline 1339
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+290,R2
	xjmp L506
L505:
	.dbline 1340
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 1341
; 					   		 WDR();
	wdr
	.dbline 1342
; 					   		 asProg(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, CANFileUploadPage.fileSizeRemainder);
	lds R2,_CANFileUploadPage+26
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+27+4
	ldi R17,>_CANFileUploadPage+27+4
	xcall _asProg
	.dbline 1343
; 					   		 CANFileUploadPage.verifyOK = asVerify(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, CANFileUploadPage.fileSizeRemainder);
	lds R2,_CANFileUploadPage+26
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+27+4
	ldi R17,>_CANFileUploadPage+27+4
	xcall _asVerify
	mov R14,R16
	sts _CANFileUploadPage+289,R14
	.dbline 1346
; 					   		 //programOK = compareBuffers(&CANFileUploadPage.buffer[4], &CANFileUploadPage.testBuffer[0], CANFileUploadPage.fileSizeRemainder);
; 					   		 //setFPGASoftwareRevision(CANFileUploadPage.revisionMajor, CANFileUploadPage.revisionMinor);
; 		   			   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+290
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+290,R24
	.dbline 1347
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+290
	cp R24,R2
	brsh L519
X131:
	.dbline 1347
	.dbline 1348
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+291,R24
	.dbline 1349
; 								break;
	xjmp L495
L519:
	.dbline 1351
; 							 }
; 					   }
L506:
	.dbline 1340
	lds R2,_CANFileUploadPage+289
	tst R2
	breq L505
X132:
	.dbline 1352
;   		 			} else {
	xjmp L495
L494:
	.dbline 1352
	.dbline 1355
; 					   //CANFileUploadPage.fileSizes[CANFileUploadPage.pageNumber] = 256;
; 					   
; 					   CANFileUploadPage.fileCRC = getMessageCrc1(CANFileUploadPage.buffer+4, 256, CANFileUploadPage.fileCRC);
	lds R2,_CANFileUploadPage+15
	lds R3,_CANFileUploadPage+15+1
	std y+1,R3
	std y+0,R2
	ldi R18,256
	ldi R19,1
	ldi R16,<_CANFileUploadPage+27+4
	ldi R17,>_CANFileUploadPage+27+4
	xcall _getMessageCrc1
	movw R14,R16
	sts _CANFileUploadPage+15+1,R15
	sts _CANFileUploadPage+15,R14
	.dbline 1356
;   		 			   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+289,R2
	.dbline 1357
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+290,R2
	xjmp L530
L529:
	.dbline 1358
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 1359
; 					   		 WDR();
	wdr
	.dbline 1360
; 					   		 asProg(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
	ldi R24,256
	ldi R25,1
	std y+1,R25
	std y+0,R24
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+27+4
	ldi R17,>_CANFileUploadPage+27+4
	xcall _asProg
	.dbline 1361
; 					   		 CANFileUploadPage.verifyOK = asVerify(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
	ldi R24,256
	ldi R25,1
	std y+1,R25
	std y+0,R24
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+27+4
	ldi R17,>_CANFileUploadPage+27+4
	xcall _asVerify
	mov R14,R16
	sts _CANFileUploadPage+289,R14
	.dbline 1364
; 					   		 //asProgTest(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
; 					   		 //programOK = compareBuffers(&CANFileUploadPage.buffer[4], &CANFileUploadPage.testBuffer[0], 256);
; 					   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+290
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+290,R24
	.dbline 1365
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+290
	cp R24,R2
	brsh L541
X133:
	.dbline 1365
	.dbline 1366
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+291,R24
	.dbline 1367
; 								break;
	xjmp L531
L541:
	.dbline 1369
; 							}
; 					    }
L530:
	.dbline 1358
	lds R2,_CANFileUploadPage+289
	tst R2
	breq L529
X134:
L531:
	.dbline 1370
; 					}
L495:
	.dbline 1372
; 					
; 					if (CANFileUploadPage.verifyOK == NO)
	lds R2,_CANFileUploadPage+289
	tst R2
	brne L545
X135:
	.dbline 1373
; 					   NOP();
	nop
L545:
	.dbline 1375
; 					   
; 					if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	brne L548
X136:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	lds R4,_CANFileUploadPage+9
	lds R5,_CANFileUploadPage+9+1
	cp R4,R2
	cpc R5,R3
	brne L548
X137:
	.dbline 1376
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
L548:
	.dbline 1378
; 		  			
; 					for (i = 0; i <= CANFileUploadPage.length; i++){
	clr R22
	xjmp L557
L554:
	.dbline 1378
	.dbline 1379
; 	   	  	  			WDR();
	wdr
	.dbline 1380
; 			  			CANFileUploadPage.buffer[i] = 0x00;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1381
; 			  			}
L555:
	.dbline 1378
	inc R22
L557:
	.dbline 1378
	lds R2,_CANFileUploadPage+5
	lds R3,_CANFileUploadPage+5+1
	mov R4,R22
	clr R5
	cp R2,R4
	cpc R3,R5
	brsh L554
X138:
	.dbline 1383
; 					
; 	    } else {
	xjmp L457
L480:
	.dbline 1383
	.dbline 1384
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L563
L560:
	.dbline 1384
	.dbline 1385
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1386
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1387
; 		  	  	   	   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1388
; 			 	   	   }
L561:
	.dbline 1384
	inc R22
L563:
	.dbline 1384
	cp R22,R10
	brlo L560
X139:
	.dbline 1389
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1390
; 		}
	.dbline 1391
;    } else {
	xjmp L457
L456:
	.dbline 1391
	.dbline 1392
; 	 if (broadcast_message == NO){
	tst R12
	brne L567
X140:
	.dbline 1392
	.dbline 1394
; 	    
; 		for (i = 0; i < message_length; i++){
	clr R22
	xjmp L572
L569:
	.dbline 1394
	.dbline 1395
; 	   	  WDR();
	wdr
	.dbline 1396
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1397
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,15
	mul R24,R20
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
	.dbline 1398
; 		  }
L570:
	.dbline 1394
	inc R22
L572:
	.dbline 1394
	cp R22,R10
	brlo L569
X141:
	.dbline 1400
; 	
; 	 	DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R20
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1401
; 		}
	xjmp L568
L567:
	.dbline 1403
; 	 else
; 	    NOP();
	nop
L568:
	.dbline 1404
; 	 }
L457:
L319:
	.dbline 1405
;    }  
L296:
	.dbline -2
L294:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF0FC
	.dbsym l temp 2 A[2:2]c
	.dbsym r programOK 14 c
	.dbsym r broadcast_message 12 c
	.dbsym r message_length 10 c
	.dbsym r i 22 c
	.dbsym r MOB_identifier 20 c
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
	.dbline 1418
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
	.dbline 1422
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L578
L575:
	.dbline 1422
	.dbline 1423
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
	.dbline 1424
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1425
; 	 }
L576:
	.dbline 1422
	subi R20,255  ; offset = 1
	sbci R21,255
L578:
	.dbline 1422
	cp R20,R18
	cpc R21,R19
	brlt L575
X155:
	.dbline 1426
;  return crc;
	movw R16,R10
	.dbline -2
L574:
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
	.dbline 1430
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1434
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L583
L580:
	.dbline 1434
	.dbline 1435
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
	.dbline 1436
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1437
; 	 }
L581:
	.dbline 1434
	subi R20,255  ; offset = 1
	sbci R21,255
L583:
	.dbline 1434
	cp R20,R18
	cpc R21,R19
	brlt L580
X156:
	.dbline 1438
;  return crc;
	movw R16,R10
	.dbline -2
L579:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r temp 12 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pc
	.dbend
	.dbfunc e CAN_setup _CAN_setup fV
	.even
_CAN_setup::
	.dbline -1
	.dbline 1444
; }
; #define MOB_TX_BUFFER_MIN	   4
; #define MOB_TX_BUFFER_MAX	   9
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 1445
;  CANinit();
	xcall _CANinit
	.dbline 1447
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1448
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L584:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 1453
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1454
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1454
	clr R18
	xjmp L587
L586:
	.dbline 1455
;  while (i == MOB_TX_BUFFER_LAST_FRAME){   //RX MObs
	.dbline 1456
;  	 WDR();
	wdr
	.dbline 1458
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1460
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1462
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1465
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
	.dbline 1466
; 	 MOb_buffer[i].flags = 1; 	//this buffer catches all the single frames
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1467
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
	.dbline 1468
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
	.dbline 1469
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
	.dbline 1470
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1471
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
	.dbline 1472
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1475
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
	.dbline 1477
; 	 //added october 15, 2009 TC
; 	 CANIDT4 = MOb_buffer[i].flags << 3;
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
	.dbline 1480
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1481
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1482
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1483
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1485
;  	 
; 	 WDR();
	wdr
	.dbline 1488
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1489
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1491
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1492
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1494
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1495
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1497
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L600
L597:
	.dbline 1498
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L598:
	.dbline 1497
	inc R18
L600:
	.dbline 1497
	cpi R18,8
	brlo L597
X157:
	.dbline 1499
;  	 i++;
	inc R16
	.dbline 1500
; 	 }
L587:
	.dbline 1455
	tst R16
	brne X169
	xjmp L586
X169:
X158:
	xjmp L602
L601:
	.dbline 1502
; 
;  while (i == MOB_TX_BUFFER_FIRST_FRAME){   //RX MObs
	.dbline 1503
;  	 WDR();
	wdr
	.dbline 1505
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1507
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1509
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1512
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
	.dbline 1513
; 	 MOb_buffer[i].flags = 2; 	//this buffer catches all the first frames
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1514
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
	.dbline 1515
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
	.dbline 1516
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
	.dbline 1517
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1518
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
	.dbline 1519
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1522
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
	.dbline 1524
; 	 //added october 15, 2009 TC
; 	 CANIDT4 = MOb_buffer[i].flags << 3;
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
	.dbline 1527
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1528
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1529
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1530
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1532
;  	 
; 	 WDR();
	wdr
	.dbline 1535
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1536
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1538
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1539
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1541
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1542
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1544
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L615
L612:
	.dbline 1545
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L613:
	.dbline 1544
	inc R18
L615:
	.dbline 1544
	cpi R18,8
	brlo L612
X159:
	.dbline 1546
;  	 i++;
	inc R16
	.dbline 1547
; 	 }
L602:
	.dbline 1502
	cpi R16,1
	brne X170
	xjmp L601
X170:
X160:
	xjmp L617
L616:
	.dbline 1549
; 	 
;  while (i < MOB_TX_BUFFER_MIN){   //RX MObs
	.dbline 1550
;  	 WDR();
	wdr
	.dbline 1552
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1554
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1556
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1559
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
	.dbline 1560
; 	 MOb_buffer[i].flags = 3; 	//this catches all single frames
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1561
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
	.dbline 1562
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
	.dbline 1563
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
	.dbline 1564
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1565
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
	.dbline 1566
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1569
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
	.dbline 1571
; 	 //added october 15, 2009 TC
; 	 CANIDT4 = MOb_buffer[i].flags << 3;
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
	.dbline 1574
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1575
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1576
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1577
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1579
;  	 
; 	 WDR();
	wdr
	.dbline 1582
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1583
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1585
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1586
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1588
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1589
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1591
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L630
L627:
	.dbline 1592
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L628:
	.dbline 1591
	inc R18
L630:
	.dbline 1591
	cpi R18,8
	brlo L627
X161:
	.dbline 1593
;  	 i++;
	inc R16
	.dbline 1594
; 	 }
L617:
	.dbline 1549
	cpi R16,4
	brsh X171
	xjmp L616
X171:
X162:
	xjmp L632
L631:
	.dbline 1597
;  
;  #ifdef TRANSMIT_MOB
;  while (i < (MOB_TX_BUFFER_MAX+1)){  //TX MObs
	.dbline 1598
;  	 WDR();
	wdr
	.dbline 1600
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1602
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1604
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1606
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
	.dbline 1607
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
	.dbline 1608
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
	.dbline 1609
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1610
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
	.dbline 1611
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
	.dbline 1612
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
	.dbline 1613
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1617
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
	.dbline 1620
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
	.dbline 1623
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
	.dbline 1626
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
	.dbline 1628
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1629
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1630
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1631
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1633
; 	 
; 	 WDR();
	wdr
	.dbline 1636
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1637
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1639
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1640
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1642
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1643
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1645
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L649
L646:
	.dbline 1646
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L647:
	.dbline 1645
	inc R18
L649:
	.dbline 1645
	cpi R18,8
	brlo L646
X163:
	.dbline 1647
;      i++;
	inc R16
	.dbline 1648
;  	 }
L632:
	.dbline 1597
	cpi R16,10
	brsh X172
	xjmp L631
X172:
X164:
	xjmp L651
L650:
	.dbline 1651
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1652
;  	 WDR();
	wdr
	.dbline 1654
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1656
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1658
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1660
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
	.dbline 1661
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1662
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
	.dbline 1663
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
	.dbline 1664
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
	.dbline 1665
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1666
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
	.dbline 1667
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1670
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
	.dbline 1672
; 	 //added october 15, 2009 TC
; 	 CANIDT4 = MOb_buffer[i].flags << 3;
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
	.dbline 1675
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1676
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1677
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1678
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1680
; 	 	 
; 	 WDR();
	wdr
	.dbline 1683
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1684
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1686
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1687
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1689
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1690
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1692
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L664
L661:
	.dbline 1693
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L662:
	.dbline 1692
	inc R18
L664:
	.dbline 1692
	cpi R18,8
	brlo L661
X165:
	.dbline 1694
;      i++;
	inc R16
	.dbline 1695
;  	 }
L651:
	.dbline 1651
	cpi R16,14
	brsh X173
	xjmp L650
X173:
X166:
	xjmp L666
L665:
	.dbline 1697
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1698
;  	 WDR();
	wdr
	.dbline 1700
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1702
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1704
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1706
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
	.dbline 1707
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
	.dbline 1708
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
	.dbline 1710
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
	.dbline 1711
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1712
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1713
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
	.dbline 1714
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1717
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
	.dbline 1720
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1721
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1722
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1723
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1725
; 	 
; 	 WDR();
	wdr
	.dbline 1728
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1729
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1731
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1732
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1734
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1735
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1737
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L678
L675:
	.dbline 1738
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L676:
	.dbline 1737
	inc R18
L678:
	.dbline 1737
	cpi R18,8
	brlo L675
X167:
	.dbline 1739
;      i++;
	inc R16
	.dbline 1740
;  	 }
L666:
	.dbline 1697
	cpi R16,14
	brne X174
	xjmp L665
X174:
X168:
	.dbline -2
L585:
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
	.dbline 1745
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1748
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1749
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1752
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1753
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1755
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1758
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1760
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1762
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1766
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1769
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1770
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1772
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L679:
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
	.dbline 1779
;  
;  //timer0_init();
;  //timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1782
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
	.dbline 1783
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X177
	xjmp L681
X177:
X175:
	.dbline 1783
	.dbline 1785
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X178
	xjmp L683
X178:
X176:
	.dbline 1785
	.dbline 1786
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1787
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1789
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
	.dbline 1790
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
	.dbline 1792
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
	.dbline 1793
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
	.dbline 1795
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
	.dbline 1796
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
	.dbline 1797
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
	.dbline 1798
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
	.dbline 1799
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1800
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1802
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
	.dbline 1803
; 		}
	xjmp L682
L683:
	.dbline 1804
; 	else{
	.dbline 1805
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1806
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1808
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
	.dbline 1809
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
	.dbline 1810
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
	.dbline 1811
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
	.dbline 1812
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
	.dbline 1813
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
	.dbline 1814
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
	.dbline 1815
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
	.dbline 1816
; 		frames_transmitted++;
	inc R20
	.dbline 1818
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1820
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
	.dbline 1821
; 		}
	.dbline 1822
; 	}
	xjmp L682
L681:
	.dbline 1824
; 	
;  else{
	.dbline 1825
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1826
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
	.dbline 1828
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
	.dbline 1829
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
	.dbline 1830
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
	.dbline 1831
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
	.dbline 1832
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
	.dbline 1833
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
	.dbline 1834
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
	.dbline 1835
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
	.dbline 1836
;    frames_transmitted = 0;
	clr R20
	.dbline 1838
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
	.dbline 1839
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1841
;    //COM_ACTIVITY_LED_OFF;
;    }
L682:
	.dbline 1843
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L680:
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
	.dbline 1849
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1852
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
	.dbline 1853
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X181
	xjmp L731
X181:
X179:
	.dbline 1853
	.dbline 1854
;  	if (frames_transmitted == 0){
	tst R20
	breq X182
	xjmp L733
X182:
X180:
	.dbline 1854
	.dbline 1856
; 	   	//COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1857
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1859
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
	.dbline 1860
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
	.dbline 1862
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
	.dbline 1863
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
	.dbline 1865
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
	.dbline 1866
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
	.dbline 1867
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
	.dbline 1868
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
	.dbline 1869
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1870
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1872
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
	.dbline 1873
; 		}
	xjmp L732
L733:
	.dbline 1874
; 	else{
	.dbline 1875
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1876
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1878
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
	.dbline 1879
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
	.dbline 1880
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
	.dbline 1881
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
	.dbline 1882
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
	.dbline 1883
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
	.dbline 1884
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
	.dbline 1885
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
	.dbline 1886
; 		frames_transmitted++;
	inc R20
	.dbline 1888
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1890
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
	.dbline 1891
; 		}
	.dbline 1892
; 	}
	xjmp L732
L731:
	.dbline 1894
; 	
;  else{
	.dbline 1895
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1896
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
	.dbline 1898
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
	.dbline 1899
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
	.dbline 1900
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
	.dbline 1901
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
	.dbline 1902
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
	.dbline 1903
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
	.dbline 1904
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
	.dbline 1905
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
	.dbline 1906
;    frames_transmitted = 0;
	clr R20
	.dbline 1908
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
	.dbline 1909
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1911
;    //COM_ACTIVITY_LED_OFF;
;    }
L732:
	.dbline 1913
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L730:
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
	.dbline 2000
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
	.dbline 2001
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 2002
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 2002
	clr R12
	.dbline 2004
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L781
X183:
	.dbline 2004
	.dbline 2005
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 2006
; 	}
	xjmp L782
L781:
	.dbline 2007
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
	breq X188
	xjmp L783
X188:
X184:
	.dbline 2007
	.dbline 2009
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X189
	xjmp L786
X189:
X185:
	.dbline 2009
	.dbline 2011
;  	 
; 	 WDR();
	wdr
	.dbline 2013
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
	.dbline 2014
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
	.dbline 2015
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
	.dbline 2016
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
	.dbline 2018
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
	.dbline 2019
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
	.dbline 2020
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
	.dbline 2023
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 2025
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L797
L794:
	.dbline 2025
	.dbline 2026
; 	   	  WDR();
	wdr
	.dbline 2027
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
	.dbline 2028
; 	  	  }
L795:
	.dbline 2025
	inc R10
L797:
	.dbline 2025
	lds R2,_length
	cp R10,R2
	brlo L794
X186:
	.dbline 2031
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
	.dbline 2034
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
	.dbline 2037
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
	.dbline 2040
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
	.dbline 2045
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 2046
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
	.dbline 2048
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 2050
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 2060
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
	rjmp L805
X187:
	.dbline 2060
	.dbline 2061
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 2062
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
	.dbline 2063
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 2064
; 	  	 }
L805:
	.dbline 2065
; 	  }
L786:
	.dbline 2066
; 	}
L783:
L782:
	.dbline -2
L780:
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
	.dbline 2070
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 2074
;  unsigned char i;
;   
;  //else{ 
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L810
L809:
	.dbline 2075
;   while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 2076
; 	WDR();
	wdr
	.dbline 2078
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
	breq L812
X190:
	.dbline 2078
	.dbline 2079
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 2080
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L815
X191:
	.dbline 2080
	.dbline 2081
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
	.dbline 2082
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 2083
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L818
X192:
	.dbline 2083
	.dbline 2084
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 2086
; 			 //completed_CAN_tx = YES;
; 			 }
L818:
	.dbline 2087
; 		  }
L815:
	.dbline 2088
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L820
X193:
	.dbline 2088
	.dbline 2089
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 2090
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
	.dbline 2091
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 2092
; 		  }
L820:
	.dbline 2093
; 	  }
L812:
	.dbline 2094
; 	i++;
	inc R20
	.dbline 2095
; 	}
L810:
	.dbline 2075
	cpi R20,10
	brsh X197
	xjmp L809
X197:
X194:
	.dbline 2097
;  
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L824
L823:
	.dbline 2098
;   while(i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 2099
;     WDR();
	wdr
	.dbline 2101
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
	brne L826
X195:
	.dbline 2101
	.dbline 2102
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 2103
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 2104
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 2105
; 	  	  }
L826:
	.dbline 2107
; 	//   }
; 	i++;
	inc R20
	.dbline 2108
; 	}
L824:
	.dbline 2098
	cpi R20,10
	brlo L823
X196:
	.dbline -2
L808:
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
	.dbline 2113
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 2114
;  unsigned char error = 0;
	clr R16
	.dbline 2117
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L830
X198:
	.dbline 2117
	.dbline 2118
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 2120
; 	//CANSTMOB != BIT4;
; 	}
L830:
	.dbline 2121
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L832
X199:
	.dbline 2121
	.dbline 2122
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 2124
; 	//CANSTMOB != BIT3;
; 	}
L832:
	.dbline 2125
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L834
X200:
	.dbline 2125
	.dbline 2126
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 2128
; 	//CANSTMOB != BIT2;
; 	}
L834:
	.dbline 2129
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L836
X201:
	.dbline 2129
	.dbline 2130
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 2132
; 	//CANSTMOB != BIT1;
; 	}
L836:
	.dbline 2133
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L838
X202:
	.dbline 2133
	.dbline 2134
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 2136
; 	//CANSTMOB != BIT0;
; 	}
L838:
	.dbline 2138
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 2139
;  if (error == 0)
	tst R16
	brne L840
X203:
	.dbline 2140
;  	NOP();
	nop
L840:
	.dbline 2142
; 	
;  return error;
	.dbline -2
L829:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 2146
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 2147
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L842:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 2151
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 2152
;  unsigned char i=0;
	.dbline 2154
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 2155
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 2156
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2157
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 2158
;  i = MOB_TX_BUFFER_MIN;
	ldi R16,4
	xjmp L845
L844:
	.dbline 2159
;  while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 2160
; 	WDR();
	wdr
	.dbline 2161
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
	.dbline 2162
; 	i++;
	inc R16
	.dbline 2163
; 	}
L845:
	.dbline 2159
	cpi R16,10
	brlo L844
X204:
	.dbline 2164
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L843:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 2168
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 2172
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 2174
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L849
X205:
	.dbline 2174
	.dbline 2176
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 2177
; 	}
L849:
	.dbline 2179
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L851
X206:
	.dbline 2179
	.dbline 2180
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 2183
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 2184
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 2186
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 2187
; 	}			
L851:
	.dbline 2188
;  if ((alteraProgReady == YES) && (alteraEraseComplete == NO) && (alteraProgStart == NO)){
	lds R24,_alteraProgReady
	cpi R24,1
	brne L853
X207:
	lds R2,_alteraEraseComplete
	tst R2
	brne L853
X208:
	lds R2,_alteraProgStart
	tst R2
	brne L853
X209:
	.dbline 2188
	.dbline 2189
;  	asMain();
	xcall _asMain
	.dbline 2190
; 	alteraEraseComplete = YES;
	ldi R24,1
	sts _alteraEraseComplete,R24
	.dbline 2191
; 	alteraProgReady = NO;
	clr R2
	sts _alteraProgReady,R2
	.dbline 2192
; 	}
L853:
	.dbline 2193
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L855
X210:
	.dbline 2193
	.dbline 2194
;  	if (upgrade_device == YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne L860
X211:
	.dbline 2194
	.dbline 2195
; 	   CLI();
	cli
	.dbline 2196
; 	   eepromWriteByte(BOOT_CONTROL, BOOTC_RUNLDR);
	ldi R18,1
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 2197
; 	   }
	xjmp L860
L859:
	.dbline 2200
; 	   
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L860:
	.dbline 2199
	xjmp L859
L855:
	.dbline -2
L848:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\CAN-05.c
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
	.blkb 50
	.dbsym e message_test_buffer _message_test_buffer A[50:50]c
_CANFileUploadPage::
	.blkb 293
	.dbstruct 0 293 CANFILEUploadPage
	.dbfield 0 message_type c
	.dbfield 1 revisionMajor c
	.dbfield 2 revisionMinor c
	.dbfield 3 index i
	.dbfield 5 length i
	.dbfield 7 rlength i
	.dbfield 9 CRC i
	.dbfield 11 rCRC i
	.dbfield 13 rFileCRC i
	.dbfield 15 fileCRC i
	.dbfield 17 pageNumber i
	.dbfield 19 rPageNumber i
	.dbfield 21 rFileType c
	.dbfield 22 rFileSize l
	.dbfield 26 fileSizeRemainder c
	.dbfield 27 buffer A[260:260]c
	.dbfield 287 pageCount i
	.dbfield 289 verifyOK c
	.dbfield 290 verifyCount c
	.dbfield 291 verifyFailure c
	.dbfield 292 compatibility c
	.dbend
	.dbsym e CANFileUploadPage _CANFileUploadPage S[CANFILEUploadPage]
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
; 	}
; }
; 			
; 		
