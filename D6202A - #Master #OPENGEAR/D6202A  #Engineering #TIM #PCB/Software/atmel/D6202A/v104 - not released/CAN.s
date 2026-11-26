	.module CAN.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e message_index _message_index c
_MOB_test_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e MOB_test_buffer _MOB_test_buffer A[100:100]c
_MOB_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e MOB_test_index _MOB_test_index c
_MOB_read_buffer::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.blkb 99
	.area idata
	.word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.word 0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e MOB_read_buffer _MOB_read_buffer A[100:100]c
_source_test_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e source_test_index _source_test_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e reboot_device _reboot_device c
_upgrade_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e upgrade_device _upgrade_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e dashboard_count _dashboard_count c
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e MOB_error _MOB_error c
_OSTick::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
	.dbsym e OSTick _OSTick l
_prevOSTick::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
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
; #include "Dashboard.h"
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
L3:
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
L5:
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
L8:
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
L11:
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
L14:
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
L16:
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
L18:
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
	brne L29
X0:
	.dbline 182
	ldi R16,1
	xjmp L28
L29:
	.dbline 183
; 		 else return NO;
	clr R16
	.dbline -2
L28:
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
	xjmp L35
L34:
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
	breq L37
X1:
	.dbline 193
; 	   	  	 return 0;
	clr R16
	xjmp L33
L37:
	.dbline 194
; 		  i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 195
; 		  }	
L35:
	.dbline 191
	ldd R0,y+2
	ldd R1,y+3
	cp R20,R0
	cpc R21,R1
	brlo L34
X2:
	.dbline 197
; 	
; 	return 1;
	ldi R16,1
	.dbline -2
L33:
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
L39:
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
L40:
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
L41:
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
L42:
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
L43:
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
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getOSTick _getOSTick fl
	.even
_getOSTick::
	st -y,R10
	st -y,R11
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
L46:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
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
	brsh L48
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
	xjmp L49
L48:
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
L49:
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
L47:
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
; 	CANFileUploadPage.rlength = 0;	  // received length from header
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 246
; 	CANFileUploadPage.CRC = 0;		  // actual calculated CRC
	sts _CANFileUploadPage+9+1,R3
	sts _CANFileUploadPage+9,R2
	.dbline 247
; 	CANFileUploadPage.rCRC = 0;		  // received CRC from header
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 248
; 	CANFileUploadPage.rFileCRC = 0;	  // received File CRC from header
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 249
; 	CANFileUploadPage.fileCRC = 0;	  // actual calculated File CRC
	sts _CANFileUploadPage+15+1,R3
	sts _CANFileUploadPage+15,R2
	.dbline 250
; 	CANFileUploadPage.pageNumber = 0;	  // actual pageNumber
	sts _CANFileUploadPage+17+1,R3
	sts _CANFileUploadPage+17,R2
	.dbline 251
; 	CANFileUploadPage.rPageNumber= 0;  // calculated pageNumber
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
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 266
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
	.dbline 267
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 268
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 269
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 270
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 271
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 272
;  TIMSK0 = BIT0; //enable timer0 overflow interrupt
	ldi R24,1
	sts 110,R24
	.dbline -2
L64:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _timer0_ovf_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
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
	.dbline 284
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
	.dbline 287
;  unsigned char temp;
;  
;  WDR();
	wdr
	.dbline 291
;  //OSTick++;
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	breq X8
	xjmp L66
X8:
X4:
	.dbline 291
	.dbline 293
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R16,100
	.dbline 295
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
	.dbline 297
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
	lds R2,_dashboard_index
	cp R2,R16
	brsh L68
X5:
	.dbline 298
; 	   dashboard_index++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L69
L68:
	.dbline 300
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L69:
	.dbline 309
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
	brsh L70
X6:
	.dbline 309
	.dbline 310
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 311
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L71
X7:
	.dbline 312
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 313
; 	   }
	xjmp L71
L70:
	.dbline 314
; 	else{
	.dbline 315
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 316
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 317
; 		}
L71:
	.dbline 319
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 320
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 321
; 	}
	xjmp L67
L66:
	.dbline 323
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L67:
	.dbline 325
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
	ldi R24,131
	out 0x26,R24
	.dbline -2
L65:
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
	.dbline 336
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
	.dbline 337
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 341
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0xF4;
;  
;  TCNT1H = 0xD1; //setup
	ldi R24,209
	sts 133,R24
	.dbline 342
;  TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 344
;  
;  OCR1AH = 0x00;
	sts 137,R2
	.dbline 345
;  OCR1AL = 0x0C;
	ldi R24,12
	sts 136,R24
	.dbline 346
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 347
;  OCR1BL = 0x0C;
	sts 138,R24
	.dbline 348
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 349
;  OCR1CL = 0x0C;
	sts 140,R24
	.dbline 350
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 351
;  ICR1L  = 0x0C;
	sts 134,R24
	.dbline 352
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 353
;  TCCR1B = 0x03; //start Timer
	ldi R24,3
	sts 129,R24
	.dbline 354
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
	ldi R24,1
	sts 111,R24
	.dbline -2
L74:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer1_ovf_isr
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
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
	.dbline 359
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 363
; // #ifdef TIMER1_GENERATE_PULSE
; // TOGGLE_TIMER1_PIN;
; // #endif
;  WDR();
	wdr
	.dbline 365
;  
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 368
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	brne X16
	xjmp L76
X16:
X9:
	.dbline 368
	.dbline 369
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 370
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 371
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 377
;  	
; 	#ifdef TIMER1_GENERATE_PULSE
;  	TOGGLE_TIMER1_PIN;
;  	#endif
;  
; 	if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L78
X10:
	.dbline 377
	.dbline 378
;    	   TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 379
;    	   TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 380
;    	   if (tx_interrupt_counter > TX_FRAMES){
	ldi R24,10
	ldi R25,0
	lds R2,_tx_interrupt_counter
	lds R3,_tx_interrupt_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L80
X11:
	.dbline 380
	.dbline 381
;    	   	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 382
; 	   	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 383
; 	   	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 389
;    	  
; 	   	  #ifdef TIMER1_GENERATE_PULSE
;  	   	  TOGGLE_TIMER1_PIN;
;  	   	  #endif
;  
; 	   	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 390
;    	   	  }
	xjmp L77
L80:
	.dbline 391
;    	   else{
	.dbline 392
;    	   	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 393
;    	   	  }
	.dbline 394
; 	   }
	xjmp L77
L78:
	.dbline 395
; 	else{
	.dbline 396
; 	   if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L82
X12:
	.dbline 396
	.dbline 397
;    	     TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 398
;    		 TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 401
; 		 //TCNT1H = 0xD1; //reload counter high value
;          //TCNT1L = 0x20; //reload counter low value
;    	   	 }
	xjmp L77
L82:
	.dbline 402
; 	   else{
	.dbline 405
; 	     //TCNT1H = 0xD1; //reload counter high value
;          //TCNT1L = 0x20; //reload counter low value
; 		 TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 406
;    		 TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 407
; 		 } 
	.dbline 408
; 	   }
	.dbline 409
