	.module CAN-05.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.blkb 49
	.area idata
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[50:50]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.blkb 49
	.area idata
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[50:50]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e reboot_device _reboot_device c
_upgrade_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e upgrade_device _upgrade_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
; #include "Dashboard1.h"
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
; 	   unsigned int fileSizeRemainder;		  // the calulated number of bytes remaining on the last page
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
	lds R16,_CANFileUploadPage+28+1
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
	lds R16,_CANFileUploadPage+28+2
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
	lds R16,_CANFileUploadPage+28+3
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
	lds R16,_CANFileUploadPage+293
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
	lds R2,_CANFileUploadPage+28+2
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
	lds R2,_CANFileUploadPage+28+3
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
	lds R16,_CANFileUploadPage+292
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
	sts _CANFileUploadPage+26+1,R3
	sts _CANFileUploadPage+26,R2
	.dbline 243
; 	CANFileUploadPage.verifyFailure = NO;
	sts _CANFileUploadPage+292,R2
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	tst R2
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
	subi R24,1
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	.dbline 726
;  WDR();
	wdr
	.dbline 728
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 732
;  //PARAMETER_UPDATE();
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L133
X20:
	.dbline 732
	.dbline 733
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 734
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 735
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 736
; 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 738
;  
; 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L135
X21:
	.dbline 738
	.dbline 739
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 740
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 741
; 	   }
L135:
	.dbline 743
; 	
;  	if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L139
X22:
	lds R24,_parameter_refresh
	cpi R24,3
	breq L137
X23:
L139:
	.dbline 743
	.dbline 746
;    	   //TCNT1H = 0xFF; //reload counter high value
;    	   //TCNT1L = 0xF4; //reload counter low value
; 	   REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 747
;    	   }
	xjmp L134
L137:
	.dbline 749
; 		 
; 	else{
	.dbline 750
; 		 HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 751
; 	   }
	.dbline 752
; 	}
	xjmp L134
L133:
	.dbline 753
;  else{
	.dbline 756
;    //96 ms
;    //if (parameter_change == YES){
;    if (parameter_change_refresh == YES){
	lds R24,_parameter_change_refresh
	cpi R24,1
	brne L140
X24:
	.dbline 756
	.dbline 757
; 		PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 758
; 		PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 759
;  	  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 760
; 	  	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 761
; 	  	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 763
; 		
; 		if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L142
X25:
	.dbline 763
	.dbline 764
; 	  	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 765
; 	   	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 766
; 	   	   }
L142:
	.dbline 769
; 	
; 	  	// for 1 ms use below
;    	  	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 771
;    	   	
; 		if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L146
X26:
	lds R24,_parameter_refresh
	cpi R24,3
	breq L144
X27:
L146:
	.dbline 771
	.dbline 774
;    	   	   //TCNT1H = 0xFF; //reload counter high value
;    	   	   //TCNT1L = 0xF4; //reload counter low value
; 		   REFRESH_TIME(slot_address);	 
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 776
;    	   
;    	   	   }
	xjmp L141
L144:
	.dbline 777
; 		else{
	.dbline 780
; 	       //TCNT1H = 0xEE; //reload counter high value
;            //TCNT1L = 0x20; //reload counter low value
; 	   	   HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 781
; 		   }
	.dbline 782
; 		}
	xjmp L141
L140:
	.dbline 783
; 	else{
	.dbline 792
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
	.dbline 793
;    	  HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	xjmp L148
L147:
	.dbline 795
;    else
;    	  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
L148:
	.dbline 797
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
	.dbline 797
	.dbline 798
;    	  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 799
;  	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 800
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 801
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 802
; 	  PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 804
;  
; 	  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L151
X30:
	.dbline 804
	.dbline 805
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 806
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 807
; 	   }
L151:
	.dbline 810
; 	
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 811
;    	  }
	xjmp L150
L149:
	.dbline 812
;    else{
	.dbline 813
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 814
;    	  }
L150:
	.dbline 815
; 	 }
L141:
	.dbline 816
;    }
L134:
	.dbline 818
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	.dbline 826
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 829
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 831
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 832
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 834
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L154
X31:
	.dbline 834
	.dbline 836
;  	//COM_ACTIVITY_LED_OFF;
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 837
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L156
X32:
	.dbline 837
	.dbline 838
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 839
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 840
; 	   }
L156:
	.dbline 841
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L158
X33:
	.dbline 842
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L158:
	.dbline 843
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L160
X34:
	.dbline 844
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L160:
	.dbline 845
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L162
X35:
	.dbline 846
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L162:
	.dbline 847
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L164
X36:
	.dbline 848
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L164:
	.dbline 849
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L166
X37:
	.dbline 850
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L166:
	.dbline 851
; 	}
L154:
	.dbline 853
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L168
X38:
	.dbline 853
	.dbline 854
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 855
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L170
X39:
	.dbline 855
	.dbline 856
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 857
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 858
; 	   }
	xjmp L171
L170:
	.dbline 859
; 	else{
	.dbline 860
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
	.dbline 862
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L171:
	.dbline 864
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 865
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 867
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X86
	xjmp L169
X86:
X40:
	.dbline 868
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 869
; 	}
	xjmp L169
L168:
	.dbline 871
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L175
X41:
	.dbline 871
	.dbline 872
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 873
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L177
X42:
	.dbline 873
	.dbline 874
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 875
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 876
; 	   }
	xjmp L178
L177:
	.dbline 877
; 	else{
	.dbline 878
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 880
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L178:
	.dbline 881
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 882
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 884
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X87
	xjmp L176
X87:
X43:
	.dbline 885
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 886
; 	}
	xjmp L176
L175:
	.dbline 887
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L183
X44:
	.dbline 887
	.dbline 888
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 889
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L185
X45:
	.dbline 889
	.dbline 890
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 891
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 892
; 	   }
	xjmp L186
L185:
	.dbline 893
; 	else{
	.dbline 894
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 896
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L186:
	.dbline 898
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 899
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 901
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X88
	xjmp L184
X88:
X46:
	.dbline 902
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 903
; 	}
	xjmp L184
L183:
	.dbline 904
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L191
X47:
	.dbline 904
	.dbline 905
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 906
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L193
X48:
	.dbline 906
	.dbline 907
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 908
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 909
; 	   }
	xjmp L194
L193:
	.dbline 910
; 	else{
	.dbline 911
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 913
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L194:
	.dbline 915
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 916
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 918
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X89
	xjmp L192
X89:
X49:
	.dbline 919
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 920
; 	}
	xjmp L192
