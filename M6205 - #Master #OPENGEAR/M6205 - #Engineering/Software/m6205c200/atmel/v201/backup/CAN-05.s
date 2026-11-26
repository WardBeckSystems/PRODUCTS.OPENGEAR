	.module CAN-05.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e message_index _message_index c
_destination_address::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e destination_address _destination_address c
_message_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e message_type _message_type c
_message_type_response::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e message_type_response _message_type_response c
_length::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e length _length c
_flags::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e flags _flags c
_frame_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e frame_count _frame_count c
_mob_temp::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e mob_temp _mob_temp c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e allow_tx _allow_tx c
_completed_CAN_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e completed_CAN_tx _completed_CAN_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e command_response _command_response c
_start_parameter_dump::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e start_parameter_dump _start_parameter_dump c
_time_elasped::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 2000,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e timer_constant _timer_constant l
_canbus_status::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e canbus_status _canbus_status c
_canbus_status_page_hold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e dashboard_initializing _dashboard_initializing c
_tx_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e tx_interrupt_counter _tx_interrupt_counter i
_can_data_rx::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e can_data_rx _can_data_rx i
_dashboard_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e dashboard_index _dashboard_index c
_MOB_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e MOB_error_counter _MOB_error_counter i
_dashboard_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e dashboard_count _dashboard_count c
_rx_pointer_index::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e rx_pointer_index _rx_pointer_index i
_MOB_buffer_free::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e MOB_error _MOB_error c
_index_mob::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e index_mob _index_mob c
_mob_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbsym e mob_counter _mob_counter c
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
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 145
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
; unsigned char message_test_buffer[20], message_index = 0;
; unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
; unsigned char flags = NO, frame_count = 0, mob_temp = 0;
; unsigned char allow_tx = NO, completed_CAN_tx = YES, command_response = NO, start_parameter_dump = NO;
; unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; //unsigned char MOB_test_buffer[20] = {0}, MOB_test_index = 0;
; //unsigned char MOB_read_buffer[20] = {0}, source_test_index = 0;
; unsigned char canbus_status = FREE, canbus_status_page_hold = NO;
; unsigned char canbus_status_buffer[NO_MOb_buffers];
; unsigned char reboot_device = NO;
; 
; unsigned char pointer_index = 0;
; unsigned int interrupt_counter = 0;
; unsigned char dashboard_initializing = YES;
; unsigned int tx_interrupt_counter = 0;
; unsigned int can_data_rx = 0;
; #define DASHBOARD_BUFFERS  10
; unsigned int dashboard_counter_buffer[DASHBOARD_BUFFERS];
; unsigned char dashboard_index = 0;
; unsigned int MOB_error_counter = 0;
; unsigned char dashboard_count =0;
; unsigned int rx_pointer_index = 0;
; 							
; extern unsigned char mod_address;
; unsigned char MOB_buffer_free = 2;
; unsigned char MOB_error = YES;
; unsigned char CANPAGE_temp;
; 
; #define MOB_COUNTER_MAX	   10
; CanBuffer buffer_MOb[MOB_COUNTER_MAX];
; unsigned char index_mob = 0;	
; unsigned char mob_counter = 0;
; 
; CanBuffer MOb_buffer[NO_MOb_buffers];
; void CANRX_buffer(unsigned char MOB_identifier);
; 
; extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void STANDBY_MODE(void);
; void ENABLE_MODE(void);
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; 		 	  									const char *message_buffer, unsigned char frames_transmitted);
; 
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
; 		 	  									char *message_buffer, unsigned char frames_transmitted);
; //Ali-Add Start
; void canInit(void);
; //Ali-Add End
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
	.dbline 146
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 147
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 148
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 149
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 150
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 151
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
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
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
	.dbline 163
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
	.dbline 170
;  unsigned char temp;
;  #ifdef TIMER0_GENERATE_500HZ
;  TOGGLE_500HZ_PIN;
;  #endif
;  //PORTG ^= BIT0;
;  #ifdef SDI_RESET_ENABLED
;  SD_RESET();
	xcall _SD_RESET
	.dbline 172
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
	.dbline 173
;  	sd_audio_stable = YES;
	ldi R24,1
	sts _sd_audio_stable,R24
	xjmp L7
L6:
	.dbline 174
;  else{
	.dbline 175
;  	sd_audio_stable_counter--;
	lds R24,_sd_audio_stable_counter
	subi R24,1
	sts _sd_audio_stable_counter,R24
	.dbline 176
; 	sd_audio_stable = NO;
	clr R2
	sts _sd_audio_stable,R2
	.dbline 177
; 	}
L7:
	.dbline 180
;  #endif
;  
;  WDR();
	wdr
	.dbline 183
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
	.dbline 183
	.dbline 185
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	ldi R20,10
	.dbline 187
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
	.dbline 188
; 	if (dashboard_index < DASHBOARD_BUFFERS)
	lds R24,_dashboard_index
	cpi R24,10
	brsh L10
X3:
	.dbline 189
; 	   dashboard_index++;
	subi R24,255    ; addi 1
	sts _dashboard_index,R24
	xjmp L11
L10:
	.dbline 191
; 	else
; 	   dashboard_index = 0;
	clr R2
	sts _dashboard_index,R2
L11:
	.dbline 193
; 
; 	if (can_data_rx < DASHBOARD_INITIALIZATION_CONSTANT){
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L12
X4:
	.dbline 193
	.dbline 194
; 	   dashboard_count++;
	lds R24,_dashboard_count
	subi R24,255    ; addi 1
	sts _dashboard_count,R24
	.dbline 195
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	cpi R24,3
	brlo L13
X5:
	.dbline 196
; 	   	  dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 197
; 	   }
	xjmp L13
L12:
	.dbline 198
; 	else{
	.dbline 199
; 		dashboard_initializing = YES;
	ldi R24,1
	sts _dashboard_initializing,R24
	.dbline 200
; 		dashboard_count = 0;
	clr R2
	sts _dashboard_count,R2
	.dbline 201
; 		}
L13:
	.dbline 203
; 	  
; 	interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 204
; 	can_data_rx = 0;
	sts _can_data_rx+1,R3
	sts _can_data_rx,R2
	.dbline 205
; 	}
	xjmp L9
L8:
	.dbline 207
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L9:
	.dbline 209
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
	.dbline 223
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
	.dbline 224
;  TCCR1B = 0x00; //stop
	clr R2
	sts 129,R2
	.dbline 228
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0x9C;
;  
;  STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
	.dbline 230
;  
;  OCR1AH = 0x00;
	clr R2
	sts 137,R2
	.dbline 231
;  OCR1AL = 0x64;
	ldi R24,100
	sts 136,R24
	.dbline 232
;  OCR1BH = 0x00;
	sts 139,R2
	.dbline 233
;  OCR1BL = 0x64;
	sts 138,R24
	.dbline 234
;  OCR1CH = 0x00;
	sts 141,R2
	.dbline 235
;  OCR1CL = 0x64;
	sts 140,R24
	.dbline 236
;  ICR1H  = 0x00;
	sts 135,R2
	.dbline 237
;  ICR1L  = 0x64;
	sts 134,R24
	.dbline 238
;  TCCR1A = 0x00;
	sts 128,R2
	.dbline 239
;  TCCR1B = 0x02; //start Timer
	ldi R24,2
	sts 129,R24
	.dbline 240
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
	.dbline 244
