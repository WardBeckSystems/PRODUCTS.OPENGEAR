	.module CAN.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
	.dbsym e message_index _message_index c
_pointer_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
	.dbsym e pointer_index _pointer_index c
_rx_pointer_index::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
	.dbsym e rx_pointer_index _rx_pointer_index i
	.area mydata(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
_buffer_MOb::
	.blkb 600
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
	.dbsym e buffer_MOb _buffer_MOb A[600:40]S[.2]
_MOb_buffer::
	.blkb 225
	.dbsym e MOb_buffer _MOb_buffer A[225:15]S[.2]
_index_mob::
	.blkb 1
	.dbsym e index_mob _index_mob c
_mob_counter::
	.blkb 1
	.dbsym e mob_counter _mob_counter c
_reboot_device::
	.blkb 1
	.dbsym e reboot_device _reboot_device c
_MOB_buffer_free::
	.blkb 1
	.dbsym e MOB_buffer_free _MOB_buffer_free c
_MOB_error::
	.blkb 1
	.dbsym e MOB_error _MOB_error c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
	.dbfunc e can_rx_isr _can_rx_isr fV
;              j -> <dead>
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
	.dbline 337
; // CAN.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "CANmsg.h"
; #include "OpenGear.h"
; #include "common.h"
; #include "paramdef.h"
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
; #define COM_ACTIVITY_LED_ON	   PORTE |= BIT4
; #define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT4
; #define COM_ERROR_LED_ON	   PORTE |= BIT5
; #define COM_ERROR_LED_OFF  	   PORTE &= ~BIT5
; #define LOCK_LED_ON	   	   	   PORTE |= BIT0
; #define LOCK_LED_OFF   	   	   PORTE &= ~BIT0
; #define NO_LOCK_LED_ON	   	   PORTE |= BIT1
; #define NO_LOCK_LED_OFF    	   PORTE &= ~BIT1
; #define EQ_LED_ON			   PORTE |= BIT3
; #define EQ_LED_OFF   	   	   PORTE &= ~BIT3
; 
; ///////////////////////////////////////////////////////////
; 
; 
; //unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
; //unsigned char flags = NO, frame_count = 0, mob_temp = 0;
; //unsigned char completed_CAN_tx = YES;
; //unsigned char allow_tx = NO, completed_CAN_tx = YES;//, command_response = NO, start_parameter_dump = NO;
; //unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; /*typedef struct {
; 		unsigned char message_buffer[100];
; 		unsigned char message_flag[100];
; 		unsigned char MOB_test_buffer[100];
; 		unsigned char MOB_read_buffer[100];
; 		} test_buffer;
; 
; test_buffer message_test_buffer;*/
; //CanBuffer buffer_MOb[100];
; 
; unsigned char destination_address , message_type, message_type_response , length;
; unsigned char flags, frame_count, mob_temp ;
; unsigned char completed_CAN_tx;
; 
; 
; unsigned char message_index = 0;//, flag_index = 0;
; //unsigned char canbus_status = FREE;//, canbus_status_page_hold = NO;
; unsigned char canbus_status_buffer[NO_MOb_buffers];
; //unsigned char fragmented_frame = NO;
; 
; unsigned char pointer_index = 0;
; //unsigned int interrupt_counter = 0;
; //unsigned char dashboard_initializing = YES;
; //unsigned int tx_interrupt_counter = 0;
; //unsigned int can_data_rx = 0;
; //unsigned int dashboard_counter_buffer[100];
; //unsigned char dashboard_index = 0;
; //unsigned int MOB_error_counter = 0;
; //unsigned char dashboard_count =0;
; 						
; unsigned char CANPAGE_temp;
; 
; unsigned int rx_pointer_index = 0;
; //unsigned char permit_last_frame = YES;
; #pragma data:mydata
; CanBuffer buffer_MOb[40];
; CanBuffer MOb_buffer[NO_MOb_buffers];
; unsigned char index_mob;	
; unsigned char mob_counter;
; unsigned char reboot_device;
; //unsigned char Last_Fragmented_Frame_MOB_Number;
; unsigned char MOB_buffer_free;
; unsigned char MOB_error;
; #pragma data:data
;  
; 
; extern unsigned char mod_address;
; 
; 
; extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void STANDBY_MODE(void);
; void ENABLE_MODE(void);
; /*unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; 		 	  									const char *message_buffer, unsigned char frames_transmitted);
; 
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
; 		 	  									char *message_buffer, unsigned char frames_transmitted);
; */
; MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size);
; //MultiFrameMessage Data;
; 												
; void CANinit(void);
; void CANreset(void);
; //void Upgrade_CANreset(void);
; void CANRX_buffer(unsigned char MOB_identifier);
; 
; void CANRX(unsigned char MOB_identifier);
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
; /*******************************************************
; //TIMER0 initialize - prescale:64
; // WGM: Normal
; // desired value: 1mSec
; // actual value: 1.000mSec (0.0%)
; void timer0_init(void)
; {
;  TCCR0A = 0x00; //stop
;  ASSR  = 0x00; //set async mode
;  TCNT0 = 0x83; //set count
;  OCR0  = 0x19;
;  TCCR0A = 0x03; //start timer
;  TIMSK0 = BIT0; //enable timer0 overflow interrupt
; }
; #define ONE_SECOND		 1000
; #define THREE_SECONDS	 3000
; #define TEN_SECONDS		 10000
; //#define DASHBOARD_INITIALIZATION_CONSTANT 30
; #define DASHBOARD_INITIALIZATION_CONSTANT 10
; #define DASHBOARD_COUNT_CONSTANT 3
; 
; /********************************************************
; #pragma interrupt_handler timer0_ovf_isr:iv_TIMER0_OVF
; void timer0_ovf_isr(void)
; {
;  unsigned char temp;
;  PORTG ^= BIT0;
;  
;  WDR();
;  
;  // if 1sec worth interrupts have occurred dashboard has finished initialization process
;  if (interrupt_counter == ONE_SECOND){
;  	
; 	temp = (sizeof(dashboard_counter_buffer)) >> 1;
; 	
; 	dashboard_counter_buffer[dashboard_index] = can_data_rx;
; 	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
; 	if (dashboard_index < temp)
; 	   dashboard_index++;
; 	else
; 	   dashboard_index = 0;
; 	
; 	//if (can_data_rx > DASHBOARD_INITIALIZATION_CONSTANT){
; 	//   dashboard_initializing = YES;
; 	//   }
; 	//else{
; 	//	dashboard_initializing = NO;
; 	//	}
; 	
; 	if (can_data_rx < DASHBOARD_INITIALIZATION_CONSTANT){
; 	   dashboard_count++;
; 	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
; 	   	  dashboard_initializing = NO;
; 	   }
; 	else{
; 		dashboard_initializing = YES;
; 		dashboard_count = 0;
; 		}
; 	  
; 	interrupt_counter = 0;
; 	can_data_rx = 0;
; 	}
;  else
;  	interrupt_counter++;
; 	
;  TCNT0 = 0x83; //reload counter value for 100us
; }
; #define TX_ONE_SECOND		 10500
; //#define TX_THREE_SECONDS	 30000
; //#define TX_FIVE_SECONDS		 50000
; //#define TX_ONE_SECOND		 1
; //#define TX_THREE_SECONDS	 30
; #define TX_FIVE_SECONDS		 1
; /**************************************************
; //TIMER1 initialize - prescale:64
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 100uSec
; // actual value: 96.000uSec (4.0%)
; void timer1_init(void)
; {
;  TCCR1B = 0x00; //stop
;  //TCNT1H = 0xFF; //setup
;  //TCNT1L = 0xF4;
;  
;  TCNT1H = 0xD1; //setup
;  TCNT1L = 0x20;
;  
;  OCR1AH = 0x00;
;  OCR1AL = 0x0C;
;  OCR1BH = 0x00;
;  OCR1BL = 0x0C;
;  OCR1CH = 0x00;
;  OCR1CL = 0x0C;
;  ICR1H  = 0x00;
;  ICR1L  = 0x0C;
;  TCCR1A = 0x00;
;  TCCR1B = 0x03; //start Timer
;  TIMSK1 = BIT0; //enable timer1 overflow interrupt
; }
; /*********************************************************
; #pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
; void timer1_ovf_isr(void)
; {
;  //PORTG ^= BIT0;
;  
; // unsigned char CANPAGE_temp;
;  WDR();
;  
;  CANPAGE_temp = CANPAGE;
;  
;  //TIMER1 has overflowed
;  if (frame_count != 0){
;  	time_elasped = YES;
; 	CANTX_BUFFER_CHECK();
; 	CAN_TX_TIMER();
;  	if (frame_count != 0){
;    	   TCNT1H = 0xFF; //reload counter high value
;    	   TCNT1L = 0xF4; //reload counter low value
;    	   }
; 	else{
; 	   if (dashboard_initializing == YES){
;    	     TCNT1H = 0xFF; //reload counter high value
;    		 TCNT1L = 0xF4; //reload counter low value
;    		 }
; 	   else{
; 	     TCNT1H = 0xD1; //reload counter high value
;          TCNT1L = 0x20; //reload counter low value
;    	   	 } 
; 	   }
; 	}
;  else if (dashboard_initializing == YES){
;    //96 ms
;    TCNT1H = 0xFF; //reload counter high value
;    TCNT1L = 0xF4; //reload counter low value
;    if (tx_interrupt_counter > TX_ONE_SECOND){
;    	  time_elasped = YES;
; 	  CANTX_BUFFER_CHECK();
; 	  CAN_TX_TIMER();
;    	  tx_interrupt_counter = 0;
;    	  }
;    else{
;    	  tx_interrupt_counter++;
;    	  }
; 	}
;  else{
;    //96 ms
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0x83; //reload counter low value
;    //TCNT1H = 0xFF; //reload counter high value
;    //TCNT1L = 0xF4; //reload counter low value
;    //96ms
;    TCNT1H = 0xD1; //reload counter high value
;    TCNT1L = 0x20; //reload counter low value
;    
;    if (tx_interrupt_counter > TX_FIVE_SECONDS){
;    	  time_elasped = YES;
; 	  CANTX_BUFFER_CHECK();
; 	  CAN_TX_TIMER();
; 	  // for 1 ms use below
;    	  tx_interrupt_counter = 0;
;    	  }
;    else{
;    	  tx_interrupt_counter++;
;    	  }
;    }
; 	
;  CANPAGE = CANPAGE_temp;
;  	
; }
; /********************************************************/
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 340
;  unsigned char i,j;
;  
;  COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 342
;  
;  WDR();
	wdr
	.dbline 344
