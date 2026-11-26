	.module CAN_1.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e allow_tx _allow_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e command_response _command_response c
_initial_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e initial_start _initial_start c
_time_elasped::
	.blkb 4
	.area idata
	.word 5000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 5000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e message_index _message_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e canbus_status _canbus_status c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbsym e pointer_index _pointer_index c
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
	.area vector(rom, abs)
	.org 72
	jmp _can_rx_isr
	.area lit(rom, con, rel)
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
	.dbfunc e can_rx_isr _can_rx_isr fV
	.even
_can_rx_isr::
	xcall push_lset
	.dbline -1
	.dbline 104
; // CAN.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "M62xx.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; 
; 
; ///////////////////////////////////////////////////////////
; 
; //unsigned int CAN_FRAME_ID_LOW = 0, CAN_FRAME_ID_HIGH = 0;
; //unsigned char receptions = 0, 
; unsigned char destination_address, message_type, message_type_response, length;
; unsigned char flags, frame_count, mob_temp;
; unsigned char allow_tx = NO, command_response = NO, initial_start = NO;
; unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; unsigned char message_test_buffer[100], message_index = 0;
; //unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; //unsigned char parameter_tx_complete = NO;
; unsigned char canbus_status = FREE, canbus_status_page_hold;
; unsigned char reboot_device = NO;
; 
; unsigned char pointer_index = 0;
; unsigned char mob_out_temp;
; 							
; extern unsigned char mod_address;
; 
; CanBuffer MOb_buffer[NO_MOb_buffers];
; extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index, unsigned char MOB_out);
; 
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; 		 	  									char *message_buffer, unsigned char frames_transmitted, unsigned char MOB_out);
; 
; void CANinit(void);
; void CANreset(void);
; #ifndef INTERRUPT
; void CANRX(void);
; #endif
; #ifdef INTERRUPT
; void CANRX(unsigned char MOB_identifier, unsigned char MOB_out);
; #endif
; 
; //void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
; void CANTX(unsigned char MOB_identifier);
; void CANTX_BUFFER_CHECK(unsigned char MOB_identifier);
; //extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; //extern void DATA_SETUP(void);
; void CAN_FUNCTIONS(void);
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
; 
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 105
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	breq X49
	xjmp L4
X49:
X0:
	.dbline 105
	.dbline 106
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 107
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 109
; 
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L6
X1:
	.dbline 109
	.dbline 110
; 	   CANRX(14,3);
	ldi R18,3
	ldi R16,14
	xcall _CANRX
	.dbline 111
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 112
; 	   }
	xjmp L7
L6:
	.dbline 113
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L10
X2:
	.dbline 113
	.dbline 114
; 	   CANRX(14,4);
	ldi R18,4
	ldi R16,14
	xcall _CANRX
	.dbline 115
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 116
; 	   }
	xjmp L11
L10:
	.dbline 117
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L14
X3:
	.dbline 117
	.dbline 118
; 	   CANRX(14,5);
	ldi R18,5
	ldi R16,14
	xcall _CANRX
	.dbline 119
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 120
; 	   }
	xjmp L15
L14:
	.dbline 121
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L18
X4:
	.dbline 121
	.dbline 122
; 	   CANRX(14,6);
	ldi R18,6
	ldi R16,14
	xcall _CANRX
	.dbline 123
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 124
; 	   }
	xjmp L19
L18:
	.dbline 125
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L22
X5:
	.dbline 125
	.dbline 126
; 	   CANRX(14,7);
	ldi R18,7
	ldi R16,14
	xcall _CANRX
	.dbline 127
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 128
; 	   }
	xjmp L23
L22:
	.dbline 129
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L26
X6:
	.dbline 129
	.dbline 130
; 	   CANRX(14,8);
	ldi R18,8
	ldi R16,14
	xcall _CANRX
	.dbline 131
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 132
; 	   }
L26:
L23:
L19:
L15:
L11:
L7:
	.dbline 135
; 	
; 	//CANRX(14);
; 	CANPAGE = (0x0E << 4);		// select MOb1
	ldi R24,224
	sts 237,R24
	.dbline 136
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 137
; 	}
	xjmp L5
L4:
	.dbline 138
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	breq X50
	xjmp L30
X50:
X7:
	.dbline 138
	.dbline 139
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 140
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 142
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L32
X8:
	.dbline 142
	.dbline 143
; 	   CANRX(13,3);
	ldi R18,3
	ldi R16,13
	xcall _CANRX
	.dbline 144
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 145
; 	   }
	xjmp L33
L32:
	.dbline 146
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L36
X9:
	.dbline 146
	.dbline 147
; 	   CANRX(13,4);
	ldi R18,4
	ldi R16,13
	xcall _CANRX
	.dbline 148
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 149
; 	   }
	xjmp L37
L36:
	.dbline 150
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L40
X10:
	.dbline 150
	.dbline 151
