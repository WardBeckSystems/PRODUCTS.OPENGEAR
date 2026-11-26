	.module CAN.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[100:100]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[100:100]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e reboot_device _reboot_device c
_upgrade_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e upgrade_device _upgrade_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e MOB_error _MOB_error c
_OSTick::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e OSTick _OSTick l
_prevOSTick::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbsym e prevOSTick _prevOSTick l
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
	.dbfunc e getCANFileUploadType _getCANFileUploadType fc
	.even
_getCANFileUploadType::
	.dbline -1
	.dbline 151
; // CAN.C
; 
; //#include <iom128v.h>
; //#include <ioCAN128v.h>
; //#include <macros.h>
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "Ross Video/process.h"
; #include "Ross Video/eeprom.h"
; #include "CAN.h"
; #include "AlteraActiveSerialDriver/as.h"
; #include "Dashboard1.h"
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
; unsigned char message_test_buffer[100], message_index = 0;
; unsigned char MOB_test_buffer[100] = {0}, MOB_test_index = 0;
; unsigned char MOB_read_buffer[100] = {0}, source_test_index = 0;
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
; unsigned long OSTick=0, prevOSTick=0;
; 
; CanBuffer MOb_buffer[NO_MOb_buffers];
; 
; 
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
; unsigned char getCANFileUploadType(void){
	.dbline 152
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
	.dbline 155
; }		 
; 
; unsigned char getFileUploadBufferFileType(void){
	.dbline 156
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
	.dbline 159
; }		 
; 
; unsigned char getFileUploadBufferPageNumberMSB(void){
	.dbline 160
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
	.dbline 163
; }		 
; 
; unsigned char getFileUploadBufferPageNumberLSB(void){
	.dbline 164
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
	.dbline 167
; }		 
; 
; unsigned int getFileUploadBufferPageNumber(void){
	.dbline 168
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
	.dbline 171
; }
; 
; unsigned char getCANFileUploadCompatibility(void){
	.dbline 172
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
	.dbline 175
; }
; 		 		 
; void setFileUploadBufferPageNumber(void){
	.dbline 176
; 		 CANFileUploadPage.pageNumber = CANFileUploadPage.buffer[2];
	lds R2,_CANFileUploadPage+27+2
	clr R3
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 177
; 		 CANFileUploadPage.pageNumber = CANFileUploadPage.pageNumber << 8;
	lds R2,_CANFileUploadPage+17
	lds R3,_CANFileUploadPage+17+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 178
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
	.dbline 181
; }
; 
; unsigned char checkCANUploadFileCRCOK(void){
	.dbline 182
; 		 if (CANFileUploadPage.fileCRC == CANFileUploadPage.rFileCRC) 	return YES;
	lds R2,_CANFileUploadPage+13
	lds R3,_CANFileUploadPage+13+1
	lds R4,_CANFileUploadPage+15
	lds R5,_CANFileUploadPage+15+1
	cp R4,R2
	cpc R5,R3
	brne L30
X0:
	.dbline 182
	ldi R16,1
	xjmp L29
L30:
	.dbline 183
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
	.dbline 186
; }
; 
; unsigned char compareBuffers( char alteraConfigData[], char alteraConfigData1[], int bytesPerPage ){
	xjmp L36
L35:
	.dbline 191
; 
; 	unsigned char result;
; 	unsigned int i;
; 	
; 	while (i < bytesPerPage){
	.dbline 192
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
	.dbline 193
; 	   	  	 return 0;
	clr R16
	xjmp L34
L38:
	.dbline 194
; 		  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 195
; 		  }	
L36:
	.dbline 191
	ldd R0,y+2
	ldd R1,y+3
	cp R20,R0
	cpc R21,R1
	brlo L35
X2:
	.dbline 197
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
	.dbline 200
; }
; 
; void setFPGASoftwareRevision( char letter, char build, char major, char minor){
	.dbline 201
; 	 eepromWriteByte(FPGA_LETTER, letter);
	mov R18,R12
	ldi R16,4080
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 202
; 	 eepromWriteByte(FPGA_BUILD, build);
	mov R18,R10
	ldi R16,4081
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 203
; 	 eepromWriteByte(FPGA_MAJOR, major);
	ldd R18,y+2
	ldi R16,4082
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 204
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
	.dbline 207
; }
; 
; unsigned char getFPGASoftwareRevisionMajor(void){
	.dbline 208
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
	.dbline 211
; }
; 
; unsigned char getFPGASoftwareRevisionMinor(void){
	.dbline 212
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
	.dbline 215
; }
; 
; unsigned char getFPGASoftwareRevisionLetter(void){
	.dbline 216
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
	.dbline 219
; }
; 
; unsigned char getFPGASoftwareRevisionBuild(void){
	.dbline 220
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
	.dbline 223
; }
; 
; unsigned char getCANUploadVerifyFailure(void){
	.dbline 224
; 	 return CANFileUploadPage.verifyFailure;
	lds R16,_CANFileUploadPage+291
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getOSTick _getOSTick fl
	.even
_getOSTick::
	.dbline -1
	.dbline 227
; }
; 
; unsigned long getOSTick(void){
	.dbline 228
; 	 return OSTick;
	lds R18,_OSTick+2
	lds R19,_OSTick+2+1
	lds R16,_OSTick
	lds R17,_OSTick+1
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getProcessingTime _getProcessingTime fl
; processingTime -> y+0
;           time -> y+8
	.even
_getProcessingTime::
	xcall push_arg4
	xcall push_xgsetF000
	sbiw R28,4
	.dbline -1
	.dbline 231
; }
; 
; unsigned long getProcessingTime(unsigned long time){
	.dbline 234
; 	 unsigned long processingTime;
; 	 
; 	 if (time < prevOSTick) 	processingTime = (0xFFFFFFFF - prevOSTick) + time;
	lds R4,_prevOSTick+2
	lds R5,_prevOSTick+2+1
	lds R2,_prevOSTick
	lds R3,_prevOSTick+1
	ldd R6,y+8
	ldd R7,y+9
	ldd R8,y+10
	ldd R9,y+11
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brsh L49
X3:
	.dbline 234
	ldi R20,255
	ldi R21,255
	ldi R22,255
	ldi R23,255
	sub R20,R2
	sbc R21,R3
	sbc R22,R4
	sbc R23,R5
	add R20,R6
	adc R21,R7
	adc R22,R8
	adc R23,R9
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	xjmp L50
L49:
	.dbline 235
; 	 else  	  					processingTime = time - prevOSTick;
	lds R4,_prevOSTick+2
	lds R5,_prevOSTick+2+1
	lds R2,_prevOSTick
	lds R3,_prevOSTick+1
	ldd R6,y+8
	ldd R7,y+9
	ldd R8,y+10
	ldd R9,y+11
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
L50:
	.dbline 237
; 	 
; 	 prevOSTick = time;
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	sts _prevOSTick+1,R3
	sts _prevOSTick,R2
	sts _prevOSTick+2+1,R5
	sts _prevOSTick+2,R4
	.dbline 239
; 	 
; 	 return processingTime;
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	.dbline -2
L48:
	.dbline 0 ; func end
	adiw R28,4
	xcall pop_xgsetF000
	adiw R28,4
	ret
	.dbsym l processingTime 0 l
	.dbsym l time 8 l
	.dbend
	.dbfunc e clearCANFileUploadHeader _clearCANFileUploadHeader fV
	.even
_clearCANFileUploadHeader::
	.dbline -1
	.dbline 241
; }	 	 
; void clearCANFileUploadHeader(void){
	.dbline 242
;     CANFileUploadPage.message_type = 0;
	clr R2
	sts _CANFileUploadPage,R2
	.dbline 243
; 	CANFileUploadPage.index = 0;
	clr R3
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 244
; 	CANFileUploadPage.length = 0;		  // actual length
	sts _CANFileUploadPage+5+1,R3
	sts _CANFileUploadPage+5,R2
	.dbline 245
; 	CANFileUploadPage.rlength = 0;	  	  // received length from header
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 246
; 	CANFileUploadPage.CRC = 0;		  	  // actual calculated CRC
	sts _CANFileUploadPage+9+1,R3
	sts _CANFileUploadPage+9,R2
	.dbline 247
; 	CANFileUploadPage.rCRC = 0;		  	  // received CRC from header
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 248
; 	CANFileUploadPage.rFileCRC = 0;	  	  // received File CRC from header
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 249
; 	CANFileUploadPage.fileCRC = 0;	  	  // actual calculated File CRC
	sts _CANFileUploadPage+15+1,R3
	sts _CANFileUploadPage+15,R2
	.dbline 250
; 	CANFileUploadPage.pageNumber = 0;	  // actual pageNumber
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 251
; 	CANFileUploadPage.rPageNumber= 0;  	  // calculated pageNumber
	sts _CANFileUploadPage+19+1,R3
	sts _CANFileUploadPage+19,R2
	.dbline 252
; 	CANFileUploadPage.rFileType = 0;	  // received File Type from header
	sts _CANFileUploadPage+21,R2
	.dbline 253
; 	CANFileUploadPage.rFileSize = 0;	  // received File Size from header
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _CANFileUploadPage+22+1,R25
	sts _CANFileUploadPage+22,R24
	sts _CANFileUploadPage+22+2+1,R27
	sts _CANFileUploadPage+22+2,R26
	.dbline 254
; 	CANFileUploadPage.fileSizeRemainder = 0;		  // the calulated number of bytes remaining on the last page
	sts _CANFileUploadPage+26,R2
	.dbline 255
; 	CANFileUploadPage.verifyFailure = NO;
	sts _CANFileUploadPage+291,R2
	.dbline -2
L51:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 267
; 	  
; }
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
	.dbline 268
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 269
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 270
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 271
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 272
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 273
;  TIMSK0 = BIT0; //enable timer0 overflow interrupt
	ldi R24,1
	sts 110,R24
	.dbline -2