; 	}
	xjmp L77
L76:
	.dbline 410
;  else if (dashboard_initializing == YES){
	lds R24,_dashboard_initializing
	cpi R24,1
	brne L84
X13:
	.dbline 410
	.dbline 412
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 413
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 417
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
	brsh L86
X14:
	.dbline 417
	.dbline 418
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 419
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 420
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 426
;    	  
; 	  #ifdef TIMER1_GENERATE_PULSE
;  	  TOGGLE_TIMER1_PIN;
;  	  #endif
;  
; 	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 427
;    	  }
	xjmp L85
L86:
	.dbline 428
;    else{
	.dbline 429
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 430
;    	  }
	.dbline 431
; 	}
	xjmp L85
L84:
	.dbline 432
;  else{
	.dbline 436
;    //96 ms
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0x83; //reload counter low value
;    TCNT1H = 0xFF; //reload counter high value
	ldi R24,255
	sts 133,R24
	.dbline 437
;    TCNT1L = 0xF4; //reload counter low value
	ldi R24,244
	sts 132,R24
	.dbline 444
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
	brsh L88
X15:
	.dbline 444
	.dbline 445
;    	  time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 446
; 	  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 447
; 	  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 454
; 	  
; 	  #ifdef TIMER1_GENERATE_PULSE
;  	  TOGGLE_TIMER1_PIN;
;  	  #endif
;  
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 455
;    	  }
	xjmp L89
L88:
	.dbline 456
;    else{
	.dbline 457
;    	  tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 458
;    	  }
L89:
	.dbline 459
;    }
L85:
L77:
	.dbline 461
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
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
	.dbline 469
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 472
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 474
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 475
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 477
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L91
X17:
	.dbline 477
	.dbline 479
;  	//COM_ACTIVITY_LED_OFF;
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 480
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L93
X18:
	.dbline 480
	.dbline 481
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 482
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 483
; 	   }
L93:
	.dbline 484
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L95
X19:
	.dbline 485
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L95:
	.dbline 486
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L97
X20:
	.dbline 487
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L97:
	.dbline 488
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L99
X21:
	.dbline 489
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L99:
	.dbline 490
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L101
X22:
	.dbline 491
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L101:
	.dbline 492
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L103
X23:
	.dbline 493
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L103:
	.dbline 494
; 	}
L91:
	.dbline 496
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L105
X24:
	.dbline 496
	.dbline 497
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 498
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L107
X25:
	.dbline 498
	.dbline 499
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 500
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 501
; 	   }
	xjmp L108
L107:
	.dbline 502
; 	else{
	.dbline 503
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
	.dbline 505
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L108:
	.dbline 507
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 508
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 510
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X72
	xjmp L106
X72:
X26:
	.dbline 511
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 512
; 	}
	xjmp L106
L105:
	.dbline 514
; 	
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L112
X27:
	.dbline 514
	.dbline 515
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 516
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L114
X28:
	.dbline 516
	.dbline 517
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 518
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 519
; 	   }
	xjmp L115
L114:
	.dbline 520
; 	else{
	.dbline 521
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+210+14,R16
	.dbline 523
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L115:
	.dbline 524
; 	CANSTMOB = 0x00;   			// reset MOb14 status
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
	breq X73
	xjmp L113
X73:
X29:
	.dbline 528
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 529
; 	}
	xjmp L113
L112:
	.dbline 530
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L120
X30:
	.dbline 530
	.dbline 531
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 532
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L122
X31:
	.dbline 532
	.dbline 533
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 534
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 535
; 	   }
	xjmp L123
L122:
	.dbline 536
; 	else{
	.dbline 537
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 539
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L123:
	.dbline 541
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 542
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 544
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X74
	xjmp L121
X74:
X32:
	.dbline 545
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 546
; 	}
	xjmp L121
L120:
	.dbline 547
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L128
X33:
	.dbline 547
	.dbline 548
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 549
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L130
X34:
	.dbline 549
	.dbline 550
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 551
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 552
; 	   }
	xjmp L131
L130:
	.dbline 553
; 	else{
	.dbline 554
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 556
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L131:
	.dbline 558
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 559
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 561
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X75
	xjmp L129
X75:
X35:
	.dbline 562
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 563
; 	}
	xjmp L129
L128:
	.dbline 564
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L136
X36:
	.dbline 564
	.dbline 565
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 566
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L138
X37:
	.dbline 566
	.dbline 567
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 568
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 569
; 	   }
	xjmp L139
L138:
	.dbline 570
; 	else{
	.dbline 571
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 573
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L139:
	.dbline 574
; 	CANSTMOB = 0x00;   			// reset MOb11 status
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
	breq X76
	xjmp L137
X76:
X38:
	.dbline 578
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 579
; 	}
	xjmp L137
L136:
	.dbline 580
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L144
X39:
	.dbline 580
	.dbline 581
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 582
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L146
X40:
	.dbline 582
	.dbline 583
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 584
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 585
; 	   }
	xjmp L147
L146:
	.dbline 586
; 	else{
	.dbline 587
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 589
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L147:
	.dbline 591
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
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
	breq X77
	xjmp L145
X77:
X41:
	.dbline 595
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 596
; 	}
	xjmp L145
L144:
	.dbline 597
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L152
X42:
	.dbline 597
	.dbline 598
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 599
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L154
X43:
	.dbline 599
	.dbline 600
; 	   CANRX(9);
	ldi R16,9
	xcall _CANRX
	.dbline 601
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 602
; 	   }
	xjmp L155
L154:
	.dbline 603
; 	else{
	.dbline 604
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 606
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L155:
	.dbline 608
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 609
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 610
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X78
	xjmp L153
X78:
X44:
	.dbline 611
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 612
; 	}
	xjmp L153
L152:
	.dbline 613
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L160
X45:
	.dbline 613
	.dbline 614
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 615
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L162
X46:
	.dbline 615
	.dbline 616
; 	   CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 617
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 618
; 	   }
	xjmp L163
L162:
	.dbline 619
; 	else{
	.dbline 620
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 622
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L163:
	.dbline 624
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 625
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 626
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X79
	xjmp L161
X79:
X47:
	.dbline 627
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 628
; 	}
	xjmp L161
L160:
	.dbline 629
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L168
X48:
	.dbline 629
	.dbline 630
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 631
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L170
X49:
	.dbline 631
	.dbline 632
; 	   CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 633
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 634
; 	   }	   
	xjmp L171
L170:
	.dbline 635
; 	else{
	.dbline 636
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 638
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L171:
	.dbline 639
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 640
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 641
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X80
	xjmp L169
X80:
X50:
	.dbline 642
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 643
; 	}
	xjmp L169
L168:
	.dbline 644
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L176
X51:
	.dbline 644
	.dbline 645
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 646
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L178
X52:
	.dbline 646
	.dbline 647
; 	   CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 648
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 649
; 	   }
	xjmp L179
L178:
	.dbline 650
; 	else{
	.dbline 651
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 653
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L179:
	.dbline 654
; 	CANSTMOB = 0x00;   			// reset MOb6 status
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
	breq X81
	xjmp L177
X81:
X53:
	.dbline 657
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 658
; 	}
	xjmp L177