L191:
	.dbline 921
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L199
X50:
	.dbline 921
	.dbline 922
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 923
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L201
X51:
	.dbline 923
	.dbline 924
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 925
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 926
; 	   }
	xjmp L202
L201:
	.dbline 927
; 	else{
	.dbline 928
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 930
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L202:
	.dbline 931
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 932
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 934
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X90
	xjmp L200
X90:
X52:
	.dbline 935
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 936
; 	}
	xjmp L200
L199:
	.dbline 937
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L207
X53:
	.dbline 937
	.dbline 938
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 939
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L209
X54:
	.dbline 939
	.dbline 940
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 941
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 942
; 	   }
	xjmp L210
L209:
	.dbline 943
; 	else{
	.dbline 944
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 946
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L210:
	.dbline 948
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 949
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 951
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X91
	xjmp L208
X91:
X55:
	.dbline 952
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 953
; 	}
	xjmp L208
L207:
	.dbline 954
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L215
X56:
	.dbline 954
	.dbline 955
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 956
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L217
X57:
	.dbline 956
	.dbline 957
; 	   CANRX(9);
	ldi R16,9
	xcall _CANRX
	.dbline 958
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 959
; 	   }
	xjmp L218
L217:
	.dbline 960
; 	else{
	.dbline 961
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 963
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L218:
	.dbline 965
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 966
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 967
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X92
	xjmp L216
X92:
X58:
	.dbline 968
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 969
; 	}
	xjmp L216
L215:
	.dbline 970
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L223
X59:
	.dbline 970
	.dbline 971
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 972
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L225
X60:
	.dbline 972
	.dbline 973
; 	   CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 974
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 975
; 	   }
	xjmp L226
L225:
	.dbline 976
; 	else{
	.dbline 977
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 979
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L226:
	.dbline 981
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 982
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 983
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X93
	xjmp L224
X93:
X61:
	.dbline 984
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 985
; 	}
	xjmp L224
L223:
	.dbline 986
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L231
X62:
	.dbline 986
	.dbline 987
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 988
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L233
X63:
	.dbline 988
	.dbline 989
; 	   CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 990
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 991
; 	   }	   
	xjmp L234
L233:
	.dbline 992
; 	else{
	.dbline 993
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 995
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L234:
	.dbline 996
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 997
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 998
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X94
	xjmp L232
X94:
X64:
	.dbline 999
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1000
; 	}
	xjmp L232
L231:
	.dbline 1001
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L239
X65:
	.dbline 1001
	.dbline 1002
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 1003
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L241
X66:
	.dbline 1003
	.dbline 1004
; 	   CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 1005
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1006
; 	   }
	xjmp L242
L241:
	.dbline 1007
; 	else{
	.dbline 1008
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 1010
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L242:
	.dbline 1011
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 1012
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1013
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X95
	xjmp L240
X95:
X67:
	.dbline 1014
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1015
; 	}
	xjmp L240
L239:
	.dbline 1016
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L247
X68:
	.dbline 1016
	.dbline 1017
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 1018
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L249
X69:
	.dbline 1018
	.dbline 1019
; 	   CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 1020
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1021
; 	   }
	xjmp L250
L249:
	.dbline 1022
; 	else{
	.dbline 1023
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 1025
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L250:
	.dbline 1026
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 1027
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1028
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X96
	xjmp L248
X96:
X70:
	.dbline 1029
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1030
; 	}
	xjmp L248
L247:
	.dbline 1031
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L255
X71:
	.dbline 1031
	.dbline 1032
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 1033
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L257
X72:
	.dbline 1034
; 	   CANRX(4);
	ldi R16,4
	xcall _CANRX
	xjmp L258
L257:
	.dbline 1036
; 	   
; 	else{
	.dbline 1037
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 1039
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L258:
	.dbline 1041
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 1042
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1044
; 	//CANTX(9);
; 	}
	xjmp L256
L255:
	.dbline 1045
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L261
X73:
	.dbline 1045
	.dbline 1046
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 1047
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L263
X74:
	.dbline 1047
	.dbline 1048
; 	   CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 1049
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1050
; 	   }
	xjmp L264
L263:
	.dbline 1051
; 	else{
	.dbline 1052
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 1054
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L264:
	.dbline 1056
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 1057
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1058
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X97
	xjmp L262
X97:
X75:
	.dbline 1059
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1060
; 	}
	xjmp L262
L261:
	.dbline 1061
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L269
X76:
	.dbline 1061
	.dbline 1062
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 1063
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L271
X77:
	.dbline 1063
	.dbline 1064
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 1065
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1066
; 	   }
	xjmp L272
L271:
	.dbline 1067
; 	else{
	.dbline 1068
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 1070
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L272:
	.dbline 1072
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 1073
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1075
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X98
	xjmp L270
X98:
X78:
	.dbline 1076
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1078
; 	
; 	}
	xjmp L270
L269:
	.dbline 1079
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L277
X79:
	.dbline 1079
	.dbline 1080
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 1081
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L279
X80:
	.dbline 1081
	.dbline 1082
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 1083
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1084
; 	   }
	xjmp L280
L279:
	.dbline 1085
; 	else{
	.dbline 1086
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 1088
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L280:
	.dbline 1090
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 1091
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1093
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L278
X81:
	.dbline 1094
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1095
; 	}
	xjmp L278
L277:
	.dbline 1096
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L285
X82:
	.dbline 1096
	.dbline 1097
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 1098
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L287
X83:
	.dbline 1098
	.dbline 1099
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 1100
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1101
; 	   }
	xjmp L288
L287:
	.dbline 1102
; 	else{
	.dbline 1103
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 1105
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L288:
	.dbline 1107
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 1108
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 1110
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L290
X84:
	.dbline 1111
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L290:
	.dbline 1112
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
	.dbline 1114
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L292
X85:
	.dbline 1114
	.dbline 1117
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 1118
; 	}
L292:
	.dbline 1120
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
;       pageSize -> y+8
;        pageNum -> y+4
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
	sbiw R28,12
	.dbline -1
	.dbline 1128
;  
; }
; #define MOB_TX_BUFFER_LAST_FRAME 0
; #define MOB_TX_BUFFER_FIRST_FRAME 1
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 1129
;  unsigned char message_length = 0, broadcast_message = NO;
	.dbline 1129
	clr R12
	.dbline 1130
;  unsigned char i = 0;
	clr R22
	.dbline 1131