;  
;  MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 345
;  CANPAGE_temp = CANPAGE;
	lds R2,237
	sts _CANPAGE_temp,R2
	.dbline 348
;  
;  //if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
;  if ((CANGIT & (BIT6 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,218
	andi R24,79
	breq L5
X0:
	.dbline 348
	.dbline 349
;  	MOB_error = YES;
	ldi R24,1
	sts _MOB_error,R24
	.dbline 350
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	lds R2,218
	sbrs R2,6
	rjmp L7
X1:
	.dbline 350
	.dbline 351
; 	   CANGIT |= BIT6;
	lds R24,218
	ori R24,64
	sts 218,R24
	.dbline 352
; 	   STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline 353
; 	   }
L7:
	.dbline 356
; 	//if ((CANGIT & BIT4) != 0)	//FRAME BUFFER RECEIVE 
; 	//   CANGIT |= BIT4;
; 	if ((CANGIT & BIT3) != 0)
	lds R2,218
	sbrs R2,3
	rjmp L9
X2:
	.dbline 357
; 	   CANGIT |= BIT3;
	lds R24,218
	ori R24,8
	sts 218,R24
L9:
	.dbline 358
; 	if ((CANGIT & BIT2) != 0)
	lds R2,218
	sbrs R2,2
	rjmp L11
X3:
	.dbline 359
; 	   CANGIT |= BIT2;
	lds R24,218
	ori R24,4
	sts 218,R24
L11:
	.dbline 360
; 	if ((CANGIT & BIT1) != 0)
	lds R2,218
	sbrs R2,1
	rjmp L13
X4:
	.dbline 361
; 	   CANGIT |= BIT1;
	lds R24,218
	ori R24,2
	sts 218,R24
L13:
	.dbline 362
; 	if ((CANGIT & BIT0) != 0)
	lds R2,218
	sbrs R2,0
	rjmp L15
X5:
	.dbline 363
; 	   CANGIT |= BIT0;
	lds R24,218
	ori R24,1
	sts 218,R24
L15:
	.dbline 364
; 	}
L5:
	.dbline 368
; 
; // if ((CANGIT & BIT4) != 0){	//FRAME BUFFER RECEIVE 
;    //CANGIT |= BIT4;
; 	EQ_LED_ON;
	sbi 0xe,3
	.dbline 370
; 	
;    if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L17
X6:
	.dbline 370
	.dbline 371
;  	  CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 372
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L19
X7:
	.dbline 372
	.dbline 374
; 	   	 //CANRX_buffer(0);
; 		 CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 376
; 		  		 
; 		 MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 377
; 	   	 }
	xjmp L20
L19:
	.dbline 378
; 	  else{
	.dbline 379
; 		 MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+14,R16
	.dbline 380
; 		 }
L20:
	.dbline 383
; 		
; 			
; 	  CANSTMOB = 0x00;   			// reset MOb0 status
	clr R2
	sts 238,R2
	.dbline 384
; 	  CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 386
; 	  
; 	  }
L17:
	.dbline 388
; 
;    if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L22
X8:
	.dbline 388
	.dbline 389
;  	  CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 390
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L24
X9:
	.dbline 390
	.dbline 391