; 	   CANRX(13,5);
	ldi R18,5
	ldi R16,13
	xcall _CANRX
	.dbline 152
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 153
; 	   }
	xjmp L41
L40:
	.dbline 154
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L44
X11:
	.dbline 154
	.dbline 155
; 	   CANRX(13,6);
	ldi R18,6
	ldi R16,13
	xcall _CANRX
	.dbline 156
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 157
; 	   }
	xjmp L45
L44:
	.dbline 158
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L48
X12:
	.dbline 158
	.dbline 159
; 	   CANRX(13,7);
	ldi R18,7
	ldi R16,13
	xcall _CANRX
	.dbline 160
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 161
; 	   }
	xjmp L49
L48:
	.dbline 162
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L52
X13:
	.dbline 162
	.dbline 163
; 	   CANRX(13,8);
	ldi R18,8
	ldi R16,13
	xcall _CANRX
	.dbline 164
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 165
; 	   }
L52:
L49:
L45:
L41:
L37:
L33:
	.dbline 168
; 	
; 	//CANRX(13);
; 	CANPAGE = (0x0D << 4);		// select MOb1
	ldi R24,208
	sts 237,R24
	.dbline 169
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 170
; 	}
	xjmp L31
L30:
	.dbline 171
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	breq X51
	xjmp L56
X51:
X14:
	.dbline 171
	.dbline 172
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 173
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 175
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L58
X15:
	.dbline 175
	.dbline 176
; 	   CANRX(12,3);
	ldi R18,3
	ldi R16,12
	xcall _CANRX
	.dbline 177
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 178
; 	   }
	xjmp L59
L58:
	.dbline 179
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L62
X16:
	.dbline 179
	.dbline 180
; 	   CANRX(12,4);
	ldi R18,4
	ldi R16,12
	xcall _CANRX
	.dbline 181
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 182
; 	   }
	xjmp L63
L62:
	.dbline 183
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L66
X17:
	.dbline 183
	.dbline 184
; 	   CANRX(12,5);
	ldi R18,5
	ldi R16,12
	xcall _CANRX
	.dbline 185
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 186
; 	   }
	xjmp L67
L66:
	.dbline 187
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L70
X18:
	.dbline 187
	.dbline 188
; 	   CANRX(12,6);
	ldi R18,6
	ldi R16,12
	xcall _CANRX
	.dbline 189
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 190
; 	   }
	xjmp L71
L70:
	.dbline 191
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L74
X19:
	.dbline 191
	.dbline 192
; 	   CANRX(12,7);
	ldi R18,7
	ldi R16,12
	xcall _CANRX
	.dbline 193
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 194
; 	   }
	xjmp L75
L74:
	.dbline 195
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L78
X20:
	.dbline 195
	.dbline 196
; 	   CANRX(12,8);
	ldi R18,8
	ldi R16,12
	xcall _CANRX
	.dbline 197
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 198
; 	   }
L78:
L75:
L71:
L67:
L63:
L59:
	.dbline 201
; 	
; 	//CANRX(12);
; 	CANPAGE = (0x0C << 4);		// select MOb1
	ldi R24,192
	sts 237,R24
	.dbline 202
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 203
; 	}
	xjmp L57
L56:
	.dbline 204
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	breq X52
	xjmp L82
X52:
X21:
	.dbline 204
	.dbline 205
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 206
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 208
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L84
X22:
	.dbline 208
	.dbline 209
; 	   CANRX(11,3);
	ldi R18,3
	ldi R16,11
	xcall _CANRX
	.dbline 210
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 211
; 	   }
	xjmp L85
L84:
	.dbline 212
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L88
X23:
	.dbline 212
	.dbline 213
; 	   CANRX(11,4);
	ldi R18,4
	ldi R16,11
	xcall _CANRX
	.dbline 214
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 215
; 	   }
	xjmp L89
L88:
	.dbline 216
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L92
X24:
	.dbline 216
	.dbline 217
; 	   CANRX(11,5);
	ldi R18,5
	ldi R16,11
	xcall _CANRX
	.dbline 218
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 219
; 	   }
	xjmp L93
L92:
	.dbline 220
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L96
X25:
	.dbline 220
	.dbline 221
; 	   CANRX(11,6);
	ldi R18,6
	ldi R16,11
	xcall _CANRX
	.dbline 222
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 223
; 	   }
	xjmp L97
L96:
	.dbline 224
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L100
X26:
	.dbline 224
	.dbline 225
; 	   CANRX(11,7);
	ldi R18,7
	ldi R16,11
	xcall _CANRX
	.dbline 226
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 227
; 	   }
	xjmp L101
L100:
	.dbline 228
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L104
X27:
	.dbline 228
	.dbline 229
; 	   CANRX(11,8);
	ldi R18,8
	ldi R16,11
	xcall _CANRX
	.dbline 230
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 231
; 	   }
L104:
L101:
L97:
L93:
L89:
L85:
	.dbline 234
