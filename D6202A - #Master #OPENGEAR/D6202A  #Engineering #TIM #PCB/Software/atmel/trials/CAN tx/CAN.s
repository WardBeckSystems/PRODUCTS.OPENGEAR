	.module CAN.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
_CAN_FRAME_ID_LOW::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
	.dbsym e CAN_FRAME_ID_LOW _CAN_FRAME_ID_LOW i
_CAN_FRAME_ID_HIGH::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
	.dbsym e CAN_FRAME_ID_HIGH _CAN_FRAME_ID_HIGH i
_allow_tx::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
	.dbsym e allow_tx _allow_tx c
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
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
	.dbfunc e can_rx_isr _can_rx_isr fV
	.even
_can_rx_isr::
	xcall push_lset
	.dbline -1
	.dbline 97
; // CAN.C
; 
; //this is for CAN TX testing
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "D6201A.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; 
; #define  NO_MOb_buffers		15
; #define  NO_TX_MObs			8
; #define  BUFFER_SIZE		8
; 
; ///////////////////////////////////////////////////////////
; 
; unsigned int CAN_FRAME_ID_LOW = 0, CAN_FRAME_ID_HIGH = 0;
; extern unsigned char mod_address;
; unsigned char allow_tx = YES;
; 
; typedef struct {
; 		unsigned char length;
; 		//unsigned char idtag1;
; 		//unsigned char idtag2;
; 		//unsigned char idtag3;
; 		//unsigned char idtag4;
; 		unsigned char destination_address;
; 		unsigned char source_address;
; 		unsigned char priority;
; 		unsigned char flags;
; 		unsigned char message_type;
; 		unsigned char buffer[BUFFER_SIZE];
; 		} CanBuffer;
; CanBuffer MOb_buffer[NO_MOb_buffers];
; 		
; #define INTERRUPT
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
; int getMessageCrc(char* data, int length, int crc);
; void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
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
; /** Compute the CRC for a byte - private inline version */
; #define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
; 
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 98
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L3
X0:
	.dbline 98
	.dbline 99
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 100
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 101
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 102
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 103
; 	}
	xjmp L4
L3:
	.dbline 104
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L5
X1:
	.dbline 104
	.dbline 105
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 106
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 107
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 108
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 109
; 	}
	xjmp L6
L5:
	.dbline 110
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L7
X2:
	.dbline 110
	.dbline 111
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 112
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 113
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 114
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 115
; 	}
	xjmp L8
L7:
	.dbline 116
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L9
X3:
	.dbline 116
	.dbline 117
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 118
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 119
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 120
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 121
; 	}
	xjmp L10
L9:
	.dbline 122
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L11
X4:
	.dbline 122
	.dbline 123
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 124
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 125
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 126
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 127
; 	}
	xjmp L12
L11:
	.dbline 128
;  else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L13
X5:
	.dbline 128
	.dbline 129
;  	CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 130
; 	CANSTMOB = 0x00;   			// reset MOb9 status
	clr R2
	sts 238,R2
	.dbline 131
; 	CANRX(9);
	ldi R16,9
	xcall _CANRX
	.dbline 132
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 133
; 	}
	xjmp L14
L13:
	.dbline 134
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L15
X6:
	.dbline 134
	.dbline 135
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 136
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 137
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 138
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 139
; 	}
	xjmp L16
L15:
	.dbline 140
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L17
X7:
	.dbline 140
	.dbline 141
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 142
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 143
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 144
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 145
; 	}
	xjmp L18
L17:
	.dbline 146
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L19
X8:
	.dbline 146
	.dbline 147
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 148
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 149
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 150
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 151
; 	}
	xjmp L20
L19:
	.dbline 152
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L21
X9:
	.dbline 152
	.dbline 153
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 154
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 155
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 156
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 157
; 	}
	xjmp L22
L21:
	.dbline 158
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L23
X10:
	.dbline 158
	.dbline 159
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 160
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 161
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 162
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 163
; 	}
	xjmp L24