; }
; /*********************************************************/
; void STARTUP_TIME(unsigned char address_of_slot)
; {
	.dbline 245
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
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbline 245
L21:
	.dbline 247
;  	case 1:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 248
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 249
; 		break;
	xjmp L19
L22:
	.dbline 251
; 	case 2:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 252
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 253
; 		break;
	xjmp L19
L23:
	.dbline 255
; 	case 3:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 256
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 257
; 		break;
	xjmp L19
L24:
	.dbline 259
; 	case 4:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 260
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 261
; 		break;
	xjmp L19
L25:
	.dbline 263
; 	case 5:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 264
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 265
; 		break;
	xjmp L19
L26:
	.dbline 267
; 	case 6:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 268
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 269
; 		break;
	xjmp L19
L27:
	.dbline 271
; 	case 7:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 272
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 273
; 		break;
	xjmp L19
L28:
	.dbline 275
; 	case 8:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 276
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 277
; 		break;
	xjmp L19
L29:
	.dbline 279
; 	case 9:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 280
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 281
; 		break;
	xjmp L19
L30:
	.dbline 283
; 	case 10:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 284
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 285
; 		break;
	xjmp L19
L31:
	.dbline 287
; 	case 11:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 288
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 289
; 		break;
	xjmp L19
L32:
	.dbline 291
; 	case 12:
; 		TCNT1H = 0x10; //setup
	ldi R24,16
	sts 133,R24
	.dbline 292
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 293
; 		break;
	xjmp L19
L33:
	.dbline 295
; 	case 13:
; 		TCNT1H = 0x20; //setup
	ldi R24,32
	sts 133,R24
	.dbline 296
; 		TCNT1L = 0x20;
	sts 132,R24
	.dbline 297
; 		break;
	xjmp L19
L34:
	.dbline 299
; 	case 14:
; 		TCNT1H = 0x30; //setup
	ldi R24,48
	sts 133,R24
	.dbline 300
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 301
; 		break;
	xjmp L19
L35:
	.dbline 303
; 	case 15:
; 		TCNT1H = 0x40; //setup
	ldi R24,64
	sts 133,R24
	.dbline 304
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 305
; 		break;
	xjmp L19
L36:
	.dbline 307
; 	case 16:
; 		TCNT1H = 0x50; //setup
	ldi R24,80
	sts 133,R24
	.dbline 308
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 309
; 		break;
	xjmp L19
L37:
	.dbline 311
; 	case 17:
; 		TCNT1H = 0x60; //setup
	ldi R24,96
	sts 133,R24
	.dbline 312
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 313
; 		break;
	xjmp L19
L38:
	.dbline 315
; 	case 18:
; 		TCNT1H = 0x70; //setup
	ldi R24,112
	sts 133,R24
	.dbline 316
; 		TCNT1L = 0x70;
	sts 132,R24
	.dbline 317
; 		break;
	xjmp L19
L39:
	.dbline 319
; 	case 19:
; 		TCNT1H = 0x80; //setup
	ldi R24,128
	sts 133,R24
	.dbline 320
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 321
; 		break;
	xjmp L19
L40:
	.dbline 323
; 	case 20:
; 		TCNT1H = 0x90; //setup
	ldi R24,144
	sts 133,R24
	.dbline 324
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 325
; 		break;
	xjmp L19
L18:
	.dbline 327
; 	default:
; 		TCNT1H = 0x00; //setup
	clr R2
	sts 133,R2
	.dbline 328
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 329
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
	.dbline 334
; 
; }
; /*********************************************************/
; void HEARTBEAT_TIME(unsigned char address_of_slot)
; {
	.dbline 335
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L43
L43:
	.dbline 417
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
	.dbline 418
; 		TCNT1L = 0xC4;
	ldi R24,196
	sts 132,R24
	.dbline 419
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
	.dbline 424
; 
; }
; /*********************************************************/
; void DASHBOARD_TIME(unsigned char address_of_slot)
; {
	.dbline 425
;  switch(address_of_slot){
	mov R10,R16
	clr R11
	xjmp L47
L47:
	.dbline 507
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
	.dbline 508
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 509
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
	.dbline 514
; 
; }
; /*********************************************************/
; void REFRESH_TIME(unsigned char address_of_slot)
; {
	.dbline 515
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
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
	.dbline 515
L54:
	.dbline 517
;  	case 1:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 518
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 519
; 		break;
	xjmp L52
L55:
	.dbline 521
; 	case 2:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 522
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 523
; 		break;
	xjmp L52
L56:
	.dbline 525
; 	case 3:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 526
; 		TCNT1L = 0x60;
	ldi R24,96
	sts 132,R24
	.dbline 527
; 		break;
	xjmp L52
L57:
	.dbline 529
; 	case 4:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 530
; 		TCNT1L = 0x80;
	ldi R24,128
	sts 132,R24
	.dbline 531
; 		break;
	xjmp L52
L58:
	.dbline 533
; 	case 5:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 534
; 		TCNT1L = 0xa0;
	ldi R24,160
	sts 132,R24
	.dbline 535
; 		break;
	xjmp L52
L59:
	.dbline 537
; 	case 6:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 538
; 		TCNT1L = 0xc0;
	ldi R24,192
	sts 132,R24
	.dbline 539
; 		break;
	xjmp L52
L60:
	.dbline 541
; 	case 7:
; 		TCNT1H = 0xFE; //setup
	ldi R24,254
	sts 133,R24
	.dbline 542
; 		TCNT1L = 0xe0;
	ldi R24,224
	sts 132,R24
	.dbline 543
; 		break;
	xjmp L52
L61:
	.dbline 545
; 	case 8:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 546
; 		TCNT1L = 0x00;
	clr R2
	sts 132,R2
	.dbline 547
; 		break;
	xjmp L52
L62:
	.dbline 549
; 	case 9:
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
L63:
	.dbline 553
; 	case 10:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 554
; 		TCNT1L = 0x40;
	ldi R24,64
	sts 132,R24
	.dbline 555
; 		break;
	xjmp L52
L64:
	.dbline 557
; 	case 11:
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
L65:
	.dbline 561
; 	case 12:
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
L66:
	.dbline 565
; 	case 13:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 566
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 567
; 		break;
	xjmp L52
L67:
	.dbline 569
; 	case 14:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 570
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 571
; 		break;
	xjmp L52
L68:
	.dbline 573
; 	case 15:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 574
; 		TCNT1L = 0x20;
	ldi R24,32
	sts 132,R24
	.dbline 575
; 		break;
	xjmp L52
L69:
	.dbline 577
; 	case 16:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 578
; 		TCNT1L = 0x30;
	ldi R24,48
	sts 132,R24
	.dbline 579
; 		break;
	xjmp L52
L70:
	.dbline 581
; 	case 17:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 582
; 		TCNT1L = 0x50;
	ldi R24,80
	sts 132,R24
	.dbline 583
; 		break;
	xjmp L52
L71:
	.dbline 585
; 	case 18:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 586
; 		TCNT1L = 0x70;
	ldi R24,112
	sts 132,R24
	.dbline 587
; 		break;
	xjmp L52
L72:
	.dbline 589
; 	case 19:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 590
; 		TCNT1L = 0x90;
	ldi R24,144
	sts 132,R24
	.dbline 591
; 		break;
	xjmp L52
L73:
	.dbline 593
; 	case 20:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 594
; 		TCNT1L = 0xb0;
	ldi R24,176
	sts 132,R24
	.dbline 595
; 		break;
	xjmp L52
L51:
	.dbline 597
; 	default:
; 		TCNT1H = 0xFF; //setup
	ldi R24,255
	sts 133,R24
	.dbline 598
; 		TCNT1L = 0xF4;
	ldi R24,244
	sts 132,R24
	.dbline 599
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
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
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
	.dbline 605
; 
; }
; /*********************************************************/
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
	.dbline 611
;  //#ifdef GENERATE_500HZ
;  //TOGGLE_500HZ_PIN;
;  //#endif
;  
; // unsigned char CANPAGE_temp;
;  WDR();
	wdr
	.dbline 614
;  
;  //PORTC |= BIT5;
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 615
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 619
;  //PORTC &= ~BIT5;
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L76
X17:
	.dbline 619
	.dbline 620
;  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 621
; 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 622
; 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 623
; 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 625
;  
; 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L78
X18:
	.dbline 625
	.dbline 626
; 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 627
; 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 628
; 	   }
L78:
	.dbline 630
; 	
;  	if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L82
X19:
	lds R24,_parameter_refresh
	cpi R24,22
	breq L80
X20:
L82:
	.dbline 630
	.dbline 633
;    	   //TCNT1H = 0xFF; //reload counter high value
;    	   //TCNT1L = 0xF4; //reload counter low value
; 	   REFRESH_TIME(slot_address);
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 634
;    	   }
	xjmp L77
L80:
	.dbline 636
; 		 
; 	else{
	.dbline 637
; 		 HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 638
; 	   }
	.dbline 639
; 	}
	xjmp L77
L76:
	.dbline 640
;  else{
	.dbline 642
;    //96 ms
;    if (parameter_change == YES){
	lds R24,_parameter_change
	cpi R24,1
	brne L83
X21:
	.dbline 642
	.dbline 643
; 		PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 644
;  	  	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 645
; 	  	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 646
; 	  	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 648
; 		
; 		if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L85
X22:
	.dbline 648
	.dbline 649
; 	  	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 650
; 	   	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 651
; 	   	   }
L85:
	.dbline 654
; 	
; 	  	// for 1 ms use below
;    	  	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 656
;    	   	
; 		if ((frame_count != 0) || (parameter_refresh != HEARTBEAT)){
	lds R2,_frame_count
	tst R2
	brne L89
X23:
	lds R24,_parameter_refresh
	cpi R24,22
	breq L87
X24:
L89:
	.dbline 656
	.dbline 657
; 		   REFRESH_TIME(slot_address);	 
	lds R16,_slot_address
	xcall _REFRESH_TIME
	.dbline 659
;    	   
;    	   	   }
	xjmp L84
L87:
	.dbline 660
; 		else{
	.dbline 661
; 	   	   HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	.dbline 662
; 		   }
	.dbline 663
; 		}
	xjmp L84
L83:
	.dbline 664
; 	else{
	.dbline 665
;    		 if (start_parameter_dump)
	lds R2,_start_parameter_dump
	tst R2
	breq L90
X25:
	.dbline 666
;    	  	 	HEARTBEAT_TIME(slot_address);
	lds R16,_slot_address
	xcall _HEARTBEAT_TIME
	xjmp L91
L90:
	.dbline 668
;          else
;    	  	 	 STARTUP_TIME(slot_address);
	lds R16,_slot_address
	xcall _STARTUP_TIME
L91:
	.dbline 670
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
	.dbline 670
	.dbline 671
;    	  	 	time_elasped = YES;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 672
; 	  	 	CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 673
; 	  	 	CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 674
; 	  	 	PORTC ^= BIT7;
	ldi R24,128
	ldi R25,0
	in R2,0x8
	clr R3
	eor R2,R24
	eor R3,R25
	out 0x8,R2
	.dbline 676
;  
; 	  	 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L94
X27:
	.dbline 676
	.dbline 677
; 	   	 	   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 678
; 	   	 	   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 679
; 	   	 	   }
L94:
	.dbline 682
; 	
; 	  	 	// for 1 ms use below
;    	  	 	tx_interrupt_counter = 0;
	clr R2
	clr R3
	sts _tx_interrupt_counter+1,R3
	sts _tx_interrupt_counter,R2
	.dbline 683
;    	  	 	}
	xjmp L93
L92:
	.dbline 684
;    		 else{
	.dbline 685
;    	  	 	tx_interrupt_counter++;
	lds R24,_tx_interrupt_counter
	lds R25,_tx_interrupt_counter+1
	adiw R24,1
	sts _tx_interrupt_counter+1,R25
	sts _tx_interrupt_counter,R24
	.dbline 686
;    	  		}
L93:
	.dbline 687
; 	 	}
L84:
	.dbline 688
;    }
L77:
	.dbline 690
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
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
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
	.dbline 698
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 701
;  unsigned char i;
;  
;  WDR();
	wdr
	.dbline 702
;  PORTC ^= BIT5;
	ldi R24,32
	in R2,0x8
	eor R2,R24
	out 0x8,R2
	.dbline 704
; 		  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 705
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 707
;  
;  if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,95
	breq L97
X28:
	.dbline 707
	.dbline 708