;  unsigned char programOK = YES, temp[2];
	clr R14
	inc R14
	.dbline 1134
;  unsigned long pageNum, pageSize;
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R10,R24
	.dbline 1135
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
	.dbline 1137
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R10
	brne X141
	xjmp L296
X141:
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
	breq X142
	xjmp L296
X142:
X100:
	.dbline 1137
	.dbline 1138
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 1140
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 1143
; 
; 	 	 
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 1145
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
	.dbline 1147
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
	.dbline 1148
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
	.dbline 1149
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
	.dbline 1150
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
	.dbline 1151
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
	.dbline 1153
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
	.dbline 1154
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
	.dbline 1156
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
	.dbline 1160
; //	 	destination_address = 0x00;
; 	 
; //	 if ((message_type < 0x2F) || (message_type > 0x7F))
; 	 	broadcast_message = YES;
	clr R12
	inc R12
L306:
	.dbline 1162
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
	.dbline 1163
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
	.dbline 1164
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
	.dbline 1165
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,50
	brsh L311
X102:
	.dbline 1166
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L312
L311:
	.dbline 1168
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L312:
	.dbline 1170
; 	  
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	xjmp L316
L313:
	.dbline 1170
	.dbline 1171
; 	   	  WDR();
	wdr
	.dbline 1172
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
	.dbline 1173
; 		  }
L314:
	.dbline 1170
	inc R22
L316:
	.dbline 1170
	cpi R22,8
	brlo L313
X103:
	.dbline 1175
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
	breq X143
	xjmp L318
X143:
X104:
	.dbline 1175
	.dbline 1176
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X144
	xjmp L321
X144:
X105:
	.dbline 1176
	.dbline 1177
; 	 	   CANFileUploadPage.message_type = CANMSG_START_UPGRADE;
	ldi R24,64
	sts _CANFileUploadPage,R24
	.dbline 1178
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L326
L323:
	.dbline 1178
	.dbline 1179
; 	   	   	  WDR();
	wdr
	.dbline 1180
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1181
; 		  	  if (i < 2) {
	cpi R22,2
	brsh L327
X106:
	.dbline 1181
	.dbline 1182
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 1183
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 1184
; 				 }
	xjmp L328
L327:
	.dbline 1185
; 			  else if (i < 4){
	cpi R22,4
	brsh L333
X107:
	.dbline 1185
	.dbline 1186
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 1187
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 1188
; 				 }
	xjmp L334
L333:
	.dbline 1189
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+28-4
	ldi R25,>_CANFileUploadPage+28-4
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L334:
L328:
	.dbline 1190
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1193
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L324:
	.dbline 1178
	inc R22
L326:
	.dbline 1178
	cp R22,R10
	brsh X145
	xjmp L323
X145:
X108:
	.dbline 1194
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L319
L321:
	.dbline 1194
	tst R20
	breq X146
	xjmp L342
X146:
X109:
	.dbline 1194
	.dbline 1195
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L347
L344:
	.dbline 1195
	.dbline 1196
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1197
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1198
; 		  	  		   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+28
	ldi R25,>_CANFileUploadPage+28
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1199
; 			  		   }
L345:
	.dbline 1195
	inc R22
L347:
	.dbline 1195
	cp R22,R10
	brlo L344
X110:
	.dbline 1201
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
	.dbline 1202
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 1203
; 					CANFileUploadPage.rFileType = CANFileUploadPage.buffer[16];
	lds R2,_CANFileUploadPage+28+16
	sts _CANFileUploadPage+21,R2
	.dbline 1204
; 					if (CANFileUploadPage.rFileType == 1){
	mov R24,R2
	cpi R24,1
	breq X147
	xjmp L356
X147:
X111:
	.dbline 1204
	.dbline 1205
; 					   CANFileUploadPage.compatibility = YES;
	ldi R24,1
	sts _CANFileUploadPage+293,R24
	.dbline 1208
; 					   //temp[0] = getFPGASoftwareRevisionBuild();
; 					   //temp[1] = (getFPGASoftwareRevisionMajor() << 4) | (getFPGASoftwareRevisionMinor());
; 					   temp[0] = SOFTWARE_BUILD;
	std y+2,R24
	.dbline 1209
; 					   temp[1] = SOFTWARE_MAJOR;
	clr R2
	std y+3,R2
	.dbline 1210
; 					   temp[1] = temp[1] << 4;
	mov R24,R2
	andi R24,#0x0F
	swap R24
	std y+3,R24
	.dbline 1211
; 					   temp[1] = temp[1] | SOFTWARE_MINOR;
	ori R24,1
	std y+3,R24
	.dbline 1212
; 					   for (i = 0; i < 2; i++){
	clr R22
	xjmp L368
L365:
	.dbline 1212
	.dbline 1213
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 1214
; 		  	  		   	   if (temp[i] < CANFileUploadPage.buffer[20+i])
	ldi R24,<_CANFileUploadPage+28+20
	ldi R25,>_CANFileUploadPage+28+20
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
	.dbline 1215
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+293,R2
L369:
	.dbline 1216
; 					   }
L366:
	.dbline 1212
	inc R22
L368:
	.dbline 1212
	cpi R22,2
	brlo L365
X113:
	.dbline 1218
; 		  			
; 					   for (i = 0; i < 2; i++){
	clr R22
	xjmp L377
L374:
	.dbline 1218
	.dbline 1219
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 1220
; 		  	  		   	   if (temp[i] > CANFileUploadPage.buffer[22+i])
	ldi R24,<_CANFileUploadPage+28+22
	ldi R25,>_CANFileUploadPage+28+22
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
	.dbline 1221
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+293,R2
L378:
	.dbline 1222
; 					   }
L375:
	.dbline 1218
	inc R22
L377:
	.dbline 1218
	cpi R22,2
	brlo L374
X115:
	.dbline 1224
; 		  			
; 					   for (i = 0; i < 16; i++){
	clr R22
	xjmp L386
L383:
	.dbline 1224
	.dbline 1225
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 1226
; 		  	  		   	   if (productName[i] != CANFileUploadPage.buffer[i])
	ldi R24,<_CANFileUploadPage+28
	ldi R25,>_CANFileUploadPage+28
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
	.dbline 1227
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+293,R2
L387:
	.dbline 1228
; 					   }
L384:
	.dbline 1224
	inc R22
L386:
	.dbline 1224
	cpi R22,16
	brlo L383
X117:
	.dbline 1229
; 		  			}
L356:
	.dbline 1231