L23:
	.dbline 164
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L25
X11:
	.dbline 164
	.dbline 165
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 166
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 167
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 168
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 169
; 	}
	xjmp L26
L25:
	.dbline 170
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L27
X12:
	.dbline 170
	.dbline 171
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 172
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 173
; 	CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 174
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 175
; 	}
	xjmp L28
L27:
	.dbline 176
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L29
X13:
	.dbline 176
	.dbline 177
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 178
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 179
; 	CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 180
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 181
; 	}
	xjmp L30
L29:
	.dbline 182
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L31
X14:
	.dbline 182
	.dbline 183
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 184
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 185
; 	CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 186
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 187
; 	}
L31:
L30:
L28:
L26:
L24:
L22:
L20:
L18:
L16:
L14:
L12:
L10:
L8:
L6:
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	xcall pop_lset
	reti
	.dbend
	.dbfunc e CANRX _CANRX fV
; message_length -> R22
;              i -> R20
; MOB_identifier -> R16
	.even
_CANRX::
	xcall push_xgsetF000
	.dbline -1
	.dbline 191
; }
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 192
;  unsigned char message_length = 0;
	clr R22
	.dbline 193
;  unsigned char i = 0;
	clr R20
	.dbline 195
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 196
;  if (message_length != 0){
	brne X18
	xjmp L34
X18:
X15:
	.dbline 196
	.dbline 197
;   	 MOb_buffer[MOB_identifier].length = message_length;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R22
	.dbline 199
; 	  
;   	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
	ldi R24,14
	mul R24,R16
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
	.dbline 200
;   	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,241
	std z+0,R2
	.dbline 201
;   	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 202
;   	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	ldi R24,14
	mul R24,R16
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
	.dbline 203
; 	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	ldi R24,14
	mul R24,R16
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
	.dbline 205
; 		  
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	xjmp L44
L41:
	.dbline 205
	.dbline 206
; 	   	  WDR();
	wdr
	.dbline 207
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,14
	mul R24,R16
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
	.dbline 208
; 		  }
L42:
	.dbline 205
	inc R20
L44:
	.dbline 205
	cpi R20,8
	brlo L41
X16:
	.dbline 209
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L49
L46:
	.dbline 209
	.dbline 210
; 	   	  WDR();
	wdr
	.dbline 211
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 212
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,14
	mul R24,R16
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
	.dbline 213
; 		  }
L47:
	.dbline 209
	inc R20
L49:
	.dbline 209
	cp R20,R22
	brlo L46
X17:
	.dbline 214
; 	 }
L34:
	.dbline -2
L33:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 16 c
	.dbend
	.dbfunc e getMessageCrc _getMessageCrc fI
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R12,R13
;           data -> R14,R15
	.even
_getMessageCrc::
	xcall push_xgset30FC
	movw R12,R18
	movw R14,R16
	ldd R10,y+8
	ldd R11,y+9
	.dbline -1
	.dbline 227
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
	.dbline 229
;  int ix;
;  for (ix = 0; ix < length; ix++)
	clr R20
	clr R21
	xjmp L55
L52:
	.dbline 230
;  	 crc = updateCrc(data[ix], crc);
	movw R30,R20
	add R30,R14
	adc R31,R15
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
L53:
	.dbline 229
	subi R20,255  ; offset = 1
	sbci R21,255
L55:
	.dbline 229
	cp R20,R12
	cpc R21,R13
	brlt L52
X19:
	.dbline 231
;  return crc;
	movw R16,R10
	.dbline -2
L51:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 12 I
	.dbsym r data 14 pc
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 235
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 236
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 236
	clr R18
	xjmp L58
L57:
	.dbline 237
