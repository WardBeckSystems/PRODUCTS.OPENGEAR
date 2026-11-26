	.module CAN.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e allow_tx _allow_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e command_response _command_response c
_initial_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e initial_start _initial_start c
_time_elasped::
	.blkb 4
	.area idata
	.word 5000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 5000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e message_index _message_index c
_canbus_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e canbus_status _canbus_status c
_reboot_device::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e reboot_device _reboot_device c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e pointer_index _pointer_index c
_interrupt_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e interrupt_counter _interrupt_counter i
_dashboard_initializing::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbsym e dashboard_initializing _dashboard_initializing c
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
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbfunc e timer0_init _timer0_init fV
	.even
_timer0_init::
	.dbline -1
	.dbline 107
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
; unsigned int  interrupt_counter = 0;
; unsigned char dashboard_initializing = YES;
; 							
; extern unsigned char mod_address;
; 
; CanBuffer MOb_buffer[NO_MOb_buffers];
; extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; 
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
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
; void CANTX_BUFFER_CHECK(void);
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
; /*******************************************************/
; //TIMER0 initialize - prescale:64
; // WGM: Normal
; // desired value: 1mSec
; // actual value: 1.000mSec (0.0%)
; void timer0_init(void)
; {
	.dbline 108
;  TCCR0A = 0x00; //stop
	clr R2
	out 0x24,R2
	.dbline 109
;  ASSR  = 0x00; //set async mode
	sts 182,R2
	.dbline 110
;  TCNT0 = 0x83; //set count
	ldi R24,131
	out 0x26,R24
	.dbline 111
;  OCR0  = 0x19;
	ldi R24,25
	out 0x27,R24
	.dbline 112
;  TCCR0A = 0x03; //start timer
	ldi R24,3
	out 0x24,R24
	.dbline 113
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
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbfunc e timer0_ovf_isr _timer0_ovf_isr fV
	.even
_timer0_ovf_isr::
	st -y,R2
	st -y,R3
	st -y,R24
	st -y,R25
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 121
; }
; #define ONE_SECOND		 1000
; #define THREE_SECONDS	 3000
; #define TEN_SECONDS		 10000
; /********************************************************/
; #pragma interrupt_handler timer0_ovf_isr:iv_TIMER0_OVF
; void timer0_ovf_isr(void)
; {
	.dbline 123
;  // if 1sec worth interrupt occur dashboard has finished initialization process
;  if (interrupt_counter = TEN_SECONDS){
	ldi R24,10000
	ldi R25,39
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
	cpi R24,0
	cpc R24,R25
	breq L5
X0:
	.dbline 123
	.dbline 124
;  	dashboard_initializing = NO;
	clr R2
	sts _dashboard_initializing,R2
	.dbline 125
; 	interrupt_counter = 0;
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 126
; 	}
	xjmp L6
L5:
	.dbline 128
;  else
;  	interrupt_counter++;
	lds R24,_interrupt_counter
	lds R25,_interrupt_counter+1
	adiw R24,1
	sts _interrupt_counter+1,R25
	sts _interrupt_counter,R24
L6:
	.dbline 130
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
	ldi R24,131
	out 0x26,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R25,y+
	ld R24,y+
	ld R3,y+
	ld R2,y+
	reti
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _can_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
	.dbfunc e can_rx_isr _can_rx_isr fV
	.even
_can_rx_isr::
	xcall push_lset
	.dbline -1
	.dbline 137
; }
; 
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 138
;  interrupt_counter = 0;
	clr R2
	clr R3
	sts _interrupt_counter+1,R3
	sts _interrupt_counter,R2
	.dbline 139
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L8
X1:
	.dbline 139
	.dbline 140
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 141
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	sts 238,R2
	.dbline 142
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 143
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 144
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 145
; 	}
	xjmp L9
L8:
	.dbline 146
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L10
X2:
	.dbline 146
	.dbline 147
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 148
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 149
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 150
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 151
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 152
; 	}
	xjmp L11
L10:
	.dbline 153
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L12
X3:
	.dbline 153
	.dbline 154
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 155
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 156
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 157
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 158
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 159
; 	}
	xjmp L13
L12:
	.dbline 160
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L14
X4:
	.dbline 160
	.dbline 161
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 162
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 163
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 164
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 165
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 166
; 	}
	xjmp L15
L14:
	.dbline 167
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L16
X5:
	.dbline 167
	.dbline 168
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 169
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 170
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 171
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 172
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 173
; 	}
	xjmp L17
L16:
	.dbline 181