; 	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 709
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L99
X29:
	.dbline 709
	.dbline 710
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 711
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 712
; 	   }
L99:
	.dbline 713
; 	if ((CANGIT & BIT4) != 0)
	lds R2,218
	sbrs R2,4
	rjmp L101
X30:
	.dbline 714
; 	   CANGIT |= BIT4;
	lds R24,218
	ori R24,16
	sts 218,R24
L101:
	.dbline 715
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L103
X31:
	.dbline 716
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L103:
	.dbline 717
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L105
X32:
	.dbline 718
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L105:
	.dbline 719
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L107
X33:
	.dbline 720
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L107:
	.dbline 721
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L109
X34:
	.dbline 722
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L109:
	.dbline 723
; 	}
L97:
	.dbline 725
; 
;  if ((CANHPMOB & 0xF0) != 0xF0){
	lds R24,236
	andi R24,240
	cpi R24,240
	breq L111
X35:
	.dbline 725
	.dbline 726
;  	CANPAGE = CANHPMOB & 0xF0;
	lds R24,236
	andi R24,240
	sts 237,R24
	.dbline 727
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L113
X36:
	.dbline 727
	.dbline 728
; 	   CANRX(CANPAGE >> 4);
	lds R16,237
	swap R16
	andi R16,#0x0F
	xcall _CANRX
	.dbline 729
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 730
; 	   }
	xjmp L114
L113:
	.dbline 731
; 	else{
	.dbline 732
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
	.dbline 734
; //		canbus_status_buffer[CANPAGE >> 4] = MOb_buffer[CANPAGE >> 4].canbus_status;
; 		}
L114:
	.dbline 736
; 		
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 737
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 739
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X77
	xjmp L112
X77:
X37:
	.dbline 740
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 741
; 	}
	xjmp L112
L111:
	.dbline 743
; 	
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	breq X78
	xjmp L118
X78:
X38:
	.dbline 743
	xjmp L121
L120:
	.dbline 744
;  	while (mob_counter != index_mob){
	.dbline 745
; 		 WDR();
	wdr
	.dbline 746
; 		 MOb_buffer[14] = buffer_MOb[mob_counter];
	lds R2,_mob_counter
	ldi R24,15
	mul R24,R2
	movw R2,R0
	ldi R24,<_buffer_MOb
	ldi R25,>_buffer_MOb
	add R2,R24
	adc R3,R25
	ldi R24,<_MOb_buffer+210
	ldi R25,>_MOb_buffer+210
	ldi R16,15
	ldi R17,0
	st -y,R25
	st -y,R24
	st -y,R3
	st -y,R2
	xcall asgnblk
	.dbline 747
; 		 DASHBOARD_RESPONSE_SETUP(14);
	ldi R16,14
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 748
; 		 if (mob_counter < MOB_COUNTER_MAX)
	lds R24,_mob_counter
	cpi R24,10
	brsh L124
X39:
	.dbline 749
; 	 	 	mob_counter++;
	subi R24,255    ; addi 1
	sts _mob_counter,R24
	xjmp L125
L124:
	.dbline 751
; 	 	 else
; 	 	 	 mob_counter = 0;
	clr R2
	sts _mob_counter,R2
L125:
	.dbline 752
; 	     }
L121:
	.dbline 744
	lds R2,_index_mob
	lds R3,_mob_counter
	cp R3,R2
	brne L120
X40:
	.dbline 754
; 		
; 	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 755
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L126
X41:
	.dbline 755
	.dbline 756
; 	   CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 757
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 758
; 	   }
	xjmp L127
L126:
	.dbline 759
; 	else{
	.dbline 760
; 		MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+14,R16
	.dbline 761
; 		}
L127:
	.dbline 763
; 		
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 764
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 765
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X79
	xjmp L119
X79:
X42:
	.dbline 766
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 767
; 	}
	xjmp L119
L118:
	.dbline 768
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L131
X43:
	.dbline 768
	.dbline 769
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 770
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L133
X44:
	.dbline 770
	.dbline 771
; 	   CANRX_buffer(1);
	ldi R16,1
	xcall _CANRX_buffer
	.dbline 772
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 773
; 	   }
	xjmp L134
L133:
	.dbline 774
; 	else{
	.dbline 775
; 		MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+15+14,R10
	.dbline 776
; 		}
L134:
	.dbline 778
; 		
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 779
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 782
; //	if (MOB_error == NO)
; //	   CANTX(MOB_buffer_free);
; 	}
	xjmp L132
L131:
	.dbline 783
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L137
X45:
	.dbline 783
	.dbline 784
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 785
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L139
X46:
	.dbline 785
	.dbline 786
; 	   CANRX_buffer(2);
	ldi R16,2
	xcall _CANRX_buffer
	.dbline 787
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 788
; 	   }
	xjmp L140
L139:
	.dbline 789
; 	else{
	.dbline 790
; 		MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 791
; 		}
L140:
	.dbline 793
; 		
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 794
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 798
; //	if (MOB_error == NO)
; //	   CANTX(MOB_buffer_free);
; 	
; 	}
	xjmp L138
L137:
	.dbline 799
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L143
X47:
	.dbline 799
	.dbline 800
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 801
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L145
X48:
	.dbline 802
; 	   NOP();
	nop
	xjmp L146
L145:
	.dbline 803
; 	else{
	.dbline 804
; 		MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 806
; //		canbus_status_buffer[3] = MOb_buffer[3].canbus_status;
; 		}
L146:
	.dbline 808
; 		
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 809
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 811
; 	//CANTX(9);
; 	}
	xjmp L144
L143:
	.dbline 812
;  else if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L149
X49:
	.dbline 812
	.dbline 813
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 814
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L151
X50:
	.dbline 814
	.dbline 815
; 	   CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 816
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 817
; 	   }
	xjmp L152
L151:
	.dbline 818
; 	else{
	.dbline 819
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+210+14,R10
	.dbline 821
; //		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
; 		}
L152:
	.dbline 822
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 823
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 825
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X80
	xjmp L150
X80:
X51:
	.dbline 826
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 827
; 	}
	xjmp L150
L149:
	.dbline 828
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L157
X52:
	.dbline 828
	.dbline 829
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 830
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L159
X53:
	.dbline 830
	.dbline 831
; 	   CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 832
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 833
; 	   }
	xjmp L160
L159:
	.dbline 834
; 	else{
	.dbline 835
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+195+14,R10
	.dbline 837
; //		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
; 		}
L160:
	.dbline 839
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 840
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 842
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X81
	xjmp L158
X81:
X54:
	.dbline 843
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 844
; 	}
	xjmp L158
L157:
	.dbline 845
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L165
X55:
	.dbline 845
	.dbline 846
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 847
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L167
X56:
	.dbline 847
	.dbline 848
; 	   CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 849
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 850
; 	   }
	xjmp L168
L167:
	.dbline 851
; 	else{
	.dbline 852
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+180+14,R10
	.dbline 854
; //		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
; 		}
L168:
	.dbline 856
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 857
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 859
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X82
	xjmp L166
X82:
X57:
	.dbline 860
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 861
; 	}
	xjmp L166
L165:
	.dbline 862
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L173
X58:
	.dbline 862
	.dbline 863
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 864
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L175
X59:
	.dbline 864
	.dbline 865
; 	   CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 866
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 867
; 	   }
	xjmp L176
L175:
	.dbline 868
; 	else{
	.dbline 869
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+165+14,R10
	.dbline 871
; //		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
; 		}
L176:
	.dbline 872
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 873
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 875
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X83
	xjmp L174
X83:
X60:
	.dbline 876
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 877
; 	}
	xjmp L174
L173:
	.dbline 878
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L181
X61:
	.dbline 878
	.dbline 879
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 880
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L183
X62:
	.dbline 880
	.dbline 881
; 	   CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 882
; 	   MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 883
; 	   }
	xjmp L184
L183:
	.dbline 884
; 	else{
	.dbline 885
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+150+14,R10
	.dbline 887
; //		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
; 		}
L184:
	.dbline 889
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 890
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 892
; 	//CANTX(9);
; 	if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	breq X84
	xjmp L182
X84:
X63:
	.dbline 893
; 	   CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 894
; 	}
	xjmp L182
L181:
	.dbline 895
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L189
X64:
	.dbline 895
	.dbline 896
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 897
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L191
X65:
	.dbline 898
; 	   NOP();
	nop
	xjmp L192
L191:
	.dbline 899
; 	else{
	.dbline 900
; 		MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 902
; //		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
; 		}
L192:
	.dbline 904
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 905
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 906
; 	}
	xjmp L190
L189:
	.dbline 907
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L195
X66:
	.dbline 907
	.dbline 908
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 909
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L197
X67:
	.dbline 911
; 	   //CANRX(8);
; 	   NOP();
	nop
	xjmp L198
L197:
	.dbline 912
; 	else{
	.dbline 913
; 		MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 915
; //		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
; 		}
L198:
	.dbline 917
; 		
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 918
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 920
; 	//CANTX(9);
; 	}
	xjmp L196
L195:
	.dbline 921
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L201
X68:
	.dbline 921
	.dbline 922
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 923
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L203
X69:
	.dbline 925
; 	   //CANRX(7);
; 	   NOP();	   
	nop
	xjmp L204
L203:
	.dbline 926
; 	else{
	.dbline 927
; 		MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 929
; //		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
; 		}
L204:
	.dbline 930
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 931
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 933
; 	//CANTX(9);
; 	}
	xjmp L202
L201:
	.dbline 934
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L207
X70:
	.dbline 934
	.dbline 935
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 936
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L209
X71:
	.dbline 937
; 	   NOP();
	nop
	xjmp L210
L209:
	.dbline 938
; 	else{
	.dbline 939
; 		MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 941
; //		canbus_status_buffer[6] = MOb_buffer[6].canbus_status;
; 		}
L210:
	.dbline 942
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 943
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 945
; 	//CANTX(9);
; 	}
	xjmp L208