; 					
; 					CANFileUploadPage.revisionMajor = CANFileUploadPage.buffer[18];
	lds R2,_CANFileUploadPage+28+18
	sts _CANFileUploadPage+1,R2
	.dbline 1232
; 					CANFileUploadPage.revisionMinor = CANFileUploadPage.buffer[19];
	lds R2,_CANFileUploadPage+28+19
	sts _CANFileUploadPage+2,R2
	.dbline 1234
; 					
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.buffer[28];
	lds R2,_CANFileUploadPage+28+28
	clr R3
	clr R4
	clr R5
	sts _CANFileUploadPage+22+1,R3
	sts _CANFileUploadPage+22,R2
	sts _CANFileUploadPage+22+2+1,R5
	sts _CANFileUploadPage+22+2,R4
	.dbline 1236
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
	.dbline 1237
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize | CANFileUploadPage.buffer[29];
	lds R2,_CANFileUploadPage+28+29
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
	.dbline 1238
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
	.dbline 1239
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize | CANFileUploadPage.buffer[30];
	lds R2,_CANFileUploadPage+28+30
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
	.dbline 1240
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
	.dbline 1241
; 					CANFileUploadPage.rFileSize = CANFileUploadPage.rFileSize | CANFileUploadPage.buffer[31];
	lds R2,_CANFileUploadPage+28+31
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
	.dbline 1243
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
	.dbline 1244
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
	sts _CANFileUploadPage+26+1,R7
	sts _CANFileUploadPage+26,R6
	.dbline 1246
; 					
; 		  			CANFileUploadPage.rFileCRC = CANFileUploadPage.buffer[36];
	lds R2,_CANFileUploadPage+28+36
	clr R3
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 1247
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC << 8;
	lds R2,_CANFileUploadPage+13
	lds R3,_CANFileUploadPage+13+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 1248
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC | CANFileUploadPage.buffer[37];
	lds R2,_CANFileUploadPage+28+37
	clr R3
	lds R4,_CANFileUploadPage+13
	lds R5,_CANFileUploadPage+13+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+13+1,R5
	sts _CANFileUploadPage+13,R4
	.dbline 1250
; 					
;   		 			CANFileUploadPage.CRC = getMessageCrc1(CANFileUploadPage.buffer, CANFileUploadPage.rlength, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+7
	lds R19,_CANFileUploadPage+7+1
	ldi R16,<_CANFileUploadPage+28
	ldi R17,>_CANFileUploadPage+28
	xcall _getMessageCrc1
	sts _CANFileUploadPage+9+1,R17
	sts _CANFileUploadPage+9,R16
	.dbline 1251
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
	.dbline 1252
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
L435:
	.dbline 1253
; 		  			if (upgrade_device != YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne X148
	xjmp L319
X148:
X120:
	.dbline 1253
	.dbline 1254
; 					   for (i = 0; i <= CANFileUploadPage.rlength; i++){
	clr R22
	xjmp L446
L443:
	.dbline 1254
	.dbline 1255
; 	   	  	  			   WDR();
	wdr
	.dbline 1256
; 			  			   CANFileUploadPage.buffer[i] = 0x00;
	ldi R24,<_CANFileUploadPage+28
	ldi R25,>_CANFileUploadPage+28
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1257
; 			  			   }
L444:
	.dbline 1254
	inc R22
L446:
	.dbline 1254
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R4,R22
	clr R5
	cp R2,R4
	cpc R3,R5
	brsh L443
X121:
	.dbline 1258
; 					   }
	.dbline 1259
; 	    } else {
	xjmp L319
L342:
	.dbline 1259
	.dbline 1260
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L452
L449:
	.dbline 1260
	.dbline 1261
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1262
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1263
; 		  	  	   	   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+28
	ldi R25,>_CANFileUploadPage+28
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1264
; 			 	   	   }
L450:
	.dbline 1260
	inc R22
L452:
	.dbline 1260
	cp R22,R10
	brlo L449
X122:
	.dbline 1265
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1266
; 	 	}
	.dbline 1267
; 	 } else if (MOb_buffer[MOB_identifier].message_type == CANMSG_UPGRADE_PAGE){
	xjmp L319
L318:
	.dbline 1267
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,65
	breq X149
	xjmp L456
X149:
X123:
	.dbline 1267
	.dbline 1268
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X150
	xjmp L459
X150:
X124:
	.dbline 1268
	.dbline 1269
; 	 	   CANFileUploadPage.message_type = CANMSG_UPGRADE_PAGE;
	ldi R24,65
	sts _CANFileUploadPage,R24
	.dbline 1270
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L464
L461:
	.dbline 1270
	.dbline 1271
; 	   	   	  WDR();
	wdr
	.dbline 1272
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1273
; 		  	  if (i < 2) {
	cpi R22,2
	brsh L465
X125:
	.dbline 1273
	.dbline 1274
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 1275
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 1276
; 				 }
	xjmp L466
L465:
	.dbline 1277
; 			  else if (i < 4){
	cpi R22,4
	brsh L471
X126:
	.dbline 1277
	.dbline 1278
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 1279
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 1280
; 				 }
	xjmp L472
L471:
	.dbline 1281
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+28-4
	ldi R25,>_CANFileUploadPage+28-4
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L472:
L466:
	.dbline 1282
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1285
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L462:
	.dbline 1270
	inc R22
L464:
	.dbline 1270
	cp R22,R10
	brsh X151
	xjmp L461
X151:
X127:
	.dbline 1286
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L457
L459:
	.dbline 1286
	tst R20
	breq X152
	xjmp L480
X152:
X128:
	.dbline 1286
	.dbline 1287
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L485
L482:
	.dbline 1287
	.dbline 1288
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1289
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1290
; 		  	  		   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+28
	ldi R25,>_CANFileUploadPage+28
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1291
; 			  		   }
L483:
	.dbline 1287
	inc R22
L485:
	.dbline 1287
	cp R22,R10
	brlo L482
X129:
	.dbline 1292
; 		  			CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	mov R2,R10
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 1293
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 1294
; 		  			CANFileUploadPage.CRC = getMessageCrc1(CANFileUploadPage.buffer, CANFileUploadPage.rlength, 0);
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+7
	lds R19,_CANFileUploadPage+7+1
	ldi R16,<_CANFileUploadPage+28
	ldi R17,>_CANFileUploadPage+28
	xcall _getMessageCrc1
	sts _CANFileUploadPage+9+1,R17
	sts _CANFileUploadPage+9,R16
	.dbline 1296