L176:
	.dbline 659
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L184
X54:
	.dbline 659
	.dbline 660
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 661
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L186
X55:
	.dbline 661
	.dbline 662
; 	   CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 663
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 664
; 	   }
	xjmp L187
L186:
	.dbline 665
; 	else{
	.dbline 666
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 668
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L187:
	.dbline 669
; 	CANSTMOB = 0x00;   			// reset MOb5 status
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
	breq X82
	xjmp L185
X82:
X56:
	.dbline 672
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 673
; 	}
	xjmp L185
L184:
	.dbline 674
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L192
X57:
	.dbline 674
	.dbline 675
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 676
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L194
X58:
	.dbline 677
; 	   NOP();
	nop
	xjmp L195
L194:
	.dbline 678
; 	else{
	.dbline 679
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 681
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L195:
	.dbline 683
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 684
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 686
; 	//CANTX(9);
; 	}
	xjmp L193
L192:
	.dbline 687
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L198
X59:
	.dbline 687
	.dbline 688
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 689
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L200
X60:
	.dbline 689
	.dbline 690
; 	   CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 691
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 692
; 	   }
	xjmp L201
L200:
	.dbline 693
; 	else{
	.dbline 694
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 696
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L201:
	.dbline 698
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 699
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 700
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X83
	xjmp L199
X83:
X61:
	.dbline 701
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 702
; 	}
	xjmp L199
L198:
	.dbline 703
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L206
X62:
	.dbline 703
	.dbline 704
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 705
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L208
X63:
	.dbline 705
	.dbline 706
; 	   CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 707
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 708
; 	   }
	xjmp L209
L208:
	.dbline 709
; 	else{
	.dbline 710
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 712
; //		canbus_status_buffer[2] = MOb_buffer[2].canbus_status;
; 		}
L209:
	.dbline 714
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 715
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 717
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X84
	xjmp L207
X84:
X64:
	.dbline 718
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 720
; 	
; 	}
	xjmp L207
L206:
	.dbline 721
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L214
X65:
	.dbline 721
	.dbline 722
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 723
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L216
X66:
	.dbline 723
	.dbline 724
; 	   CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 725
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 726
; 	   }
	xjmp L217
L216:
	.dbline 727
; 	else{
	.dbline 728
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 730
; //		canbus_status_buffer[1] = MOb_buffer[1].canbus_status;
; 		}
L217:
	.dbline 732
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 733
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 735
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L215
X67:
	.dbline 736
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 737
; 	}
	xjmp L215
L214:
	.dbline 738
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L222
X68:
	.dbline 738
	.dbline 739
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 740
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L224
X69:
	.dbline 740
	.dbline 741
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 742
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 743
; 	   }
	xjmp L225
L224:
	.dbline 744
; 	else{
	.dbline 745
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+14,R10
	.dbline 747
; //		canbus_status_buffer[0] = MOb_buffer[0].canbus_status;
; 		}
L225:
	.dbline 749
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 750
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 752
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L227
X70:
	.dbline 753
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L227:
	.dbline 754
; 	}
L222:
L215:
L207:
L199:
L193:
L185:
L177:
L169:
L161:
L153:
L145:
L137:
L129:
L121:
L113:
L106:
	.dbline 756
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L229
X71:
	.dbline 756
	.dbline 759
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 760
; 	}
L229:
	.dbline 762
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L90:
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
	.dbline 770
;  
; }
; #define MOB_TX_BUFFER_LAST_FRAME 0
; #define MOB_TX_BUFFER_FIRST_FRAME 1
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 771
;  unsigned char message_length = 0;
	.dbline 772
;  unsigned int i = 0;
	clr R22
	clr R23
	.dbline 773
;  unsigned char programOK = YES, temp[2];
	clr R12
	inc R12
	.dbline 775
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R10,R24
	.dbline 776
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
	.dbline 778
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R10
	brne X127
	xjmp L233
X127:
X85:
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
	breq X128
	xjmp L233
X128:
X86:
	.dbline 778
	.dbline 779
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 781
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 785
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 788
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
	.dbline 790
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
	.dbline 791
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
	.dbline 792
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
	.dbline 793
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
	.dbline 794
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
	.dbline 796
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
	.dbline 797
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
	.dbline 799
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 800
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L243
X87:
	.dbline 801
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L244
L243:
	.dbline 803
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L244:
	.dbline 805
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
	.dbline 806
; 	 if (source_test_index < (sizeof(MOB_read_buffer)))
	lds R24,_source_test_index
	cpi R24,100
	brsh L246
X88:
	.dbline 807
; 	 	source_test_index++;
	subi R24,255    ; addi 1
	sts _source_test_index,R24
	xjmp L247
L246:
	.dbline 809
; 	 else
; 	 	 source_test_index = 0;
	clr R2
	sts _source_test_index,R2
L247:
	.dbline 811
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	clr R23
	xjmp L251
L248:
	.dbline 811
	.dbline 812
; 	   	  WDR();
	wdr
	.dbline 813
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
	.dbline 814
; 		  }
L249:
	.dbline 811
	subi R22,255  ; offset = 1
	sbci R23,255
L251:
	.dbline 811
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brlo L248
X89:
	.dbline 816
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
	breq X129
	xjmp L253
X129:
X90:
	.dbline 816
	.dbline 817
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X130
	xjmp L256
X130:
X91:
	.dbline 817
	.dbline 818
; 	 	   CANFileUploadPage.message_type = CANMSG_START_UPGRADE;
	ldi R24,64
	sts _CANFileUploadPage,R24
	.dbline 819
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L261
L258:
	.dbline 819
	.dbline 820
; 	   	   	  WDR();
	wdr
	.dbline 821
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 822
; 		  	  if (i < 2) {
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brsh L262
X92:
	.dbline 822
	.dbline 823
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 824
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 825
; 				 }
	xjmp L263
L262:
	.dbline 826
; 			  else if (i < 4){
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brsh L268
X93:
	.dbline 826
	.dbline 827
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 828
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 829
; 				 }
	xjmp L269
L268:
	.dbline 830
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	sbiw R30,4
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L269:
L263:
	.dbline 831
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 834
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L259:
	.dbline 819
	subi R22,255  ; offset = 1
	sbci R23,255
L261:
	.dbline 819
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brsh X131
	xjmp L258
X131:
X94:
	.dbline 835
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L254
L256:
	.dbline 835
	tst R20
	breq X132
	xjmp L276
X132:
X95:
	.dbline 835
	.dbline 836
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L281
L278:
	.dbline 836
	.dbline 837
; 	   	  	  	   	   WDR();
	wdr
	.dbline 838
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 839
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
	.dbline 840
; 			  		   }
L279:
	.dbline 836
	subi R22,255  ; offset = 1
	sbci R23,255
L281:
	.dbline 836
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L278
X96:
	.dbline 842
; 		  			
; 					CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 843
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 844
; 					CANFileUploadPage.rFileType = CANFileUploadPage.buffer[16];
	lds R2,_CANFileUploadPage+27+16
	sts _CANFileUploadPage+21,R2
	.dbline 845