L207:
	.dbline 946
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L213
X72:
	.dbline 946
	.dbline 947
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 948
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L215
X73:
	.dbline 949
; 	   NOP();
	nop
	xjmp L216
L215:
	.dbline 950
; 	else{
	.dbline 951
; 		MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 953
; //		canbus_status_buffer[5] = MOb_buffer[5].canbus_status;
; 		}
L216:
	.dbline 954
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 955
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 957
; 	//CANTX(9);
; 	}
	xjmp L214
L213:
	.dbline 958
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L219
X74:
	.dbline 958
	.dbline 959
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 960
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0)
	lds R24,238
	andi R24,31
	brne L221
X75:
	.dbline 961
; 	   NOP();
	nop
	xjmp L222
L221:
	.dbline 962
; 	else{
	.dbline 963
; 		MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 965
; //		canbus_status_buffer[4] = MOb_buffer[4].canbus_status;
; 		}
L222:
	.dbline 967
; 		
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 968
; 	CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 970
; 	//CANTX(9);
; 	}
L219:
L214:
L208:
L202:
L196:
L190:
L182:
L174:
L166:
L158:
L150:
L144:
L138:
L132:
L119:
L112:
	.dbline 972
;  
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L225
X76:
	.dbline 972
	.dbline 975
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	NOP();
	nop
	.dbline 976
; 	}
L225:
	.dbline 978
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
	.dbline 984
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 985
;  unsigned char message_length = 0, broadcast_message = NO;
	.dbline 985
	clr R20
	.dbline 986
;  unsigned char i = 0;
	clr R22
	.dbline 987
;  WDR(); 
	wdr
	.dbline 988
;  message_length = (CANCDMOB & 0x0F);
	lds R24,239
	andi R24,15
	mov R12,R24
	.dbline 989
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
	.dbline 991
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R12
	brne X93
	xjmp L229
X93:
X85:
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
	breq X94
	xjmp L229
X94:
X86:
	.dbline 991
	.dbline 993
;  //if ((message_length != 0) && ((MOb_buffer[MOB_identifier].destination_address == mod_address) || (MOb_buffer[MOB_identifier].destination_address == 0x3F))){
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 995
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 998
; 
; 	 	 
; 	 command_response = YES;
	ldi R24,1
	sts _command_response,R24
	.dbline 1000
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
	.dbline 1002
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
	.dbline 1003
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
	.dbline 1004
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
	.dbline 1005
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
	.dbline 1006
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
	.dbline 1008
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
	.dbline 1009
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
	.dbline 1011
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
	brne L239
X87:
	.dbline 1015
; //	 	destination_address = 0x00;
; 	 
; //	 if ((message_type < 0x2F) || (message_type > 0x7F))
; 	 	broadcast_message = YES;
	ldi R20,1
L239:
	.dbline 1017
; 		
; 	 if (broadcast_message == NO){
	tst R20
	brne L242
X88:
	.dbline 1017
	.dbline 1018
; 	 	i = sizeof(message_test_buffer);
	ldi R22,20
	.dbline 1019
; 	 	message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_message_type
	std z+0,R2
	.dbline 1020
; 	 	if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,20
	brsh L244
X89:
	.dbline 1021
; 	 	   message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L245
L244:
	.dbline 1023
; 	 	else
; 	 		message_index = 0;
	clr R2
	sts _message_index,R2
L245:
	.dbline 1024
; 	  	}
L242:
	.dbline 1026
; 		
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R22
	xjmp L249
L246:
	.dbline 1026
	.dbline 1027
; 	   	  WDR();
	wdr
	.dbline 1028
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
	.dbline 1029
; 		  }
L247:
	.dbline 1026
	inc R22
L249:
	.dbline 1026
	cpi R22,8
	brlo L246
X90:
	.dbline 1030
; 	 for (i = 0; i < message_length; i++){
	clr R22
	xjmp L254
L251:
	.dbline 1030
	.dbline 1031
; 	   	  WDR();
	wdr
	.dbline 1032
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R22
	sts 237,R2
	.dbline 1033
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
	.dbline 1034
; 		  }
L252:
	.dbline 1030
	inc R22
L254:
	.dbline 1030
	cp R22,R12
	brlo L251
X91:
	.dbline 1036
; 	 
; 	 if (broadcast_message == NO)
	tst R20
	brne L256
X92:
	.dbline 1037
; 	 	DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	xjmp L230
L256:
	.dbline 1039
; 	 else
; 	    NOP();
	nop
	.dbline 1040
; 	 }
	xjmp L230
L229:
	.dbline 1042
;    else
;    	  NOP();
	nop
L230:
	.dbline -2
L227:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r broadcast_message 20 c
	.dbsym r message_length 12 c
	.dbsym r i 22 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e CANRX_buffer _CANRX_buffer fV
;           flag -> R12
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_CANRX_buffer::
	xcall push_xgsetF03C
	mov R10,R16
	.dbline -1
	.dbline 1047
; 	  
; }
; /**********************************************************/
; void CANRX_buffer(unsigned char MOB_identifier)
; {
	.dbline 1048
;  unsigned char message_length = 0;
	clr R22
	.dbline 1049
;  unsigned char i = 0;
	clr R20
	.dbline 1051
;  unsigned char flag;
;  WDR();
	wdr
	.dbline 1052
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 1053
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
	.dbline 1055
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X100
	xjmp L260
X100:
X95:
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
	breq X101
	xjmp L260
X101:
X96:
	.dbline 1055
	.dbline 1056
;   	 can_data_rx++;
	lds R24,_can_data_rx
	lds R25,_can_data_rx+1
	adiw R24,1
	sts _can_data_rx+1,R25
	sts _can_data_rx,R24
	.dbline 1065
;  
; 	 //completed_CAN_tx = NO; //allow_tx = YES;
; 
; 	 	 
; 	 //COM_ERROR_LED_OFF;
; 	 //command_response = YES;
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
	.dbline 1067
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
	.dbline 1068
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
	.dbline 1069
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
	.dbline 1070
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
	.dbline 1071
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
	.dbline 1073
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
	.dbline 1074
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
	.dbline 1075
; 	 flag = MOb_buffer[MOB_identifier].flags;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R12,z+0
	.dbline 1087
; 	 
; 	 //message_test_buffer.message_buffer[message_index] = message_type;
; 	 //message_test_buffer.message_flag[message_index] = flag;
; 	 //message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
; 	 //message_test_buffer.MOB_read_buffer[message_index] = destination_address;
; 	 	 
; 	 //if (message_index < 99)
; 	 //	message_index++;
; 	 //else
; 	 //	 message_index = 0;
; 	 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	xjmp L274
L271:
	.dbline 1087
	.dbline 1088
; 	   	  WDR();
	wdr
	.dbline 1089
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
	.dbline 1090
; 		  }
L272:
	.dbline 1087
	inc R20
L274:
	.dbline 1087
	cpi R20,8
	brlo L271
X97:
	.dbline 1091
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L279
L276:
	.dbline 1091
	.dbline 1092
; 	   	  WDR();
	wdr
	.dbline 1093
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 1094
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
	.dbline 1095
; 		  }
L277:
	.dbline 1091
	inc R20
L279:
	.dbline 1091
	cp R20,R22
	brlo L276
X98:
	.dbline 1097
; 	
; 	 buffer_MOb[index_mob] = MOb_buffer[MOB_identifier];
	ldi R24,15
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R2,R24
	adc R3,R25
	lds R4,_index_mob
	ldi R24,15
	mul R24,R4
	movw R4,R0
	ldi R24,<_buffer_MOb
	ldi R25,>_buffer_MOb
	add R4,R24
	adc R5,R25
	ldi R16,15
	ldi R17,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall asgnblk
	.dbline 1099
; 	 //if (index_mob < sizeof(buffer_MOb)-1)
; 	 if (index_mob < MOB_COUNTER_MAX)
	lds R24,_index_mob
	cpi R24,10
	brsh L281
X99:
	.dbline 1100
; 	  	index_mob++;
	subi R24,255    ; addi 1
	sts _index_mob,R24
	xjmp L282
L281:
	.dbline 1102
; 	 else
; 	    index_mob = 0;
	clr R2
	sts _index_mob,R2
L282:
	.dbline 1103
; 	}
L260:
	.dbline -2
L258:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r flag 12 c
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
	.dbline 1116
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
	.dbline 1120
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L287
L284:
	.dbline 1120
	.dbline 1121
;  	 WDR();
	wdr
	.dbline 1122
; 	 crc = updateCrc(data[ix], crc);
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
	.dbline 1123
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	elpm R12,Z
	.dbline 1125
; 	 
; 	 }
L285:
	.dbline 1120
	subi R20,255  ; offset = 1
	sbci R21,255
L287:
	.dbline 1120
	cp R20,R18
	cpc R21,R19
	brlt L284
X102:
	.dbline 1126
;  return crc;
	movw R16,R10
	.dbline -2
L283:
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
	.dbline 1130
; }
; 
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 1134
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L292
L289:
	.dbline 1134
	.dbline 1135
;  	 WDR();
	wdr
	.dbline 1136
; 	 crc = updateCrc(data[ix], crc);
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
	.dbline 1137
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 1138
; 	 }
L290:
	.dbline 1134
	subi R20,255  ; offset = 1
	sbci R21,255
L292:
	.dbline 1134
	cp R20,R18
	cpc R21,R19
	brlt L289
X103:
	.dbline 1139
;  return crc;
	movw R16,R10
	.dbline -2
L288:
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
	.dbline 1144
; }
; 
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 1145
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 1145
	clr R18
	xjmp L295
L294:
	.dbline 1146