; 	   	 CANRX_buffer(1);
	ldi R16,1
	xcall _CANRX_buffer
	.dbline 394
; 		 //CANRX(1);
; 		  		 
; 	   	 MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 395
; 	   	 }
	xjmp L25
L24:
	.dbline 396
; 	  else{
	.dbline 397
; 		 MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	sts _MOb_buffer+15+14,R16
	.dbline 398
; 		 }
L25:
	.dbline 400
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 402
; 	  //CANCDMOB = 0xD8;			// reception enable
; 	  CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 406
; 	  
; 	  //if (MOB_error == NO)
; 	  // 	 CANTX(MOB_buffer_free);
; 	  }
L22:
	.dbline 408
;    
;    if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L28
X10:
	.dbline 408
	.dbline 409
;  	  CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 410
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L30
X11:
	.dbline 410
	.dbline 411
; 	   	 CANRX_buffer(2);
	ldi R16,2
	xcall _CANRX_buffer
	.dbline 414
; 		 //CANRX(2);
; 		  		 	 
; 	   	 MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 415
; 	   	 }
	xjmp L31
L30:
	.dbline 416
; 	  else{
	.dbline 417
; 		 MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+30+14,R10
	.dbline 418
; 		 }
L31:
	.dbline 420
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 422
; 	  //CANCDMOB = 0xD8;			// reception enable
; 	  CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 426
; 	  
; 	  //if (MOB_error == NO)
; 	  //  CANTX(MOB_buffer_free);
; 	  }
L28:
	.dbline 428
;    
;    if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L34
X12:
	.dbline 428
	.dbline 429
;  	  CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 430
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L36
X13:
	.dbline 430
	.dbline 431
; 	   	 CANRX_buffer(3);
	ldi R16,3
	xcall _CANRX_buffer
	.dbline 435
; 		 //CANRX(3);
; 		  
; 		 	 
; 	   	 MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 436
; 	   	 }
	xjmp L37
L36:
	.dbline 437
; 	  else{
	.dbline 438
; 		 MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+45+14,R10
	.dbline 439
; 		 }
L37:
	.dbline 441
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 443
; 	  //CANCDMOB = 0xD8;			// reception enable
; 	  CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 447
; 	  
; 	  //if (MOB_error == NO)
; 	  // 	 CANTX(MOB_buffer_free);
; 	  }
L34:
	.dbline 449
; 
;   if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L40
X14:
	.dbline 449
	.dbline 450
;  	  CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 451
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L42
X15:
	.dbline 451
	.dbline 452
; 	   	 CANRX_buffer(4);
	ldi R16,4
	xcall _CANRX_buffer
	.dbline 454
; 		 //CANRX(4);
; 	   	 MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 455
; 	   	 }
	xjmp L43
L42:
	.dbline 456
; 	  else{
	.dbline 457
; 		 MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+60+14,R10
	.dbline 458
; 		 }
L43:
	.dbline 460
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 461
; 	  CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 465
; 	  //CANTX(9);
; 	  //if (MOB_error == NO)
; 	  // 	 CANTX(MOB_buffer_free);
; 	  }
L40:
	.dbline 467
;     
; 	if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L46
X16:
	.dbline 467
	.dbline 468
;  	   CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 469
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L48
X17:
	.dbline 469
	.dbline 470
; 	   	  CANRX_buffer(5);
	ldi R16,5
	xcall _CANRX_buffer
	.dbline 473
; 		  //CANRX(5);
; 		  		  	 
; 	   	  MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 474
; 	   	  }
	xjmp L49
L48:
	.dbline 475
; 	   else{
	.dbline 476
; 		  MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+75+14,R10
	.dbline 477
; 		  }
L49:
	.dbline 479
; 	   
; 	   CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 480
; 	   CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 484
; 	   //CANTX(9);
; 	   //if (MOB_error == NO)
; 	   //	 CANTX(MOB_buffer_free);
; 	   }
L46:
	.dbline 487
; 
; 	
;    if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L52
X18:
	.dbline 487
	.dbline 488
;  	   CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 489
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L54
X19:
	.dbline 489
	.dbline 490
; 	   	  CANRX_buffer(6);
	ldi R16,6
	xcall _CANRX_buffer
	.dbline 493
; 		  //CANRX(6);
; 		  		  	 
; 	   	  MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 494
; 	   	  }
	xjmp L55
L54:
	.dbline 495
; 	   else{
	.dbline 496
; 		  MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+90+14,R10
	.dbline 497
; 		  }
L55:
	.dbline 498
; 	   CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 499
; 	   CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 503
; 	   //CANTX(9);
; 	   //if (MOB_error == NO)
; 	   //	 CANTX(MOB_buffer_free);
; 	   }
L52:
	.dbline 506
;     
; 	
; 	if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	breq X31
	xjmp L58
X31:
X20:
	.dbline 506
	xjmp L61
L60:
	.dbline 508
;  	   
; 	   while (mob_counter != index_mob){
	.dbline 509
; 		  WDR();
	wdr
	.dbline 510
; 		  MOb_buffer[14] = buffer_MOb[mob_counter];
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
	.dbline 511
; 		  DASHBOARD_RESPONSE_SETUP(14);
	ldi R16,14
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 512
; 		  if (mob_counter < 39)
	lds R24,_mob_counter
	cpi R24,39
	brsh L64
X21:
	.dbline 513
; 	 	 	mob_counter++;
	subi R24,255    ; addi 1
	sts _mob_counter,R24
	xjmp L65
L64:
	.dbline 515
; 	 	  else
; 	 	    mob_counter = 0;
	clr R2
	sts _mob_counter,R2
L65:
	.dbline 516
; 	     }
L61:
	.dbline 508
	lds R2,_index_mob
	lds R3,_mob_counter
	cp R3,R2
	brne L60
X22:
	.dbline 518
; 	
; 	   CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 519
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L66
X23:
	.dbline 519
	.dbline 521
; 	   	  //CANRX_buffer(7);
; 		  CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 523
; 		  	 
; 	   	  MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 524
; 	   	  }
	xjmp L67
L66:
	.dbline 526
; 		   
; 	   else{
	.dbline 527
; 		  MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+105+14,R10
	.dbline 528
; 		  }
L67:
	.dbline 530
; 	   
; 	   CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 531
; 	   CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 533
; 	   //CANTX(9);
; 	   if (MOB_error == NO){
	lds R2,_MOB_error
	tst R2
	brne L70
X24:
	.dbline 533
	.dbline 534
; 	   	 CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 536
; 		 //NOP();
; 		 }
L70:
	.dbline 537
; 	   }
L58:
	.dbline 539
;     
; 	if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L72
X25:
	.dbline 539
	.dbline 540
;  	   CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 541
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L74
X26:
	.dbline 541
	.dbline 543
; 	   	  //CANRX_buffer(8);
; 		  CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 545
; 		  		  	 
; 	   	  MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 546
; 	   	  }
	xjmp L75