; 
; 	//CANRX(11);
; 	CANPAGE = (0x0B << 4);		// select MOb1
	ldi R24,176
	sts 237,R24
	.dbline 235
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 236
; 	}
	xjmp L83
L82:
	.dbline 237
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	breq X53
	xjmp L108
X53:
X28:
	.dbline 237
	.dbline 238
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 239
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 241
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L110
X29:
	.dbline 241
	.dbline 242
; 	   CANRX(10,3);
	ldi R18,3
	ldi R16,10
	xcall _CANRX
	.dbline 243
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 244
; 	   }
	xjmp L111
L110:
	.dbline 245
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L114
X30:
	.dbline 245
	.dbline 246
; 	   CANRX(10,4);
	ldi R18,4
	ldi R16,10
	xcall _CANRX
	.dbline 247
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 248
; 	   }
	xjmp L115
L114:
	.dbline 249
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L118
X31:
	.dbline 249
	.dbline 250
; 	   CANRX(10,5);
	ldi R18,5
	ldi R16,10
	xcall _CANRX
	.dbline 251
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 252
; 	   }
	xjmp L119
L118:
	.dbline 253
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L122
X32:
	.dbline 253
	.dbline 254
; 	   CANRX(10,6);
	ldi R18,6
	ldi R16,10
	xcall _CANRX
	.dbline 255
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 256
; 	   }
	xjmp L123
L122:
	.dbline 257
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L126
X33:
	.dbline 257
	.dbline 258
; 	   CANRX(10,7);
	ldi R18,7
	ldi R16,10
	xcall _CANRX
	.dbline 259
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 260
; 	   }
	xjmp L127
L126:
	.dbline 261
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L130
X34:
	.dbline 261
	.dbline 262
; 	   CANRX(10,8);
	ldi R18,8
	ldi R16,10
	xcall _CANRX
	.dbline 263
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 264
; 	   }
L130:
L127:
L123:
L119:
L115:
L111:
	.dbline 267
; 
; 	//CANRX(10);
; 	CANPAGE = (0x0A << 4);		// select MOb1
	ldi R24,160
	sts 237,R24
	.dbline 268
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 269
; 	}
	xjmp L109
L108:
	.dbline 352
; /* else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
;  	CANPAGE = (0x09 << 4);		// select MOb9
; 	CANSTMOB = 0x00;   			// reset MOb9 status
; 	CANRX(9);
; 	CANCDMOB = 0x88;			// reception enable
; 	CANTX(9);
; 	}
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
;  	CANPAGE = (0x08 << 4);		// select MOb8
; 	CANSTMOB = 0x00;   			// reset MOb8 status
; 	CANRX(8);
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
;  	CANPAGE = (0x07 << 4);		// select MOb7
; 	CANSTMOB = 0x00;   			// reset MOb7 status
; 	CANRX(7);
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
;  	CANPAGE = (0x06 << 4);		// select MOb6
; 	CANSTMOB = 0x00;   			// reset MOb6 status
; 	CANRX(6);
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
;  	CANPAGE = (0x05 << 4);		// select MOb5
; 	CANSTMOB = 0x00;   			// reset MOb5 status
; 	CANRX(5);
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
;  	CANPAGE = (0x04 << 4);		// select MOb4
; 	CANSTMOB = 0x00;   			// reset MOb4 status
; 	CANRX(4);
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
;  	CANPAGE = (0x03 << 4);		// select MOb3
; 	CANSTMOB = 0x00;   			// reset MOb3 status
; 	CANRX(3);
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
;  	CANPAGE = (0x02 << 4);		// select MOb2
; 	CANSTMOB = 0x00;   			// reset MOb2 status
; 	//CANRX(2);
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
; 	   CANRX(2,3);
; 	   CANTX(3);
; 	   }
; 	else if (MOb_buffer[4].canbus_status == FREE){
; 	   CANRX(2,4);
; 	   CANTX(4);
; 	   }
; 	else if (MOb_buffer[5].canbus_status == FREE){
; 	   CANRX(2,5);
; 	   CANTX(5);
; 	   }
; 	else if (MOb_buffer[6].canbus_status == FREE){
; 	   CANRX(2,6);
; 	   CANTX(6);
; 	   }
; 	else if (MOb_buffer[7].canbus_status == FREE){
; 	   CANRX(2,7);
; 	   CANTX(7);
; 	   }
; 	else if (MOb_buffer[8].canbus_status == FREE){
; 	   CANRX(2,8);
; 	   CANTX(8);
; 	   }
; 	
; 	CANCDMOB = 0x88;			// reception enable
; 	//CANTX(9);
; 	}*/
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	breq X54
	xjmp L134
X54:
X35:
	.dbline 352
	.dbline 353
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 354
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 356
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L136
X36:
	.dbline 356
	.dbline 357
; 	   CANRX(1,3);
	ldi R18,3
	ldi R16,1
	xcall _CANRX
	.dbline 358
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 359
; 	   }
	xjmp L137