;   		 			
; 					setFileUploadBufferPageNumber();
	xcall _setFileUploadBufferPageNumber
	.dbline 1299
; 					//pageNum = (unsigned long)CANFileUploadPage.pageNumber;
; 					
; 					if (CANFileUploadPage.rPageNumber == CANFileUploadPage.pageNumber){
	lds R2,_CANFileUploadPage+17
	lds R3,_CANFileUploadPage+17+1
	lds R4,_CANFileUploadPage+19
	lds R5,_CANFileUploadPage+19+1
	cp R4,R2
	cpc R5,R3
	breq X153
	xjmp L494
X153:
X130:
	.dbline 1299
	.dbline 1302
; 					   //CANFileUploadPage.fileSizes[CANFileUploadPage.pageNumber] = CANFileUploadPage.fileSizeRemainder;
; 
; 					   CANFileUploadPage.fileCRC = getMessageCrc1(CANFileUploadPage.buffer+4, CANFileUploadPage.fileSizeRemainder, CANFileUploadPage.fileCRC);
	lds R2,_CANFileUploadPage+15
	lds R3,_CANFileUploadPage+15+1
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+26
	lds R19,_CANFileUploadPage+26+1
	ldi R16,<_CANFileUploadPage+28+4
	ldi R17,>_CANFileUploadPage+28+4
	xcall _getMessageCrc1
	movw R14,R16
	sts _CANFileUploadPage+15+1,R15
	sts _CANFileUploadPage+15,R14
	.dbline 1303
; 					   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+290,R2
	.dbline 1304
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+291,R2
	xjmp L506
L505:
	.dbline 1305
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 1306
; 					   		 WDR();
	wdr
	.dbline 1307
; 					   		 asProg(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, CANFileUploadPage.fileSizeRemainder);
	lds R2,_CANFileUploadPage+26
	lds R3,_CANFileUploadPage+26+1
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+28+4
	ldi R17,>_CANFileUploadPage+28+4
	xcall _asProg
	.dbline 1308
; 					   		 CANFileUploadPage.verifyOK = asVerify(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, CANFileUploadPage.fileSizeRemainder);
	lds R2,_CANFileUploadPage+26
	lds R3,_CANFileUploadPage+26+1
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+28+4
	ldi R17,>_CANFileUploadPage+28+4
	xcall _asVerify
	mov R14,R16
	sts _CANFileUploadPage+290,R14
	.dbline 1311
; 					   		 //asProg(&CANFileUploadPage.buffer[4], pageNum, CANFileUploadPage.fileSizeRemainder);
; 					   		 //CANFileUploadPage.verifyOK = asVerify(&CANFileUploadPage.buffer[4], pageNum, CANFileUploadPage.fileSizeRemainder);
; 					   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+291
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+291,R24
	.dbline 1312
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+291
	cp R24,R2
	brsh L519
X131:
	.dbline 1312
	.dbline 1313
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+292,R24
	.dbline 1314
; 								break;
	xjmp L495
L519:
	.dbline 1316
; 							 }
; 					   }
L506:
	.dbline 1305
	lds R2,_CANFileUploadPage+290
	tst R2
	breq L505
X132:
	.dbline 1317
;   		 			} else {
	xjmp L495
L494:
	.dbline 1317
	.dbline 1320
; 					   //CANFileUploadPage.fileSizes[CANFileUploadPage.pageNumber] = 256;
; 					   
; 					   CANFileUploadPage.fileCRC = getMessageCrc1(CANFileUploadPage.buffer+4, 256, CANFileUploadPage.fileCRC);
	lds R2,_CANFileUploadPage+15
	lds R3,_CANFileUploadPage+15+1
	std y+1,R3
	std y+0,R2
	ldi R18,256
	ldi R19,1
	ldi R16,<_CANFileUploadPage+28+4
	ldi R17,>_CANFileUploadPage+28+4
	xcall _getMessageCrc1
	movw R14,R16
	sts _CANFileUploadPage+15+1,R15
	sts _CANFileUploadPage+15,R14
	.dbline 1321
;   		 			   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+290,R2
	.dbline 1322
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+291,R2
	xjmp L530
L529:
	.dbline 1323
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 1324
; 					   		 WDR();
	wdr
	.dbline 1325
; 					   		 asProg(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
	ldi R24,256
	ldi R25,1
	std y+1,R25
	std y+0,R24
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+28+4
	ldi R17,>_CANFileUploadPage+28+4
	xcall _asProg
	.dbline 1326
; 					   		 CANFileUploadPage.verifyOK = asVerify(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
	ldi R24,256
	ldi R25,1
	std y+1,R25
	std y+0,R24
	lds R18,_CANFileUploadPage+17
	lds R19,_CANFileUploadPage+17+1
	ldi R16,<_CANFileUploadPage+28+4
	ldi R17,>_CANFileUploadPage+28+4
	xcall _asVerify
	mov R14,R16
	sts _CANFileUploadPage+290,R14
	.dbline 1329
; 					   		 //asProg(&CANFileUploadPage.buffer[4], pageNum, 256);
; 					   		 //CANFileUploadPage.verifyOK = asVerify(&CANFileUploadPage.buffer[4], pageNum, 256);
; 					   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+291
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+291,R24
	.dbline 1330
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+291
	cp R24,R2
	brsh L541
X133:
	.dbline 1330
	.dbline 1331
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+292,R24
	.dbline 1332
; 								break;
	xjmp L531
L541:
	.dbline 1334
; 							}
; 					    }
L530:
	.dbline 1323
	lds R2,_CANFileUploadPage+290
	tst R2
	breq L529
X134:
L531:
	.dbline 1335
; 					}
L495:
	.dbline 1337
; 					
; 					if (CANFileUploadPage.verifyOK == NO)
	lds R2,_CANFileUploadPage+290
	tst R2
	brne L545
X135:
	.dbline 1338
; 					   NOP();
	nop
L545:
	.dbline 1340
; 					   
; 					if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	breq X154
	xjmp L457
X154:
X136:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	lds R4,_CANFileUploadPage+9
	lds R5,_CANFileUploadPage+9+1
	cp R4,R2
	cpc R5,R3
	breq X155
	xjmp L457