L65:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _timer0_ovf_isr
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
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
	.dbline 285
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
	.dbline 288
;  unsigned char temp;
;  
;  WDR();
	wdr
	.dbline 290
;  //OSTick++;
;  PORTG ^= BIT0;
	ldi R24,1
	in R2,0x14
	eor R2,R24
	out 0x14,R2
	.dbline 293
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X8
	xjmp L67
X8:
X4:
	.dbline 293
	.dbline 295
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R16,100
	.dbline 297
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
	.dbline 299
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R16
	brsh L69
X5:
	.dbline 300
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L70
L69:
	.dbline 302
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L70:
	.dbline 311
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
	brsh L71
X6:
	.dbline 311
	.dbline 312
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 313
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L72
X7:
	.dbline 314
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 315
; 	   }
	xjmp L72
L71:
	.dbline 316
; 	else{
	.dbline 317
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 318
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 319
; 		}
L72:
	.dbline 321
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 322
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 323
; 	}
	xjmp L68
L67:
	.dbline 325
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L68:
	.dbline 327
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
	ldi R24,131
	out 0x26,R24
	.dbline -2
L66:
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
	.dbline 338
; }
; #define TX_FRAMES		        10
; #define TX_INITIALIZE		  (1000*slot_address)
; #define TX_HEARTBEAT		 (10000)
; /**************************************************/
; //TIMER1 initialize - prescale:64
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 100uSec
; // actual value: 96.000uSec (4.0%)
; void timer1_init(void)
; {
	.dbline 339
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 343
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0xF4;
;  
;  TCNT1H = 0xD1; //setup
	ldi R24,209
	sts 133,R24
	.dbline 344
;  TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 346
;  
;  OCR1AH = 0x00;
	sts 137,R2
	.dbline 347
;  OCR1AL = 0x0C;
	ldi R24,12
	sts 136,R24
	.dbline 348
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 349
;  OCR1BL = 0x0C;
	sts 138,R24
	.dbline 350
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 351
;  OCR1CL = 0x0C;
	sts 140,R24
	.dbline 352
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 353
;  ICR1L  = 0x0C;
	sts 134,R24
	.dbline 354
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 355
;  TCCR1B = 0x03; //start Timer
	ldi R24,3
	sts 129,R24
	.dbline 356
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer1_ovf_isr
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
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
	.dbline 361
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 365
; // #ifdef TIMER1_GENERATE_PULSE
; // TOGGLE_TIMER1_PIN;
; // #endif
;  WDR();
	wdr
	.dbline 367
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 370
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	brne X20
	xjmp L77
X20:
X9:
	.dbline 370
	.dbline 371
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 372
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 373
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 380
;  	
; 	#ifdef TIMER1_GENERATE_PULSE
;  	TOGGLE_TIMER1_PIN;
;  	#endif
;  
;     #ifdef M6205C
; 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L79
X10:
	.dbline 380
	.dbline 381
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 382
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 383
; 	   }
L79:
	.dbline 386
; 	#endif
; 	
; 	if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L81
X11:
	.dbline 386
	.dbline 387
;    	   TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 388
;    	   TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 389
;    	   if (tx_interrupt_counter > TX_FRAMES){
	ldi R24,10
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L83
X12:
	.dbline 389
	.dbline 390
;    	   	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 391
; 	   	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 392
; 	   	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 399
;    	  
; 	   	  #ifdef TIMER1_GENERATE_PULSE
;  	   	  TOGGLE_TIMER1_PIN;
;  	   	  #endif
;  
;  		  #ifdef M6205C
; 		  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L85
X13:
	.dbline 399
	.dbline 400
; 	   	  	 parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 401
; 	   	  	 parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 402
; 	   	  }
L85:
	.dbline 405
; 		  #endif
; 	
; 	   	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 406
;    	   	  }
	xjmp L78
L83:
	.dbline 407
;    	   else{
	.dbline 408
;    	   	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 409
;    	   	  }
	.dbline 410
; 	   }
	xjmp L78
L81:
	.dbline 411
; 	else{
	.dbline 412
; 	   if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L87
X14:
	.dbline 412
	.dbline 413
;    	     TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 414
;    		 TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 417
; 		 //TCNT1H = 0xD1; //reload counter high value
;          //TCNT1L = 0x20; //reload counter low value
;    	   	 }
	xjmp L78
L87:
	.dbline 418
; 	   else{
	.dbline 421
; 	     //TCNT1H = 0xD1; //reload counter high value
;          //TCNT1L = 0x20; //reload counter low value
; 		 TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 422
;    		 TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 423
; 		 } 
	.dbline 424
; 	   }
	.dbline 425
; 	}
	xjmp L78
L77:
	.dbline 426
;  else if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	breq X21
	xjmp L89
X21:
X15:
	.dbline 426
	.dbline 428
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 429
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 433
;    //TCNT1H = 0xD1; //reload counter high value
;    //TCNT1L = 0x20; //reload counter low value
;    //if (tx_interrupt_counter > TX_ONE_SECOND){
;    if (tx_interrupt_counter > TX_INITIALIZE){
	lds R18,_slot_address
	clr R19
	ldi R16,1000
	ldi R17,3
	xcall empy16s
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R16,R2
	cpc R17,R3
	brsh L91
X16:
	.dbline 433
	.dbline 434
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 435
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 436
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 443
;    	  
; 	  #ifdef TIMER1_GENERATE_PULSE
;  	  TOGGLE_TIMER1_PIN;
;  	  #endif
;  
;  	  #ifdef M6205C
; 	  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L93
X17:
	.dbline 443
	.dbline 444
; 	   	 parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 445
; 	   	 parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 446
; 	   	 }
L93:
	.dbline 449