;  while (i < NO_TX_MObs){   //RX MObs
	.dbline 238
;  	 WDR();
	wdr
	.dbline 240
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 242
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 244
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;  // rx mobs
	ldi R24,150
	sts 239,R24
	.dbline 246
; 	 // CAN Identifier Tag Registers
;  	 CANIDT4 = 0x00;
	sts 240,R2
	.dbline 247
;  	 CANIDT3 = 0x00;
	sts 241,R2
	.dbline 248
;  	 CANIDT2 = 0x00;
	sts 242,R2
	.dbline 249
;  	 CANIDT1 = 0x00;
	sts 243,R2
	.dbline 251
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	sts 244,R2
	.dbline 252
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 253
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 254
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 256
; 	 
; 	 WDR();
	wdr
	.dbline 259
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 260
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 262
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 263
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 265
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 266
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 268
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L63
L60:
	.dbline 269
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L61:
	.dbline 268
	inc R18
L63:
	.dbline 268
	cpi R18,8
	brlo L60
X20:
	.dbline 270
;  	 i++;
	inc R16
	.dbline 271
; 	 }
L58:
	.dbline 237
	cpi R16,8
	brlo L57
X21:
	xjmp L65
L64:
	.dbline 273
; 
;  while (i < (NO_MOb_buffers-1)){  //TX MObs
	.dbline 274
;  	 WDR();
	wdr
	.dbline 276
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 278
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 280
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x16;  //tx mobs
	ldi R24,22
	sts 239,R24
	.dbline 282
; 	 // CAN Identifier Tag Registers
;  	 CANIDT4 = 0x00;
	sts 240,R2
	.dbline 283
;  	 CANIDT3 = 0x00;
	sts 241,R2
	.dbline 284
;  	 CANIDT2 = 0x00;
	sts 242,R2
	.dbline 285
;  	 CANIDT1 = 0x00;
	sts 243,R2
	.dbline 287
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	sts 244,R2
	.dbline 288
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 289
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 290
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 292
; 	 
; 	 WDR();
	wdr
	.dbline 295
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 296
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 298
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 299
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 301
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 302
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 304
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L70
L67:
	.dbline 305
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L68:
	.dbline 304
	inc R18
L70:
	.dbline 304
	cpi R18,8
	brlo L67
X22:
	.dbline 306
;      i++;
	inc R16
	.dbline 307
;  	 }
L65:
	.dbline 273
	cpi R16,14
	brlo L64
X23:
	.dbline 309
; 
;  if (i == (NO_MOb_buffers-1)){   //RX MObs
	cpi R16,14
	brne L71
X24:
	.dbline 309
	.dbline 310
;  	 WDR();
	wdr
	.dbline 312
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 314
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 316
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;  // rx mobs
	ldi R24,150
	sts 239,R24
	.dbline 318
; 	 // CAN Identifier Tag Registers
;  	 CANIDT4 = 0x00;
	sts 240,R2
	.dbline 319
;  	 CANIDT3 = 0x00;
	sts 241,R2
	.dbline 320
;  	 CANIDT2 = 0x00;
	sts 242,R2
	.dbline 321
;  	 CANIDT1 = 0x00;
	sts 243,R2
	.dbline 323
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	sts 244,R2
	.dbline 324
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 325
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 326
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 328
; 	 
; 	 WDR();
	wdr
	.dbline 331
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 332
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 334
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 335
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 337
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 338
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 340
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L76
L73:
	.dbline 341
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L74:
	.dbline 340
	inc R18
L76:
	.dbline 340
	cpi R18,8
	brlo L73
X25:
	.dbline 342
;  	 i++;
	inc R16
	.dbline 343
; 	 }
L71:
	.dbline -2
L56:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CANinit _CANinit fV
	.even
_CANinit::
	.dbline -1
	.dbline 348
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 350
;  
;  CANreset();
	xcall _CANreset
	.dbline 351
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 354
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 355
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 360
;  // CAN Highest Priority MOb Register
; // CANHPMOB = 0x00;
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 362
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 364
;   // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 365
;  CANBT2 = 0x04;
	sts 227,R24
	.dbline 366
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 368
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 370
;  // CAN General Interrupt Enable Register
;  CANGIE = 0x90; 	//pg 253
	ldi R24,144
	sts 219,R24
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CAN_FRAME_ID_SETUP _CAN_FRAME_ID_SETUP fV
;   message_type -> R10
;    destination -> R12
	.even