; 					if (CANFileUploadPage.rFileType == 1){
	mov R24,R2
	cpi R24,1
	breq X133
	xjmp L290
X133:
X97:
	.dbline 845
	.dbline 846
; 					   CANFileUploadPage.compatibility = YES;
	ldi R24,1
	sts _CANFileUploadPage+292,R24
	.dbline 847
; 					   temp[0] = getFPGASoftwareRevisionBuild();
	xcall _getFPGASoftwareRevisionBuild
	std y+2,R16
	.dbline 848
; 					   temp[1] = (getFPGASoftwareRevisionMajor() << 4) | (getFPGASoftwareRevisionMinor());
	xcall _getFPGASoftwareRevisionMajor
	mov R12,R16
	xcall _getFPGASoftwareRevisionMinor
	mov R24,R12
	andi R24,#0x0F
	swap R24
	or R24,R16
	std y+3,R24
	.dbline 849
; 					   for (i = 0; i < 2; i++){
	clr R22
	clr R23
	xjmp L298
L295:
	.dbline 849
	.dbline 850
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 851
; 		  	  		   	   if (temp[i] <= CANFileUploadPage.buffer[20+i])
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	adiw R30,20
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
	brlt L299
X98:
	.dbline 852
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L299:
	.dbline 853
; 					   }
L296:
	.dbline 849
	subi R22,255  ; offset = 1
	sbci R23,255
L298:
	.dbline 849
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brlo L295
X99:
	.dbline 855
; 		  			
; 					   for (i = 0; i < 2; i++){
	clr R22
	clr R23
	xjmp L306
L303:
	.dbline 855
	.dbline 856
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 857
; 		  	  		   	   if (temp[i] >= CANFileUploadPage.buffer[22+i])
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	adiw R30,22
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
	brlo L307
X100:
	.dbline 858
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L307:
	.dbline 859
; 					   }
L304:
	.dbline 855
	subi R22,255  ; offset = 1
	sbci R23,255
L306:
	.dbline 855
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brlo L303
X101:
	.dbline 861
; 		  			
; 					   for (i = 0; i < 16; i++){
	clr R22
	clr R23
	xjmp L314
L311:
	.dbline 861
	.dbline 862
; 	   	  	  	   	   	   WDR();
	wdr
	.dbline 863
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
	breq L315
X102:
	.dbline 864
; 					   	   	  CANFileUploadPage.compatibility = NO;
	clr R2
	sts _CANFileUploadPage+292,R2
L315:
	.dbline 865
; 					   }
L312:
	.dbline 861
	subi R22,255  ; offset = 1
	sbci R23,255
L314:
	.dbline 861
	cpi R22,16
	ldi R30,0
	cpc R23,R30
	brlo L311
X103:
	.dbline 866
; 		  			}
L290:
	.dbline 868
; 					
; 					CANFileUploadPage.revisionMajor = CANFileUploadPage.buffer[18];
	lds R2,_CANFileUploadPage+27+18
	sts _CANFileUploadPage+1,R2
	.dbline 869
; 					CANFileUploadPage.revisionMinor = CANFileUploadPage.buffer[19];
	lds R2,_CANFileUploadPage+27+19
	sts _CANFileUploadPage+2,R2
	.dbline 871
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
	.dbline 873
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
	.dbline 874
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
	.dbline 875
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
	.dbline 876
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
	.dbline 877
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
	.dbline 878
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
	.dbline 880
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
	.dbline 881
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
	.dbline 883
; 					
; 		  			CANFileUploadPage.rFileCRC = CANFileUploadPage.buffer[36];
	lds R2,_CANFileUploadPage+27+36
	clr R3
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 884
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC << 8;
	lds R2,_CANFileUploadPage+13
	lds R3,_CANFileUploadPage+13+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+13+1,R3
	sts _CANFileUploadPage+13,R2
	.dbline 885
; 					CANFileUploadPage.rFileCRC = CANFileUploadPage.rFileCRC | CANFileUploadPage.buffer[37];
	lds R2,_CANFileUploadPage+27+37
	clr R3
	lds R4,_CANFileUploadPage+13
	lds R5,_CANFileUploadPage+13+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+13+1,R5
	sts _CANFileUploadPage+13,R4
	.dbline 887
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
	movw R12,R16
	sts _CANFileUploadPage+9+1,R13
	sts _CANFileUploadPage+9,R12
	.dbline 888
;   		 			if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	brne L363
X104:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	cp R16,R2
	cpc R17,R3
	brne L363
X105:
	.dbline 889
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
L363:
	.dbline 890
; 		  			if (upgrade_device != YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne X134
	xjmp L254
X134:
X106:
	.dbline 890
	.dbline 891
; 					   for (i = 0; i <= CANFileUploadPage.rlength; i++){
	clr R22
	clr R23
	xjmp L374
L371:
	.dbline 891
	.dbline 892
; 	   	  	  			   WDR();
	wdr
	.dbline 893
; 			  			   CANFileUploadPage.buffer[i] = 0x00;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 894
; 			  			   }
L372:
	.dbline 891
	subi R22,255  ; offset = 1
	sbci R23,255
L374:
	.dbline 891
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	cp R2,R22
	cpc R3,R23
	brsh L371
X107:
	.dbline 895
; 					   }
	.dbline 896
; 	    } else {
	xjmp L254
L276:
	.dbline 896
	.dbline 897
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L380
L377:
	.dbline 897
	.dbline 898
; 	   	  	  	   	   WDR();
	wdr
	.dbline 899
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 900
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
	.dbline 901
; 			 	   	   }
L378:
	.dbline 897
	subi R22,255  ; offset = 1
	sbci R23,255
L380:
	.dbline 897
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L377
X108:
	.dbline 902
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 903
; 	 	}
	.dbline 904