; 	  #endif
; 	
; 	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 450
;    	  }
	xjmp L90
L91:
	.dbline 451
;    else{
	.dbline 452
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 453
;    	  }
	.dbline 454
; 	}
	xjmp L90
L89:
	.dbline 455
;  else{
	.dbline 459
;    //96 ms
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0x83; //reload counter low value
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 460
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 467
;    //96ms
;    
;    //TCNT1H = 0xD1; //reload counter high value
;    //TCNT1L = 0x20; //reload counter low value
;    
;    //if (tx_interrupt_counter > TX_FIVE_SECONDS){
;    if (tx_interrupt_counter > TX_HEARTBEAT){
	ldi R24,10000
	ldi R25,39
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L95
X18:
	.dbline 467
	.dbline 468
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 469
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 470
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 477
; 	  
; 	  #ifdef TIMER1_GENERATE_PULSE
;  	  TOGGLE_TIMER1_PIN;
;  	  #endif
;  
;  	  #ifdef M6205C
; 	  if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L97
X19:
	.dbline 477
	.dbline 478
; 	   	 parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 479
; 	   	 parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 480
; 	   	 }
L97:
	.dbline 484
; 	  #endif
; 	
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 485
;    	  }
	xjmp L96
L95:
	.dbline 486
;    else{
	.dbline 487
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 488
;    	  }
L96:
	.dbline 489
;    }
L90:
L78:
	.dbline 491
; 	
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L76:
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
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
	.dbline 499
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 502
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 504
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 505
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 507
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L100
X22:
	.dbline 507
	.dbline 509
;  	//COM_ACTIVITY_LED_OFF;
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 510
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L102
X23:
	.dbline 510
	.dbline 511
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 512
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 513
; 	   }
L102:
	.dbline 514
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L104
X24:
	.dbline 515
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L104:
	.dbline 516
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L106
X25:
	.dbline 517
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L106:
	.dbline 518
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L108
X26:
	.dbline 519
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L108:
	.dbline 520
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L110
X27:
	.dbline 521
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L110:
	.dbline 522
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L112
X28:
	.dbline 523
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L112:
	.dbline 524
; 	}
L100:
	.dbline 526
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L114
X29:
	.dbline 526
	.dbline 527
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 528
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L116
X30:
	.dbline 528
	.dbline 529
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 530
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 531
; 	   }
	xjmp L117
L116:
	.dbline 532
; 	else{
	.dbline 533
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
	.dbline 535
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L117:
	.dbline 537
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 538
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 540
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X77
	xjmp L115
X77:
X31:
	.dbline 541
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 542
; 	}
	xjmp L115
L114:
	.dbline 544
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L121
X32:
	.dbline 544
	.dbline 545
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 546
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L123
X33:
	.dbline 546
	.dbline 547
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 548
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 549
; 	   }
	xjmp L124
L123:
	.dbline 550
; 	else{
	.dbline 551
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 553
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L124:
	.dbline 554
; 	CANSTMOB = 0x00;   			// reset MOb14 status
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
	breq X78
	xjmp L122
X78:
X34:
	.dbline 558
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 559
; 	}
	xjmp L122
L121:
	.dbline 560
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L129
X35:
	.dbline 560
	.dbline 561
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 562
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L131
X36:
	.dbline 562
	.dbline 563
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 564
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 565
; 	   }
	xjmp L132
L131:
	.dbline 566
; 	else{
	.dbline 567
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 569
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L132:
	.dbline 571
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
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
	breq X79
	xjmp L130
X79:
X37:
	.dbline 575
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 576
; 	}
	xjmp L130
L129:
	.dbline 577
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L137
X38:
	.dbline 577
	.dbline 578
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 579
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L139
X39:
	.dbline 579
	.dbline 580
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 581
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 582
; 	   }
	xjmp L140
L139:
	.dbline 583
; 	else{
	.dbline 584
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 586
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L140:
	.dbline 588
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 589
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 591
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X80
	xjmp L138
X80:
X40:
	.dbline 592
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 593
; 	}
	xjmp L138
L137:
	.dbline 594
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L145
X41:
	.dbline 594
	.dbline 595
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 596
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L147
X42:
	.dbline 596
	.dbline 597
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 598
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 599
; 	   }
	xjmp L148
L147:
	.dbline 600
; 	else{
	.dbline 601
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 603
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L148:
	.dbline 604
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 605
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 607
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X81
	xjmp L146
X81:
X43:
	.dbline 608
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 609
; 	}
	xjmp L146
L145:
	.dbline 610
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L153
X44:
	.dbline 610
	.dbline 611
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 612
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L155
X45:
	.dbline 612
	.dbline 613
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 614
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 615
; 	   }
	xjmp L156
L155:
	.dbline 616
; 	else{
	.dbline 617
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 619
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L156:
	.dbline 621
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 622
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 624
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X82
	xjmp L154
X82:
X46:
	.dbline 625
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 626
; 	}
	xjmp L154
L153:
	.dbline 627
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L161
X47:
	.dbline 627
	.dbline 628
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 629
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L163
X48:
	.dbline 629
	.dbline 630
; 	   CANRX(9);
	ldi R16,9
	xcall _CANRX
	.dbline 631
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 632
; 	   }
	xjmp L164
L163:
	.dbline 633
; 	else{
	.dbline 634
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 636
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L164:
	.dbline 638
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 639
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 640
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X83
	xjmp L162
X83:
X49:
	.dbline 641
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 642
; 	}
	xjmp L162
L161:
	.dbline 643
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L169
X50:
	.dbline 643
	.dbline 644
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 645
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L171
X51:
	.dbline 645
	.dbline 646
; 	   CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 647
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 648
; 	   }
	xjmp L172
L171:
	.dbline 649
; 	else{
	.dbline 650
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 652
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L172:
	.dbline 654
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 655
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 656
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X84
	xjmp L170
X84:
X52:
	.dbline 657
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 658
; 	}
	xjmp L170
L169:
	.dbline 659
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L177
X53:
	.dbline 659
	.dbline 660
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 661
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L179
X54:
	.dbline 661
	.dbline 662
; 	   CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 663
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 664
; 	   }	   
	xjmp L180
L179:
	.dbline 665
; 	else{
	.dbline 666
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 668
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L180:
	.dbline 669
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 670
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 671
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X85
	xjmp L178
X85:
X55:
	.dbline 672
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 673
; 	}
	xjmp L178
L177:
	.dbline 674
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L185
X56:
	.dbline 674
	.dbline 675
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 676
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L187
X57:
	.dbline 676
	.dbline 677
; 	   CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 678
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 679
; 	   }
	xjmp L188
L187:
	.dbline 680
; 	else{
	.dbline 681
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 683
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L188:
	.dbline 684
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 685
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 686
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X86
	xjmp L186
X86:
X58:
	.dbline 687
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 688
; 	}
	xjmp L186
L185:
	.dbline 689
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L193
X59:
	.dbline 689
	.dbline 690
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 691
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L195
X60:
	.dbline 691
	.dbline 692
; 	   CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 693
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 694
; 	   }
	xjmp L196
L195:
	.dbline 695
; 	else{
	.dbline 696
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 698
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L196:
	.dbline 699
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 700
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 701
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X87
	xjmp L194
X87:
X61:
	.dbline 702
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 703
; 	}
	xjmp L194