_CAN_FRAME_ID_SETUP::
	xcall push_xgset003C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 446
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
; }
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
; 	   	  NOP();
; 	   	  }
; 	   else{
; 	   	  message_length = (CANCDMOB & 0x0F);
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
; /**********************************************************
; Priority b15,b14 of CAN_HIGH
; Version b13,b12 of CAN_HIGH =0
; Source Add b11-b6 of CAN_HIGH
; Dest. Add b5-b0 of CAN_HIGH
; 
; Mess. Type b15-b8 of CAN_LOW
; Flags      b7-b0 of CAN_LOW
; */
; void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type)
; {
	.dbline 447
;  CAN_FRAME_ID_HIGH = 0;
	clr R2
	clr R3
	sts _CAN_FRAME_ID_HIGH+1,R3
	sts _CAN_FRAME_ID_HIGH,R2
	.dbline 448
;  CAN_FRAME_ID_LOW = 0;
	sts _CAN_FRAME_ID_LOW+1,R3
	sts _CAN_FRAME_ID_LOW,R2
	.dbline 451
;  
;  // add source address to CAN FRAME
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | mod_address;
	lds R2,_mod_address
	clr R3
	lds R4,_CAN_FRAME_ID_HIGH
	lds R5,_CAN_FRAME_ID_HIGH+1
	or R4,R2
	or R5,R3
	sts _CAN_FRAME_ID_HIGH+1,R5
	sts _CAN_FRAME_ID_HIGH,R4
	.dbline 452
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH << 6;
	ldi R18,6
	ldi R19,0
	movw R16,R4
	xcall lsl16
	sts _CAN_FRAME_ID_HIGH+1,R17
	sts _CAN_FRAME_ID_HIGH,R16
	.dbline 455
;  
;  // add destination address to CAN FRAME
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | destination;
	mov R2,R12
	clr R3
	movw R4,R16
	or R4,R2
	or R5,R3
	sts _CAN_FRAME_ID_HIGH+1,R5
	sts _CAN_FRAME_ID_HIGH,R4
	.dbline 458
;  
;  // add message type to CAN FRAME
;  CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW | message_type;
	mov R2,R10
	clr R3
	lds R4,_CAN_FRAME_ID_LOW
	lds R5,_CAN_FRAME_ID_LOW+1
	or R4,R2
	or R5,R3
	sts _CAN_FRAME_ID_LOW+1,R5
	sts _CAN_FRAME_ID_LOW,R4
	.dbline 459
;  CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW << 8;
	movw R2,R4
	mov R3,R2
	clr R2
	sts _CAN_FRAME_ID_LOW+1,R3
	sts _CAN_FRAME_ID_LOW,R2
	.dbline -2
L78:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r message_type 10 c
	.dbsym r destination 12 c
	.dbend
	.dbfunc e CANTX _CANTX fV
; message_length -> R18
;              j -> R20
;              i -> R16
	.even
_CANTX::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 464
;  
; }
; /**********************************************************/
; void CANTX(void)
; {
	.dbline 465
;  unsigned char message_length = 6;
	ldi R18,6
	.dbline 466
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R16
	.dbline 466
	ldi R20,8
	.dbline 468
;  
;  j = NO_TX_MObs;
	.dbline 469
;  if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X29
	xjmp L80
X29:
X26:
	.dbline 469
	.dbline 470
;  	 WDR();
	wdr
	.dbline 472
; 	 
; 	 MOb_buffer[j].length = 6;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 473
; 	 MOb_buffer[j].flags = 3;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 474
; 	 MOb_buffer[j].message_type = 0x10;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 475
; 	 MOb_buffer[j].destination_address = 0x02;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 476
; 	 MOb_buffer[j].source_address = mod_address;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 477
; 	 MOb_buffer[j].priority = 0x00;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 481
; 		
; 	 
; 	 // CAN Page MOb Register
;  	 CANPAGE = (j << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 484
; 	 
;    	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = CANCDMOB | MOb_buffer[j].length | BIT6;
	ldi R24,14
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
	.dbline 487
; 	  
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = MOb_buffer[j].flags;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 240,R2
	.dbline 490
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[j].message_type;
	ldi R24,14
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 493
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[j].destination_address | ((MOb_buffer[j].source_address & 0x03) << 6);
	ldi R24,14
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
	.dbline 496
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[j].source_address & 0x3C) >> 2) | (MOb_buffer[j].priority << 6);
	ldi R24,14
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
	.dbline 501
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 		  	 
; 		  
; 	  for (i = 0; i < BUFFER_SIZE; i++){
	xjmp L96
L93:
	.dbline 501
	.dbline 502
; 	   	  WDR();
	wdr
	.dbline 503
; 		  MOb_buffer[j].buffer[i] = 0x00;
	ldi R24,14
	mul R24,R20
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R16
	clr R31
	add R30,R2
	adc R31,R3
	clr R2
	std z+0,R2
	.dbline 504
; 	  	  }
L94:
	.dbline 501
	inc R16