;  while (i < 1){   //RX MObs  //LAST FRAME
	.dbline 1147
;  	 WDR();
	wdr
	.dbline 1149
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1151
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1153
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1156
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
	.dbline 1157
; 	 MOb_buffer[i].flags = 2;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1158
; 	 MOb_buffer[i].message_type = CANMSG_SET_PARAM;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,74
	std z+0,R24
	.dbline 1159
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
	.dbline 1160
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
	.dbline 1161
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1162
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
	.dbline 1163
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1166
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
	.dbline 1167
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
	.dbline 1168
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
	.dbline 1171
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1172
;  	 CANIDM3 = 0xFF;
	ldi R24,255
	sts 245,R24
	.dbline 1173
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1174
; 	 CANIDM1 = 0x00;
	clr R2
	sts 247,R2
	.dbline 1176
;  	 
; 	 WDR();
	wdr
	.dbline 1179
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1180
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1182
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1183
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1185
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1186
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1188
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L309
L306:
	.dbline 1189
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L307:
	.dbline 1188
	inc R18
L309:
	.dbline 1188
	cpi R18,8
	brlo L306
X104:
	.dbline 1190
;  	 i++;
	inc R16
	.dbline 1191
; 	 }
L295:
	.dbline 1146
	cpi R16,1
	brsh X117
	xjmp L294
X117:
X105:
	xjmp L311
L310:
	.dbline 1192
;  while (i < 2){   //RX MObs   // FIRST FRAME
	.dbline 1193
;  	 WDR();
	wdr
	.dbline 1195
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1197
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1199
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1202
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
	.dbline 1203
; 	 MOb_buffer[i].flags = 1;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1204
; 	 MOb_buffer[i].message_type = CANMSG_SET_PARAM;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,74
	std z+0,R24
	.dbline 1205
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
	.dbline 1206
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
	.dbline 1207
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1208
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
	.dbline 1209
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1212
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
	.dbline 1213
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
	.dbline 1214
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
	.dbline 1217
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1218
;  	 CANIDM3 = 0xFF;
	ldi R24,255
	sts 245,R24
	.dbline 1219
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1220
; 	 CANIDM1 = 0x00;
	clr R2
	sts 247,R2
	.dbline 1222
;  	 
; 	 WDR();
	wdr
	.dbline 1225
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1226
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1228
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1229
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1231
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1232
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1234
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L325
L322:
	.dbline 1235
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L323:
	.dbline 1234
	inc R18
L325:
	.dbline 1234
	cpi R18,8
	brlo L322
X106:
	.dbline 1236
;  	 i++;
	inc R16
	.dbline 1237
; 	 }
L311:
	.dbline 1192
	cpi R16,2
	brsh X118
	xjmp L310
X118:
X107:
	xjmp L327
L326:
	.dbline 1238
;  while (i < 3){   //RX MObs  // INTERMEDIATE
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
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 1248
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
	.dbline 1249
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1250
; 	 MOb_buffer[i].message_type = CANMSG_SET_PARAM;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,74
	std z+0,R24
	.dbline 1251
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
	.dbline 1252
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
	.dbline 1253
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1254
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
	.dbline 1255
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1258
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
	.dbline 1260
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
	.dbline 1263
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1264
;  	 CANIDM3 = 0xFF;
	ldi R24,255
	sts 245,R24
	.dbline 1265
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1266
; 	 CANIDM1 = 0x00;
	clr R2
	sts 247,R2
	.dbline 1268
;  	 
; 	 WDR();
	wdr
	.dbline 1271
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1272
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1274
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1275
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1277
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1278
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1280
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L341
L338:
	.dbline 1281
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L339:
	.dbline 1280
	inc R18
L341:
	.dbline 1280
	cpi R18,8
	brlo L338
X108:
	.dbline 1282
;  	 i++;
	inc R16
	.dbline 1283
; 	 }
L327:
	.dbline 1238
	cpi R16,3
	brsh X119
	xjmp L326
X119:
X109:
	xjmp L343
L342:
	.dbline 1286
;  
;  #ifdef TRANSMIT_MOB
;  while (i < 10){  //TX MObs
	.dbline 1287
;  	 WDR();
	wdr
	.dbline 1289
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1291
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1293
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1295
;  	  
; 	 MOb_buffer[i].length = 4;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1296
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
	.dbline 1297
; 	 MOb_buffer[i].message_type = 0x11;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,17
	std z+0,R24
	.dbline 1298
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1299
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
	.dbline 1300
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
	.dbline 1301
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
	.dbline 1302
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1306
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
	.dbline 1309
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
	.dbline 1312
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
	.dbline 1315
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
	.dbline 1317
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1318
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1319
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1320
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1322
; 	 
; 	 WDR();
	wdr
	.dbline 1325
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1326
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1328
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1329
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1331
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1332
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1334
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L360
L357:
	.dbline 1335
; 	 	 if (j==0)
	tst R18
	brne L361
X110:
	.dbline 1336
; 		 {
	.dbline 1337
; 		  	CANMSG = 1;
	ldi R24,1
	sts 250,R24
	.dbline 1338
; 		 }
	xjmp L362
L361:
	.dbline 1340
; 		 else
; 		 {
	.dbline 1341
; 		  	CANMSG = 0;
	clr R2
	sts 250,R2
	.dbline 1342
;      	 }
L362:
L358:
	.dbline 1334
	inc R18
L360:
	.dbline 1334
	cpi R18,8
	brlo L357
X111:
	.dbline 1343
; 	 i++;
	inc R16
	.dbline 1344
;  	 }
L343:
	.dbline 1286
	cpi R16,10
	brsh X120
	xjmp L342
X120:
X112:
	xjmp L364
L363:
	.dbline 1347
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1348
;  	 WDR();
	wdr
	.dbline 1350
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1352
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1354
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1356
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
	.dbline 1357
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
	.dbline 1358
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
	.dbline 1359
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
	.dbline 1360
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
	.dbline 1361
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1362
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
	.dbline 1363
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1366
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
	.dbline 1370
; 	  	  
; 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1371
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1372
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1373
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1375
; 	 	 
; 	 WDR();
	wdr
	.dbline 1378
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1379
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1381
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1382
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1384
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1385
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1387
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L376
L373:
	.dbline 1388
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L374:
	.dbline 1387
	inc R18
L376:
	.dbline 1387
	cpi R18,8
	brlo L373
X113:
	.dbline 1389
;      i++;
	inc R16
	.dbline 1390
;  	 }
L364:
	.dbline 1347
	cpi R16,14
	brsh X121
	xjmp L363
X121:
X114:
	xjmp L378
L377:
	.dbline 1392
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1393
;  	 WDR();
	wdr
	.dbline 1395
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1397
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1399
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1401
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
	.dbline 1402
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
	.dbline 1403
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
	.dbline 1405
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
	.dbline 1406
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1407
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1408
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
	.dbline 1409
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1412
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
	.dbline 1415
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1416
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1417
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1418
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1420
; 	 
; 	 WDR();
	wdr
	.dbline 1423
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1424
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1426
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1427
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1429
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1430
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1432
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L390
L387:
	.dbline 1433
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L388:
	.dbline 1432
	inc R18
L390:
	.dbline 1432
	cpi R18,8
	brlo L387
X115:
	.dbline 1434
;      i++;
	inc R16
	.dbline 1435
;  	 }
L378:
	.dbline 1392
	cpi R16,14
	brne X122
	xjmp L377
X122:
X116:
	.dbline -2
L293:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CAN_setup _CAN_setup fV
	.even
_CAN_setup::
	.dbline -1
	.dbline 1440
; 
; }
; /***********************************************************/
; void CAN_setup(void)
; {
	.dbline 1442
; //Ali-Rem CANinit();
;    canInit(); //Ali-Add
	xcall _canInit
	.dbline 1444
;  
;  timer0_init();
	xcall _timer0_init
	.dbline 1445
;  timer1_init();
	xcall _timer1_init
	.dbline -2
L391:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 1449
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1451
;  unsigned char temp;
;  WDR();
	wdr
	.dbline 1452
;  CANreset();
	xcall _CANreset
	.dbline 1453
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1456
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1457
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1459
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1462
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1464
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1466
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1470
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 1473
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1474
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1476
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline -2
L392:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbfunc e MultiFrameMessageTransmission _MultiFrameMessageTransmission fc
	.dbstruct 0 6 .2
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 received_length c
	.dbfield 5 message_error c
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
	.dbline 1483
;  
;  //timer0_init();
;  //timer1_init();
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1485
;  unsigned char no_of_frames;
;  WDR();
	wdr
	.dbline 1486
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
	.dbline 1487
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X125
	xjmp L394
X125:
X123:
	.dbline 1487
	.dbline 1489
;  	//COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
	tst R20
	breq X126
	xjmp L396
X126:
X124:
	.dbline 1489
	.dbline 1490
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1491
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1493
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
	.dbline 1494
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
	.dbline 1496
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
	.dbline 1497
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
	.dbline 1499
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
	.dbline 1500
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
	.dbline 1501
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
	.dbline 1502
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
	.dbline 1503
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1504
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1506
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
	.dbline 1507
; 		}
	xjmp L395
L396:
	.dbline 1508
; 	else{
	.dbline 1509
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1510
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1512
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
	.dbline 1513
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
	.dbline 1514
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
	.dbline 1515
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
	.dbline 1516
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
	.dbline 1517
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
	.dbline 1518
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
	.dbline 1519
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
	.dbline 1520
; 		frames_transmitted++;
	inc R20
	.dbline 1522
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1524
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
	.dbline 1525
; 		}
	.dbline 1526
; 	}
	xjmp L395
L394:
	.dbline 1528
; 	
;  else{
	.dbline 1529
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1530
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
	.dbline 1532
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
	.dbline 1533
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
	.dbline 1534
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
	.dbline 1535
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
	.dbline 1536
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
	.dbline 1537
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
	.dbline 1538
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
	.dbline 1539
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
	.dbline 1540
;    frames_transmitted = 0;
	clr R20
	.dbline 1542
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
	.dbline 1543
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1545
;    //COM_ACTIVITY_LED_OFF;
;    }
L395:
	.dbline 1547
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L393:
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
	.dbline 1553