L193:
	.dbline 704
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L201
X62:
	.dbline 704
	.dbline 705
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 706
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L203
X63:
	.dbline 707
; 	   NOP();
	nop
	xjmp L204
L203:
	.dbline 708
; 	else{
	.dbline 709
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 711
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L204:
	.dbline 713
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 714
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 716
; 	//CANTX(9);
; 	}
	xjmp L202
L201:
	.dbline 717
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L207
X64:
	.dbline 717
	.dbline 718
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 719
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L209
X65:
	.dbline 719
	.dbline 720
; 	   CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 721
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 722
; 	   }
	xjmp L210
L209:
	.dbline 723
; 	else{
	.dbline 724
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 726
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L210:
	.dbline 728
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 729
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 730
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X88
	xjmp L208
X88:
X66:
	.dbline 731
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 732
; 	}
	xjmp L208
L207:
	.dbline 733
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L215
X67:
	.dbline 733
	.dbline 734
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 735
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L217
X68:
	.dbline 735
	.dbline 736
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 737
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 738
; 	   }
	xjmp L218
L217:
	.dbline 739
; 	else{
	.dbline 740
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 742
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L218:
	.dbline 744
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 745
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 747
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X89
	xjmp L216
X89:
X69:
	.dbline 748
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 750
; 	
; 	}
	xjmp L216
L215:
	.dbline 751
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L223
X70:
	.dbline 751
	.dbline 752
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 753
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L225
X71:
	.dbline 753
	.dbline 754
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 755
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 756
; 	   }
	xjmp L226
L225:
	.dbline 757
; 	else{
	.dbline 758
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 760
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L226:
	.dbline 762
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 763
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 765
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L224
X72:
	.dbline 766
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 767
; 	}
	xjmp L224
L223:
	.dbline 768
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L231
X73:
	.dbline 768
	.dbline 769
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 770
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L233
X74:
	.dbline 770
	.dbline 771
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 772
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 773
; 	   }
	xjmp L234
L233:
	.dbline 774
; 	else{
	.dbline 775
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 777
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L234:
	.dbline 779
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 780
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 782
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L236
X75:
	.dbline 783
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L236:
	.dbline 784
; 	}
L231:
L224:
L216:
L208:
L202:
L194:
L186:
L178:
L170:
L162:
L154:
L146:
L138:
L130:
L122:
L115:
	.dbline 786
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L238
X76:
	.dbline 786
	.dbline 789
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 790
; 	}
L238:
	.dbline 792
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L99:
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
;      programOK -> R12
; message_length -> R10
;              i -> R22,R23
; MOB_identifier -> R20
	.even
_CANRX::
	xcall push_xgsetF03C
	mov R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 800
;  
; }
; #define MOB_TX_BUFFER_LAST_FRAME 0
; #define MOB_TX_BUFFER_FIRST_FRAME 1
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 801
;  unsigned char message_length = 0;
	.dbline 802
;  unsigned int i = 0;
	clr R22
	clr R23
	.dbline 803
;  unsigned char programOK = YES, temp[2];
	clr R12
	inc R12
	.dbline 805
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R10,R24
	.dbline 806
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
	.dbline 808
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R10
	brne X131
	xjmp L242
X131:
X90:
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
	breq X132
	xjmp L242
X132:
X91:
	.dbline 808
	.dbline 809
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 811
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 815
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 818
; 	 //COM_ACTIVITY_LED_ON;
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
	.dbline 820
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
	.dbline 821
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
	.dbline 822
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
	.dbline 823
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
	.dbline 824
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
	.dbline 826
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
	.dbline 827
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
	.dbline 829
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 830
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L252
X92:
	.dbline 831
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L253
L252:
	.dbline 833
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L253:
	.dbline 835
; 	 
; 	 MOB_read_buffer[source_test_index] = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R20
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
	.dbline 836
; 	 if (source_test_index < (sizeof(MOB_read_buffer)))
	lds R24,_source_test_index
	cpi R24,100
	brsh L255
X93:
	.dbline 837
; 	 	source_test_index++;
	subi R24,255    ; addi 1
	sts _source_test_index,R24
	xjmp L256
L255:
	.dbline 839
; 	 else
; 	 	 source_test_index = 0;
	clr R2
	sts _source_test_index,R2
L256:
	.dbline 841
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	clr R23
	xjmp L260
L257:
	.dbline 841
	.dbline 842
; 	   	  WDR();
	wdr
	.dbline 843
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,15
	mul R24,R20
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	clr R2
	std z+0,R2
	.dbline 844
; 		  }
L258:
	.dbline 841
	subi R22,255  ; offset = 1
	sbci R23,255
L260:
	.dbline 841
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlo L257
X94:
	.dbline 846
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
	breq X133
	xjmp L262
X133:
X95:
	.dbline 846
	.dbline 847
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X134
	xjmp L265
X134:
X96:
	.dbline 847
	.dbline 848
; 	 	   CANFileUploadPage.message_type = CANMSG_START_UPGRADE;
	ldi R24,64
	sts _CANFileUploadPage,R24
	.dbline 849
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L270
L267:
	.dbline 849
	.dbline 850
; 	   	   	  WDR();
	wdr
	.dbline 851
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 852
; 		  	  if (i < 2) {
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brsh L271
X97:
	.dbline 852
	.dbline 853
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 854
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 855
; 				 }
	xjmp L272
L271:
	.dbline 856
; 			  else if (i < 4){
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brsh L277
X98:
	.dbline 856
	.dbline 857
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 858
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 859
; 				 }
	xjmp L278
L277:
	.dbline 860
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	sbiw R30,4
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L278:
L272:
	.dbline 861
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 864
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L268:
	.dbline 849
	subi R22,255  ; offset = 1
	sbci R23,255
L270:
	.dbline 849
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brsh X135
	xjmp L267
X135:
X99:
	.dbline 865
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L263
L265:
	.dbline 865
	tst R20
	breq X136
	xjmp L285
X136:
X100:
	.dbline 865
	.dbline 866
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L290
L287:
	.dbline 866
	.dbline 867
; 	   	  	  	   	   WDR();
	wdr
	.dbline 868
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 869
; 		  	  		   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R22
	adc R31,R23
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 870
; 			  		   }
L288:
	.dbline 866
	subi R22,255  ; offset = 1
	sbci R23,255
L290:
	.dbline 866
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L287
X101:
	.dbline 872
; 		  			
; 					CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 873
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 874
; 					CANFileUploadPage.rFileType = CANFileUploadPage.buffer[16];
	lds R2,_CANFileUploadPage+27+16
	sts _CANFileUploadPage+21,R2
	.dbline 875