; /* else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
;  	CANPAGE = (0x09 << 4);		// select MOb9
; 	CANSTMOB = 0x00;   			// reset MOb9 status
; 	CANRX(9);
; 	CANCDMOB = 0x88;			// reception enable
; 	CANTX(9);
; 	}*/
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L18
X6:
	.dbline 181
	.dbline 182
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 183
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 184
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 185
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 187
; 	//CANTX(9);
; 	}
	xjmp L19
L18:
	.dbline 188
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L20
X7:
	.dbline 188
	.dbline 189
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 190
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 191
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 192
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 194
; 	//CANTX(9);
; 	}
	xjmp L21
L20:
	.dbline 195
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L22
X8:
	.dbline 195
	.dbline 196
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 197
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 198
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 199
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 201
; 	//CANTX(9);
; 	}
	xjmp L23
L22:
	.dbline 202
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L24
X9:
	.dbline 202
	.dbline 203
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 204
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 205
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 206
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 208
; 	//CANTX(9);
; 	}
	xjmp L25
L24:
	.dbline 209
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L26
X10:
	.dbline 209
	.dbline 210
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 211
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 212
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 213
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 215
; 	//CANTX(9);
; 	}
	xjmp L27
L26:
	.dbline 216
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L28
X11:
	.dbline 216
	.dbline 217
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 218
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 219
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 220
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 222
; 	//CANTX(9);
; 	}
	xjmp L29
L28:
	.dbline 223
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L30
X12:
	.dbline 223
	.dbline 224
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 225
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 226
; 	CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 227
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 228
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 229
; 	}
	xjmp L31
L30:
	.dbline 230
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L32
X13:
	.dbline 230
	.dbline 231
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 232
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 233
; 	CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 234
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 235
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 236
; 	}
	xjmp L33
L32:
	.dbline 237
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L34
X14:
	.dbline 237
	.dbline 238
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 239
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 240
; 	CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 241
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 242
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 243
; 	}
L34:
L33:
L31:
L29:
L27:
L25:
L23:
L21:
L19:
L17:
L15:
L13:
L11:
L9:
	.dbline -2
L7:
	.dbline 0 ; func end
	xcall pop_lset
	reti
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
	.dbline 248
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 249
;  unsigned char message_length = 0;
	clr R22
	.dbline 250
;  unsigned char i = 0;
	clr R20
	.dbline 252
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 253
;  MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 255
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X20
	xjmp L38
X20:
X15:
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_mod_address
	cp R2,R3
	breq X21
	xjmp L38
X21:
X16:
	.dbline 255
	.dbline 257
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 258
; 	 ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 259
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 260
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x14,0
	.dbline 262
; 		 
; 	 MOb_buffer[MOB_identifier].length = message_length;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R22
	.dbline 264
; 	  
;   	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
	ldi R24,14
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
	.dbline 265
;   	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,241
	std z+0,R2
	.dbline 266
;   	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 267
;   	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	ldi R24,14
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
	.dbline 268
; 	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	ldi R24,14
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
	.dbline 270
; 	 	 
; 	 destination_address = MOb_buffer[MOB_identifier].source_address;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _destination_address,R2
	.dbline 271
; 	 message_type = MOb_buffer[MOB_identifier].message_type;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _message_type,R2
	.dbline 273
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 274
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L48
X17:
	.dbline 275
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L49
L48:
	.dbline 277
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L49:
	.dbline 279
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L53
L50:
	.dbline 279
	.dbline 280
; 	   	  WDR();
	wdr
	.dbline 281
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,14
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
	.dbline 282
; 		  }
L51:
	.dbline 279
	inc R20
L53:
	.dbline 279
	cpi R20,8
	brlo L50
X18:
	.dbline 283
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L58
L55:
	.dbline 283
	.dbline 284
; 	   	  WDR();
	wdr
	.dbline 285
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 286
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,14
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
	.dbline 287
; 		  }
L56:
	.dbline 283
	inc R20
L58:
	.dbline 283
	cp R20,R22
	brlo L55
X19:
	.dbline 289
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 290
; 	 }
L38:
	.dbline -2
L36:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r message_length 22 c
	.dbsym r i 20 c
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
	.dbline 313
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
	.dbline 317
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L64
L61:
	.dbline 317
	.dbline 318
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
	.dbline 319
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 320
; 	 }
L62:
	.dbline 317
	subi R20,255  ; offset = 1
	sbci R21,255
L64:
	.dbline 317
	cp R20,R14
	cpc R21,R15
	brlt L61
X22:
	.dbline 321
;  return crc;
	movw R16,R10
	.dbline -2