; }
; 
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 1555
;  unsigned char no_of_frames;
;  WDR();
	wdr
	.dbline 1556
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
	.dbline 1557
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X129
	xjmp L444
X129:
X127:
	.dbline 1557
	.dbline 1558
;  	if (frames_transmitted == 0){
	tst R20
	breq X130
	xjmp L446
X130:
X128:
	.dbline 1558
	.dbline 1560
; 	   	//COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1561
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1563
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
	.dbline 1564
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
	.dbline 1566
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
	.dbline 1567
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
	.dbline 1569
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
	.dbline 1570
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
	.dbline 1571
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
	.dbline 1572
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
	.dbline 1573
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 1574
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 1576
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
	.dbline 1577
; 		}
	xjmp L445
L446:
	.dbline 1578
; 	else{
	.dbline 1579
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 1580
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1582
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
	.dbline 1583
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
	.dbline 1584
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
	.dbline 1585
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
	.dbline 1586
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
	.dbline 1587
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
	.dbline 1588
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
	.dbline 1589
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
	.dbline 1590
; 		frames_transmitted++;
	inc R20
	.dbline 1592
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 1594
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
	.dbline 1595
; 		}
	.dbline 1596
; 	}
	xjmp L445
L444:
	.dbline 1598
; 	
;  else{
	.dbline 1599
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1600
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
	.dbline 1602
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
	.dbline 1603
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
	.dbline 1604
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
	.dbline 1605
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
	.dbline 1606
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
	.dbline 1607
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
	.dbline 1608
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
	.dbline 1609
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
	.dbline 1610
;    frames_transmitted = 0;
	clr R20
	.dbline 1612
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
	.dbline 1613
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 1615
;    //COM_ACTIVITY_LED_OFF;
;    }
L445:
	.dbline 1617
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L443:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pc
	.dbsym r MessageTemp 16 pS[.2]
	.dbend
	.dbfunc e MultiFrameMessageReception _MultiFrameMessageReception fS[.2]
;           temp -> <dead>
; last_frame_data -> R10
;   no_of_frames -> R10
;    buffer_size -> y+20
;      MOB_index -> R12,R13
;          flags -> R14
; message_buffer -> R22,R23
;    MessageTemp -> R20,R21
	.even
_MultiFrameMessageReception::
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R20,R18
	ldd R22,y+14
	ldd R23,y+15
	ldd R14,y+16
	ldd R12,y+18
	ldd R13,y+19
	.dbline -1
	.dbline 1623
; }
; /**************************************************************/
; MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size)
; {
	.dbline 1627
;  	
; 	unsigned char last_frame_data, no_of_frames;
;     unsigned int temp;
; 	WDR();
	wdr
	.dbline 1628
;  	no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
	movw R30,R20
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
	.dbline 1629
;     last_frame_data = (((no_of_frames)*BYTES_IN_FRAME)+4) - MessageTemp.length;
	ldd R2,z+0
	ldd R3,z+1
	mov R24,R10
	clr R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	lsl R24
	rol R25
	adiw R24,4
	mov R10,R24
	sub R10,R2
	sbc R11,R3
	.dbline 1632
; 		
; 	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
; 	 if (flags == 2){
	mov R24,R14
	cpi R24,2
	breq X135
	xjmp L495
X135:
X131:
	.dbline 1632
	.dbline 1635
; 	   	//COM_ACTIVITY_LED_ON;
; 		//fragmented_frame = YES;
; 		rx_pointer_index = 0;
	clr R2
	clr R3
	sts _rx_pointer_index+1,R3
	sts _rx_pointer_index,R2
	.dbline 1636
; 		MessageTemp.message_error = NO;
	std z+5,R2
	.dbline 1638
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
	.dbline 1639
; 		MessageTemp.length = (MessageTemp.length << 8);  
	mov R3,R2
	clr R2
	std z+1,R3
	std z+0,R2
	.dbline 1640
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
	.dbline 1642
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
	.dbline 1643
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
	.dbline 1644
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
	.dbline 1646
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 1647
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
	lds R31,_rx_pointer_index+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1648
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
	lds R31,_rx_pointer_index+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1649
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
	lds R31,_rx_pointer_index+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1650
; 		rx_pointer_index = 4;
	ldi R24,4
	ldi R25,0
	sts _rx_pointer_index+1,R25
	sts _rx_pointer_index,R24
	.dbline 1651
; 		}
	xjmp L496
L495:
	.dbline 1652
; 	 else if (flags == 0){
	tst R14
	breq X136
	xjmp L512
X136:
X132:
	.dbline 1652
	.dbline 1653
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 1654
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+1,R2
	.dbline 1655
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+2,R2
	.dbline 1656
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+3,R2
	.dbline 1657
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+4,R2
	.dbline 1658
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+5,R2
	.dbline 1659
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+6,R2
	.dbline 1660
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+7,R2
	.dbline 1661
; 		rx_pointer_index = rx_pointer_index + 8;
	lds R24,_rx_pointer_index
	lds R25,_rx_pointer_index+1
	adiw R24,8
	sts _rx_pointer_index+1,R25
	sts _rx_pointer_index,R24
	.dbline 1667
; 		//if ((MessageTemp.length - rx_pointer_index) < (last_frame_data+1))
; 		//   permit_last_frame = YES;
; 		//else
; 		//   permit_last_frame = NO;
; 		   
; 		}
	xjmp L513
L512:
	.dbline 1668
;     else if (flags == 1){
	mov R24,R14
	cpi R24,1
	breq X137
	xjmp L529
X137:
X133:
	.dbline 1668
	.dbline 1670
; 		//fragmented_frame = NO;
; 		*(message_buffer+rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+0,R2
	.dbline 1671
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+1,R2
	.dbline 1672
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+2,R2
	.dbline 1673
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+3,R2
	.dbline 1674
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+4,R2
	.dbline 1675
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+5,R2
	.dbline 1676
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+6,R2
	.dbline 1677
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
	lds R31,_rx_pointer_index+1
	add R30,R22
	adc R31,R23
	std z+7,R2
	.dbline 1680
; 		//if (rx_pointer_index == 256)
; 		//rx_pointer_index = rx_pointer_index + last_frame_data;
; 		rx_pointer_index = rx_pointer_index + buffer_size;
	lds R2,_rx_pointer_index
	lds R3,_rx_pointer_index+1
	ldd R0,y+20
	ldd R1,y+21
	add R2,R0
	adc R3,R1
	sts _rx_pointer_index+1,R3
	sts _rx_pointer_index,R2
	.dbline 1682
; 				   
;    		if (rx_pointer_index != MessageTemp.length){
	movw R30,R20
	ldd R2,z+0
	ldd R3,z+1
	lds R4,_rx_pointer_index
	lds R5,_rx_pointer_index+1
	cp R4,R2
	cpc R5,R3
	breq L546
X134:
	.dbline 1682
	.dbline 1683
; 		   MessageTemp.message_error = YES;
	ldi R24,1
	std z+5,R24
	.dbline 1684
; 		   }
L546:
	.dbline 1685
; 		MessageTemp.received_length = rx_pointer_index;
	lds R2,_rx_pointer_index
	lds R3,_rx_pointer_index+1
	movw R30,R20
	std z+4,R2
	.dbline 1688
; 		//rx_pointer_index = 0;
; //   		COM_ACTIVITY_LED_OFF;
;    		}
L529:
L513:
L496:
	.dbline 1694
; 	 //}
; 	//else{
; 	// rx_pointer_index = 0;
; 	// }
; 	  
;   return MessageTemp;
	ldd R2,y+10
	ldd R3,y+11
	ldi R16,6
	ldi R17,0
	st -y,R3
	st -y,R2
	st -y,R21
	st -y,R20
	xcall asgnblk
	.dbline -2
L493:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l temp 1 i
	.dbsym r last_frame_data 10 c
	.dbsym r no_of_frames 10 c
	.dbsym l buffer_size 20 i
	.dbsym r MOB_index 12 i
	.dbsym r flags 14 c
	.dbsym r message_buffer 22 pc
	.dbsym r MessageTemp 20 pS[.2]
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
	.dbline 1781
; }
;  
; #ifndef INTERRUPT
; /**********************************************************/
; void CANRX(void)
; {
;  unsigned char message_length = 0;
;  unsigned char i = 0, j = NO_TX_MObs;
;  WDR(); 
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
	.dbline 1782
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1783
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1783
	clr R12
	.dbline 1784
;  WDR();
	wdr
	.dbline 1786
;  
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L549
X138:
	.dbline 1786
	.dbline 1787
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1788
; 	}
	xjmp L550
L549:
	.dbline 1789
;  else if (MOb_buffer[MOB_identifier].canbus_status == FREE){
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X143
	xjmp L551
X143:
X139:
	.dbline 1789
	.dbline 1791
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X144
	xjmp L554
X144:
X140:
	.dbline 1791
	.dbline 1793
;  	 
; 	 WDR();
	wdr
	.dbline 1795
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
	.dbline 1796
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
	.dbline 1797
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
	.dbline 1798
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
	.dbline 1800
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
	.dbline 1801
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
	.dbline 1802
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
	.dbline 1805
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1807
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L565
L562:
	.dbline 1807
	.dbline 1808
; 	   	  WDR();
	wdr
	.dbline 1809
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
	.dbline 1810
; 	  	  }
L563:
	.dbline 1807
	inc R10
L565:
	.dbline 1807
	lds R2,_length
	cp R10,R2
	brlo L562
X141:
	.dbline 1813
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
	.dbline 1816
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
	.dbline 1819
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
	.dbline 1822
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
	.dbline 1827
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1828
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
	.dbline 1830
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1832
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1842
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
	rjmp L573
X142:
	.dbline 1842
	.dbline 1843
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1844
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
	.dbline 1845
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1846
; 	  	 }
L573:
	.dbline 1847