X155:
X137:
	.dbline 1341
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1348
; 		  			
; 					//for (i = 0; i <= CANFileUploadPage.length; i++){
; 	   	  	  		//	WDR();
; 			  		//	CANFileUploadPage.buffer[i] = 0x00;
; 			  		//	}
; 					
; 	    } else {
	xjmp L457
L480:
	.dbline 1348
	.dbline 1349
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	xjmp L557
L554:
	.dbline 1349
	.dbline 1350
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1351
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1352
; 		  	  	   	   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	mov R2,R22
	clr R3
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R2
	adc R31,R3
	ldi R24,<_CANFileUploadPage+28
	ldi R25,>_CANFileUploadPage+28
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1353
; 			 	   	   }
L555:
	.dbline 1349
	inc R22
L557:
	.dbline 1349
	cp R22,R10
	brlo L554
X138:
	.dbline 1354
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1355
; 		}
	.dbline 1356
;    } else {
	xjmp L457
L456:
	.dbline 1356
	.dbline 1357
; 	 if (broadcast_message == NO){
	tst R12
	brne L561
X139:
	.dbline 1357
	.dbline 1359
; 	    
; 		for (i = 0; i < message_length; i++){
	clr R22
	xjmp L566
L563:
	.dbline 1359
	.dbline 1360
; 	   	  WDR();
	wdr
	.dbline 1361
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1362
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
	.dbline 1363
; 		  }
L564:
	.dbline 1359
	inc R22
L566:
	.dbline 1359
	cp R22,R10
	brlo L563
X140:
	.dbline 1365
; 	
; 	 	DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R20
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1366
; 		}
	xjmp L562
L561:
	.dbline 1368
; 	 else
; 	    NOP();
	nop
L562:
	.dbline 1369
; 	 }
L457:
L319:
	.dbline 1370
;    }  
L296:
	.dbline -2
L294:
	.dbline 0 ; func end
	adiw R28,12
	xjmp pop_xgsetF0FC
	.dbsym l pageSize 8 l
	.dbsym l pageNum 4 l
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
	.dbline 1383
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
	.dbline 1387
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L572
L569:
	.dbline 1387
	.dbline 1388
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
	.dbline 1389
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1390
; 	 }
L570:
	.dbline 1387
	subi R20,255  ; offset = 1
	sbci R21,255
L572:
	.dbline 1387
	cp R20,R18
	cpc R21,R19
	brlt L569
X156:
	.dbline 1391
;  return crc;
	movw R16,R10
	.dbline -2
L568:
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
	.dbline 1395
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1399
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L577
L574:
	.dbline 1399
	.dbline 1400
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
	.dbline 1401
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1402
; 	 }
L575:
	.dbline 1399
	subi R20,255  ; offset = 1
	sbci R21,255
L577:
	.dbline 1399
	cp R20,R18
	cpc R21,R19
	brlt L574
X157:
	.dbline 1403
;  return crc;
	movw R16,R10
	.dbline -2
L573:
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
	.dbline 1409
; }
; #define MOB_TX_BUFFER_MIN	   4
; #define MOB_TX_BUFFER_MAX	   9
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 1410
;  CANinit();
	xcall _CANinit
	.dbline 1412
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1413
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L578:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 1418
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1419
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1419
	clr R18
	xjmp L581
L580:
	.dbline 1420
;  while (i == MOB_TX_BUFFER_LAST_FRAME){   //RX MObs
	.dbline 1421
;  	 WDR();
	wdr
	.dbline 1423
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1425
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1427
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1430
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
	.dbline 1431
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
	.dbline 1432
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
	.dbline 1433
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
	.dbline 1434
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
	.dbline 1435
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1436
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
	.dbline 1437
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1440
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
	.dbline 1442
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
	.dbline 1445
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1446
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1447
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1448
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1450
;  	 
; 	 WDR();
	wdr
	.dbline 1453
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1454
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1456
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1457
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1459
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1460
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1462
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L594
L591:
	.dbline 1463
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L592:
	.dbline 1462
	inc R18
L594:
	.dbline 1462
	cpi R18,8
	brlo L591
X158:
	.dbline 1464
;  	 i++;
	inc R16
	.dbline 1465
; 	 }
L581:
	.dbline 1420
	tst R16
	brne X170
	xjmp L580
X170:
X159:
	xjmp L596
L595:
	.dbline 1467
; 
;  while (i == MOB_TX_BUFFER_FIRST_FRAME){   //RX MObs
	.dbline 1468
;  	 WDR();
	wdr
	.dbline 1470
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1472
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1474
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1477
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
	.dbline 1478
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
	.dbline 1479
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
	.dbline 1480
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
	.dbline 1481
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
	.dbline 1482
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1483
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
	.dbline 1484
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1487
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
	.dbline 1489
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
	.dbline 1492
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1493
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1494
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1495
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1497
;  	 
; 	 WDR();
	wdr
	.dbline 1500
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1501
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1503
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1504
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1506
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1507
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1509
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L609
L606:
	.dbline 1510
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L607:
	.dbline 1509
	inc R18
L609:
	.dbline 1509
	cpi R18,8
	brlo L606
X160:
	.dbline 1511
;  	 i++;
	inc R16
	.dbline 1512
; 	 }
L596:
	.dbline 1467
	cpi R16,1
	brne X171
	xjmp L595
X171:
X161:
	xjmp L611
L610:
	.dbline 1514
; 	 
;  while (i < MOB_TX_BUFFER_MIN){   //RX MObs
	.dbline 1515
;  	 WDR();
	wdr
	.dbline 1517
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1519
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1521
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1524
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
	.dbline 1525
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
	.dbline 1526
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
	.dbline 1527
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
	.dbline 1528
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
	.dbline 1529
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1530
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
	.dbline 1531
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1534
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
	.dbline 1536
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
	.dbline 1539
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1540
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1541
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1542
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1544
;  	 
; 	 WDR();
	wdr
	.dbline 1547
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1548
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1550
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1551
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1553
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1554
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1556
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L624
L621:
	.dbline 1557
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L622:
	.dbline 1556
	inc R18
L624:
	.dbline 1556
	cpi R18,8
	brlo L621
X162:
	.dbline 1558
;  	 i++;
	inc R16
	.dbline 1559
; 	 }
L611:
	.dbline 1514
	cpi R16,4
	brsh X172
	xjmp L610
X172:
X163:
	xjmp L626
L625:
	.dbline 1562