L136:
	.dbline 360
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L140
X37:
	.dbline 360
	.dbline 361
; 	   CANRX(1,4);
	ldi R18,4
	ldi R16,1
	xcall _CANRX
	.dbline 362
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 363
; 	   }
	xjmp L141
L140:
	.dbline 364
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L144
X38:
	.dbline 364
	.dbline 365
; 	   CANRX(1,5);
	ldi R18,5
	ldi R16,1
	xcall _CANRX
	.dbline 366
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 367
; 	   }
	xjmp L145
L144:
	.dbline 368
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L148
X39:
	.dbline 368
	.dbline 369
; 	   CANRX(1,6);
	ldi R18,6
	ldi R16,1
	xcall _CANRX
	.dbline 370
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 371
; 	   }
	xjmp L149
L148:
	.dbline 372
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L152
X40:
	.dbline 372
	.dbline 373
; 	   CANRX(1,7);
	ldi R18,7
	ldi R16,1
	xcall _CANRX
	.dbline 374
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 375
; 	   }
	xjmp L153
L152:
	.dbline 376
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L156
X41:
	.dbline 376
	.dbline 377
; 	   CANRX(1,8);
	ldi R18,8
	ldi R16,1
	xcall _CANRX
	.dbline 378
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 379
; 	   }
L156:
L153:
L149:
L145:
L141:
L137:
	.dbline 382
; 	
; 	//CANRX(1);
; 	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 383
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 384
; 	}
	xjmp L135
L134:
	.dbline 385
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	breq X55
	xjmp L160
X55:
X42:
	.dbline 385
	.dbline 386
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 387
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 389
; 	
; 	if (MOb_buffer[3].canbus_status == FREE){
	lds R2,_MOb_buffer+45+14
	tst R2
	brne L162
X43:
	.dbline 389
	.dbline 390
; 	   CANRX(0,3);
	ldi R18,3
	clr R16
	xcall _CANRX
	.dbline 391
; 	   CANTX(3);
	ldi R16,3
	xcall _CANTX
	.dbline 392
; 	   }
	xjmp L163
L162:
	.dbline 393
; 	else if (MOb_buffer[4].canbus_status == FREE){
	lds R2,_MOb_buffer+60+14
	tst R2
	brne L166
X44:
	.dbline 393
	.dbline 394
; 	   CANRX(0,4);
	ldi R18,4
	clr R16
	xcall _CANRX
	.dbline 395
; 	   CANTX(4);
	ldi R16,4
	xcall _CANTX
	.dbline 396
; 	   }
	xjmp L167
L166:
	.dbline 397
; 	else if (MOb_buffer[5].canbus_status == FREE){
	lds R2,_MOb_buffer+75+14
	tst R2
	brne L170
X45:
	.dbline 397
	.dbline 398
; 	   CANRX(0,5);
	ldi R18,5
	clr R16
	xcall _CANRX
	.dbline 399
; 	   CANTX(5);
	ldi R16,5
	xcall _CANTX
	.dbline 400
; 	   }
	xjmp L171
L170:
	.dbline 401
; 	else if (MOb_buffer[6].canbus_status == FREE){
	lds R2,_MOb_buffer+90+14
	tst R2
	brne L174
X46:
	.dbline 401
	.dbline 402
; 	   CANRX(0,6);
	ldi R18,6
	clr R16
	xcall _CANRX
	.dbline 403
; 	   CANTX(6);
	ldi R16,6
	xcall _CANTX
	.dbline 404
; 	   }
	xjmp L175
L174:
	.dbline 405
; 	else if (MOb_buffer[7].canbus_status == FREE){
	lds R2,_MOb_buffer+105+14
	tst R2
	brne L178
X47:
	.dbline 405
	.dbline 406
; 	   CANRX(0,7);
	ldi R18,7
	clr R16
	xcall _CANRX
	.dbline 407
; 	   CANTX(7);
	ldi R16,7
	xcall _CANTX
	.dbline 408
; 	   }
	xjmp L179
L178:
	.dbline 409
; 	else if (MOb_buffer[8].canbus_status == FREE){
	lds R2,_MOb_buffer+120+14
	tst R2
	brne L182
X48:
	.dbline 409
	.dbline 410
; 	   CANRX(0,8);
	ldi R18,8
	clr R16
	xcall _CANRX
	.dbline 411
; 	   CANTX(8);
	ldi R16,8
	xcall _CANTX
	.dbline 412
; 	   }
L182:
L179:
L175:
L171:
L167:
L163:
	.dbline 415
; 	
; 	//CANRX(0);
; 	CANPAGE = (0x00 << 4);		// select MOb1
	clr R2
	sts 237,R2
	.dbline 416
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 418
; 	
; 	}
L160:
L135:
L109:
L83:
L57:
L31:
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	xcall pop_lset
	reti
	.dbend
	.dbfunc e CANRX _CANRX fV