L74:
	.dbline 547
; 	   else{
	.dbline 548
; 		  MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+120+14,R10
	.dbline 549
; 		}
L75:
	.dbline 551
; 		
; 	   CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 552
; 	   CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 554
; 	   //CANTX(9);
; 	   if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L78
X27:
	.dbline 555
; 	   	 CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L78:
	.dbline 556
; 	   }
L72:
	.dbline 558
;     
; 	if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
	lds R24,225
	andi R24,2
	cpi R24,2
	brne L80
X28:
	.dbline 558
	.dbline 559
;  	   CANPAGE = (0x09 << 4);		// select MOb9
	ldi R24,144
	sts 237,R24
	.dbline 560
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	lds R24,238
	andi R24,31
	brne L82
X29:
	.dbline 560
	.dbline 561
; 	   	  CANRX(9);
	ldi R16,9
	xcall _CANRX
	.dbline 562
; 	   	  MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 563
; 	   	  }
	xjmp L83
L82:
	.dbline 564
; 	   else{
	.dbline 565
; 		  MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
	xcall _MOB_ERROR_CHECKER
	mov R10,R16
	sts _MOb_buffer+135+14,R10
	.dbline 566
; 		}
L83:
	.dbline 568
; 		
; 	   CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 569
; 	   CANCDMOB = 0x98;			// reception enable
	ldi R24,152
	sts 239,R24
	.dbline 570
; 	   if (MOB_error == NO)
	lds R2,_MOB_error
	tst R2
	brne L86
X30:
	.dbline 571
; 	   	 CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
L86:
	.dbline 572
; 	   }
L80:
	.dbline 662
; 
; /*   if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
;  	CANPAGE = (0x0A << 4);		// select MOb10
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   CANRX(10);
; 	   MOB_error = NO;
; 	   }
; 	else{
; 		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
; 		}
; 		
; 	CANSTMOB = 0x00;   			// reset MOb10 status
; 	CANCDMOB = 0x98;			// reception enable
; 	//CANTX(9);
; 	if (MOB_error == NO)
; 	   CANTX(MOB_buffer_free);
; 	}
; /* if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
;  	CANPAGE = (0x0B << 4);		// select MOb11
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   CANRX(11);
; 	   MOB_error = NO;
; 	   }
; 	else{
; 		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
; 		}
; 	CANSTMOB = 0x00;   			// reset MOb11 status
; 	CANCDMOB = 0x98;			// frame reception enable
; 	//CANTX(9);
; 	if (MOB_error == NO)
; 	   CANTX(MOB_buffer_free);
; 	}
;  if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
;  	CANPAGE = (0x0C << 4);		// select MOb12
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   CANRX(12);
; 	   MOB_error = NO;
; 	   }
; 	else{
; 		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
; 		}
; 		
; 	CANSTMOB = 0x00;   			// reset MOb12 status
; 	CANCDMOB = 0x98;			// frame reception enable
; 	//CANTX(9);
; 	if (MOB_error == NO)
; 	   CANTX(MOB_buffer_free);
; 	}
; if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
;  	CANPAGE = (0x0D << 4);		// select MOb13
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   CANRX(13);
; 	   MOB_error = NO;
; 	   }
; 	else{
; 		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
; 		}
; 		
; 	CANSTMOB = 0x00;   			// reset MOb13 status
; 	CANCDMOB = 0x98;			// frame reception enable
; 	//CANTX(9);
; 	if (MOB_error == NO)
; 	   CANTX(MOB_buffer_free);
; 	}
;  
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
;  	CANPAGE = (0x0E << 4);		// select MOb14
; 	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   CANRX(14);
; 	   MOB_error = NO;
; 	   }
; 	else{
; 		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
; 		}
; 	CANSTMOB = 0x00;   			// reset MOb14 status
; 	CANCDMOB = 0x98;			// frame reception enable
; 	//CANTX(9);
; 	if (MOB_error == NO)
; 	   CANTX(MOB_buffer_free);
; 	}
;  //}*/
;  
; // if (MOB_error){
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	//NOP();
; 	//}
;  
;  
;  CANPAGE = CANPAGE_temp;
	lds R2,_CANPAGE_temp
	sts 237,R2
	.dbline -2
L4:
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
	.dbsym l j 1 c
	.dbsym l i 1 c
	.dbend
	.dbfunc e CANRX _CANRX fV
;           flag -> R12
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_CANRX::
	xcall push_xgsetF03C
	mov R10,R16
	.dbline -1
	.dbline 668
;  
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 669
;  unsigned char message_length = 0;
	clr R22
	.dbline 670
;  unsigned char i = 0;
	clr R20
	.dbline 673
;  unsigned char flag;
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 674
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
	.dbline 676
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X36
	xjmp L90
X36:
X32:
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
	breq X37
	xjmp L90
X37:
X33:
	.dbline 676
	.dbline 679
;   	 //can_data_rx++;
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 686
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
	.dbline 688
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
	.dbline 689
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
	.dbline 690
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
	.dbline 691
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
	.dbline 692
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
	.dbline 694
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
	.dbline 695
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
	.dbline 696
; 	 flag = MOb_buffer[MOB_identifier].flags;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R12,z+0
	.dbline 718
; 	 
; /*	 message_test_buffer.message_buffer[message_index] = message_type;
; 	 message_test_buffer.message_flag[message_index] = flag;
; 	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
; 	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
; 	 	 
; 	 //if (message_index < sizeof(message_test_buffer.message_buffer)-1)
; 	 if (message_index < 99)
; 	 	message_index++;
; 	 else
; 	 	 message_index = 0;
; 	 	 */
; //  	 for (i = 0; i < BUFFER_SIZE; i++){
; //	   	  WDR();
; //		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
; //		  }
; //	 for (i = 0; i < message_length; i++){
; //	   	  WDR();
; //		  CANPAGE = (CANPAGE | i);
; //		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
; //		  }
;  	 i = 0;
	xjmp L102
L101:
	.dbline 719
; 	 while(i < message_length){
	.dbline 720
; 	   	  WDR();
	wdr
	.dbline 721
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 722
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
	.dbline 723
; 		  i++;
	inc R20
	.dbline 724
; 		  }
L102:
	.dbline 719
	cp R20,R22
	brlo L101
X34:
	xjmp L106
L105:
	.dbline 725
;      while(i < BUFFER_SIZE){
	.dbline 726
; 	      WDR();
	wdr
	.dbline 727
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
	.dbline 728
; 		  i++;
	inc R20
	.dbline 729
; 		  }
L106:
	.dbline 725
	cpi R20,8
	brlo L105
X35:
	.dbline 734
;  	 
; 	 //if (MOb_buffer[MOB_identifier].flags == 3)
; 	 //	rx_pointer_index = 0;
; 		
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 735
; 	 }
L90:
	.dbline -2
L88:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r flag 12 c
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e CANRX_buffer _CANRX_buffer fV
;           flag -> R10
; message_length -> R22
;              i -> R20
; MOB_identifier -> R16
	.even