; 					if (CANFileUploadPage.rFileType == 1){
	mov R24,R2
	cpi R24,1
	breq X137
	xjmp L299
X137:
X102:
	.dbline 875
	.dbline 876
; 					   CANFileUploadPage.compatibility = YES;
	ldi R24,1
	sts _CANFileUploadPage+292,R24
	.dbline 879
; 					   //temp[0] = getFPGASoftwareRevisionBuild();
; 					   //temp[1] = (getFPGASoftwareRevisionMajor() << 4) | (getFPGASoftwareRevisionMinor());
; 					   temp[0] = SOFTWARE_BUILD;
	std y+2,R24
	.dbline 880
; 					   temp[1] = SOFTWARE_MAJOR;
	clr R2
	std y+3,R2
	.dbline 881
; 					   temp[1] = temp[1] << 4;
	mov R24,R2
	andi R24,#0x0F
	swap R24
	std y+3,R24
	.dbline 882
; 					   temp[1] = temp[1] | SOFTWARE_VERSION;
	ori R24,4
	std y+3,R24
	.dbline 883
; 					   for (i = 0; i < 2; i++){
	clr R22
	clr R23
	xjmp L311
L308:
	.dbline 883
	.dbline 884
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 885
; 		  	  		   	   if (temp[i] < CANFileUploadPage.buffer[20+i])
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	adiw R30,20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	movw R24,R28
	adiw R24,2
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	brsh L312
X103:
	.dbline 886
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L312:
	.dbline 887
; 					   }
L309:
	.dbline 883
	subi R22,255  ; offset = 1
	sbci R23,255
L311:
	.dbline 883
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brlo L308
X104:
	.dbline 889
; 		  			
; 					   for (i = 0; i < 2; i++){
	clr R22
	clr R23
	xjmp L319
L316:
	.dbline 889
	.dbline 890
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 891
; 		  	  		   	   if (temp[i] > CANFileUploadPage.buffer[22+i])
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	adiw R30,22
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	movw R24,R28
	adiw R24,2
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R4,z+0
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L320
X105:
	.dbline 892
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L320:
	.dbline 893
; 					   }
L317:
	.dbline 889
	subi R22,255  ; offset = 1
	sbci R23,255
L319:
	.dbline 889
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brlo L316
X106:
	.dbline 895
; 		  			
; 					   for (i = 0; i < 16; i++){
	clr R22
	clr R23
	xjmp L327
L324:
	.dbline 895
	.dbline 896
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 897
; 		  	  		   	   if (productName[i] != CANFileUploadPage.buffer[i])
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_productName
	ldi R25,>_productName
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L328
X107:
	.dbline 898
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L328:
	.dbline 899
; 					   }
L325:
	.dbline 895
	subi R22,255  ; offset = 1
	sbci R23,255
L327:
	.dbline 895
	cpi R22,16
	ldi R30,0
	cpc R23,R30
	brlo L324
X108:
	.dbline 900
; 		  			}
L299:
	.dbline 902
; 					
; 					CANFileUploadPage.revisionMajor = CANFileUploadPage.buffer[18];
	lds R2,_CANFileUploadPage+27+18
	sts _CANFileUploadPage+1,R2
	.dbline 903
; 					CANFileUploadPage.revisionMinor = CANFileUploadPage.buffer[19];
	lds R2,_CANFileUploadPage+27+19
	sts _CANFileUploadPage+2,R2
	.dbline 905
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
	.dbline 907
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
	.dbline 908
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
	.dbline 909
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
	.dbline 910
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
	.dbline 911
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
	.dbline 912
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
	.dbline 914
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
	.dbline 915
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
	.dbline 917
; 					
; 		  			CANFileUploadPage.rFileCRC = CANFileUploadPage.buffer[36];
	lds R2,_CANFileUploadPage+27+36
	clr R3
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 918
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC << 8;
	lds R2,_CANFileUploadPage+13
	lds R3,_CANFileUploadPage+13+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 919
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC | CANFileUploadPage.buffer[37];
	lds R2,_CANFileUploadPage+27+37
	clr R3
	lds R4,_CANFileUploadPage+13
	lds R5,_CANFileUploadPage+13+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+13+1,R5
	sts _CANFileUploadPage+13,R4
	.dbline 921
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
	.dbline 922
;   		 			if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	brne L376
X109:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	cp R16,R2
	cpc R17,R3
	brne L376
X110:
	.dbline 923
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
L376:
	.dbline 924
; 		  			if (upgrade_device != YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne X138
	xjmp L263
X138:
X111:
	.dbline 924
	.dbline 925
; 					   for (i = 0; i <= CANFileUploadPage.rlength; i++){
	clr R22
	clr R23
	xjmp L387
L384:
	.dbline 925
	.dbline 926
; 	   	  	  			   WDR();
	wdr
	.dbline 927
; 			  			   CANFileUploadPage.buffer[i] = 0x00;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 928
; 			  			   }
L385:
	.dbline 925
	subi R22,255  ; offset = 1
	sbci R23,255
L387:
	.dbline 925
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	cp R2,R22
	cpc R3,R23
	brsh L384
X112:
	.dbline 929
; 					   }
	.dbline 930
; 	    } else {
	xjmp L263
L285:
	.dbline 930
	.dbline 931
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L393
L390:
	.dbline 931
	.dbline 932
; 	   	  	  	   	   WDR();
	wdr
	.dbline 933
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 934
; 		  	  	   	   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R22
	adc R31,R23
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 935
; 			 	   	   }
L391:
	.dbline 931
	subi R22,255  ; offset = 1
	sbci R23,255
L393:
	.dbline 931
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L390
X113:
	.dbline 936
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 937
; 	 	}
	.dbline 938
; 	 } else if (MOb_buffer[MOB_identifier].message_type == CANMSG_UPGRADE_PAGE){
	xjmp L263
L262:
	.dbline 938
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,65
	breq X139
	xjmp L397
X139:
X114:
	.dbline 938
	.dbline 939
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X140
	xjmp L400
X140:
X115:
	.dbline 939
	.dbline 940
; 	 	   CANFileUploadPage.message_type = CANMSG_UPGRADE_PAGE;
	ldi R24,65
	sts _CANFileUploadPage,R24
	.dbline 941
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L405
L402:
	.dbline 941
	.dbline 942
; 	   	   	  WDR();
	wdr
	.dbline 943
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 944
; 		  	  if (i < 2) {
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brsh L406
X116:
	.dbline 944
	.dbline 945
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 946
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 947
; 				 }
	xjmp L407
L406:
	.dbline 948
; 			  else if (i < 4){
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brsh L412
X117:
	.dbline 948
	.dbline 949
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 950
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 951
; 				 }
	xjmp L413
L412:
	.dbline 952
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	sbiw R30,4
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L413:
L407:
	.dbline 953
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 956
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L403:
	.dbline 941
	subi R22,255  ; offset = 1
	sbci R23,255
L405:
	.dbline 941
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brsh X141
	xjmp L402
X141:
X118:
	.dbline 957
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L398
L400:
	.dbline 957
	tst R20
	breq X142
	xjmp L420
X142:
X119:
	.dbline 957
	.dbline 958
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L425
L422:
	.dbline 958
	.dbline 959
; 	   	  	  	   	   WDR();
	wdr
	.dbline 960
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 961
; 		  	  		   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R22
	adc R31,R23
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 962
; 			  		   }
L423:
	.dbline 958
	subi R22,255  ; offset = 1
	sbci R23,255
L425:
	.dbline 958
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L422
X120:
	.dbline 963
; 		  			CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 964
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 965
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
	.dbline 967
;   		 			
; 					setFileUploadBufferPageNumber();
	xcall _setFileUploadBufferPageNumber
	.dbline 968