;  
;  #ifdef TRANSMIT_MOB
;  while (i < (MOB_TX_BUFFER_MAX+1)){  //TX MObs
	.dbline 1563
;  	 WDR();
	wdr
	.dbline 1565
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1567
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1569
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1571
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
	.dbline 1572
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
	.dbline 1573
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
	.dbline 1574
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1575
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
	.dbline 1576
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
	.dbline 1577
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
	.dbline 1578
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1582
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
	.dbline 1585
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
	.dbline 1588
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
	.dbline 1591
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
	.dbline 1593
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1594
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1595
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1596
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1598
; 	 
; 	 WDR();
	wdr
	.dbline 1601
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1602
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1604
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1605
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1607
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1608
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1610
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L643
L640:
	.dbline 1611
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L641:
	.dbline 1610
	inc R18
L643:
	.dbline 1610
	cpi R18,8
	brlo L640
X164:
	.dbline 1612
;      i++;
	inc R16
	.dbline 1613
;  	 }
L626:
	.dbline 1562
	cpi R16,10
	brsh X173
	xjmp L625
X173:
X165:
	xjmp L645
L644:
	.dbline 1616
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1617
;  	 WDR();
	wdr
	.dbline 1619
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1621
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1623
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1625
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
	.dbline 1626
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1627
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
	.dbline 1628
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
	.dbline 1629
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
	.dbline 1630
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1631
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
	.dbline 1632
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1635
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
	.dbline 1637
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
	.dbline 1640
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1641
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1642
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1643
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1645
; 	 	 
; 	 WDR();
	wdr
	.dbline 1648
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1649
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1651
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1652
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1654
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1655
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1657
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L658
L655:
	.dbline 1658
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L656:
	.dbline 1657
	inc R18
L658:
	.dbline 1657
	cpi R18,8
	brlo L655
X166:
	.dbline 1659
;      i++;
	inc R16
	.dbline 1660
;  	 }
L645:
	.dbline 1616
	cpi R16,14
	brsh X174
	xjmp L644
X174:
X167:
	xjmp L660
L659:
	.dbline 1662
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1663
;  	 WDR();
	wdr
	.dbline 1665
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1667
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1669
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1671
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
	.dbline 1672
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
	.dbline 1673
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
	.dbline 1675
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
	.dbline 1676
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1677
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1678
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
	.dbline 1679
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1682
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
	.dbline 1685
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1686
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1687
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1688
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1690
; 	 
; 	 WDR();
	wdr
	.dbline 1693
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1694
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1696
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1697
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1699
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1700
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1702
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L672
L669:
	.dbline 1703
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L670:
	.dbline 1702
	inc R18
L672:
	.dbline 1702
	cpi R18,8
	brlo L669
X168:
	.dbline 1704
;      i++;
	inc R16
	.dbline 1705
;  	 }
L660:
	.dbline 1662
	cpi R16,14
	brne X175
	xjmp L659
X175:
X169:
	.dbline -2
L579:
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
	.dbline 1710
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1713
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1714
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1717
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1718
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1720
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1723
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1725
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1727
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1731
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1734
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1735
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1737
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L673:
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
	.dbline 1744
;  
;  //timer0_init();
;  //timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1747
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
	.dbline 1748
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X178
	xjmp L675
X178:
X176:
	.dbline 1748
	.dbline 1750
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X179
	xjmp L677
X179:
X177:
	.dbline 1750
	.dbline 1751
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1752
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1754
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
	.dbline 1755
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
	.dbline 1757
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
	.dbline 1758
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
	.dbline 1760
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
	.dbline 1761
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
	.dbline 1762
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
	.dbline 1763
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
	.dbline 1764
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1765
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1767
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
	.dbline 1768
; 		}
	xjmp L676
L677:
	.dbline 1769
; 	else{
	.dbline 1770
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1771
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1773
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
	.dbline 1774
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
	.dbline 1775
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
	.dbline 1776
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
	.dbline 1777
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
	.dbline 1778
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
	.dbline 1779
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
	.dbline 1780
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
	.dbline 1781
; 		frames_transmitted++;
	inc R20
	.dbline 1783
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1785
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
	.dbline 1786
; 		}
	.dbline 1787
; 	}
	xjmp L676
L675:
	.dbline 1789
; 	
;  else{
	.dbline 1790
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1791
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
	.dbline 1793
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
	.dbline 1794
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
	.dbline 1795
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
	.dbline 1796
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
	.dbline 1797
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
	.dbline 1798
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
	.dbline 1799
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
	.dbline 1800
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
	.dbline 1801
;    frames_transmitted = 0;
	clr R20
	.dbline 1803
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
	.dbline 1804
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1806
;    //COM_ACTIVITY_LED_OFF;
;    }
L676:
	.dbline 1808
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L674:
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
	.dbline 1814
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1817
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
	.dbline 1818
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X182
	xjmp L725
X182:
X180:
	.dbline 1818
	.dbline 1819
;  	if (frames_transmitted == 0){
	tst R20
	breq X183
	xjmp L727
X183:
X181:
	.dbline 1819
	.dbline 1821
; 	   	//COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1822
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1824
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
	.dbline 1825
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
	.dbline 1827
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
	.dbline 1828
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
	.dbline 1830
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
	.dbline 1831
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
	.dbline 1832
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
	.dbline 1833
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
	.dbline 1834
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1835
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1837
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
	.dbline 1838
; 		}
	xjmp L726
L727:
	.dbline 1839
; 	else{
	.dbline 1840
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1841
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1843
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
	.dbline 1844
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
	.dbline 1845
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
	.dbline 1846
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
	.dbline 1847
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
	.dbline 1848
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
	.dbline 1849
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
	.dbline 1850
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
	.dbline 1851
; 		frames_transmitted++;
	inc R20
	.dbline 1853
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1855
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
	.dbline 1856
; 		}
	.dbline 1857
; 	}
	xjmp L726
L725:
	.dbline 1859
; 	
;  else{
	.dbline 1860
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1861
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
	.dbline 1863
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
	.dbline 1864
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
	.dbline 1865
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
	.dbline 1866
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
	.dbline 1867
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
	.dbline 1868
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
	.dbline 1869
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
	.dbline 1870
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
	.dbline 1871
;    frames_transmitted = 0;
	clr R20
	.dbline 1873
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
	.dbline 1874
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1876
;    //COM_ACTIVITY_LED_OFF;
;    }
L726:
	.dbline 1878
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L724:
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
	.dbline 1965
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
	.dbline 1966
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1967
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1967
	clr R12
	.dbline 1969
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L775
X184:
	.dbline 1969
	.dbline 1970
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1971
; 	}
	xjmp L776
L775:
	.dbline 1972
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
	breq X189
	xjmp L777
X189:
X185:
	.dbline 1972
	.dbline 1974
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X190
	xjmp L780