_CANRX_buffer::
	xcall push_xgsetF00C
	.dbline -1
	.dbline 740
; }
; 
; /**********************************************************/
; void CANRX_buffer(unsigned char MOB_identifier)
; {
	.dbline 741
;  unsigned char message_length = 0;
	clr R22
	.dbline 742
;  unsigned char i = 0;
	clr R20
	.dbline 745
;  unsigned char flag;
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 746
;  MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 748
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X42
	xjmp L111
X42:
X38:
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_mod_address
	cp R2,R3
	breq X43
	xjmp L111
X43:
X39:
	.dbline 748
	.dbline 758
;   	 //can_data_rx++;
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
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R22
	.dbline 760
; 	  
;   	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
	ldi R24,15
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
	.dbline 761
;   	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,241
	std z+0,R2
	.dbline 762
;   	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 763
;   	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	ldi R24,15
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
	.dbline 764
; 	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	ldi R24,15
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
	.dbline 766
; 	 	 
; 	 destination_address = MOb_buffer[MOB_identifier].source_address;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _destination_address,R2
	.dbline 767
; 	 message_type = MOb_buffer[MOB_identifier].message_type;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _message_type,R2
	.dbline 768
; 	 flag = MOb_buffer[MOB_identifier].flags;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R10,z+0
	.dbline 786
; 	 
; /*	 message_test_buffer.message_buffer[message_index] = message_type;
; 	 message_test_buffer.message_flag[message_index] = flag;
; 	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
; 	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
; 	 	 
; 	 //if (message_index < sizeof(message_test_buffer)-1)
; 	 if (message_index < 99)
; 	 	message_index++;
; 	 else
; 	 	 message_index = 0;
; 	 	 */
;   	 //for (i = 0; i < BUFFER_SIZE; i++){
; 	 //  	  WDR();
; 	//	  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
; 	//	  }
; 	 //for (i = 0; i < message_length; i++){
; 	 i = 0;
	xjmp L123
L122:
	.dbline 787
; 	 while(i < BUFFER_SIZE){
	.dbline 788
; 	   	  WDR();
	wdr
	.dbline 789
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 790
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,15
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
	.dbline 791
; 		  i++;
	inc R20
	.dbline 792
; 		  }
L123:
	.dbline 787
	cpi R20,8
	brlo L122
X40:
	xjmp L127
L126:
	.dbline 793
;      while(i < message_length){
	.dbline 794
; 	      WDR();
	wdr
	.dbline 795
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,15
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
	.dbline 796
; 		  i++;
	inc R20
	.dbline 797
; 		  }
L127:
	.dbline 793
	cp R20,R22
	brlo L126
X41:
	.dbline 804
; /*	 buffer_MOb[index_mob] = MOb_buffer[MOB_identifier];
; 	 //if (index_mob < sizeof(buffer_MOb)-1)
; 	 if (index_mob < 99)
; 	  	index_mob++;
; 	 else
; 	    index_mob = 0;*/
; 	}
L111:
	.dbline -2
L109:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r flag 10 c
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 16 c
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
	.dbline 828
; }
; #endif
; /************************************************************
; * Compute the CRC for a message (array of bytes).
; * @param data - byte array to process
; * @param length - number of bytes to process
; * @param crc - the starting crc value
; * @return - the updated crc value
; 
; int getMessageCrc(const char* data, int length, int crc)
; {
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
;  	 crc = updateCrc(data[ix], crc);
; 	 temp = data[ix];
; 	 }
;  return crc;
; }
; */
; //#pragma text:bootloader
; int getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 832
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L134
L131:
	.dbline 832
	.dbline 833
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
	.dbline 834
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 835
; 	 }
L132:
	.dbline 832
	subi R20,255  ; offset = 1
	sbci R21,255
L134:
	.dbline 832
	cp R20,R18
	cpc R21,R19
	brlt L131
X44:
	.dbline 836
;  return crc;
	movw R16,R10
	.dbline -2
L130:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r temp 12 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pc
	.dbend
	.dbfunc e CANreset _CANreset fV
;              j -> R18
;              i -> R16
	.even
_CANreset::
	.dbline -1
	.dbline 841
; }
; //#pragma text:text
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 842
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 842
	clr R18
	xjmp L137
L136:
	.dbline 843
;  while (i < 1){   //RX MObs (First Frame of Messages)
	.dbline 844
;    	 WDR();
	wdr
	.dbline 846
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 848
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 850
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 852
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
	.dbline 853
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
	.dbline 854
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
	.dbline 855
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
	.dbline 856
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
	.dbline 857
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 858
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
	.dbline 859
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 862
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
	.dbline 863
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
	.dbline 866
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 867
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 868
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 869
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 871
;  	 
; 	 WDR();
	wdr
	.dbline 874
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 875
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 877
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 878
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 880
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 881
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 885
; 
; //	 for (j=0; j < BUFFER_SIZE; j++)
; //	 	 CANMSG = 0;
;  	 i++;
	inc R16
	.dbline 886
; 	 }
L137:
	.dbline 843
	cpi R16,1
	brsh X53
	xjmp L136
X53:
X45:
	xjmp L148
L147:
	.dbline 888
;   
;   while (i <= LAST_FRAGMENTED_FRAME_MOB_NUMBER){   //RX MObs (Message Frames)
	.dbline 889
;  	 WDR();
	wdr
	.dbline 891
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 893
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 896
;  	 // CAN MOb Control and DLC Register
;  	 //CANCDMOB = 0xD8;
; 	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 898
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
	.dbline 899
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 900
; 	 MOb_buffer[i].message_type = CANMSG_START_UPGRADE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,64
	std z+0,R24
	.dbline 901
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
	.dbline 902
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
	.dbline 903
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 904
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
	.dbline 905
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 908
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
	.dbline 909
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
	.dbline 910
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
	.dbline 913
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 915
;  	 //CANIDM3 = 0xFF;
; 	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 916
; 	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 917
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 919
;  	 
; 	 WDR();
	wdr
	.dbline 922
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 923
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 925
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 926
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 928
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 929
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 933
; 
; 	// for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;
;  	 i++;
	inc R16
	.dbline 934
; 	 }
L148:
	.dbline 888
	ldi R24,4
	cp R24,R16
	brlo X54
	xjmp L147
X54:
X46:
	xjmp L160
L159:
	.dbline 936
;  
;  while (i <= (LAST_FRAGMENTED_FRAME_MOB_NUMBER+2)){  //RX MObs (General Frame Messages)
	.dbline 937
;   	 WDR();
	wdr
	.dbline 939
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 941
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 943
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 945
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
	.dbline 946
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 947
; 	 MOb_buffer[i].message_type = CANMSG_UPGRADE_PAGE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,65
	std z+0,R24
	.dbline 948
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
	.dbline 949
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
	.dbline 950
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 951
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
	.dbline 952
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 955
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
	.dbline 956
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
	.dbline 960
; 	 //CANIDT3 = MOb_buffer[i].message_type;
; 	   
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 961
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 962
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 963
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 979
; 	 	 
; /*	 WDR();
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	 //for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;*/
;      i++;
	inc R16
	.dbline 980
;  	 }
L160:
	.dbline 936
	ldi R24,6
	cp R24,R16
	brlo X55
	xjmp L159