; 					if (CANFileUploadPage.rPageNumber == CANFileUploadPage.pageNumber){
	lds R2,_CANFileUploadPage+17
	lds R3,_CANFileUploadPage+17+1
	lds R4,_CANFileUploadPage+19
	lds R5,_CANFileUploadPage+19+1
	cp R4,R2
	cpc R5,R3
	breq X143
	xjmp L434
X143:
X121:
	.dbline 968
	.dbline 971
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
	movw R12,R16
	sts _CANFileUploadPage+15+1,R13
	sts _CANFileUploadPage+15,R12
	.dbline 972
; 					   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+289,R2
	.dbline 973
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+290,R2
	xjmp L446
L445:
	.dbline 974
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 975
; 					   		 WDR();
	wdr
	.dbline 976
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
	.dbline 977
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
	mov R12,R16
	sts _CANFileUploadPage+289,R12
	.dbline 980
; 					   		 //programOK = compareBuffers(&CANFileUploadPage.buffer[4], &CANFileUploadPage.testBuffer[0], CANFileUploadPage.fileSizeRemainder);
; 					   		 //setFPGASoftwareRevision(CANFileUploadPage.revisionMajor, CANFileUploadPage.revisionMinor);
; 		   			   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+290
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+290,R24
	.dbline 981
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+290
	cp R24,R2
	brsh L459
X122:
	.dbline 981
	.dbline 982
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+291,R24
	.dbline 983
; 								break;
	xjmp L435
L459:
	.dbline 985
; 							 }
; 					   }
L446:
	.dbline 974
	lds R2,_CANFileUploadPage+289
	tst R2
	breq L445
X123:
	.dbline 986
;   		 			} else {
	xjmp L435
L434:
	.dbline 986
	.dbline 989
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
	movw R12,R16
	sts _CANFileUploadPage+15+1,R13
	sts _CANFileUploadPage+15,R12
	.dbline 990
;   		 			   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+289,R2
	.dbline 991
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+290,R2
	xjmp L470
L469:
	.dbline 992
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 993
; 					   		 WDR();
	wdr
	.dbline 994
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
	.dbline 995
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
	mov R12,R16
	sts _CANFileUploadPage+289,R12
	.dbline 998
; 					   		 //asProgTest(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
; 					   		 //programOK = compareBuffers(&CANFileUploadPage.buffer[4], &CANFileUploadPage.testBuffer[0], 256);
; 					   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+290
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+290,R24
	.dbline 999
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+290
	cp R24,R2
	brsh L481
X124:
	.dbline 999
	.dbline 1000
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+291,R24
	.dbline 1001
; 								break;
	xjmp L471
L481:
	.dbline 1003
; 							}
; 					    }
L470:
	.dbline 992
	lds R2,_CANFileUploadPage+289
	tst R2
	breq L469
X125:
L471:
	.dbline 1004
; 					}
L435:
	.dbline 1006
; 					
; 					if (CANFileUploadPage.verifyOK == NO)
	lds R2,_CANFileUploadPage+289
	tst R2
	brne L485
X126:
	.dbline 1007
; 					   NOP();
	nop
L485:
	.dbline 1009
; 					   
; 					if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	breq X144
	xjmp L398
X144:
X127:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	lds R4,_CANFileUploadPage+9
	lds R5,_CANFileUploadPage+9+1
	cp R4,R2
	cpc R5,R3
	breq X145
	xjmp L398
X145:
X128:
	.dbline 1010
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1017
; 		  			
; 					//for (i = 0; i <= CANFileUploadPage.length; i++){
; 	   	  	  		//	WDR();
; 			  		//	CANFileUploadPage.buffer[i] = 0x00;
; 			  		//	}
; 					
; 	    } else {
	xjmp L398
L420:
	.dbline 1017
	.dbline 1018
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L497
L494:
	.dbline 1018
	.dbline 1019
; 	   	  	  	   	   WDR();
	wdr
	.dbline 1020
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 1021
; 		  	  	   	   CANFileUploadPage.buffer[CANFileUploadPage.index+i] = CANMSG;
	lds R30,_CANFileUploadPage+3
	lds R31,_CANFileUploadPage+3+1
	add R30,R22
	adc R31,R23
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
	.dbline 1022
; 			 	   	   }
L495:
	.dbline 1018
	subi R22,255  ; offset = 1
	sbci R23,255
L497:
	.dbline 1018
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L494
X129:
	.dbline 1023
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 1024
; 		}
	.dbline 1025
; 	 } else {		  
	xjmp L398
L397:
	.dbline 1025
	.dbline 1026
; 	 	  for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L504
L501:
	.dbline 1026
	.dbline 1027
; 	   	  	  WDR();
	wdr
	.dbline 1028
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 1029
; 		  	  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,15
	mul R24,R20
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	lds R2,250
	std z+0,R2
	.dbline 1030
; 		  	  }
L502:
	.dbline 1026
	subi R22,255  ; offset = 1
	sbci R23,255
L504:
	.dbline 1026
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L501
X130:
	.dbline 1032
; 	 
; 	 	  DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R20
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1033
; 		  }
L398:
L263:
	.dbline 1034
; 	 }
L242:
	.dbline -2
L240:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF03C
	.dbsym l temp 2 A[2:2]c
	.dbsym r programOK 12 c
	.dbsym r message_length 10 c
	.dbsym r i 22 i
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
	.dbline 1047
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
	.dbline 1051
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L510
L507:
	.dbline 1051
	.dbline 1052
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
	.dbline 1053
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1054
; 	 }
L508:
	.dbline 1051
	subi R20,255  ; offset = 1
	sbci R21,255
L510:
	.dbline 1051
	cp R20,R18
	cpc R21,R19
	brlt L507
X146:
	.dbline 1055
;  return crc;
	movw R16,R10
	.dbline -2
L506:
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
	.dbline 1059
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1063
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L515
L512:
	.dbline 1063
	.dbline 1064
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
	.dbline 1065
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1066
; 	 }
L513:
	.dbline 1063
	subi R20,255  ; offset = 1
	sbci R21,255
L515:
	.dbline 1063
	cp R20,R18
	cpc R21,R19
	brlt L512
X147:
	.dbline 1067
;  return crc;
	movw R16,R10
	.dbline -2
L511:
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
	.dbline 1073
; }
; #define MOB_TX_BUFFER_MIN	   4
; #define MOB_TX_BUFFER_MAX	   9
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 1074
;  timer0_init();
	xcall _timer0_init
	.dbline 1075
;  timer1_init();
	xcall _timer1_init
	.dbline 1077
; 
;  CANinit();
	xcall _CANinit
	.dbline -2
L516:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 1084
;  
; }
; 
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1085
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1085
	clr R18
	xjmp L519
L518:
	.dbline 1086
;  while (i == MOB_TX_BUFFER_LAST_FRAME){   //RX MObs
	.dbline 1087
;  	 WDR();
	wdr
	.dbline 1089
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1091
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1093
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1096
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
	.dbline 1097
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
	.dbline 1098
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
	.dbline 1099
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
	.dbline 1100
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
	.dbline 1101
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1102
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
	.dbline 1103
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1106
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
	.dbline 1108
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
	.dbline 1111
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1112
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1113
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1114
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1116
;  	 
; 	 WDR();
	wdr
	.dbline 1119
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1120
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1122
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1123
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1125
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1126
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1128
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L532
L529:
	.dbline 1129
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L530:
	.dbline 1128
	inc R18
L532:
	.dbline 1128
	cpi R18,8
	brlo L529
X148:
	.dbline 1130
;  	 i++;
	inc R16
	.dbline 1131
; 	 }
L519:
	.dbline 1086
	tst R16
	brne X160
	xjmp L518
X160:
X149:
	xjmp L534
L533:
	.dbline 1133
; 
;  while (i == MOB_TX_BUFFER_FIRST_FRAME){   //RX MObs
	.dbline 1134
;  	 WDR();
	wdr
	.dbline 1136
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1138
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1140
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1143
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
	.dbline 1144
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
	.dbline 1145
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
	.dbline 1146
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
	.dbline 1147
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
	.dbline 1148
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1149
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
	.dbline 1150
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1153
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
	.dbline 1155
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
	.dbline 1158
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1159
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1160
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1161
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1163
;  	 
; 	 WDR();
	wdr
	.dbline 1166
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1167
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1169
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1170
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1172
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1173
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1175
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L547
L544:
	.dbline 1176
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L545:
	.dbline 1175
	inc R18
L547:
	.dbline 1175
	cpi R18,8
	brlo L544
X150:
	.dbline 1177
;  	 i++;
	inc R16
	.dbline 1178
; 	 }
L534:
	.dbline 1133
	cpi R16,1
	brne X161
	xjmp L533