; message_length -> R22
;              i -> R20
;        MOB_out -> R12
; MOB_identifier -> R10
	.even
_CANRX::
	xcall push_xgsetF03C
	mov R12,R18
	mov R10,R16
	.dbline -1
	.dbline 423
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier, unsigned char MOB_out)
; {
	.dbline 424
;  unsigned char message_length = 0;
	clr R22
	.dbline 425
;  unsigned char i = 0;
	clr R20
	.dbline 427
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 428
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
	.dbline 430
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X61
	xjmp L188
X61:
X56:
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
	breq X62
	xjmp L188
X62:
X57:
	.dbline 430
	.dbline 432
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 433
; 	 ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 434
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 435
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x14,0
	.dbline 437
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
	.dbline 439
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
	.dbline 440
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
	.dbline 441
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
	.dbline 442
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
	.dbline 443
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
	.dbline 445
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
	.dbline 446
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
	.dbline 448
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 449
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L198
X58:
	.dbline 450
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L199
L198:
	.dbline 452
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L199:
	.dbline 454
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L203
L200:
	.dbline 454
	.dbline 455
; 	   	  WDR();
	wdr
	.dbline 456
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
	.dbline 457
; 		  }
L201:
	.dbline 454
	inc R20
L203:
	.dbline 454
	cpi R20,8
	brlo L200
X59:
	.dbline 458
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L208
L205:
	.dbline 458
	.dbline 459
; 	   	  WDR();
	wdr
	.dbline 460
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 461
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
	.dbline 462
; 		  }
L206:
	.dbline 458
	inc R20
L208:
	.dbline 458
	cp R20,R22
	brlo L205
X60:
	.dbline 464
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier, MOB_out);
	mov R18,R12
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 465
; 	 }
L188:
	.dbline -2
L186:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_out 12 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e getMessageCrc _getMessageCrc fI
;           temp -> R22
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R14,R15
;           data -> R12,R13
	.even
_getMessageCrc::
	xcall push_xgsetF0FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 488
; 	 
; 	 
; /* else{
;     if (receptions >= MAX_RECEPTIONS){
;   	 allow_tx = YES;
; 	 receptions = 0;
; 	 }
;     else
;      receptions++;*/
;   //}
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
; int getMessageCrc(char* data, int length, int crc)
; {
	.dbline 492
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L214
L211:
	.dbline 492
	.dbline 493
;  	 crc = updateCrc(data[ix], crc);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	clr R3
	movw R18,R10
	eor R18,R2
	eor R19,R3
	andi R19,0
	ldi R16,2
	ldi R17,0
	xcall empy16s
	movw R30,R16
	ldi R24,<_crcTable
	ldi R25,>_crcTable
	add R30,R24
	adc R31,R25
	lpm R2,Z+
	lpm R3,Z
	movw R24,R10
	mov R24,R25
	clr R25
	sbrc R24,7
	com R25
	andi R25,0
	movw R10,R24
	eor R10,R2
	eor R11,R3
	.dbline 494
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 495
; 	 }
L212:
	.dbline 492
	subi R20,255  ; offset = 1
	sbci R21,255
L214:
	.dbline 492
	cp R20,R14
	cpc R21,R15
	brlt L211
X63:
	.dbline 496
;  return crc;
	movw R16,R10
	.dbline -2
L210:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r temp 22 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 14 I
	.dbsym r data 12 pc
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 500
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 501
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 501
	clr R18
	xjmp L217
L216:
	.dbline 502
;  while (i < 2){   //RX MObs
	.dbline 503
;  	 WDR();
	wdr
	.dbline 505
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 507
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 509
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 516
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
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
	.dbline 517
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
	.dbline 518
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
	.dbline 519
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
	.dbline 520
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
	.dbline 523
; 	 //MOb_buffer[i].destination_address = mod_address;
; 	 //MOb_buffer[i].source_address = 0x11;
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 532
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 538
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 539
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 541
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 544
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 547
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 550
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 551
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 553
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 554
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 556
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 557
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 559
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L228
L225:
	.dbline 560
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L226:
	.dbline 559
	inc R18
L228:
	.dbline 559
	cpi R18,8
	brlo L225
X64:
	.dbline 561
;  	 i++;
	inc R16
	.dbline 562
; 	 }
L217:
	.dbline 502
	cpi R16,2
	brsh X72
	xjmp L216
X72:
X65:
	xjmp L230
L229:
	.dbline 565
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 566
;  	 WDR();
	wdr
	.dbline 568
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 570
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 572
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 579
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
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
	.dbline 580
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
	.dbline 581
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
	.dbline 582
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 583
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
	.dbline 584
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
	.dbline 587
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[i].flags << 3);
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
	.dbline 590
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[i].message_type;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 593
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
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
	.dbline 596
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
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
	.dbline 604