X55:
X47:
	xjmp L171
L170:
	.dbline 982
; 	
;  while (i <= (LAST_FRAGMENTED_FRAME_MOB_NUMBER+3)){   //RX MObs (End of Start Upgrade Message)
	.dbline 983
;  	 WDR();
	wdr
	.dbline 985
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 987
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 989
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 992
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
	.dbline 993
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
	.dbline 994
; 	 MOb_buffer[i].message_type = CANMSG_START_UPGRADE;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,64
	std z+0,R24
	.dbline 995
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
	.dbline 996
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
	.dbline 997
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 998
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
	.dbline 999
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1002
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
	.dbline 1003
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
	.dbline 1004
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
	.dbline 1007
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1009
;  	 //CANIDM3 = 0xFF;
; 	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1010
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1011
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1013
;  	 
; 	 WDR();
	wdr
	.dbline 1027
; 	 
; /*	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	 //for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;*/
;  	 i++;
	inc R16
	.dbline 1028
; 	 }
L171:
	.dbline 982
	ldi R24,7
	cp R24,R16
	brlo X56
	xjmp L170
X56:
X48:
	xjmp L183
L182:
	.dbline 1032
;  
;   
;   
;   while (i <= (FIRST_TRANSMIT_MOB_NUMBER-1)){  //RX MObs (General Frame Messages)
	.dbline 1033
;   	 WDR();
	wdr
	.dbline 1035
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1037
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1039
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1041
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
	.dbline 1042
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
	.dbline 1043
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
	.dbline 1044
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
	.dbline 1045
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
	.dbline 1046
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1047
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
	.dbline 1048
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1051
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
	.dbline 1052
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
	.dbline 1055
; 	 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1056
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1057
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1058
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1060
; 	 	 
; 	 WDR();
	wdr
	.dbline 1074
; 	 
; /*	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	// for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;*/
;      i++;
	inc R16
	.dbline 1075
;  	 }
L183:
	.dbline 1032
	ldi R24,9
	cp R24,R16
	brlo X57
	xjmp L182
X57:
X49:
	xjmp L194
L193:
	.dbline 1077
; 	 
;   while (i < FIRST_TRANSMIT_MOB_NUMBER){   //RX MObs (General End of Message Frames)
	.dbline 1079
;   
;    	 WDR();
	wdr
	.dbline 1081
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1083
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1085
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1088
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
	.dbline 1089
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
	.dbline 1090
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
	.dbline 1091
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
	.dbline 1092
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
	.dbline 1093
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1094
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
	.dbline 1095
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1098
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
	.dbline 1099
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
	.dbline 1102
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1103
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1104
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1105
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1107
;  	 
; 	 WDR();
	wdr
	.dbline 1121
; 	 
; /*	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	 //for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;*/
;  	 i++;
	inc R16
	.dbline 1122
; 	 }
L194:
	.dbline 1077
	cpi R16,10
	brsh X58
	xjmp L193
X58:
X50:
	xjmp L205
L204:
	.dbline 1124
;  
;  while (i < LAST_TRANSMIT_MOB_NUMBER){  //TX MObs
	.dbline 1125
;  	 WDR();
	wdr
	.dbline 1127
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1129
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1131
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1133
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
	.dbline 1134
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
	.dbline 1135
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
	.dbline 1136
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1137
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
	.dbline 1138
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
	.dbline 1139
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
	.dbline 1140
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1144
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
	.dbline 1147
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
	.dbline 1150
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
	.dbline 1153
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
	.dbline 1155
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1156
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1157
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1158
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1160
; 	 
; 	 WDR();
	wdr
	.dbline 1174
; 	 
; /*	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	// for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;*/
;      i++;
	inc R16
	.dbline 1175
;  	 }
L205:
	.dbline 1124
	cpi R16,13
	brsh X59
	xjmp L204
X59:
X51:
	xjmp L220
L219:
	.dbline 1177
;    
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1178
;  	 WDR();
	wdr
	.dbline 1180
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1182
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1184
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1186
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
	.dbline 1187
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
	.dbline 1188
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
	.dbline 1190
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
	.dbline 1191
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1192
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1193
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
	.dbline 1194
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1197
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
	.dbline 1198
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
	.dbline 1201
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1202
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1203
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1204
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1206
; 	 
; 	 WDR();
	wdr
	.dbline 1220
; 	 
; /*	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
; 	 CANEN1 = 0xFF;
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
; 	 CANIE1 = 0xFF;
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
; 	 CANSIT1 = 0x00;
; 
; 	 //for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;*/
;      i++;
	inc R16
	.dbline 1221
;  	 }
L220:
	.dbline 1177
	cpi R16,14
	brne X60
	xjmp L219
X60:
X52:
	.dbline -2
L135:
	.dbline 0 ; func end
	ret
	.dbsym r j 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 1226
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 1229
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1230
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1233
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1234
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1236
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1238
;  // CAN General Control Register
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1240
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1242
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1244
;  // CAN General Interrupt Enable Register
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1; //PG 253
	ldi R24,238
	sts 219,R24
	.dbline 1246
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1247
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1248
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 1251
;  
;  // CAN Enable MOb Registers
;  CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1252
;  CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1254
;  // CAN Enable Interrupt MOb Registers
;  CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1255
;  CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1257
;  // CAN Status Interrupt MOb Registers
;  CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1258
;  CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1260
; 
;  completed_CAN_tx = YES;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1261
;  index_mob = 0;	
	sts _index_mob,R2
	.dbline 1262
;  mob_counter = 0;
	sts _mob_counter,R2
	.dbline 1263
;  reboot_device = NO;
	sts _reboot_device,R2
	.dbline 1265
;  //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
;  MOB_buffer_free = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R24,10
	sts _MOB_buffer_free,R24
	.dbline 1266
;  MOB_error = NO;
	sts _MOB_error,R2
	.dbline -2
L230:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbstruct 0 6 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 received_length i
	.dbend
	.dbfunc e MultiFrameMessageReception _MultiFrameMessageReception fS[.1]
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
	.dbline 1413