; 	  }
L554:
	.dbline 1848
; 	}
L551:
L550:
	.dbline -2
L548:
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
	.dbline 1852
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1854
;  unsigned char i;
;  WDR(); 
	wdr
	.dbline 1856
;  //else{ 
;   i = 2;
	ldi R20,2
	xjmp L578
L577:
	.dbline 1857
;   while (i < 10){
	.dbline 1858
; 	WDR();
	wdr
	.dbline 1860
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
	breq L580
X145:
	.dbline 1860
	.dbline 1861
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1862
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L583
X146:
	.dbline 1862
	.dbline 1863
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
	.dbline 1864
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1865
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L586
X147:
	.dbline 1865
	.dbline 1866
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1868
; 			 //completed_CAN_tx = YES;
; 			 }
L586:
	.dbline 1869
; 		  }
L583:
	.dbline 1870
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L588
X148:
	.dbline 1870
	.dbline 1871
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1872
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
	.dbline 1873
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1874
; 		  }
L588:
	.dbline 1875
; 	  }
L580:
	.dbline 1876
; 	i++;
	inc R20
	.dbline 1877
; 	}
L578:
	.dbline 1857
	cpi R20,10
	brsh X152
	xjmp L577
X152:
X149:
	.dbline 1879
;  
;   i = 2;
	ldi R20,2
	xjmp L592
L591:
	.dbline 1880
;   while(i < 10){
	.dbline 1881
;     WDR();
	wdr
	.dbline 1883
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
	brne L594
X150:
	.dbline 1883
	.dbline 1884
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1885
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1886
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1887
; 	  	  }
L594:
	.dbline 1889
; 	//   }
; 	i++;
	inc R20
	.dbline 1890
; 	}
L592:
	.dbline 1880
	cpi R20,10
	brlo L591
X151:
	.dbline -2
L576:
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
	.dbline 1895
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1896
;  unsigned char error = 0;
	clr R16
	.dbline 1897
;  WDR();
	wdr
	.dbline 1899
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L598
X153:
	.dbline 1899
	.dbline 1900
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1902
; 	//CANSTMOB != BIT4;
; 	}
L598:
	.dbline 1903
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L600
X154:
	.dbline 1903
	.dbline 1904
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1906
; 	//CANSTMOB != BIT3;
; 	}
L600:
	.dbline 1907
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L602
X155:
	.dbline 1907
	.dbline 1908
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1910
; 	//CANSTMOB != BIT2;
; 	}
L602:
	.dbline 1911
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L604
X156:
	.dbline 1911
	.dbline 1912
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1914
; 	//CANSTMOB != BIT1;
; 	}
L604:
	.dbline 1915
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L606
X157:
	.dbline 1915
	.dbline 1916
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1918
; 	//CANSTMOB != BIT0;
; 	}
L606:
	.dbline 1920
;  
;  MOB_error_counter++;
	lds R24,_MOB_error_counter
	lds R25,_MOB_error_counter+1
	adiw R24,1
	sts _MOB_error_counter+1,R25
	sts _MOB_error_counter,R24
	.dbline 1921
;  if (error == 0)
	tst R16
	brne L608
X158:
	.dbline 1922
;  	NOP();
	nop
L608:
	.dbline 1924
; 	
;  return error;
	.dbline -2
L597:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1928
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1929
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L610:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1933
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1934
;  unsigned char i=0;
	.dbline 1935
;  WDR();
	wdr
	.dbline 1936
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1937
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1938
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1939
;  start_parameter_dump = NO;
	sts _start_parameter_dump,R2
	.dbline 1940
;  i = 2;
	ldi R16,2
	xjmp L613
L612:
	.dbline 1941
;  while (i < 10){
	.dbline 1942
; 	WDR();
	wdr
	.dbline 1943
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
	.dbline 1944
; 	i++;
	inc R16
	.dbline 1945
; 	}
L613:
	.dbline 1941
	cpi R16,10
	brlo L612
X159:
	.dbline 1946
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L611:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1950
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1951
;  WDR();
	wdr
	.dbline 1957
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  //PARAMETER_UPDATE();
;  //PORTC ^= BIT5;
; 		  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L617
X160:
	.dbline 1957
	.dbline 1959
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1960
; 	}
L617:
	.dbline 1962
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L619
X161:
	.dbline 1962
	.dbline 1963
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1966
; 		
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1967
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1970
; 	
; //Ali-Rem	CANinit();
;     canInit(); //Ali-Add
	xcall _canInit
	.dbline 1971
; 	}		
L619:
	.dbline 1973
;  		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L621
X162:
	.dbline 1973
	xjmp L624
L623:
	.dbline 1975
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L624:
	.dbline 1974
	xjmp L623
L621:
	.dbline -2
L616:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e canReset _canReset fV
;              i -> R16
;              j -> R18
	.even
_canReset::
	.dbline -1
	.dbline 1981