; 	 } else if (MOb_buffer[MOB_identifier].message_type == CANMSG_UPGRADE_PAGE){
	xjmp L254
L253:
	.dbline 904
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,65
	breq X135
	xjmp L384
X135:
X109:
	.dbline 904
	.dbline 905
; 	 	if (MOB_identifier == MOB_TX_BUFFER_FIRST_FRAME){
	cpi R20,1
	breq X136
	xjmp L387
X136:
X110:
	.dbline 905
	.dbline 906
; 	 	   CANFileUploadPage.message_type = CANMSG_UPGRADE_PAGE;
	ldi R24,65
	sts _CANFileUploadPage,R24
	.dbline 907
; 	 	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L392
L389:
	.dbline 907
	.dbline 908
; 	   	   	  WDR();
	wdr
	.dbline 909
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 910
; 		  	  if (i < 2) {
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brsh L393
X111:
	.dbline 910
	.dbline 911
; 			  	 CANFileUploadPage.rlength = CANFileUploadPage.rlength << 8;
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+7+1,R3
	sts _CANFileUploadPage+7,R2
	.dbline 912
; 				 CANFileUploadPage.rlength = CANFileUploadPage.rlength | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+7
	lds R5,_CANFileUploadPage+7+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+7+1,R5
	sts _CANFileUploadPage+7,R4
	.dbline 913
; 				 }
	xjmp L394
L393:
	.dbline 914
; 			  else if (i < 4){
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brsh L399
X112:
	.dbline 914
	.dbline 915
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC << 8;
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	mov R3,R2
	clr R2
	sts _CANFileUploadPage+11+1,R3
	sts _CANFileUploadPage+11,R2
	.dbline 916
; 			   	 CANFileUploadPage.rCRC = CANFileUploadPage.rCRC | CANMSG;
	lds R2,250
	clr R3
	lds R4,_CANFileUploadPage+11
	lds R5,_CANFileUploadPage+11+1
	or R4,R2
	or R5,R3
	sts _CANFileUploadPage+11+1,R5
	sts _CANFileUploadPage+11,R4
	.dbline 917
; 				 }
	xjmp L400
L399:
	.dbline 918
; 			  else CANFileUploadPage.buffer[i-4] = CANMSG;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	sbiw R30,4
	add R30,R24
	adc R31,R25
	lds R2,250
	std z+0,R2
L400:
L394:
	.dbline 919
; 			  CANFileUploadPage.index = 4;
	ldi R24,4
	ldi R25,0
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 922
; 			  //CANFileUploadPage.buffer[i] = CANMSG;
; 			  //CANFileUploadPage.index = i+1;
; 			  }
L390:
	.dbline 907
	subi R22,255  ; offset = 1
	sbci R23,255
L392:
	.dbline 907
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brsh X137
	xjmp L389
X137:
X113:
	.dbline 923
; 	 	} else if (MOB_identifier == MOB_TX_BUFFER_LAST_FRAME){
	xjmp L385
L387:
	.dbline 923
	tst R20
	breq X138
	xjmp L407
X138:
X114:
	.dbline 923
	.dbline 924
; 	   	  	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L412
L409:
	.dbline 924
	.dbline 925
; 	   	  	  	   	   WDR();
	wdr
	.dbline 926
; 		  	  		   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 927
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
	.dbline 928
; 			  		   }
L410:
	.dbline 924
	subi R22,255  ; offset = 1
	sbci R23,255
L412:
	.dbline 924
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L409
X115:
	.dbline 929
; 		  			CANFileUploadPage.length = CANFileUploadPage.index + message_length;
	clr R3
	lds R4,_CANFileUploadPage+3
	lds R5,_CANFileUploadPage+3+1
	add R4,R2
	adc R5,R3
	sts _CANFileUploadPage+5+1,R5
	sts _CANFileUploadPage+5,R4
	.dbline 930
; 		 			CANFileUploadPage.index = 0;
	clr R2
	sts _CANFileUploadPage+3+1,R3
	sts _CANFileUploadPage+3,R2
	.dbline 931
; 		  			CANFileUploadPage.CRC = getMessageCrc1(CANFileUploadPage.buffer, CANFileUploadPage.rlength, 0);
	std y+1,R3
	std y+0,R2
	lds R18,_CANFileUploadPage+7
	lds R19,_CANFileUploadPage+7+1
	ldi R16,<_CANFileUploadPage+27
	ldi R17,>_CANFileUploadPage+27
	xcall _getMessageCrc1
	movw R12,R16
	sts _CANFileUploadPage+9+1,R13
	sts _CANFileUploadPage+9,R12
	.dbline 933
;   		 			
; 					setFileUploadBufferPageNumber();
	xcall _setFileUploadBufferPageNumber
	.dbline 934
; 					if (CANFileUploadPage.rPageNumber == CANFileUploadPage.pageNumber){
	lds R2,_CANFileUploadPage+17
	lds R3,_CANFileUploadPage+17+1
	lds R4,_CANFileUploadPage+19
	lds R5,_CANFileUploadPage+19+1
	cp R4,R2
	cpc R5,R3
	breq X139
	xjmp L421
X139:
X116:
	.dbline 934
	.dbline 937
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
	.dbline 938
; 					   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+289,R2
	.dbline 939
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+290,R2
	xjmp L433
L432:
	.dbline 940
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 941
; 					   		 WDR();
	wdr
	.dbline 942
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
	.dbline 943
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
	.dbline 946
; 					   		 //programOK = compareBuffers(&CANFileUploadPage.buffer[4], &CANFileUploadPage.testBuffer[0], CANFileUploadPage.fileSizeRemainder);
; 					   		 //setFPGASoftwareRevision(CANFileUploadPage.revisionMajor, CANFileUploadPage.revisionMinor);
; 		   			   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+290
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+290,R24
	.dbline 947
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+290
	cp R24,R2
	brsh L446
X117:
	.dbline 947
	.dbline 948
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+291,R24
	.dbline 949
; 								break;
	xjmp L422
L446:
	.dbline 951
; 							 }
; 					   }
L433:
	.dbline 940
	lds R2,_CANFileUploadPage+289
	tst R2
	breq L432
X118:
	.dbline 952
;   		 			} else {
	xjmp L422
L421:
	.dbline 952
	.dbline 955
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
	.dbline 956
;   		 			   CANFileUploadPage.verifyOK = NO;
	clr R2
	sts _CANFileUploadPage+289,R2
	.dbline 957
; 					   CANFileUploadPage.verifyCount = 0;
	sts _CANFileUploadPage+290,R2
	xjmp L457
L456:
	.dbline 958
; 					   while (CANFileUploadPage.verifyOK == NO){
	.dbline 959
; 					   		 WDR();
	wdr
	.dbline 960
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
	.dbline 961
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
	.dbline 964
; 					   		 //asProgTest(&CANFileUploadPage.buffer[4], CANFileUploadPage.pageNumber, 256);
; 					   		 //programOK = compareBuffers(&CANFileUploadPage.buffer[4], &CANFileUploadPage.testBuffer[0], 256);
; 					   		 CANFileUploadPage.verifyCount++;
	lds R24,_CANFileUploadPage+290
	subi R24,255    ; addi 1
	sts _CANFileUploadPage+290,R24
	.dbline 965
; 							 if (CANFileUploadPage.verifyCount > 3){
	ldi R24,3
	lds R2,_CANFileUploadPage+290
	cp R24,R2
	brsh L468
X119:
	.dbline 965
	.dbline 966
; 							 	CANFileUploadPage.verifyFailure = YES;
	ldi R24,1
	sts _CANFileUploadPage+291,R24
	.dbline 967
; 								break;
	xjmp L458
L468:
	.dbline 969
; 							}
; 					    }
L457:
	.dbline 958
	lds R2,_CANFileUploadPage+289
	tst R2
	breq L456
X120:
L458:
	.dbline 970
; 					}
L422:
	.dbline 972
; 					
; 					if (CANFileUploadPage.verifyOK == NO)
	lds R2,_CANFileUploadPage+289
	tst R2
	brne L472
X121:
	.dbline 973
; 					   NOP();
	nop
L472:
	.dbline 975