L60:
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
	.dbline 325
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 326
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 326
	clr R18
	xjmp L67
L66:
	.dbline 327
;  while (i < 2){   //RX MObs
	.dbline 328
;  	 WDR();
	wdr
	.dbline 330
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 332
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 334
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 341
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 342
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 343
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 344
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 345
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 348
; 	 //MOb_buffer[i].destination_address = mod_address;
; 	 //MOb_buffer[i].source_address = 0x11;
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 357
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 363
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 364
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 366
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 369
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 372
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 375
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 376
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 378
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 379
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 381
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 382
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 384
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L78
L75:
	.dbline 385
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L76:
	.dbline 384
	inc R18
L78:
	.dbline 384
	cpi R18,8
	brlo L75
X23:
	.dbline 386
;  	 i++;
	inc R16
	.dbline 387
; 	 }
L67:
	.dbline 327
	cpi R16,2
	brsh X31
	xjmp L66
X31:
X24:
	xjmp L80
L79:
	.dbline 390
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 391
;  	 WDR();
	wdr
	.dbline 393
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 395
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 397
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 404
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 405
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 406
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 407
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 408
; 	 MOb_buffer[i].source_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 409
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 412
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[i].flags << 3);
	ldi R24,14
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
	.dbline 415
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[i].message_type;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 418
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	ldi R24,14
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
	.dbline 421
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	ldi R24,14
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
	.dbline 429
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
	.dbline 430
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 431
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 432
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 434
; 	 
; 	 WDR();
	wdr
	.dbline 437
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 438
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 440
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 441
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 443
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 444
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 446
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L96
L93:
	.dbline 447
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L94:
	.dbline 446
	inc R18
L96:
	.dbline 446
	cpi R18,8
	brlo L93
X25:
	.dbline 448
;      i++;
	inc R16
	.dbline 449
;  	 }
L80:
	.dbline 390
	cpi R16,10
	brsh X32
	xjmp L79
X32:
X26:
	xjmp L98
L97:
	.dbline 452
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 453
;  	 WDR();
	wdr
	.dbline 455
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 457
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 459
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 466
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 467
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 468
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 469
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 470
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 471
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 481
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
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 491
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
	.dbline 494
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 495
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 497
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 500
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 503
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 504
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 506
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 507
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 509
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 510
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 512
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L109
L106:
	.dbline 513
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L107:
	.dbline 512
	inc R18
L109:
	.dbline 512
	cpi R18,8
	brlo L106
X27:
	.dbline 514
;      i++;
	inc R16
	.dbline 515
;  	 }
L98:
	.dbline 452
	cpi R16,14
	brsh X33
	xjmp L97
X33:
X28:
	xjmp L111
L110:
	.dbline 517
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 518
;  	 WDR();
	wdr
	.dbline 520
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 522
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 524
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 531
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 532
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 533
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 534
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 535
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 536
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 546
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
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 556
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
	.dbline 559
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 560
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 562
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 565
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 568
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 569
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 571
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 572
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 574
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 575
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 577
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L122
L119:
	.dbline 578
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L120:
	.dbline 577
	inc R18
L122:
	.dbline 577
	cpi R18,8
	brlo L119
X29:
	.dbline 579
;      i++;
	inc R16
	.dbline 580
;  	 }
L111:
	.dbline 517
	cpi R16,14
	brne X34
	xjmp L110
X34:
X30:
	.dbline -2
L65:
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
	.dbline 585
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 588
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 589
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 592
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 593
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 595
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 598
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 600
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 602
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 604
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 606
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 607
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 608
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 622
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
;    timer0_init();
	xcall _timer0_init
	.dbline -2
L123:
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
	.dbline 628