; 	}
; }
; 
; //Ali-Add Start
; void canReset(void)
; {
	.dbline 1982
;    unsigned char i = 0, j = 0;
	clr R16
	.dbline 1982
	clr R18
	xjmp L628
L627:
	.dbline 1985
; 
;    while (i < 1)    //RX MObs  //LAST FRAME
;    {  
	.dbline 1986
;       WDR();
	wdr
	.dbline 1989
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1992
;  	 
; 	  // CAN MOb Status Register
;  	  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1995
;  	 
; 	  // CAN MOb Control and DLC Register
;  	  CANCDMOB = 0x00;
	sts 239,R2
	.dbline 1998
; 
; 	  // CAN Identifier Tag Registers
;  	  CANIDT1 = 0;
	sts 243,R2
	.dbline 1999
; 	  CANIDT2 = mod_address;
	lds R2,_mod_address
	sts 242,R2
	.dbline 2000
; 	  CANIDT3 = 0;
	clr R2
	sts 241,R2
	.dbline 2001
; 	  CANIDT4 = (0x02 << 3);
	ldi R24,16
	sts 240,R24
	.dbline 2004
; 	 	 
;  	  // CAN Identifier Mask Registers
; 	  CANIDM1 = 0;
	sts 247,R2
	.dbline 2005
;  	  CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 2006
;  	  CANIDM3 = 0;
	sts 245,R2
	.dbline 2007
;  	  CANIDM4 = 0xF8;
	ldi R24,248
	sts 244,R24
	.dbline 2009
; 	 
; 	  WDR();
	wdr
	.dbline 2011
; 	 
; 	  for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L633
L630:
	.dbline 2012
; 	     CANMSG = 0;
	clr R2
	sts 250,R2
L631:
	.dbline 2011
	inc R18
L633:
	.dbline 2011
	cpi R18,8
	brlo L630
X163:
	.dbline 2014
;  	  
; 	  CANCDMOB = 0x90;
	ldi R24,144
	sts 239,R24
	.dbline 2016
; 	  
; 	  i++;
	inc R16
	.dbline 2017
;    }
L628:
	.dbline 1984
	cpi R16,1
	brlo L627
X164:
	xjmp L635
L634:
	.dbline 2020
;  
;    while (i < 2)  //RX MObs   // FIRST FRAME
;    {	 
	.dbline 2021
;       WDR();
	wdr
	.dbline 2024
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 2027
;  	 
; 	  // CAN MOb Status Register
;  	  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 2030
;  	 
; 	  // CAN MOb Control and DLC Register
;  	  CANCDMOB = 0x00;
	sts 239,R2
	.dbline 2033
; 
; 	  // CAN Identifier Tag Registers
;  	  CANIDT1 = 0;
	sts 243,R2
	.dbline 2034
; 	  CANIDT2 = mod_address;
	lds R2,_mod_address
	sts 242,R2
	.dbline 2035
; 	  CANIDT3 = 0;
	clr R2
	sts 241,R2
	.dbline 2036
; 	  CANIDT4 = (0x01 << 3);
	ldi R24,8
	sts 240,R24
	.dbline 2039
; 	 	 
;  	  // CAN Identifier Mask Registers
; 	  CANIDM1 = 0;
	sts 247,R2
	.dbline 2040
;  	  CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 2041
;  	  CANIDM3 = 0;
	sts 245,R2
	.dbline 2042
;  	  CANIDM4 = 0xF8;
	ldi R24,248
	sts 244,R24
	.dbline 2044
; 	 
; 	  WDR();
	wdr
	.dbline 2046
; 	 
; 	  for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L640
L637:
	.dbline 2047
; 	     CANMSG = 0;
	clr R2
	sts 250,R2
L638:
	.dbline 2046
	inc R18
L640:
	.dbline 2046
	cpi R18,8
	brlo L637
X165:
	.dbline 2049
;  	  
; 	  CANCDMOB = 0x90;
	ldi R24,144
	sts 239,R24
	.dbline 2051
; 	  
; 	  i++;
	inc R16
	.dbline 2052
;    }
L635:
	.dbline 2019
	cpi R16,2
	brlo L634
X166:
	xjmp L642
L641:
	.dbline 2055
; 
;    while (i < 3) //RX MObs  // INTERMEDIATE
;    {
	.dbline 2056
;       WDR();
	wdr
	.dbline 2059
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 2062
;  	 
; 	  // CAN MOb Status Register
;  	  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 2065
;  	 
; 	  // CAN MOb Control and DLC Register
;  	  CANCDMOB = 0x00;
	sts 239,R2
	.dbline 2068
; 
; 	  // CAN Identifier Tag Registers
;  	  CANIDT1 = 0;
	sts 243,R2
	.dbline 2069
; 	  CANIDT2 = mod_address;
	lds R2,_mod_address
	sts 242,R2
	.dbline 2070
; 	  CANIDT3 = 0;
	clr R2
	sts 241,R2
	.dbline 2071
; 	  CANIDT4 = (0x00 << 3);
	sts 240,R2
	.dbline 2074
; 	 	 
;  	  // CAN Identifier Mask Registers
; 	  CANIDM1 = 0;
	sts 247,R2
	.dbline 2075
;  	  CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 2076
;  	  CANIDM3 = 0;
	sts 245,R2
	.dbline 2077
;  	  CANIDM4 = 0xF8;
	ldi R24,248
	sts 244,R24
	.dbline 2079
; 	 
; 	  WDR();
	wdr
	.dbline 2081
; 	 
; 	  for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L647
L644:
	.dbline 2082
; 	     CANMSG = 0;
	clr R2
	sts 250,R2
L645:
	.dbline 2081
	inc R18
L647:
	.dbline 2081
	cpi R18,8
	brlo L644
X167:
	.dbline 2084
;  	  
; 	  CANCDMOB = 0x90;
	ldi R24,144
	sts 239,R24
	.dbline 2086
; 	  
; 	  i++;
	inc R16
	.dbline 2087
;    }
L642:
	.dbline 2054
	cpi R16,3
	brlo L641
X168:
	xjmp L649
L648:
	.dbline 2091
;  
; #ifdef TRANSMIT_MOB
;    while (i < 10)  //TX MObs
;    {	 
	.dbline 2092
;       WDR();
	wdr
	.dbline 2095
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 2098
;  	 
; 	  // CAN MOb Status Register
;  	  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 2101
;  	 
; 	  // CAN MOb Control and DLC Register
;  	  CANCDMOB = 0x00;
	sts 239,R2
	.dbline 2104
; 
; 	  // CAN Identifier Tag Registers
;  	  CANIDT1 = (mod_address & 0x3C) >> 2;
	lds R24,_mod_address
	andi R24,60
	lsr R24
	lsr R24
	sts 243,R24
	.dbline 2105
; 	  CANIDT2 = ((mod_address & 0x03) << 6) | 0x02;
	lds R24,_mod_address
	andi R24,3
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	ori R24,2
	sts 242,R24
	.dbline 2106
; 	  CANIDT3 = 0x11;
	ldi R24,17
	sts 241,R24
	.dbline 2107
; 	  CANIDT4 = (0x03 << 3);
	ldi R24,24
	sts 240,R24
	.dbline 2110
; 	 	 
;  	  // CAN Identifier Mask Registers
; 	  WDR();
	wdr
	.dbline 2112
; 	 
; 	  for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L654
L651:
	.dbline 2113
; 	     CANMSG = 1;
	ldi R24,1
	sts 250,R24
L652:
	.dbline 2112
	inc R18
L654:
	.dbline 2112
	cpi R18,8
	brlo L651
X169:
	.dbline 2115
; 
;  	  CANCDMOB = 0x51;
	ldi R24,81
	sts 239,R24
	.dbline 2117
;  	  
; 	  i++;
	inc R16
	.dbline 2118
;    }
L649:
	.dbline 2090
	cpi R16,10
	brlo L648
X170:
	xjmp L656
L655:
	.dbline 2122
; #endif
;   
;    while (i < (NO_MOb_buffers-1)) //RX MObs
;    { 
	.dbline 2123
;       WDR();
	wdr
	.dbline 2126
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 2129
;  	 
; 	  // CAN MOb Status Register
;  	  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 2132
;  	 
; 	  // CAN MOb Control and DLC Register
;  	  CANCDMOB = 0x00;
	sts 239,R2
	.dbline 2135
; 
; 	  // CAN Identifier Tag Registers
;  	  CANIDT1 = 0;
	sts 243,R2
	.dbline 2136
; 	  CANIDT2 = mod_address;
	lds R2,_mod_address
	sts 242,R2
	.dbline 2137
; 	  CANIDT3 = 0;
	clr R2
	sts 241,R2
	.dbline 2138
; 	  CANIDT4 = (0x03 << 3);
	ldi R24,24
	sts 240,R24
	.dbline 2141
; 	 	 
;  	  // CAN Identifier Mask Registers
; 	  CANIDM1 = 0;
	sts 247,R2
	.dbline 2142
;  	  CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 2143
;  	  CANIDM3 = 0;
	sts 245,R2
	.dbline 2144
;  	  CANIDM4 = 0xF8;
	ldi R24,248
	sts 244,R24
	.dbline 2146
; 	 
; 	  WDR();
	wdr
	.dbline 2148
; 	 
; 	  for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L661
L658:
	.dbline 2149
; 	     CANMSG = 0;
	clr R2
	sts 250,R2
L659:
	.dbline 2148
	inc R18
L661:
	.dbline 2148
	cpi R18,8
	brlo L658
X171:
	.dbline 2151
;  	  
; 	  CANCDMOB = 0x90;
	ldi R24,144
	sts 239,R24
	.dbline 2153
; 	  
; 	  i++;
	inc R16
	.dbline 2154
;    }
L656:
	.dbline 2121
	cpi R16,14
	brlo L655
X172:
	.dbline -2
L626:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e canInit _canInit fV
;             ix -> R20
	.even
_canInit::
	st -y,R20
	.dbline -1
	.dbline 2159
; }
; 
; 
; void canInit(void)
; {
	.dbline 2162
;    unsigned char ix;          // loop variable
; 
;    WDR();
	wdr
	.dbline 2165
;  
;    // CAN Time Stamp Registers
;    CANSTMH = 0x00;
	clr R2
	sts 249,R2
	.dbline 2166
;    CANSTML = 0x00;
	sts 248,R2
	.dbline 2168
;    // CAN Highest Priority MOb Register
;    CANHPMOB = 0x00;
	sts 236,R2
	.dbline 2171
;    
;    // initialize the CAN controller
;    CANGIE = 0x00;
	sts 219,R2
	.dbline 2172
;    CANGCON |= BIT0;
	lds R24,216
	ori R24,1
	sts 216,R24
	.dbline 2175
;    
;    // Set up the CAN bus timing for 1 Mbps
;    CANBT1 = 0x00;
	sts 226,R2
	.dbline 2176
;    CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 2177
;    CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 2180
;    
;    // Make sure we are not in loopback mode
;    PORTD &= ~BIT7;
	cbi 0xb,7
	.dbline 2183
;    
;    // clear all mob registers and allow them to interrupt
;    for (ix = 0; ix < 15; ix++)
	clr R20
	xjmp L666
L663:
	.dbline 2184
;    {
	.dbline 2185
;       CANPAGE = ix << 4;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 2186
;    	  CANCDMOB  = 0;  // clear control and DLC reg
	clr R2
	sts 239,R2
	.dbline 2187
;    	  CANSTMOB  = 0;  // clear status reg
	sts 238,R2
	.dbline 2188
;    	  CANIDT1   = 0;  // clear ID tag regs
	sts 243,R2
	.dbline 2189
;    	  CANIDT2   = 0;
	sts 242,R2
	.dbline 2190
;    	  CANIDT3   = 0;
	sts 241,R2
	.dbline 2191
;    	  CANIDT4   = 0;
	sts 240,R2
	.dbline 2192
;    	  CANIDM1   = 0;  // clear ID mask for tag regs
	sts 247,R2
	.dbline 2193
;    	  CANIDM2   = 0;
	sts 246,R2
	.dbline 2194
;    	  CANIDM3   = 0;
	sts 245,R2
	.dbline 2195
;    	  CANIDM4   = 0;
	sts 244,R2
	.dbline 2197
;       
; 	  if (ix < 8)
	cpi R20,8
	brsh L667
X173:
	.dbline 2198
; 	     CANIE2 |= (0x01 << ix);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	lds R2,222
	or R2,R16
	sts 222,R2
	xjmp L668
L667:
	.dbline 2200
;       else
; 	     CANIE1 |= (0x01 << (ix - 8));
	mov R17,R20
	subi R17,8
	ldi R16,1
	xcall lsl8
	lds R2,223
	or R2,R16
	sts 223,R2
L668:
	.dbline 2201
;    }
L664:
	.dbline 2183
	inc R20
L666:
	.dbline 2183
	cpi R20,15
	brlo L663
X174:
	.dbline 2203
; 
;    canReset();
	xcall _canReset
	.dbline 2210
;  
;    // listen for messages on the local address
;    //canAddRxAddress(addr); //Add listening address
; 
;    // finally set up all the interrupts
; //   CANGIE |= BIT4; 	 	      // enable tx interrupts
;    CANGIE |= BIT5;            // enable rx interrupts
	lds R24,219
	ori R24,32
	sts 219,R24
	.dbline 2211
;    CANGIE |= BIT1;            // enable general error interrupt
	lds R24,219
	ori R24,2
	sts 219,R24
	.dbline 2212
;    CANGIE |= BIT3;        	  // enable mob-specific error interrupt
	lds R24,219
	ori R24,8
	sts 219,R24
	.dbline 2213
;    CANGIE |= BIT2;			  // enable frame buffer interrupt ** 
	lds R24,219
	ori R24,4
	sts 219,R24
	.dbline 2214
;    CANGIE |= BIT6;			  // enable bus off interrupt **  
	lds R24,219
	ori R24,64
	sts 219,R24
	.dbline 2215
;    CANGCON |= BIT1;     	  // enable the CAN controller
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline 2216
;    CANGIE |= BIT7;            // enable CAN interrupts
	lds R24,219
	ori R24,128
	sts 219,R24
	.dbline -2
L662:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M6205C200\v200\CAN-05.c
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
_buffer_MOb::
	.blkb 150
	.dbsym e buffer_MOb _buffer_MOb A[150:10]S[.3]
_CANPAGE_temp::
	.blkb 1
	.dbsym e CANPAGE_temp _CANPAGE_temp c
_dashboard_counter_buffer::
	.blkb 20
	.dbsym e dashboard_counter_buffer _dashboard_counter_buffer A[20:10]i
_canbus_status_buffer::
	.blkb 15
	.dbsym e canbus_status_buffer _canbus_status_buffer A[15:15]c
_message_test_buffer::
	.blkb 20
	.dbsym e message_test_buffer _message_test_buffer A[20:20]c
; }
; 
; //Ali-Add End			
; 	