; 
; // timer0_init();
; // timer1_init();
; }
; /**************************************************************
; unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
; {
;  unsigned char no_of_frames;
;  
;  no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
;  if (frames_transmitted < (no_of_frames)){
;  	COM_ACTIVITY_LED_ON;
; 	if (frames_transmitted == 0){
; 	   	flags = 2; // frame 1
; 		length = 8;
; 		// message_length
; 		MOb_buffer[MOB_buffer_free].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
; 		MOb_buffer[MOB_buffer_free].buffer[1] = (MessageTemp.length & 0x00FF);
; 		// message CRC
; 		MOb_buffer[MOB_buffer_free].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
; 		MOb_buffer[MOB_buffer_free].buffer[3] = (MessageTemp.CRC & 0x00FF);
; 		// return code
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+0);   //0x00
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+1); //0x00
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+2); //0x01
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+3);   //13
; 		frames_transmitted = 1;
; 		pointer_index = 4;
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
; 		}
; 	else{
; 	   	flags = 0; 
; 		length = 8;
; 
; 		MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
; 		MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
; 		MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
; 		MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
; 		frames_transmitted++;
; 		
; 		pointer_index = pointer_index + 8;
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
; 		}
; 	}
; 	
;  else{
;    flags = 1;
;    length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
; 	  
;    MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
;    MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
;    MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
;    MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
;    MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
;    MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
;    MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
;    MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
;    frames_transmitted = 0;
; 		
;    timer_constant = FRAME_TIMER_CONSTANT;
;    pointer_index = 0;
;    COM_ACTIVITY_LED_OFF;
;    }
; 	  
;   return frames_transmitted;
; }
; 
; /**************************************************************
; unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
; 		 	  										char *message_buffer, unsigned char frames_transmitted)
; {
;  unsigned char no_of_frames;
;  
;  no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
;  if (frames_transmitted < (no_of_frames)){
;  	if (frames_transmitted == 0){
; 	   	COM_ACTIVITY_LED_ON;
; 		flags = 2; // frame 1
; 		length = 8;
; 		// message_length
; 		MOb_buffer[MOB_buffer_free].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
; 		MOb_buffer[MOB_buffer_free].buffer[1] = (MessageTemp.length & 0x00FF);
; 		// message CRC
; 		MOb_buffer[MOB_buffer_free].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
; 		MOb_buffer[MOB_buffer_free].buffer[3] = (MessageTemp.CRC & 0x00FF);
; 		// return code
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+0);   //0x00
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+1); //0x00
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+2); //0x01
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+3);   //13
; 		frames_transmitted = 1;
; 		pointer_index = 4;
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
; 		}
; 	else{
; 	   	flags = 0; 
; 		length = 8;
; 
; 		MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
; 		MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
; 		MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
; 		MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
; 		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
; 		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
; 		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
; 		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
; 		frames_transmitted++;
; 		
; 		pointer_index = pointer_index + 8;
; 		   
; 		timer_constant = FRAME_TIMER_CONSTANT;
; 		}
; 	}
; 	
;  else{
;    flags = 1;
;    length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
; 	  
;    MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
;    MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
;    MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
;    MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
;    MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
;    MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
;    MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
;    MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
;    frames_transmitted = 0;
; 		
;    timer_constant = FRAME_TIMER_CONSTANT;
;    pointer_index = 0;
;    COM_ACTIVITY_LED_OFF;
;    }
; 	  
;   return frames_transmitted;
; }
; /**************************************************************/
; MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size)
; {
	.dbline 1418
;  	
; 	unsigned char last_frame_data, no_of_frames;
;     unsigned int temp;
; 	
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
	.dbline 1419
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
	.dbline 1422
; 		
; 	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
; 	 if (flags == 2){
	mov R24,R14
	cpi R24,2
	breq X64
	xjmp L233
X64:
X61:
	.dbline 1422
	.dbline 1423
; 	   	COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 1425
; 		//fragmented_frame = YES;
; 		rx_pointer_index = 0;
	clr R2
	clr R3
	sts _rx_pointer_index+1,R3
	sts _rx_pointer_index,R2
	.dbline 1428
; 		//MessageTemp.message_error = NO;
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
	.dbline 1429
; 		MessageTemp.length = (MessageTemp.length << 8);  
	mov R3,R2
	clr R2
	std z+1,R3
	std z+0,R2
	.dbline 1430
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
	.dbline 1432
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
	.dbline 1433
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
	.dbline 1434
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
	.dbline 1436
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
	.dbline 1437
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
	.dbline 1438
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
	.dbline 1439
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
	.dbline 1440
; 		rx_pointer_index = 4;
	ldi R24,4
	ldi R25,0
	sts _rx_pointer_index+1,R25
	sts _rx_pointer_index,R24
	.dbline 1441
; 		}
	xjmp L234
L233:
	.dbline 1442
; 	 else if (flags == 0){
	tst R14
	breq X65
	xjmp L250
X65:
X62:
	.dbline 1442
	.dbline 1443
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
	.dbline 1444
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
	.dbline 1445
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
	.dbline 1446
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
	.dbline 1447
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
	.dbline 1448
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
	.dbline 1449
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
	.dbline 1450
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
	.dbline 1451
; 		rx_pointer_index = rx_pointer_index + 8;
	lds R24,_rx_pointer_index
	lds R25,_rx_pointer_index+1
	adiw R24,8
	sts _rx_pointer_index+1,R25
	sts _rx_pointer_index,R24
	.dbline 1452
; 		}
	xjmp L251
L250:
	.dbline 1453
;     else if (flags == 1){
	mov R24,R14
	cpi R24,1
	breq X66
	xjmp L267
X66:
X63:
	.dbline 1453
	.dbline 1455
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
	.dbline 1456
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
	.dbline 1457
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
	.dbline 1458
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
	.dbline 1459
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
	.dbline 1460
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
	.dbline 1461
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
	.dbline 1462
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
	.dbline 1463
; 		rx_pointer_index = rx_pointer_index + buffer_size;
	lds R2,_rx_pointer_index
	lds R3,_rx_pointer_index+1
	ldd R0,y+20
	ldd R1,y+21
	add R2,R0
	adc R3,R1
	sts _rx_pointer_index+1,R3
	sts _rx_pointer_index,R2
	.dbline 1468
; 				   
;    		//if (rx_pointer_index != MessageTemp.length){
; 		//   MessageTemp.message_error = YES;
; 		 //  }
; 		MessageTemp.received_length = rx_pointer_index;
	movw R30,R20
	std z+5,R3
	std z+4,R2
	.dbline 1470
; 		//COM_ACTIVITY_LED_OFF;
;    		}
L267:
L251:
L234:
	.dbline 1472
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
L231:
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
	.dbline 1478
; }
; 
; /**********************************************************/
; void CANTX(unsigned char MOB_identifier)
; //void CANTX(void)
; {
	.dbline 1479
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1480
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1480
	clr R12
	.dbline 1482
; 
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L285
X67:
	.dbline 1482
	.dbline 1483
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1484
; 	}
	xjmp L286
L285:
	.dbline 1485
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
	breq X72
	xjmp L287
X72:
X68:
	.dbline 1485
	.dbline 1486
;  	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X73
	xjmp L290
X73:
X69:
	.dbline 1486
	.dbline 1488