; 					   
; 					if ((CANFileUploadPage.length == CANFileUploadPage.rlength) && (CANFileUploadPage.CRC == CANFileUploadPage.rCRC))
	lds R2,_CANFileUploadPage+7
	lds R3,_CANFileUploadPage+7+1
	lds R4,_CANFileUploadPage+5
	lds R5,_CANFileUploadPage+5+1
	cp R4,R2
	cpc R5,R3
	brne L475
X122:
	lds R2,_CANFileUploadPage+11
	lds R3,_CANFileUploadPage+11+1
	lds R4,_CANFileUploadPage+9
	lds R5,_CANFileUploadPage+9+1
	cp R4,R2
	cpc R5,R3
	brne L475
X123:
	.dbline 976
; 		   			   DASHBOARD_RESPONSE_SETUP(0xff);
	ldi R16,255
	xcall _DASHBOARD_RESPONSE_SETUP
L475:
	.dbline 978
; 		  			
; 					for (i = 0; i <= CANFileUploadPage.length; i++){
	clr R22
	clr R23
	xjmp L484
L481:
	.dbline 978
	.dbline 979
; 	   	  	  			WDR();
	wdr
	.dbline 980
; 			  			CANFileUploadPage.buffer[i] = 0x00;
	ldi R24,<_CANFileUploadPage+27
	ldi R25,>_CANFileUploadPage+27
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 981
; 			  			}
L482:
	.dbline 978
	subi R22,255  ; offset = 1
	sbci R23,255
L484:
	.dbline 978
	lds R2,_CANFileUploadPage+5
	lds R3,_CANFileUploadPage+5+1
	cp R2,R22
	cpc R3,R23
	brsh L481
X124:
	.dbline 984
; 					//}
; 					
; 	    } else {
	xjmp L385
L407:
	.dbline 984
	.dbline 985
; 	      	  	   for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L490
L487:
	.dbline 985
	.dbline 986
; 	   	  	  	   	   WDR();
	wdr
	.dbline 987
; 		  	  	   	   CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 988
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
	.dbline 989
; 			 	   	   }
L488:
	.dbline 985
	subi R22,255  ; offset = 1
	sbci R23,255
L490:
	.dbline 985
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L487
X125:
	.dbline 990
; 		  	  	   CANFileUploadPage.index += 8;
	lds R24,_CANFileUploadPage+3
	lds R25,_CANFileUploadPage+3+1
	adiw R24,8
	sts _CANFileUploadPage+3+1,R25
	sts _CANFileUploadPage+3,R24
	.dbline 991
; 		}
	.dbline 992
; 	 } else {		  
	xjmp L385
L384:
	.dbline 992
	.dbline 993
; 	 	  for (i = 0; i < message_length; i++){
	clr R22
	clr R23
	xjmp L497
L494:
	.dbline 993
	.dbline 994
; 	   	  	  WDR();
	wdr
	.dbline 995
; 		  	  CANPAGE = (CANPAGE | i);
	lds R2,237
	clr R3
	or R2,R22
	or R3,R23
	sts 237,R2
	.dbline 996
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
	.dbline 997
; 		  	  }
L495:
	.dbline 993
	subi R22,255  ; offset = 1
	sbci R23,255
L497:
	.dbline 993
	mov R2,R10
	clr R3
	cp R22,R2
	cpc R23,R3
	brlo L494
X126:
	.dbline 999
; 	 
; 	 	  DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R20
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1000
; 		  }
L385:
L254:
	.dbline 1001
; 	 }
L233:
	.dbline -2
L231:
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
	.dbline 1014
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
	.dbline 1018
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L503
L500:
	.dbline 1018
	.dbline 1019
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
	.dbline 1020
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1021
; 	 }
L501:
	.dbline 1018
	subi R20,255  ; offset = 1
	sbci R21,255
L503:
	.dbline 1018
	cp R20,R18
	cpc R21,R19
	brlt L500
X140:
	.dbline 1022
;  return crc;
	movw R16,R10
	.dbline -2
L499:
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
	.dbline 1026
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1030
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L508
L505:
	.dbline 1030
	.dbline 1031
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
	.dbline 1032
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1033
; 	 }
L506:
	.dbline 1030
	subi R20,255  ; offset = 1
	sbci R21,255
L508:
	.dbline 1030
	cp R20,R18
	cpc R21,R19
	brlt L505
X141:
	.dbline 1034
;  return crc;
	movw R16,R10
	.dbline -2
L504:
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
	.dbline 1040
; }
; #define MOB_TX_BUFFER_MIN	   4
; #define MOB_TX_BUFFER_MAX	   9
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1041
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1041
	clr R18
	xjmp L511
L510:
	.dbline 1042
;  while (i == MOB_TX_BUFFER_LAST_FRAME){   //RX MObs
	.dbline 1043
;  	 WDR();
	wdr
	.dbline 1045
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1047
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1049
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1052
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
	.dbline 1053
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
	.dbline 1054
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
	.dbline 1055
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
	.dbline 1056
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
	.dbline 1057
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1058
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
	.dbline 1059
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1062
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
	.dbline 1064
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
	.dbline 1067
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1068
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1069
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1070
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1072
;  	 
; 	 WDR();
	wdr
	.dbline 1075
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1076
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1078
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1079
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1081
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1082
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1084
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L524
L521:
	.dbline 1085
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L522:
	.dbline 1084
	inc R18
L524:
	.dbline 1084
	cpi R18,8
	brlo L521
X142:
	.dbline 1086
;  	 i++;
	inc R16
	.dbline 1087
; 	 }
L511:
	.dbline 1042
	tst R16
	brne X154
	xjmp L510
X154:
X143:
	xjmp L526
L525:
	.dbline 1089
; 
;  while (i == MOB_TX_BUFFER_FIRST_FRAME){   //RX MObs
	.dbline 1090
;  	 WDR();
	wdr
	.dbline 1092
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1094
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1096
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1099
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
	.dbline 1100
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
	.dbline 1101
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
	.dbline 1102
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
	.dbline 1103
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
	.dbline 1104
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1105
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
	.dbline 1106
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1109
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
	.dbline 1111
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
	.dbline 1114
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1115
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1116
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1117
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1119
;  	 
; 	 WDR();
	wdr
	.dbline 1122
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1123
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1125
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1126
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1128
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1129
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1131
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L539
L536:
	.dbline 1132
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L537:
	.dbline 1131
	inc R18
L539:
	.dbline 1131
	cpi R18,8
	brlo L536
X144:
	.dbline 1133
;  	 i++;
	inc R16
	.dbline 1134
; 	 }
L526:
	.dbline 1089
	cpi R16,1
	brne X155
	xjmp L525
X155:
X145:
	xjmp L541
L540:
	.dbline 1136
; 	 
;  while (i < MOB_TX_BUFFER_MIN){   //RX MObs
	.dbline 1137
;  	 WDR();
	wdr
	.dbline 1139
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1141
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1143
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1146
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
	.dbline 1147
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
	.dbline 1148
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
	.dbline 1149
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
	.dbline 1150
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
	.dbline 1151
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1152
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
	.dbline 1153
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1156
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
	.dbline 1158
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
	.dbline 1161
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1162
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1163
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1164
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1166
;  	 
; 	 WDR();
	wdr
	.dbline 1169
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1170
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1172
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1173
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1175
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1176
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1178
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L554
L551:
	.dbline 1179
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L552:
	.dbline 1178
	inc R18
L554:
	.dbline 1178
	cpi R18,8
	brlo L551
X146:
	.dbline 1180
;  	 i++;
	inc R16
	.dbline 1181
; 	 }
L541:
	.dbline 1136
	cpi R16,4
	brsh X156
	xjmp L540