;       
; }
; /**************************************************************/
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; 		 	  									char *message_buffer, unsigned char frames_transmitted)
; {
	.dbline 631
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
	.dbline 632
;  if (frames_transmitted < (no_of_frames)){
	cp R20,R10
	brlo X37
	xjmp L125
X37:
X35:
	.dbline 632
	.dbline 633
;  	if (frames_transmitted == 0){
	tst R20
	breq X38
	xjmp L127
X38:
X36:
	.dbline 633
	.dbline 634
; 	   	flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 635
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 637
; 		// message_length
; 		MOb_buffer[9].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	mov R24,R25
	clr R25
	sts _MOb_buffer+126+6,R24
	.dbline 638
; 		MOb_buffer[9].buffer[1] = (MessageTemp.length & 0x00FF);
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 640
; 		// message CRC
; 		MOb_buffer[9].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
	ldd R24,z+2
	ldd R25,z+3
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 641
; 		MOb_buffer[9].buffer[3] = (MessageTemp.CRC & 0x00FF);
	ldd R24,z+2
	ldd R25,z+3
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 643
; 		// return code
; 		MOb_buffer[9].buffer[4] = *(message_buffer+0);   //0x00
	movw R30,R18
	ldd R2,z+0
	sts _MOb_buffer+126+6+4,R2
	.dbline 644
; 		MOb_buffer[9].buffer[5] = *(message_buffer+1); //0x00
	ldd R2,z+1
	sts _MOb_buffer+126+6+5,R2
	.dbline 645
; 		MOb_buffer[9].buffer[6] = *(message_buffer+2); //0x01
	ldd R2,z+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 646
; 		MOb_buffer[9].buffer[7] = *(message_buffer+3);   //13
	ldd R2,z+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 647
; 		frames_transmitted = 1;
	ldi R20,1
	.dbline 648
; 		pointer_index = 4;
	ldi R24,4
	sts _pointer_index,R24
	.dbline 650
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
	.dbline 651
; 		}
	xjmp L126
L127:
	.dbline 652
; 	else{
	.dbline 653
; 	   	flags = 0; 
	clr R2
	sts _flags,R2
	.dbline 654
; 		length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 656
; 
; 		MOb_buffer[9].buffer[0] = *(message_buffer+pointer_index+0); 
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+0
	sts _MOb_buffer+126+6,R2
	.dbline 657
; 		MOb_buffer[9].buffer[1] = *(message_buffer+pointer_index+1);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+1
	sts _MOb_buffer+126+6+1,R2
	.dbline 658
; 		MOb_buffer[9].buffer[2] = *(message_buffer+pointer_index+2); 
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+2
	sts _MOb_buffer+126+6+2,R2
	.dbline 659
; 		MOb_buffer[9].buffer[3] = *(message_buffer+pointer_index+3);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+3
	sts _MOb_buffer+126+6+3,R2
	.dbline 660
; 		MOb_buffer[9].buffer[4] = *(message_buffer+pointer_index+4);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+4
	sts _MOb_buffer+126+6+4,R2
	.dbline 661
; 		MOb_buffer[9].buffer[5] = *(message_buffer+pointer_index+5);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+5
	sts _MOb_buffer+126+6+5,R2
	.dbline 662
; 		MOb_buffer[9].buffer[6] = *(message_buffer+pointer_index+6);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+6
	sts _MOb_buffer+126+6+6,R2
	.dbline 663
; 		MOb_buffer[9].buffer[7] = *(message_buffer+pointer_index+7);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+7
	sts _MOb_buffer+126+6+7,R2
	.dbline 664
; 		frames_transmitted++;
	inc R20
	.dbline 666
; 		
; 		pointer_index = pointer_index + 8;
	lds R24,_pointer_index
	subi R24,248    ; addi 8
	sts _pointer_index,R24
	.dbline 668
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
	.dbline 669
; 		}
	.dbline 670
; 	}
	xjmp L126
L125:
	.dbline 672
; 	
;  else{
	.dbline 673
;    flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 674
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
	.dbline 676
; 	  
;    MOb_buffer[9].buffer[0] = *(message_buffer+pointer_index+0); 
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+0
	sts _MOb_buffer+126+6,R2
	.dbline 677
;    MOb_buffer[9].buffer[1] = *(message_buffer+pointer_index+1);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+1
	sts _MOb_buffer+126+6+1,R2
	.dbline 678
;    MOb_buffer[9].buffer[2] = *(message_buffer+pointer_index+2); 
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+2
	sts _MOb_buffer+126+6+2,R2
	.dbline 679
;    MOb_buffer[9].buffer[3] = *(message_buffer+pointer_index+3);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+3
	sts _MOb_buffer+126+6+3,R2
	.dbline 680
;    MOb_buffer[9].buffer[4] = *(message_buffer+pointer_index+4);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+4
	sts _MOb_buffer+126+6+4,R2
	.dbline 681
;    MOb_buffer[9].buffer[5] = *(message_buffer+pointer_index+5);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+5
	sts _MOb_buffer+126+6+5,R2
	.dbline 682
;    MOb_buffer[9].buffer[6] = *(message_buffer+pointer_index+6);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+6
	sts _MOb_buffer+126+6+6,R2
	.dbline 683
;    MOb_buffer[9].buffer[7] = *(message_buffer+pointer_index+7);
	lds R30,_pointer_index
	clr R31
	add R30,R18
	adc R31,R19
	ldd R2,z+7
	sts _MOb_buffer+126+6+7,R2
	.dbline 684
;    frames_transmitted = 0;
	clr R20
	.dbline 686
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
	.dbline 687
;    pointer_index = 0;
	clr R2
	sts _pointer_index,R2
	.dbline 688
;    }
L126:
	.dbline 690
; 	  
;   return frames_transmitted;
	mov R16,R20
	.dbline -2
L124:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r no_of_frames 10 c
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
	.dbline 777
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
	.dbline 778
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 779
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 779
	clr R12
	.dbline 781
;  
;  if (canbus_status == FREE){
	lds R2,_canbus_status
	tst R2
	breq X43
	xjmp L199
X43:
X39:
	.dbline 781
	.dbline 782
;  	if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X44
	xjmp L201
X44:
X40:
	.dbline 782
	.dbline 783
;  	 WDR();
	wdr
	.dbline 785
; 	 
; 	 MOb_buffer[MOB_identifier].length = length;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	lds R2,_length
	std z+0,R2
	.dbline 786
; 	 MOb_buffer[MOB_identifier].flags = flags;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R2,_flags
	std z+0,R2
	.dbline 787
; 	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,_message_type_response
	std z+0,R2
	.dbline 788
; 	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_destination_address
	std z+0,R2
	.dbline 790
; 	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
; 	 MOb_buffer[MOB_identifier].source_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 791
; 	 MOb_buffer[MOB_identifier].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 795
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 797
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L211
L208:
	.dbline 797
	.dbline 798
; 	   	  WDR();
	wdr
	.dbline 799
; 		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	ldi R24,14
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
	.dbline 800
; 	  	  }
L209:
	.dbline 797
	inc R10
L211:
	.dbline 797
	lds R2,_length
	cp R10,R2
	brlo L208
X41:
	.dbline 803
; 	
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	ldi R24,14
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
	.dbline 806
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 809
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	ldi R24,14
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
	.dbline 812
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	ldi R24,14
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
	.dbline 817
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 818
; 	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	ldi R24,14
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
	.dbline 820
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 822
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 824
; 	  
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L219
X42:
	.dbline 824
	.dbline 825
; 	  	 allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 826
; 	  	 canbus_status = FREE;
	sts _canbus_status,R2
	.dbline 827
; 	  	 }
L219:
	.dbline 828