;  	 
; 	 WDR();
	wdr
	.dbline 1490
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
	.dbline 1491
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
	.dbline 1492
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
	.dbline 1493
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
	.dbline 1495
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
	.dbline 1496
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
	.dbline 1497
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
	.dbline 1500
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1502
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L301
L298:
	.dbline 1502
	.dbline 1503
; 	   	  WDR();
	wdr
	.dbline 1504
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
	.dbline 1505
; 	  	  }
L299:
	.dbline 1502
	inc R10
L301:
	.dbline 1502
	lds R2,_length
	cp R10,R2
	brlo L298
X70:
	.dbline 1508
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
	.dbline 1511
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
	.dbline 1514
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
	.dbline 1517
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
	.dbline 1522
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1523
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
	.dbline 1537
; 	  
; 	  //canbus_status = TRANSMITTING;
; 	  // CAN Page MOb Register
;  //	  canbus_status_page_hold = (MOB_identifier << 4);
; //	  canbus_status_buffer[MOB_identifier] = TRANSMITTING;
; 		  
; 	  
; /*	  MOB_test_buffer[MOB_test_index] = MOB_identifier;
; 	  if (MOB_test_index < (sizeof(MOB_test_buffer)-1))
; 	 	MOB_test_index++;
; 	  else
; 	 	MOB_test_index = 0;
; */	 
; 	  if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L309
X71:
	.dbline 1537
	.dbline 1538
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1539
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
	.dbline 1543
; 	  	 //canbus_status = FREE;
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L309:
	.dbline 1544
; 	  }
L290:
	.dbline 1545
; 	}
L287:
L286:
	.dbline -2
L284:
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
	.dbline 1549
; }
; /**********************************************************/
; void CANTX_BUFFER_CHECK(void)
; {
	.dbline 1553
;  unsigned char i;
;   
;  //else{ 
;   i = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R20,10
	xjmp L314
L313:
	.dbline 1554
;   while (i < LAST_TRANSMIT_MOB_NUMBER){
	.dbline 1555
; 	WDR();
	wdr
	.dbline 1557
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
	breq L316
X74:
	.dbline 1557
	.dbline 1558
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1559
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L319
X75:
	.dbline 1559
	.dbline 1560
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
	.dbline 1561
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1562
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L322
X76:
	.dbline 1562
	.dbline 1565
; 		  	 //frame_count = 0;			  // resend frame
; 			 //completed_CAN_tx = YES;
; 			 }
L322:
	.dbline 1566
; 		  }
L319:
	.dbline 1567
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L324
X77:
	.dbline 1567
	.dbline 1568
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1569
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
	.dbline 1571
; 		  //canbus_status = FREE;
; 		  }
L324:
	.dbline 1572
; 	  }
L316:
	.dbline 1573
; 	i++;
	inc R20
	.dbline 1574
; 	}
L314:
	.dbline 1554
	cpi R20,13
	brsh X81
	xjmp L313
X81:
X78:
	.dbline 1576
;  
;   i = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R20,10
	xjmp L328
L327:
	.dbline 1577
;   while(i < LAST_TRANSMIT_MOB_NUMBER){
	.dbline 1578
;     WDR();
	wdr
	.dbline 1580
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
	brne L330
X79:
	.dbline 1580
	.dbline 1581
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1582
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1584
; 		  //canbus_status = FREE;
; 	  	  }
L330:
	.dbline 1586
; 	//   }
; 	i++;
	inc R20
	.dbline 1587
; 	}
L328:
	.dbline 1577
	cpi R20,13
	brlo L327
X80:
	.dbline -2
L312:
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
	.dbline 1592
;   //}
; }
; /*************************************************/
; unsigned char MOB_ERROR_CHECKER(void)
; {
	.dbline 1593
;  unsigned char error = 0;
	clr R16
	.dbline 1596
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L334
X82:
	.dbline 1596
	.dbline 1597
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1599
; 	//CANSTMOB != BIT4;
; 	}
L334:
	.dbline 1600
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L336
X83:
	.dbline 1600
	.dbline 1601
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1603
; 	//CANSTMOB != BIT3;
; 	}
L336:
	.dbline 1604
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L338
X84:
	.dbline 1604
	.dbline 1605
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1607
; 	//CANSTMOB != BIT2;
; 	}
L338:
	.dbline 1608
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L340
X85:
	.dbline 1608
	.dbline 1609
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1611
; 	//CANSTMOB != BIT1;
; 	}
L340:
	.dbline 1612
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L342
X86:
	.dbline 1612
	.dbline 1613
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1615
; 	//CANSTMOB != BIT0;
; 	}
L342:
	.dbline 1621
;  
;  //MOB_error_counter++;
;  //if (error == 0)
;  //	NOP();
; 	
;  return error;
	.dbline -2
L333:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e STANDBY_MODE _STANDBY_MODE fV
	.even
_STANDBY_MODE::
	.dbline -1
	.dbline 1625
; }
; /*************************************************/
; void STANDBY_MODE(void)
; {
	.dbline 1626
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L344:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ENABLE_MODE _ENABLE_MODE fV
;              i -> R16
	.even
_ENABLE_MODE::
	.dbline -1
	.dbline 1630
; }
; /*************************************************/
; void ENABLE_MODE(void)
; {
	.dbline 1631
;  unsigned char i=0;
	.dbline 1634
;  
;  //canbus_status = FREE;
;  completed_CAN_tx = YES;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1637
;  //frame_count = 0;
;  //start_parameter_dump = NO;
;  i = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R16,10
	xjmp L347
L346:
	.dbline 1638
;  while (i < LAST_TRANSMIT_MOB_NUMBER){
	.dbline 1639
; 	WDR();
	wdr
	.dbline 1640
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
	.dbline 1641
; 	i++;
	inc R16
	.dbline 1642
; 	}
L347:
	.dbline 1638
	cpi R16,13
	brlo L346
X87:
	.dbline 1643
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L345:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e CAN_FUNCTIONS _CAN_FUNCTIONS fV
	.even
_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1647
; }
; /*************************************************/
; void CAN_FUNCTIONS(void)
; {
	.dbline 1653
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  //PARAMETER_UPDATE();
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L351
X88:
	.dbline 1653
	.dbline 1655
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1656
; 	}
L351:
	.dbline 1658
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L353
X89:
	.dbline 1658
	.dbline 1659
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1662
; 		
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1663
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1665
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1666
; 	}		
L353:
	.dbline 1668
;  		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L355
X90:
	.dbline 1668
	xjmp L358
L357:
	.dbline 1670
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L358:
	.dbline 1669
	xjmp L357
L355:
	.dbline -2
L350:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.c
_CANPAGE_temp::
	.blkb 1
	.dbsym e CANPAGE_temp _CANPAGE_temp c
_canbus_status_buffer::
	.blkb 15
	.dbsym e canbus_status_buffer _canbus_status_buffer A[15:15]c
_completed_CAN_tx::
	.blkb 1
	.dbsym e completed_CAN_tx _completed_CAN_tx c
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