; 	  
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 //CANIDM2 = 0xFF;
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 605
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 606
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 607
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 609
; 	 
; 	 WDR();
	wdr
	.dbline 612
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 613
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 615
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 616
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 618
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 619
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 621
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L246
L243:
	.dbline 622
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L244:
	.dbline 621
	inc R18
L246:
	.dbline 621
	cpi R18,8
	brlo L243
X66:
	.dbline 623
;      i++;
	inc R16
	.dbline 624
;  	 }
L230:
	.dbline 565
	cpi R16,10
	brsh X73
	xjmp L229
X73:
X67:
	xjmp L248
L247:
	.dbline 627
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 628
;  	 WDR();
	wdr
	.dbline 630
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 632
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 634
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 641
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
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
	.dbline 642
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
	.dbline 643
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
	.dbline 644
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
	.dbline 645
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
	.dbline 646
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 656
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 666
; 	  	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  
; 	 
; 	 
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 669
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 670
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 672
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 675
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 678
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 679
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 681
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 682
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 684
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 685
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 687
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L259
L256:
	.dbline 688
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L257:
	.dbline 687
	inc R18
L259:
	.dbline 687
	cpi R18,8
	brlo L256
X68:
	.dbline 689
;      i++;
	inc R16
	.dbline 690
;  	 }
L248:
	.dbline 627
	cpi R16,14
	brsh X74
	xjmp L247
X74:
X69:
	xjmp L261
L260:
	.dbline 692
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 693
;  	 WDR();
	wdr
	.dbline 695
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 697
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 699
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 706
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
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
	.dbline 707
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
	.dbline 708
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
	.dbline 709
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
	.dbline 710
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
	.dbline 711
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 721
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 731
; 	  	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  
; 	 
; 	 
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 734
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 735
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 737
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 740
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 743
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 744
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 746
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 747
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 749
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 750
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 752
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L272
L269:
	.dbline 753
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L270:
	.dbline 752
	inc R18
L272:
	.dbline 752
	cpi R18,8
	brlo L269
X70:
	.dbline 754
;      i++;
	inc R16
	.dbline 755
;  	 }
L261:
	.dbline 692
	cpi R16,14
	brne X75
	xjmp L260
X75:
X71:
	.dbline -2
L215:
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
	.dbline 760
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 763
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 764
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 767
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 768
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 770
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 773
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 775
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 777
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 779
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 781
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 782
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 783
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline -2
L273:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbfunc e MultiFrameMessageTransmission _MultiFrameMessageTransmission fc
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
;   no_of_frames -> R12
;        MOB_out -> R10
; frames_transmitted -> R20
; message_buffer -> R18,R19
;    MessageTemp -> R16,R17
	.even
_MultiFrameMessageTransmission::
	xcall push_xgset303C
	ldd R20,y+6
	ldd R10,y+8
	.dbline -1
	.dbline 804