X190:
X186:
	.dbline 1974
	.dbline 1976
;  	 
; 	 WDR();
	wdr
	.dbline 1978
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
	.dbline 1979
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
	.dbline 1980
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
	.dbline 1981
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
	.dbline 1983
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
	.dbline 1984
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
	.dbline 1985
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
	.dbline 1988
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1990
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L791
L788:
	.dbline 1990
	.dbline 1991
; 	   	  WDR();
	wdr
	.dbline 1992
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
	.dbline 1993
; 	  	  }
L789:
	.dbline 1990
	inc R10
L791:
	.dbline 1990
	lds R2,_length
	cp R10,R2
	brlo L788
X187:
	.dbline 1996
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
	.dbline 1999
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
	.dbline 2002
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
	.dbline 2005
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
	.dbline 2010
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 2011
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
	.dbline 2013
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 2015
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 2025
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
	rjmp L799
X188:
	.dbline 2025
	.dbline 2026
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 2027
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
	.dbline 2028
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 2029
; 	  	 }
L799:
	.dbline 2030
; 	  }
L780:
	.dbline 2031
; 	}
L777:
L776:
	.dbline -2
L774:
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
	.dbline 2035
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 2039
;  unsigned char i;
;   
;  //else{ 
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L804
L803:
	.dbline 2040
;   while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 2041
; 	WDR();
	wdr
	.dbline 2043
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
	breq L806
X191:
	.dbline 2043
	.dbline 2044
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 2045
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L809
X192:
	.dbline 2045
	.dbline 2046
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
	.dbline 2047
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 2048
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L812
X193:
	.dbline 2048
	.dbline 2049
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 2051
; 			 //completed_CAN_tx = YES;
; 			 }
L812:
	.dbline 2052
; 		  }
L809:
	.dbline 2053
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L814
X194:
	.dbline 2053
	.dbline 2054
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 2055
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
	.dbline 2056
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 2057
; 		  }
L814:
	.dbline 2058
; 	  }
L806:
	.dbline 2059
; 	i++;
	inc R20
	.dbline 2060
; 	}
L804:
	.dbline 2040
	cpi R20,10
	brsh X198
	xjmp L803
X198:
X195:
	.dbline 2062
;  
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L818
L817:
	.dbline 2063
;   while(i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 2064
;     WDR();
	wdr
	.dbline 2066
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
	brne L820
X196:
	.dbline 2066
	.dbline 2067
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 2068
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 2069
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 2070
; 	  	  }
L820:
	.dbline 2072
; 	//   }
; 	i++;
	inc R20
	.dbline 2073
; 	}
L818:
	.dbline 2063
	cpi R20,10
	brlo L817
X197:
	.dbline -2
L802:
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
	.dbline 2078
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 2079
;  unsigned char error = 0;
	clr R16
	.dbline 2082
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L824
X199:
	.dbline 2082
	.dbline 2083
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 2085
; 	//CANSTMOB != BIT4;
; 	}
L824:
	.dbline 2086
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L826
X200:
	.dbline 2086
	.dbline 2087
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 2089
; 	//CANSTMOB != BIT3;
; 	}
L826:
	.dbline 2090
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L828
X201:
	.dbline 2090
	.dbline 2091
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 2093
; 	//CANSTMOB != BIT2;
; 	}
L828:
	.dbline 2094
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L830
X202:
	.dbline 2094
	.dbline 2095
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 2097
; 	//CANSTMOB != BIT1;
; 	}
L830:
	.dbline 2098
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L832
X203:
	.dbline 2098
	.dbline 2099
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 2101
; 	//CANSTMOB != BIT0;
; 	}
L832:
	.dbline 2103
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 2104
;  if (error == 0)
	tst R16
	brne L834
X204:
	.dbline 2105
;  	NOP();
	nop
L834:
	.dbline 2107
; 	
;  return error;
	.dbline -2
L823:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 2111
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 2112
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L836:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 2116
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 2117
;  unsigned char i=0;
	.dbline 2119
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 2120
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 2121
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2122
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 2123
;  i = MOB_TX_BUFFER_MIN;
	ldi R16,4
	xjmp L839
L838:
	.dbline 2124
;  while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 2125
; 	WDR();
	wdr
	.dbline 2126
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
	.dbline 2127
; 	i++;
	inc R16
	.dbline 2128
; 	}
L839:
	.dbline 2124
	cpi R16,10
	brlo L838
X205:
	.dbline 2129
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L837:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 2133
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 2139
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  //PARAMETER_UPDATE();
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L843
X206:
	.dbline 2139
	.dbline 2141
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 2142
; 	}
L843:
	.dbline 2144
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L845
X207:
	.dbline 2144
	.dbline 2145
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 2148
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 2149
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 2151
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 2152
; 	}			
L845:
	.dbline 2153
;  if ((alteraProgReady == YES) && (alteraEraseComplete == NO) && (alteraProgStart == NO)){
	lds R24,_alteraProgReady
	cpi R24,1
	brne L847
X208:
	lds R2,_alteraEraseComplete
	tst R2
	brne L847
X209:
	lds R2,_alteraProgStart
	tst R2
	brne L847
X210:
	.dbline 2153
	.dbline 2154
;  	asMain();
	xcall _asMain
	.dbline 2155
; 	alteraEraseComplete = YES;
	ldi R24,1
	sts _alteraEraseComplete,R24
	.dbline 2156
; 	alteraProgReady = NO;
	clr R2
	sts _alteraProgReady,R2
	.dbline 2157
; 	}
L847:
	.dbline 2158
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L849
X211:
	.dbline 2158
	.dbline 2159
;  	if (upgrade_device == YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne L854
X212:
	.dbline 2159
	.dbline 2160
; 	   CLI();
	cli
	.dbline 2161
; 	   eepromWriteByte(BOOT_CONTROL, BOOTC_RUNLDR);
	ldi R18,1
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 2162
; 	   }
	xjmp L854
L853:
	.dbline 2165
; 	   
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L854:
	.dbline 2164
	xjmp L853
L849:
	.dbline -2
L842:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\CAN-05.c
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
	.blkb 294
	.dbstruct 0 294 CANFILEUploadPage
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
	.dbfield 26 fileSizeRemainder i
	.dbfield 28 buffer A[260:260]c
	.dbfield 288 pageCount i
	.dbfield 290 verifyOK c
	.dbfield 291 verifyCount c
	.dbfield 292 verifyFailure c
	.dbfield 293 compatibility c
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