; 	  }
L201:
	.dbline 829
; 	}
L199:
	.dbline -2
L198:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r j 12 c
	.dbsym r message_length 20 c
	.dbsym r i 10 c
	.dbsym r MOB_identifier 16 c
	.dbend
	.dbfunc e CANTX_BUFFER_CHECK _CANTX_BUFFER_CHECK fV
	.even
_CANTX_BUFFER_CHECK::
	.dbline -1
	.dbline 833
; }
; 
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 834
;  if (canbus_status == TRANSMITTING){
	lds R24,_canbus_status
	cpi R24,1
	brne L222
X45:
	.dbline 834
	.dbline 838
; 	#ifdef DEBUG
; 	COM_ERROR_LED_ON;
; 	#endif
; 	CANPAGE = canbus_status_page_hold & 0xF0;
	lds R24,_canbus_status_page_hold
	andi R24,240
	sts 237,R24
	.dbline 839
; 	if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L224
X46:
	.dbline 839
	.dbline 843
; 	  #ifdef DEBUG
; 	  COM_ERROR_LED_OFF;
; 	  #endif
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 844
; 	  canbus_status = FREE;
	sts _canbus_status,R2
	.dbline 845
; 	  }
L224:
	.dbline 846
; 	}
L222:
	.dbline -2
L221:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 851
; }
; 
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 852
;  CANTX_BUFFER_CHECK();
	xcall _CANTX_BUFFER_CHECK
	.dbline 853
;  CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 854
;  PARAMETER_UPDATE();
	xcall _PARAMETER_UPDATE
	.dbline 856
; 		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L227
X47:
	.dbline 856
	xjmp L230
L229:
	.dbline 858
; 	while(1)
; 	 NOP();
	nop
L230:
	.dbline 857
	xjmp L229
L227:
	.dbline -2
L226:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\CAN.c
_MOb_buffer::
	.blkb 210
	.dbstruct 0 14 .2
	.dbfield 0 length c
	.dbfield 1 destination_address c
	.dbfield 2 source_address c
	.dbfield 3 priority c
	.dbfield 4 flags c
	.dbfield 5 message_type c
	.dbfield 6 buffer A[8:8]c
	.dbend
	.dbsym e MOb_buffer _MOb_buffer A[210:15]S[.2]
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