X156:
X147:
	xjmp L556
L555:
	.dbline 1184
;  
;  #ifdef TRANSMIT_MOB
;  while (i < (MOB_TX_BUFFER_MAX+1)){  //TX MObs
	.dbline 1185
;  	 WDR();
	wdr
	.dbline 1187
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1189
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1191
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1193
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
	.dbline 1194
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
	.dbline 1195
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
	.dbline 1196
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1197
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
	.dbline 1198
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
	.dbline 1199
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
	.dbline 1200
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1204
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
	.dbline 1207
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
	.dbline 1210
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
	.dbline 1213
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
	.dbline 1215
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1216
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1217
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1218
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1220
; 	 
; 	 WDR();
	wdr
	.dbline 1223
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1224
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1226
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1227
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1229
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1230
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1232
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L573
L570:
	.dbline 1233
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L571:
	.dbline 1232
	inc R18
L573:
	.dbline 1232
	cpi R18,8
	brlo L570
X148:
	.dbline 1234
;      i++;
	inc R16
	.dbline 1235
;  	 }
L556:
	.dbline 1184
	cpi R16,10
	brsh X157
	xjmp L555
X157:
X149:
	xjmp L575
L574:
	.dbline 1238
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1239
;  	 WDR();
	wdr
	.dbline 1241
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1243
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1245
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1247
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
	.dbline 1248
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1249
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
	.dbline 1250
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
	.dbline 1251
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
	.dbline 1252
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1253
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
	.dbline 1254
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1257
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
	.dbline 1259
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
	.dbline 1262
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFF;   //changed october 15, 2009 TC from 0x00
	ldi R24,255
	sts 244,R24
	.dbline 1263
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1264
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1265
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1267
; 	 	 
; 	 WDR();
	wdr
	.dbline 1270
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1271
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1273
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1274
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1276
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1277
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1279
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L588
L585:
	.dbline 1280
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L586:
	.dbline 1279
	inc R18
L588:
	.dbline 1279
	cpi R18,8
	brlo L585
X150:
	.dbline 1281
;      i++;
	inc R16
	.dbline 1282
;  	 }
L575:
	.dbline 1238
	cpi R16,14
	brsh X158
	xjmp L574
X158:
X151:
	xjmp L590
L589:
	.dbline 1284
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1285
;  	 WDR();
	wdr
	.dbline 1287
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1289
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1291
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1293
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
	.dbline 1294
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
	.dbline 1295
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
	.dbline 1297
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
	.dbline 1298
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1299
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1300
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
	.dbline 1301
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1304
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
	.dbline 1307
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1308
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1309
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1310
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1312
; 	 
; 	 WDR();
	wdr
	.dbline 1315
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1316
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1318
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1319
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1321
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1322
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1324
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L602
L599:
	.dbline 1325
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L600:
	.dbline 1324
	inc R18
L602:
	.dbline 1324
	cpi R18,8
	brlo L599
X152:
	.dbline 1326
;      i++;
	inc R16
	.dbline 1327
;  	 }
L590:
	.dbline 1284
	cpi R16,14
	brne X159
	xjmp L589
X159:
X153:
	.dbline -2
L509:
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
	.dbline 1332
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1335
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1336
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1339
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1340
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1342
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1345
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1347
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1349
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1353
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1356
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1357
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1359
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 1361
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1362
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L603:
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
	.dbline 1366
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1369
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
	.dbline 1370
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X162
	xjmp L605
X162:
X160:
	.dbline 1370
	.dbline 1371
;  	COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 1372
; 	if (frames_transmitted == 0){
	tst R20
	breq X163
	xjmp L607
X163:
X161:
	.dbline 1372
	.dbline 1373
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1374
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1376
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
	.dbline 1377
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
	.dbline 1379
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
	.dbline 1380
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
	.dbline 1382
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
	.dbline 1383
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
	.dbline 1384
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
	.dbline 1385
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
	.dbline 1386
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1387
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1389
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
	.dbline 1390
; 		}
	xjmp L606
L607:
	.dbline 1391
; 	else{
	.dbline 1392
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1393
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1395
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
	.dbline 1396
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
	.dbline 1397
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
	.dbline 1398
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
	.dbline 1399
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
	.dbline 1400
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
	.dbline 1401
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
	.dbline 1402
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
	.dbline 1403
; 		frames_transmitted++;
	inc R20
	.dbline 1405
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1407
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
	.dbline 1408
; 		}
	.dbline 1409
; 	}
	xjmp L606
L605:
	.dbline 1411
; 	
;  else{
	.dbline 1412
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1413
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
	.dbline 1415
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
	.dbline 1416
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
	.dbline 1417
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
	.dbline 1418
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
	.dbline 1419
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
	.dbline 1420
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
	.dbline 1421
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
	.dbline 1422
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
	.dbline 1423
;    frames_transmitted = 0;
	clr R20
	.dbline 1425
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
	.dbline 1426
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1427
;    COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 1428
;    }
L606:
	.dbline 1430
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L604:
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
	.dbline 1436
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1439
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
	.dbline 1440
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X166
	xjmp L655
X166:
X164:
	.dbline 1440
	.dbline 1441
;  	if (frames_transmitted == 0){
	tst R20
	breq X167
	xjmp L657
X167:
X165:
	.dbline 1441
	.dbline 1442
; 	   	COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 1443
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1444
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1446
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
	.dbline 1447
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
	.dbline 1449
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
	.dbline 1450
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
	.dbline 1452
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
	.dbline 1453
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
	.dbline 1454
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
	.dbline 1455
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
	.dbline 1456
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1457
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1459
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
	.dbline 1460
; 		}
	xjmp L656
L657:
	.dbline 1461
; 	else{
	.dbline 1462
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1463
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1465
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
	.dbline 1466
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
	.dbline 1467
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
	.dbline 1468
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
	.dbline 1469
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
	.dbline 1470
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
	.dbline 1471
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
	.dbline 1472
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
	.dbline 1473
; 		frames_transmitted++;
	inc R20
	.dbline 1475
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1477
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
	.dbline 1478
; 		}
	.dbline 1479
; 	}
	xjmp L656
L655:
	.dbline 1481
; 	
;  else{
	.dbline 1482
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1483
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
	.dbline 1485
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
	.dbline 1486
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
	.dbline 1487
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
	.dbline 1488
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
	.dbline 1489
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
	.dbline 1490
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
	.dbline 1491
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
	.dbline 1492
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
	.dbline 1493
;    frames_transmitted = 0;
	clr R20
	.dbline 1495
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
	.dbline 1496
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1497
;    COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 1498
;    }
L656:
	.dbline 1500
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L654:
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
	.dbline 1587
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
	.dbline 1588
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1589
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1589
	clr R12
	.dbline 1591
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L705
X168:
	.dbline 1591
	.dbline 1592
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1593
; 	}
	xjmp L706