;  // CAN Timer Control Register
; // CANTCON = 0x00;
;  // CAN Timer Registers
; // CANTIMH = 0x00;
; // CANTIML = 0x00;
;  // CAN TTC Timer Registers
; // CANTTCH = 0x00;
; // CANTTCL = 0x00;
;  // CAN Transmit Error Counter Register
; // CANTEC = 0x00;
;  // CAN Receive Error Counter Register
; // CANREC = 0x00;*/
;    
;    
;       
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; 		 	  									char *message_buffer, unsigned char frames_transmitted,
; 												 unsigned char MOB_out)
; {
	.dbline 807
;  unsigned char no_of_frames;
;  
;  no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
	movw R30,R16
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,4
	movw R12,R24
	lsr R13
	ror R12
	lsr R13
	ror R12
	lsr R13
	ror R12
	.dbline 808
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R12
	brlo X78
	xjmp L275
X78:
X76:
	.dbline 808
	.dbline 809
;  	if (frames_transmitted == 0){
	tst R20
	breq X79
	xjmp L277
X79:
X77:
	.dbline 809
	.dbline 810
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 811
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 813
; 		// message_length
; 		MOb_buffer[MOB_out].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
	ldi R24,15
	mul R24,R10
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
	.dbline 814
; 		MOb_buffer[MOB_out].buffer[1] = (MessageTemp.length & 0x00FF);
	ldi R24,15
	mul R24,R10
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
	.dbline 816
; 		// message CRC
; 		MOb_buffer[MOB_out].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
	ldi R24,15
	mul R24,R10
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
	.dbline 817
; 		MOb_buffer[MOB_out].buffer[3] = (MessageTemp.CRC & 0x00FF);
	ldi R24,15
	mul R24,R10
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
	.dbline 819
; 		// return code
; 		MOb_buffer[MOB_out].buffer[4] = *(message_buffer+0);   //0x00
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	movw R26,R18
	ld R2,x
	std z+0,R2
	.dbline 820
; 		MOb_buffer[MOB_out].buffer[5] = *(message_buffer+1); //0x00
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	adiw R26,1
	ld R2,x
	std z+0,R2
	.dbline 821
; 		MOb_buffer[MOB_out].buffer[6] = *(message_buffer+2); //0x01
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	add R30,R24
	adc R31,R25
	movw R26,R18
	adiw R26,2
	ld R2,x
	std z+0,R2
	.dbline 822
; 		MOb_buffer[MOB_out].buffer[7] = *(message_buffer+3);   //13
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+7
	ldi R25,>_MOb_buffer+6+7
	add R30,R24
	adc R31,R25
	movw R26,R18
	adiw R26,3
	ld R2,x
	std z+0,R2
	.dbline 823
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 824
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 826
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 827
; 		}
	xjmp L276
L277:
	.dbline 828
; 	else{
	.dbline 829
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 830
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 832
; 
; 		MOb_buffer[MOB_out].buffer[0] = *(message_buffer+pointer_index+0); 
	ldi R24,15
	mul R24,R10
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
	.dbline 833
; 		MOb_buffer[MOB_out].buffer[1] = *(message_buffer+pointer_index+1);
	ldi R24,15
	mul R24,R10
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
	.dbline 834
; 		MOb_buffer[MOB_out].buffer[2] = *(message_buffer+pointer_index+2); 
	ldi R24,15
	mul R24,R10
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
	.dbline 835
; 		MOb_buffer[MOB_out].buffer[3] = *(message_buffer+pointer_index+3);
	ldi R24,15
	mul R24,R10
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
	.dbline 836
; 		MOb_buffer[MOB_out].buffer[4] = *(message_buffer+pointer_index+4);
	ldi R24,15
	mul R24,R10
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
	.dbline 837
; 		MOb_buffer[MOB_out].buffer[5] = *(message_buffer+pointer_index+5);
	ldi R24,15
	mul R24,R10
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
	.dbline 838
; 		MOb_buffer[MOB_out].buffer[6] = *(message_buffer+pointer_index+6);
	ldi R24,15
	mul R24,R10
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
	.dbline 839
; 		MOb_buffer[MOB_out].buffer[7] = *(message_buffer+pointer_index+7);
	ldi R24,15
	mul R24,R10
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
	.dbline 840
; 		frames_transmitted++;
	inc R20
	.dbline 842
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 844
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 845
; 		}
	.dbline 846
; 	}
	xjmp L276
L275:
	.dbline 848
; 	
;  else{
	.dbline 849
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 850
;    length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
	ldi R24,8
	mul R24,R20
	movw R24,R0
	sbiw R24,4
	movw R30,R16
	ldd R2,z+0
	ldd R3,z+1
	sub R2,R24
	sbc R3,R25
	sts _length,R2
	.dbline 852
; 	  
;    MOb_buffer[MOB_out].buffer[0] = *(message_buffer+pointer_index+0); 
	ldi R24,15
	mul R24,R10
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
	.dbline 853
;    MOb_buffer[MOB_out].buffer[1] = *(message_buffer+pointer_index+1);
	ldi R24,15
	mul R24,R10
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
	.dbline 854
;    MOb_buffer[MOB_out].buffer[2] = *(message_buffer+pointer_index+2); 
	ldi R24,15
	mul R24,R10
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
	.dbline 855
;    MOb_buffer[MOB_out].buffer[3] = *(message_buffer+pointer_index+3);
	ldi R24,15
	mul R24,R10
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
	.dbline 856
;    MOb_buffer[MOB_out].buffer[4] = *(message_buffer+pointer_index+4);
	ldi R24,15
	mul R24,R10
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
	.dbline 857
;    MOb_buffer[MOB_out].buffer[5] = *(message_buffer+pointer_index+5);
	ldi R24,15
	mul R24,R10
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
	.dbline 858
;    MOb_buffer[MOB_out].buffer[6] = *(message_buffer+pointer_index+6);
	ldi R24,15
	mul R24,R10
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
	.dbline 859
;    MOb_buffer[MOB_out].buffer[7] = *(message_buffer+pointer_index+7);
	ldi R24,15
	mul R24,R10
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
	.dbline 860
;    frames_transmitted = 0;
	clr R20
	.dbline 862
; 		
;    timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 863
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 864
;    }
L276:
	.dbline 866
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L274:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r no_of_frames 12 c
	.dbsym r MOB_out 10 c
	.dbsym r frames_transmitted 20 c
	.dbsym r message_buffer 18 pc
	.dbsym r MessageTemp 16 pS[.1]
	.dbend
	.dbfunc e CANTX _CANTX fV
;              j -> R12
; message_length -> R20
;              i -> R10
; MOB_identifier -> R16
	.even
_CANTX::
	xcall push_xgset303C
	.dbline -1
	.dbline 953