L96:
	.dbline 501
	cpi R16,8
	brlo L93
X27:
	.dbline 505
; 	  for (i = 0; i < message_length; i++){
	clr R16
	xjmp L101
L98:
	.dbline 505
	.dbline 506
; 	   	  WDR();
	wdr
	.dbline 507
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R16
	sts 237,R2
	.dbline 508
; 		  CANMSG = i;
	sts 250,R16
	.dbline 509
; 		  }
L99:
	.dbline 505
	inc R16
L101:
	.dbline 505
	cp R16,R18
	brlo L98
X28:
	.dbline 510
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 511
; 	}
L80:
	.dbline -2
L79:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r message_length 18 c
	.dbsym r j 20 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e CANTX_check _CANTX_check fV
;              i -> R16
; message_length -> R16
;              j -> R16
	.even
_CANTX_check::
	.dbline -1
	.dbline 515
; }
; /**********************************************************/
; void CANTX_check(void)
; {
	.dbline 516
;  unsigned char message_length = 6;
	.dbline 517
;  unsigned char i = 0, j = NO_TX_MObs;
	.dbline 517
	ldi R16,8
	.dbline 519
;  
;  j = NO_TX_MObs;
	.dbline 520
;  if (allow_tx == NO){
	lds R2,_allow_tx
	tst R2
	brne L103
X30:
	.dbline 520
	.dbline 521
;  	 WDR();
	wdr
	.dbline 524
; 	 
; 	 // CAN Page MOb Register
;  	 CANPAGE = (j << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 527
; 	 
; 	 //if ((CANSTMOB & BIT6) == BIT6){
; 	 	CANCDMOB &= ~BIT6;
	lds R24,239
	andi R24,191
	sts 239,R24
	.dbline 528
; 		CANSTMOB &= ~BIT6;
	lds R24,238
	andi R24,191
	sts 238,R24
	.dbline 529
; 		allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 531
; 	//	}
;    	 }
L103:
	.dbline -2
L102:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r message_length 16 c
	.dbsym r j 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\CANTX~1\CAN.c
_MOb_buffer::
	.blkb 210
	.dbstruct 0 14 .1
	.dbfield 0 length c
	.dbfield 1 destination_address c
	.dbfield 2 source_address c
	.dbfield 3 priority c
	.dbfield 4 flags c
	.dbfield 5 message_type c
	.dbfield 6 buffer A[8:8]c
	.dbend
	.dbsym e MOb_buffer _MOb_buffer A[210:15]S[.1]
; }
; 