X161:
X151:
	xjmp L549
L548:
	.dbline 1180
; 	 
;  while (i < MOB_TX_BUFFER_MIN){   //RX MObs
	.dbline 1181
;  	 WDR();
	wdr
	.dbline 1183
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1185
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1187
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1190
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
	.dbline 1191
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
	.dbline 1192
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
	.dbline 1193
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
	.dbline 1194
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
	.dbline 1195
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1196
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
	.dbline 1197
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1200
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
	.dbline 1202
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
	.dbline 1205
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1206
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1207
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1208
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1210
;  	 
; 	 WDR();
	wdr
	.dbline 1213
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1214
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1216
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1217
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1219
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1220
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1222
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L562
L559:
	.dbline 1223
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L560:
	.dbline 1222
	inc R18
L562:
	.dbline 1222
	cpi R18,8
	brlo L559
X152:
	.dbline 1224
;  	 i++;
	inc R16
	.dbline 1225
; 	 }
L549:
	.dbline 1180
	cpi R16,4
	brsh X162
	xjmp L548
X162:
X153:
	xjmp L564
L563:
	.dbline 1228
;  
;  #ifdef TRANSMIT_MOB
;  while (i < (MOB_TX_BUFFER_MAX+1)){  //TX MObs
	.dbline 1229
;  	 WDR();
	wdr
	.dbline 1231
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1233
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1235
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1237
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
	.dbline 1238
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
	.dbline 1239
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
	.dbline 1240
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1241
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
	.dbline 1242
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
	.dbline 1243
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
	.dbline 1244
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1248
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
	.dbline 1251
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
	.dbline 1254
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
	.dbline 1257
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
	.dbline 1259
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1260
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1261
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1262
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1264
; 	 
; 	 WDR();
	wdr
	.dbline 1267
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1268
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1270
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1271
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1273
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1274
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1276
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L581
L578:
	.dbline 1277
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L579:
	.dbline 1276
	inc R18
L581:
	.dbline 1276
	cpi R18,8
	brlo L578
X154:
	.dbline 1278
;      i++;
	inc R16
	.dbline 1279
;  	 }
L564:
	.dbline 1228
	cpi R16,10
	brsh X163
	xjmp L563
X163:
X155:
	xjmp L583
L582:
	.dbline 1282
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1283
;  	 WDR();
	wdr
	.dbline 1285
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1287
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1289
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1291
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
	.dbline 1292
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1293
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
	.dbline 1294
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
	.dbline 1295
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
	.dbline 1296
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1297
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
	.dbline 1298
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1301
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
	.dbline 1303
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
	.dbline 1306
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1307
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1308
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1309
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1311
; 	 	 
; 	 WDR();
	wdr
	.dbline 1314
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1315
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1317
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1318
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1320
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1321
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1323
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L596
L593:
	.dbline 1324
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L594:
	.dbline 1323
	inc R18
L596:
	.dbline 1323
	cpi R18,8
	brlo L593
X156:
	.dbline 1325
;      i++;
	inc R16
	.dbline 1326
;  	 }
L583:
	.dbline 1282
	cpi R16,14
	brsh X164
	xjmp L582
X164:
X157:
	xjmp L598
L597:
	.dbline 1328
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1329
;  	 WDR();
	wdr
	.dbline 1331
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1333
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1335
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1337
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
	.dbline 1338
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
	.dbline 1339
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
	.dbline 1341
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
	.dbline 1342
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1343
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1344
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
	.dbline 1345
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1348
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
	.dbline 1351
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1352
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1353
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1354
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1356
; 	 
; 	 WDR();
	wdr
	.dbline 1359
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1360
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1362
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1363
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1365
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1366
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1368
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L610
L607:
	.dbline 1369
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L608:
	.dbline 1368
	inc R18
L610:
	.dbline 1368
	cpi R18,8
	brlo L607
X158:
	.dbline 1370
;      i++;
	inc R16
	.dbline 1371
;  	 }
L598:
	.dbline 1328
	cpi R16,14
	brne X165
	xjmp L597
X165:
X159:
	.dbline -2
L517:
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
	.dbline 1376
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1379
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1380
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1383
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1384
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1386
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1389
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1391
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1393
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1397
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1400
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1401
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1403
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L611:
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
	.dbline 1410
;  
; // timer0_init();
; // timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1413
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
	.dbline 1414
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X168
	xjmp L613
X168:
X166:
	.dbline 1414
	.dbline 1419
;  #ifdef COM_ACTIVITY_LED_ON
;   	COM_ACTIVITY_LED_ON;
;  #endif
;  
; 	if (frames_transmitted == 0){
	tst R20
	breq X169
	xjmp L615
X169:
X167:
	.dbline 1419
	.dbline 1420
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1421
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1423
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
	.dbline 1424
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
	.dbline 1426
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
	.dbline 1427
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
	.dbline 1429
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
	.dbline 1430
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
	.dbline 1431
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
	.dbline 1432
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
	.dbline 1433
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1434
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1436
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
	.dbline 1437
; 		}
	xjmp L614
L615:
	.dbline 1438
; 	else{
	.dbline 1439
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1440
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1442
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
	.dbline 1443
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
	.dbline 1444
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
	.dbline 1445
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
	.dbline 1446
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
	.dbline 1447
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
	.dbline 1448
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
	.dbline 1449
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
	.dbline 1450
; 		frames_transmitted++;
	inc R20
	.dbline 1452
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1454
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
	.dbline 1455
; 		}
	.dbline 1456
; 	}
	xjmp L614
L613:
	.dbline 1458
; 	
;  else{
	.dbline 1459
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1460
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
	.dbline 1462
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
	.dbline 1463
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
	.dbline 1464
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
	.dbline 1465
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
	.dbline 1466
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
	.dbline 1467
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
	.dbline 1468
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
	.dbline 1469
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
	.dbline 1470
;    frames_transmitted = 0;
	clr R20
	.dbline 1472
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
	.dbline 1473
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1477
;  #ifdef COM_ACTIVITY_LED_ON
;   	COM_ACTIVITY_LED_ON;
;  #endif
;    }
L614:
	.dbline 1479
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L612:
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
	.dbline 1485
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1488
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
	.dbline 1489
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X172
	xjmp L663
X172:
X170:
	.dbline 1489
	.dbline 1490
;  	if (frames_transmitted == 0){
	tst R20
	breq X173
	xjmp L665
X173:
X171:
	.dbline 1490
	.dbline 1494
; #ifdef COM_ACTIVITY_LED_ON
;   	COM_ACTIVITY_LED_ON;
;  #endif
;  		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1495
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1497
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
	.dbline 1498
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
	.dbline 1500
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
	.dbline 1501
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
	.dbline 1503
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
	.dbline 1504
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
	.dbline 1505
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
	.dbline 1506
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
	.dbline 1507
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1508
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1510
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
	.dbline 1511
; 		}
	xjmp L664
L665:
	.dbline 1512
; 	else{
	.dbline 1513
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1514
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1516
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
	.dbline 1517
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
	.dbline 1518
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
	.dbline 1519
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
	.dbline 1520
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
	.dbline 1521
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
	.dbline 1522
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
	.dbline 1523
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
	.dbline 1524
; 		frames_transmitted++;
	inc R20
	.dbline 1526
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1528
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
	.dbline 1529
; 		}
	.dbline 1530