; }
; 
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
; {
	.dbline 954
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 955
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 955
	clr R12
	.dbline 957
;  
;  if (MOb_buffer[MOB_identifier].canbus_status == FREE){
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X84
	xjmp L325
X84:
X80:
	.dbline 957
	.dbline 958
;  	if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X85
	xjmp L328
X85:
X81:
	.dbline 958
	.dbline 959
;  	 WDR();
	wdr
	.dbline 961
; 	 
; 	 MOb_buffer[MOB_identifier].length = length;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	lds R2,_length
	std z+0,R2
	.dbline 962
; 	 MOb_buffer[MOB_identifier].flags = flags;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R2,_flags
	std z+0,R2
	.dbline 963
; 	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,_message_type_response
	std z+0,R2
	.dbline 964
; 	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_destination_address
	std z+0,R2
	.dbline 966
; 	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
; 	 MOb_buffer[MOB_identifier].source_address = mod_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 967
; 	 MOb_buffer[MOB_identifier].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 971
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 973
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L338
L335:
	.dbline 973
	.dbline 974
; 	   	  WDR();
	wdr
	.dbline 975
; 		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	ldi R24,15
	mul R24,R16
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
	.dbline 976
; 	  	  }
L336:
	.dbline 973
	inc R10
L338:
	.dbline 973
	lds R2,_length
	cp R10,R2
	brlo L335
X82:
	.dbline 979
; 	
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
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
	.dbline 982
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 985
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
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
	.dbline 988
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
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
	.dbline 993
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 994
; 	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	ldi R24,15
	mul R24,R16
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
	.dbline 996
; 	  
; 	  MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 998
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1000
; 	  
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L347
X83:
	.dbline 1000
	.dbline 1001
; 	  	 allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 1002
; 	  	 MOb_buffer[MOB_identifier].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1003
; 	  	 }
L347:
	.dbline 1004
; 	  }
L328:
	.dbline 1005
; 	}
L325:
	.dbline -2
L324:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r j 12 c
	.dbsym r message_length 20 c
	.dbsym r i 10 c
	.dbsym r MOB_identifier 16 c
	.dbend
	.dbfunc e CANTX_BUFFER_CHECK _CANTX_BUFFER_CHECK fV
; MOB_identifier -> R16
	.even
_CANTX_BUFFER_CHECK::
	.dbline -1
	.dbline 1009
; }
; 
; void CANTX_BUFFER_CHECK(unsigned char MOB_identifier)
; {
	.dbline 1010
;  if (MOb_buffer[MOB_identifier].canbus_status == TRANSMITTING){
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L351
X86:
	.dbline 1010
	.dbline 1014
; 	#ifdef DEBUG
; 	COM_ERROR_LED_ON;
; 	#endif
; 	CANPAGE = (MOB_identifier << 4) & 0xF0;
	mov R24,R16
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1015
; 	if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L354
X87:
	.dbline 1015
	.dbline 1019
; 	  #ifdef DEBUG
; 	  COM_ERROR_LED_OFF;
; 	  #endif
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 1020
; 	  MOb_buffer[MOB_identifier].canbus_status = FREE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+14
	ldi R25,>_MOb_buffer+14
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1021
; 	  }
L354:
	.dbline 1022
; 	}
L351:
	.dbline -2
L350:
	.dbline 0 ; func end
	ret
	.dbsym r MOB_identifier 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
;              i -> R20
	.even
_CAN_FUNCTIONS::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 1027
; }
; 
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1031
;  
;  unsigned char i;
;  
;  i = 0;
	clr R20
	xjmp L359
L358:
	.dbline 1032
;  while (i<NO_MOb_buffers){
	.dbline 1033
;    WDR();
	wdr
	.dbline 1034
;    CANTX_BUFFER_CHECK(i);
	mov R16,R20
	xcall _CANTX_BUFFER_CHECK
	.dbline 1035
;    }
L359:
	.dbline 1032
	cpi R20,15
	brlo L358
X88:
	.dbline 1037
; 	   
;  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 1038
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 1040
; 		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L361
X89:
	.dbline 1040
	xjmp L364
L363:
	.dbline 1042
; 	while(1)
; 	 NOP();
	nop
L364:
	.dbline 1041
	xjmp L363
L361:
	.dbline -2
L357:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\CAN_1.c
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
_mob_out_temp::
	.blkb 1
	.dbsym e mob_out_temp _mob_out_temp c
_canbus_status_page_hold::
	.blkb 1
	.dbsym e canbus_status_page_hold _canbus_status_page_hold c
_message_test_buffer::
	.blkb 100
	.dbsym e message_test_buffer _message_test_buffer A[100:100]c
_mob_temp::
	.blkb 1
	.dbsym e mob_temp _mob_temp c
_frame_count::
	.blkb 1
	.dbsym e frame_count _frame_count c
_flags::
	.blkb 1
	.dbsym e flags _flags c
_length::
	.blkb 1
	.dbsym e length _length c
_message_type_response::
	.blkb 1
	.dbsym e message_type_response _message_type_response c
_message_type::
	.blkb 1
	.dbsym e message_type _message_type c
_destination_address::
	.blkb 1
	.dbsym e destination_address _destination_address c
; 	}
; }
; 			
; 	