L705:
	.dbline 1594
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
	breq X174
	xjmp L707
X174:
X169:
	.dbline 1594
	.dbline 1596
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X175
	xjmp L710
X175:
X170:
	.dbline 1596
	.dbline 1599
;  	// COM_ACTIVITY_LED_ON;
; 	 
; 	 WDR();
	wdr
	.dbline 1601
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
	.dbline 1602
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
	.dbline 1603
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
	.dbline 1604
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
	.dbline 1606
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
	.dbline 1607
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
	.dbline 1608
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
	.dbline 1611
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1613
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L721
L718:
	.dbline 1613
	.dbline 1614
; 	   	  WDR();
	wdr
	.dbline 1615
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
	.dbline 1616
; 	  	  }
L719:
	.dbline 1613
	inc R10
L721:
	.dbline 1613
	lds R2,_length
	cp R10,R2
	brlo L718
X171:
	.dbline 1619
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
	.dbline 1622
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
	.dbline 1625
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
	.dbline 1628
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
	.dbline 1633
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1634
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
	.dbline 1636
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1638
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1642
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
	.dbline 1643
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)))
	lds R24,_MOB_test_index
	cpi R24,100
	brsh L729
X172:
	.dbline 1644
; 	 	MOB_test_index++;
	subi R24,255    ; addi 1
	sts _MOB_test_index,R24
	xjmp L730
L729:
	.dbline 1646
; 	  else
; 	 	MOB_test_index = 0;
	clr R2
	sts _MOB_test_index,R2
L730:
	.dbline 1648
; 	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L731
X173:
	.dbline 1648
	.dbline 1649
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1650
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
	.dbline 1651
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1654
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L731:
	.dbline 1655
; 	  }
L710:
	.dbline 1656
; 	}
L707:
L706:
	.dbline -2
L704:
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
	.dbline 1660
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1664
;  unsigned char i;
;   
;  //else{ 
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L736
L735:
	.dbline 1665
;   while (i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 1666
; 	WDR();
	wdr
	.dbline 1668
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
	breq L738
X176:
	.dbline 1668
	.dbline 1669
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1670
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L741
X177:
	.dbline 1670
	.dbline 1671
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
	.dbline 1672
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1673
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L744
X178:
	.dbline 1673
	.dbline 1674
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1676
; 			 //completed_CAN_tx = YES;
; 			 }
L744:
	.dbline 1677
; 		  }
L741:
	.dbline 1678
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L746
X179:
	.dbline 1678
	.dbline 1679
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1680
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
	.dbline 1681
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1682
; 		  }
L746:
	.dbline 1683
; 	  }
L738:
	.dbline 1684
; 	i++;
	inc R20
	.dbline 1685
; 	}
L736:
	.dbline 1665
	cpi R20,10
	brsh X183
	xjmp L735
X183:
X180:
	.dbline 1687
;  
;   i = MOB_TX_BUFFER_MIN;
	ldi R20,4
	xjmp L750
L749:
	.dbline 1688
;   while(i < (MOB_TX_BUFFER_MAX+1)){
	.dbline 1689
;     WDR();
	wdr
	.dbline 1691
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
	brne L752
X181:
	.dbline 1691
	.dbline 1692
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1693
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1694
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1695
; 	  	  }
L752:
	.dbline 1697
; 	//   }
; 	i++;
	inc R20
	.dbline 1698
; 	}
L750:
	.dbline 1688
	cpi R20,10
	brlo L749
X182:
	.dbline -2
L734:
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
	.dbline 1703
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1704
;  unsigned char error = 0;
	clr R16
	.dbline 1707
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L756
X184:
	.dbline 1707
	.dbline 1708
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1710
; 	//CANSTMOB != BIT4;
; 	}
L756:
	.dbline 1711
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L758
X185:
	.dbline 1711
	.dbline 1712
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1714
; 	//CANSTMOB != BIT3;
; 	}
L758:
	.dbline 1715
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L760
X186:
	.dbline 1715
	.dbline 1716
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1718
; 	//CANSTMOB != BIT2;
; 	}
L760:
	.dbline 1719
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L762
X187:
	.dbline 1719
	.dbline 1720
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1722
; 	//CANSTMOB != BIT1;
; 	}
L762:
	.dbline 1723
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L764
X188:
	.dbline 1723
	.dbline 1724
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1726
; 	//CANSTMOB != BIT0;
; 	}
L764:
	.dbline 1728
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1729
;  if (error == 0)
	tst R16
	brne L766
X189:
	.dbline 1730
;  	NOP();
	nop
L766:
	.dbline 1732
; 	
;  return error;
	.dbline -2
L755:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1736
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1737
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L768:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1741
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1742
;  unsigned char i=0;
	.dbline 1744
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1745
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1746
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1747
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1748
;  i = 2;
	ldi R16,2
	xjmp L771
L770:
	.dbline 1749
;  while (i < 10){
	.dbline 1750
; 	WDR();
	wdr
	.dbline 1751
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
	.dbline 1752
; 	i++;
	inc R16
	.dbline 1753
; 	}
L771:
	.dbline 1749
	cpi R16,10
	brlo L770
X190:
	.dbline 1754
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L769:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1758
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1762
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 1764
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L775
X191:
	.dbline 1764
	.dbline 1766
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1767
; 	}
L775:
	.dbline 1769
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L777
X192:
	.dbline 1769
	.dbline 1770
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1773
; 	
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1774
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1776
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1777
; 	}			
L777:
	.dbline 1778
;  if ((alteraProgReady == YES) && (alteraEraseComplete == NO) && (alteraProgStart == NO)){
	lds R24,_alteraProgReady
	cpi R24,1
	brne L779
X193:
	lds R2,_alteraEraseComplete
	tst R2
	brne L779
X194:
	lds R2,_alteraProgStart
	tst R2
	brne L779
X195:
	.dbline 1778
	.dbline 1779
;  	asMain();
	xcall _asMain
	.dbline 1780
; 	alteraEraseComplete = YES;
	ldi R24,1
	sts _alteraEraseComplete,R24
	.dbline 1781
; 	alteraProgReady = NO;
	clr R2
	sts _alteraProgReady,R2
	.dbline 1782
; 	}
L779:
	.dbline 1783
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L781
X196:
	.dbline 1783
	.dbline 1784
;  	if (upgrade_device == YES){
	lds R24,_upgrade_device
	cpi R24,1
	brne L786
X197:
	.dbline 1784
	.dbline 1785
; 	   CLI();
	cli
	.dbline 1786
; 	   eepromWriteByte(BOOT_CONTROL, BOOTC_RUNLDR);
	ldi R18,1
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 1787
; 	   }
	xjmp L786
L785:
	.dbline 1790
; 	   
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L786:
	.dbline 1789
	xjmp L785
L781:
	.dbline -2
L774:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\CAN.c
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
; 