; 	}
	xjmp L664
L663:
	.dbline 1532
; 	
;  else{
	.dbline 1533
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1534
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
	.dbline 1536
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
	.dbline 1537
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
	.dbline 1538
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
	.dbline 1539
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
	.dbline 1540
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
	.dbline 1541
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
	.dbline 1542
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
	.dbline 1543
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
	.dbline 1544
;    frames_transmitted = 0;
	clr R20
	.dbline 1546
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
	.dbline 1547
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1551
; #ifdef COM_ACTIVITY_LED_ON
;   	COM_ACTIVITY_LED_ON;
;  #endif
;     }
L664:
	.dbline 1553
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L662:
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
	.dbline 1640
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
	.dbline 1641
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1642
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1642
	clr R12
	.dbline 1644
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L713
X174:
	.dbline 1644
	.dbline 1645
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1646
; 	}
	xjmp L714
L713:
	.dbline 1647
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
	breq X180
	xjmp L715
X180:
X175:
	.dbline 1647
	.dbline 1649
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X181
	xjmp L718
X181:
X176:
	.dbline 1649
	.dbline 1652
;  	// COM_ACTIVITY_LED_ON;
; 	 
; 	 WDR();
	wdr
	.dbline 1654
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
	.dbline 1655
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
	.dbline 1656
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
	.dbline 1657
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
	.dbline 1659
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
	.dbline 1660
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
	.dbline 1661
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
	.dbline 1664
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1666
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L729
L726:
	.dbline 1666
	.dbline 1667
; 	   	  WDR();
	wdr
	.dbline 1668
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
	.dbline 1669
; 	  	  }
L727:
	.dbline 1666
	inc R10
L729:
	.dbline 1666
	lds R2,_length
	cp R10,R2
	brlo L726
X177:
	.dbline 1672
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
	.dbline 1675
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
	.dbline 1678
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
	.dbline 1681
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
	.dbline 1686
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1687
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
	.dbline 1689
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1691
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1695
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
	.dbline 1696
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)))
	lds R24,_MOB_test_index
	cpi R24,100
	brsh L737
X178:
	.dbline 1697
; 	 	MOB_test_index++;
	subi R24,255    ; addi 1
	sts _MOB_test_index,R24
	xjmp L738
L737:
	.dbline 1699
; 	  else
; 	 	MOB_test_index = 0;
	clr R2
	sts _MOB_test_index,R2
L738:
	.dbline 1701
; 	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L739
X179:
	.dbline 1701
	.dbline 1702
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1703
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
	.dbline 1704
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1707
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L739:
	.dbline 1708
; 	  }
L718:
	.dbline 1709
; 	}
L715:
L714:
	.dbline -2
L712:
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
	.dbline 1713
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1717
;  unsigned char i;
;   
;  //else{ 
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L744
L743:
	.dbline 1718
;   while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 1719
; 	WDR();
	wdr
	.dbline 1721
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
	breq L746
X182:
	.dbline 1721
	.dbline 1722
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1723
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L749
X183:
	.dbline 1723
	.dbline 1724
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
	.dbline 1725
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1726
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L752
X184:
	.dbline 1726
	.dbline 1727
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1729
; 			 //completed_CAN_tx = YES;
; 			 }
L752:
	.dbline 1730
; 		  }
L749:
	.dbline 1731
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L754
X185:
	.dbline 1731
	.dbline 1732
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1733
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
	.dbline 1734
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1735
; 		  }
L754:
	.dbline 1736
; 	  }
L746:
	.dbline 1737
; 	i++;
	inc R20
	.dbline 1738
; 	}
L744:
	.dbline 1718
	cpi R20,10
	brsh X189
	xjmp L743
X189:
X186:
	.dbline 1740
;  
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L758
L757:
	.dbline 1741
;   while(i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 1742
;     WDR();
	wdr
	.dbline 1744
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
	brne L760
X187:
	.dbline 1744
	.dbline 1745
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1746
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1747
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1748
; 	  	  }
L760:
	.dbline 1750
; 	//   }
; 	i++;
	inc R20
	.dbline 1751
; 	}
L758:
	.dbline 1741
	cpi R20,10
	brlo L757
X188:
	.dbline -2
L742:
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
	.dbline 1756
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1757
;  unsigned char error = 0;
	clr R16
	.dbline 1760
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L764
X190:
	.dbline 1760
	.dbline 1761
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1763
; 	//CANSTMOB != BIT4;
; 	}
L764:
	.dbline 1764
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L766
X191:
	.dbline 1764
	.dbline 1765
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1767
; 	//CANSTMOB != BIT3;
; 	}
L766:
	.dbline 1768
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L768
X192:
	.dbline 1768
	.dbline 1769
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1771
; 	//CANSTMOB != BIT2;
; 	}
L768:
	.dbline 1772
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L770
X193:
	.dbline 1772
	.dbline 1773
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1775
; 	//CANSTMOB != BIT1;
; 	}
L770:
	.dbline 1776
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L772
X194:
	.dbline 1776
	.dbline 1777
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1779
; 	//CANSTMOB != BIT0;
; 	}
L772:
	.dbline 1781
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1782
;  if (error == 0)
	tst R16
	brne L774
X195:
	.dbline 1783
;  	NOP();
	nop
L774:
	.dbline 1785
; 	
;  return error;
	.dbline -2
L763:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1789
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1790
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L776:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1794
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1795
;  unsigned char i=0;
	.dbline 1797
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1798
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1799
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1800
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1801
;  i = MOB_TX_BUFFER_MIN;
	ldi R16,4
	xjmp L779
L778:
	.dbline 1802
;  while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 1803
; 	WDR();
	wdr
	.dbline 1804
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
	.dbline 1805
; 	i++;
	inc R16
	.dbline 1806
; 	}
L779:
	.dbline 1802
	cpi R16,10
	brlo L778
X196:
	.dbline 1807
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L777:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1811
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1815
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 1817
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L783
X197:
	.dbline 1817
	.dbline 1819
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1820
; 	}
L783:
	.dbline 1822
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L785
X198:
	.dbline 1822
	.dbline 1823
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1826
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1827
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1829
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1830
; 	}			
L785:
	.dbline 1831
;  if ((alteraProgReady == YES) && (alteraEraseComplete == NO) && (alteraProgStart == NO)){
	lds R24,_alteraProgReady
	cpi R24,1
	brne L787
X199:
	lds R2,_alteraEraseComplete
	tst R2
	brne L787
X200:
	lds R2,_alteraProgStart
	tst R2
	brne L787
X201:
	.dbline 1831
	.dbline 1832
;  	asMain();
	xcall _asMain
	.dbline 1833
; 	alteraEraseComplete = YES;
	ldi R24,1
	sts _alteraEraseComplete,R24
	.dbline 1834
; 	alteraProgReady = NO;
	clr R2
	sts _alteraProgReady,R2
	.dbline 1835
; 	}
L787:
	.dbline 1836
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L789
X202:
	.dbline 1836
	.dbline 1837
;  	if (upgrade_device == YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne L794
X203:
	.dbline 1837
	.dbline 1838
; 	   CLI();
	cli
	.dbline 1839
; 	   eepromWriteByte(BOOT_CONTROL, BOOTC_RUNLDR);
	ldi R18,1
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 1840
; 	   }
	xjmp L794
L793:
	.dbline 1843
; 	   
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L794:
	.dbline 1842
	xjmp L793
L789:
	.dbline -2
L782:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c100\atmel\v104\CAN.c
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
; 
