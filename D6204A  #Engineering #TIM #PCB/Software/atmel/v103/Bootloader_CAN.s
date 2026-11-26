	.module Bootloader_CAN.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader_CAN.c
	.dbfunc e BOOTLOADER_CANRX _BOOTLOADER_CANRX fV
;           flag -> R12
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_BOOTLOADER_CANRX::
	xcall push_xgsetF03C
	mov R10,R16
	.dbline -1
	.dbline 634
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
; extern unsigned char destination_address , message_type, message_type_response , length;
; extern unsigned char flags, frame_count, mob_temp ;
; extern unsigned char completed_CAN_tx;
; 
; 
; extern unsigned char message_index;//, flag_index = 0;
; //unsigned char canbus_status = FREE;//, canbus_status_page_hold = NO;
; extern unsigned char canbus_status_buffer[NO_MOb_buffers];
; //unsigned char fragmented_frame = NO;
; 
; extern unsigned char pointer_index;
; //unsigned int interrupt_counter = 0;
; //unsigned char dashboard_initializing = YES;
; //unsigned int tx_interrupt_counter = 0;
; //unsigned int can_data_rx = 0;
; //unsigned int dashboard_counter_buffer[100];
; //unsigned char dashboard_index = 0;
; //unsigned int MOB_error_counter = 0;
; //unsigned char dashboard_count =0;
; 						
; extern unsigned char CANPAGE_temp;
; 
; extern unsigned int rx_pointer_index;
; //unsigned char permit_last_frame = YES;
; extern CanBuffer buffer_MOb[40];
; extern CanBuffer MOb_buffer[NO_MOb_buffers];
; extern unsigned char index_mob;	
; extern unsigned char mob_counter;
; extern unsigned char reboot_device;
; //unsigned char Last_Fragmented_Frame_MOB_Number;
; extern unsigned char MOB_buffer_free;
; extern unsigned char MOB_error;
; extern unsigned char canbus_status, canbus_status_page_hold;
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
; extern const int crcTable[];
; 
; extern void BOOTLOADER_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; int BOOTLOADER_getMessageCrc1(char* data, int length, int crc);
; 
; /** Compute the CRC for a byte - private inline version */
; #define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
; 
; //#pragma text:bootloader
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
; /********************************************************
; #ifdef INTERRUPT
; /** CAN interrupt handler 
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
;  unsigned char i,j;
;  
;  COM_ACTIVITY_LED_ON;
;  
;  WDR();
;  
;  MOB_error = YES;
;  CANPAGE_temp = CANPAGE;
;  
;  //if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
;  if ((CANGIT & (BIT6 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
;  	MOB_error = YES;
; 	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
; 	   CANGIT |= BIT6;
; 	   STANDBY_MODE();
; 	   }
; 	//if ((CANGIT & BIT4) != 0)	//FRAME BUFFER RECEIVE 
; 	//   CANGIT |= BIT4;
; 	if ((CANGIT & BIT3) != 0)
; 	   CANGIT |= BIT3;
; 	if ((CANGIT & BIT2) != 0)
; 	   CANGIT |= BIT2;
; 	if ((CANGIT & BIT1) != 0)
; 	   CANGIT |= BIT1;
; 	if ((CANGIT & BIT0) != 0)
; 	   CANGIT |= BIT0;
; 	}
; 
; // if ((CANGIT & BIT4) != 0){	//FRAME BUFFER RECEIVE 
;    //CANGIT |= BIT4;
; 	EQ_LED_ON;
; 	
;    if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
;  	  CANPAGE = (0x00 << 4);		// select MOb0
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 //CANRX_buffer(0);
; 		 BOOTLOADER_CANRX(0);
; 		  		 
; 		 MOB_error = NO;
; 	   	 }
; 	  else{
; 		 MOb_buffer[0].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		 }
; 		
; 			
; 	  CANSTMOB = 0x00;   			// reset MOb0 status
; 	  CANCDMOB = 0x98;			// reception enable
; 	  
; 	  }
; 
;    if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
;  	  CANPAGE = (0x01 << 4);		// select MOb1
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_CANRX_buffer(1);
; 		 //CANRX(1);
; 		  		 
; 	   	 MOB_error = NO;
; 	   	 }
; 	  else{
; 		 MOb_buffer[1].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		 }
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb1 status
; 	  //CANCDMOB = 0xD8;			// reception enable
; 	  CANCDMOB = 0x98;			// reception enable
; 	  
; 	  //if (MOB_error == NO)
; 	  // 	 CANTX(MOB_buffer_free);
; 	  }
;    
;    if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
;  	  CANPAGE = (0x02 << 4);		// select MOb2
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_CANRX_buffer(2);
; 		 //CANRX(2);
; 		  		 	 
; 	   	 MOB_error = NO;
; 	   	 }
; 	  else{
; 		 MOb_buffer[2].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		 }
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb2 status
; 	  //CANCDMOB = 0xD8;			// reception enable
; 	  CANCDMOB = 0x98;			// reception enable
; 	  
; 	  //if (MOB_error == NO)
; 	  //  CANTX(MOB_buffer_free);
; 	  }
;    
;    if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
;  	  CANPAGE = (0x03 << 4);		// select MOb3
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_CANRX_buffer(3);
; 		 //CANRX(3);
; 		  
; 		 	 
; 	   	 MOB_error = NO;
; 	   	 }
; 	  else{
; 		 MOb_buffer[3].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		 }
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb3 status
; 	  //CANCDMOB = 0xD8;			// reception enable
; 	  CANCDMOB = 0x98;			// reception enable
; 	  
; 	  //if (MOB_error == NO)
; 	  // 	 CANTX(MOB_buffer_free);
; 	  }
; 
;   if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
;  	  CANPAGE = (0x04 << 4);		// select MOb4
; 	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	 BOOTLOADER_CANRX_buffer(4);
; 		 //CANRX(4);
; 	   	 MOB_error = NO;
; 	   	 }
; 	  else{
; 		 MOb_buffer[4].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		 }
; 		
; 	  CANSTMOB = 0x00;   			// reset MOb4 status
; 	  CANCDMOB = 0x98;			// reception enable
; 	  //CANTX(9);
; 	  //if (MOB_error == NO)
; 	  // 	 CANTX(MOB_buffer_free);
; 	  }
;     
; 	if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
;  	   CANPAGE = (0x05 << 4);		// select MOb5
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	  BOOTLOADER_CANRX_buffer(5);
; 		  //CANRX(5);
; 		  		  	 
; 	   	  MOB_error = NO;
; 	   	  }
; 	   else{
; 		  MOb_buffer[5].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		  }
; 	   
; 	   CANSTMOB = 0x00;   			// reset MOb5 status
; 	   CANCDMOB = 0x98;			// reception enable
; 	   //CANTX(9);
; 	   //if (MOB_error == NO)
; 	   //	 CANTX(MOB_buffer_free);
; 	   }
; 
; 	
;    if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
;  	   CANPAGE = (0x06 << 4);		// select MOb6
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	  BOOTLOADER_CANRX_buffer(6);
; 		  //CANRX(6);
; 		  		  	 
; 	   	  MOB_error = NO;
; 	   	  }
; 	   else{
; 		  MOb_buffer[6].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		  }
; 	   CANSTMOB = 0x00;   			// reset MOb6 status
; 	   CANCDMOB = 0x98;			// reception enable
; 	   //CANTX(9);
; 	   //if (MOB_error == NO)
; 	   //	 CANTX(MOB_buffer_free);
; 	   }
;     
; 	
; 	if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
;  	   
; 	   while (mob_counter != index_mob){
; 		  WDR();
; 		  MOb_buffer[14] = buffer_MOb[mob_counter];
; 		  BOOTLOADER_DASHBOARD_RESPONSE_SETUP(14);
; 		  if (mob_counter < 39)
; 	 	 	mob_counter++;
; 	 	  else
; 	 	    mob_counter = 0;
; 	     }
; 	
; 	   CANPAGE = (0x07 << 4);		// select MOb7
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	  //CANRX_buffer(7);
; 		  BOOTLOADER_CANRX(7);
; 		  	 
; 	   	  MOB_error = NO;
; 	   	  }
; 		   
; 	   else{
; 		  MOb_buffer[7].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		  }
; 	   
; 	   CANSTMOB = 0x00;   			// reset MOb7 status
; 	   CANCDMOB = 0x98;			// reception enable
; 	   //CANTX(9);
; 	   if (MOB_error == NO){
; 	   	 BOOTLOADER_CANTX(MOB_buffer_free);
; 		 //NOP();
; 		 }
; 	   }
;     
; 	if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
;  	   CANPAGE = (0x08 << 4);		// select MOb8
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	  //CANRX_buffer(8);
; 		  BOOTLOADER_CANRX(8);
; 		  		  	 
; 	   	  MOB_error = NO;
; 	   	  }
; 	   else{
; 		  MOb_buffer[8].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		}
; 		
; 	   CANSTMOB = 0x00;   			// reset MOb8 status
; 	   CANCDMOB = 0x98;			// reception enable
; 	   //CANTX(9);
; 	   if (MOB_error == NO)
; 	   	 BOOTLOADER_CANTX(MOB_buffer_free);
; 	   }
;     
; 	if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
;  	   CANPAGE = (0x09 << 4);		// select MOb9
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
; 	   	  BOOTLOADER_CANRX(9);
; 	   	  MOB_error = NO;
; 	   	  }
; 	   else{
; 		  MOb_buffer[9].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
; 		}
; 		
; 	   CANSTMOB = 0x00;   			// reset MOb8 status
; 	   CANCDMOB = 0x98;			// reception enable
; 	   if (MOB_error == NO)
; 	   	 BOOTLOADER_CANTX(MOB_buffer_free);
; 	   }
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
;  //}
;  
; // if (MOB_error){
;  	//CANIE2 = 0x00;
;  	//CANIE1 = 0x00;
; 	//NOP();
; 	//}
;  
;  
;  CANPAGE = CANPAGE_temp;
;  
; }
; 
; /**********************************************************/
; void BOOTLOADER_CANRX(unsigned char MOB_identifier)
; {
	.dbline 635
;  unsigned char message_length = 0;
	clr R22
	.dbline 636
;  unsigned char i = 0;
	clr R20
	.dbline 639
;  unsigned char flag;
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 640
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
	.dbline 642
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X4
	xjmp L6
X4:
X0:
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
	breq X5
	xjmp L6
X5:
X1:
	.dbline 642
	.dbline 645
;   	 //can_data_rx++;
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 652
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
	.dbline 654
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
	.dbline 655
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
	.dbline 656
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
	.dbline 657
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
	.dbline 658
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
	.dbline 660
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
	.dbline 661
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
	.dbline 662
; 	 flag = MOb_buffer[MOB_identifier].flags;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R12,z+0
	.dbline 684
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
	xjmp L18
L17:
	.dbline 685
; 	 while(i < message_length){
	.dbline 686
; 	   	  WDR();
	wdr
	.dbline 687
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 688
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
	.dbline 689
; 		  i++;
	inc R20
	.dbline 690
; 		  }
L18:
	.dbline 685
	cp R20,R22
	brlo L17
X2:
	xjmp L22
L21:
	.dbline 691
;      while(i < BUFFER_SIZE){
	.dbline 692
; 	      WDR();
	wdr
	.dbline 693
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
	.dbline 694
; 		  i++;
	inc R20
	.dbline 695
; 		  }
L22:
	.dbline 691
	cpi R20,8
	brlo L21
X3:
	.dbline 700
;  	 
; 	 //if (MOb_buffer[MOB_identifier].flags == 3)
; 	 //	rx_pointer_index = 0;
; 		
; 	 BOOTLOADER_DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _BOOTLOADER_DASHBOARD_RESPONSE_SETUP
	.dbline 701
; 	 }
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r flag 12 c
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e BOOTLOADER_CANRX_buffer _BOOTLOADER_CANRX_buffer fV
;           flag -> R12
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_BOOTLOADER_CANRX_buffer::
	xcall push_xgsetF03C
	mov R10,R16
	.dbline -1
	.dbline 706
; }
; 
; /**********************************************************/
; void BOOTLOADER_CANRX_buffer(unsigned char MOB_identifier)
; {
	.dbline 707
;  unsigned char message_length = 0;
	clr R22
	.dbline 708
;  unsigned char i = 0;
	clr R20
	.dbline 711
;  unsigned char flag;
;  
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 712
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
	.dbline 714
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X11
	xjmp L27
X11:
X6:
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
	breq X12
	xjmp L27
X12:
X7:
	.dbline 714
	.dbline 717
;   	 //can_data_rx++;
;  
; 	 completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 724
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
	.dbline 726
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
	.dbline 727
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
	.dbline 728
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
	.dbline 729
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
	.dbline 730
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
	.dbline 732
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
	.dbline 733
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
	.dbline 734
; 	 flag = MOb_buffer[MOB_identifier].flags;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R12,z+0
	.dbline 751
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
; 	 	   	 //for (i = 0; i < BUFFER_SIZE; i++){
; 	 //  	  WDR();
; 	//	  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
; 	//	  }*/
; 	 //for (i = 0; i < message_length; i++){
; 	 i = 0;
	xjmp L39
L38:
	.dbline 752
; 	 while(i < BUFFER_SIZE){
	.dbline 753
; 	   	  WDR();
	wdr
	.dbline 754
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 755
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
	.dbline 756
; 		  i++;
	inc R20
	.dbline 757
; 		  }
L39:
	.dbline 752
	cpi R20,8
	brlo L38
X8:
	xjmp L43
L42:
	.dbline 758
;      while(i < message_length){
	.dbline 759
; 	      WDR();
	wdr
	.dbline 760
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
	.dbline 761
; 		  i++;
	inc R20
	.dbline 762
; 		  }
L43:
	.dbline 758
	cp R20,R22
	brlo L42
X9:
	.dbline 763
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
	.dbline 765
; 	 //if (index_mob < sizeof(buffer_MOb)-1)
; 	 if (index_mob < 39)
	lds R24,_index_mob
	cpi R24,39
	brsh L46
X10:
	.dbline 766
; 	  	index_mob++;
	subi R24,255    ; addi 1
	sts _index_mob,R24
	xjmp L47
L46:
	.dbline 768
; 	 else
; 	    index_mob = 0;
	clr R2
	sts _index_mob,R2
L47:
	.dbline 769
; 	}
L27:
	.dbline -2
L25:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r flag 12 c
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e BOOTLOADER_getMessageCrc1 _BOOTLOADER_getMessageCrc1 fI
;           temp -> R12
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R18,R19
;           data -> R16,R17
	.even
_BOOTLOADER_getMessageCrc1::
	xcall push_xgset303C
	ldd R10,y+6
	ldd R11,y+7
	.dbline -1
	.dbline 793
; }
; //#endif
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
; int BOOTLOADER_getMessageCrc1(char* data, int length, int crc)
; {
	.dbline 797
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L52
L49:
	.dbline 797
	.dbline 798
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
	.dbline 799
; 	 temp = data[ix];
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 800
; 	 }
L50:
	.dbline 797
	subi R20,255  ; offset = 1
	sbci R21,255
L52:
	.dbline 797
	cp R20,R18
	cpc R21,R19
	brlt L49
X13:
	.dbline 801
;  return crc;
	movw R16,R10
	.dbline -2
L48:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r temp 12 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pc
	.dbend
	.dbfunc e BOOTLOADER_CANreset _BOOTLOADER_CANreset fV
;              j -> R18
;              i -> R16
	.even
_BOOTLOADER_CANreset::
	.dbline -1
	.dbline 806
; }
; //#pragma text:text
; /***********************************************************/
; void BOOTLOADER_CANreset(void)
; {
	.dbline 807
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 807
	clr R18
	xjmp L55
L54:
	.dbline 808
;  while (i < 1){   //RX MObs (First Frame of Messages)
	.dbline 809
;    	 WDR();
	wdr
	.dbline 811
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 813
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 815
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 817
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
	.dbline 818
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
	.dbline 819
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
	.dbline 820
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
	.dbline 821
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
	.dbline 822
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 823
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
	.dbline 824
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 827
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
	.dbline 828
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
	.dbline 831
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 832
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 833
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 834
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 836
;  	 
; 	 WDR();
	wdr
	.dbline 839
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 840
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 842
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 843
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 845
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 846
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 850
; 
; //	 for (j=0; j < BUFFER_SIZE; j++)
; //	 	 CANMSG = 0;
;  	 i++;
	inc R16
	.dbline 851
; 	 }
L55:
	.dbline 808
	cpi R16,1
	brsh X22
	xjmp L54
X22:
X14:
	xjmp L66
L65:
	.dbline 853
;   
;   while (i <= LAST_FRAGMENTED_FRAME_MOB_NUMBER){   //RX MObs (Message Frames)
	.dbline 854
;  	 WDR();
	wdr
	.dbline 856
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 858
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 861
;  	 // CAN MOb Control and DLC Register
;  	 //CANCDMOB = 0xD8;
; 	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 863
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
	.dbline 864
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 865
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
	.dbline 866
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
	.dbline 867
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
	.dbline 868
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 869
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
	.dbline 870
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 873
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
	.dbline 874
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
	.dbline 875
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
	.dbline 878
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 880
;  	 //CANIDM3 = 0xFF;
; 	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 881
; 	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 882
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 884
;  	 
; 	 WDR();
	wdr
	.dbline 887
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 888
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 890
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 891
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 893
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 894
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 898
; 
; 	// for (j=0; j < BUFFER_SIZE; j++)
; 	 //	 CANMSG = 0;
;  	 i++;
	inc R16
	.dbline 899
; 	 }
L66:
	.dbline 853
	ldi R24,4
	cp R24,R16
	brlo X23
	xjmp L65
X23:
X15:
	xjmp L78
L77:
	.dbline 901
;  
;  while (i <= (LAST_FRAGMENTED_FRAME_MOB_NUMBER+2)){  //RX MObs (General Frame Messages)
	.dbline 902
;   	 WDR();
	wdr
	.dbline 904
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 906
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 908
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 910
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
	.dbline 911
; 	 MOb_buffer[i].flags = 0;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 912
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
	.dbline 913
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
	.dbline 914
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
	.dbline 915
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 916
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
	.dbline 917
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 920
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
	.dbline 921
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
	.dbline 925
; 	 //CANIDT3 = MOb_buffer[i].message_type;
; 	   
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 926
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 927
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 928
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 944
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
	.dbline 945
;  	 }
L78:
	.dbline 901
	ldi R24,6
	cp R24,R16
	brlo X24
	xjmp L77
X24:
X16:
	xjmp L89
L88:
	.dbline 947
; 	
;  while (i <= (LAST_FRAGMENTED_FRAME_MOB_NUMBER+3)){   //RX MObs (End of Start Upgrade Message)
	.dbline 948
;  	 WDR();
	wdr
	.dbline 950
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 952
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 954
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 957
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
	.dbline 958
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
	.dbline 959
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
	.dbline 960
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
	.dbline 961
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
	.dbline 962
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 963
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
	.dbline 964
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 967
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
	.dbline 968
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
	.dbline 969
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
	.dbline 972
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 974
;  	 //CANIDM3 = 0xFF;
; 	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 975
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 976
; 	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 978
;  	 
; 	 WDR();
	wdr
	.dbline 992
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
	.dbline 993
; 	 }
L89:
	.dbline 947
	ldi R24,7
	cp R24,R16
	brlo X25
	xjmp L88
X25:
X17:
	xjmp L101
L100:
	.dbline 997
;  
;   
;   
;   while (i <= (FIRST_TRANSMIT_MOB_NUMBER-1)){  //RX MObs (General Frame Messages)
	.dbline 998
;   	 WDR();
	wdr
	.dbline 1000
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1002
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1004
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1006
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
	.dbline 1007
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
	.dbline 1008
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
	.dbline 1009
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
	.dbline 1010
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
	.dbline 1011
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1012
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
	.dbline 1013
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1016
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
	.dbline 1017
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
	.dbline 1020
; 	 	  
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0xFC;
	ldi R24,252
	sts 244,R24
	.dbline 1021
;  	 CANIDM3 = 0x00;
	clr R2
	sts 245,R2
	.dbline 1022
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1023
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1025
; 	 	 
; 	 WDR();
	wdr
	.dbline 1039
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
	.dbline 1040
;  	 }
L101:
	.dbline 997
	ldi R24,10
	cp R24,R16
	brlo X26
	xjmp L100
X26:
X18:
	xjmp L112
L111:
	.dbline 1042
; 	 
;   while (i < FIRST_TRANSMIT_MOB_NUMBER){   //RX MObs (General End of Message Frames)
	.dbline 1044
;   
;    	 WDR();
	wdr
	.dbline 1046
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1048
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1050
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1053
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
	.dbline 1054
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
	.dbline 1055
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
	.dbline 1056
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
	.dbline 1057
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
	.dbline 1058
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1059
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
	.dbline 1060
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1063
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
;  	 CANIDM4 = 0xFC;
	ldi R24,252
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
	.dbline 1086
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
	.dbline 1087
; 	 }
L112:
	.dbline 1042
	cpi R16,11
	brsh X27
	xjmp L111
X27:
X19:
	xjmp L123
L122:
	.dbline 1089
;  
;  while (i < LAST_TRANSMIT_MOB_NUMBER){  //TX MObs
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
;  	 CANCDMOB = 0x56;
	ldi R24,86
	sts 239,R24
	.dbline 1098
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
	.dbline 1099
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
	.dbline 1100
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
	.dbline 1101
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1102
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
	.dbline 1103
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
	.dbline 1104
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
	.dbline 1105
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
	.dbline 1112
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
	.dbline 1115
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
	.dbline 1118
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
	.dbline 1120
; 	  	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1121
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1122
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 1123
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1125
; 	 
; 	 WDR();
	wdr
	.dbline 1139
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
	.dbline 1140
;  	 }
L123:
	.dbline 1089
	cpi R16,13
	brsh X28
	xjmp L122
X28:
X20:
	xjmp L138
L137:
	.dbline 1142
;    
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 1143
;  	 WDR();
	wdr
	.dbline 1145
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1147
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1149
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 1151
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
	.dbline 1152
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
	.dbline 1153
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
	.dbline 1155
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
	.dbline 1156
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1157
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,15
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1158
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
	.dbline 1159
; 	 canbus_status_buffer[i] = FREE;
	ldi R24,<_canbus_status_buffer
	ldi R25,>_canbus_status_buffer
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1162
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
	.dbline 1163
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
	.dbline 1166
; 	 	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 1167
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 1168
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 1169
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 1171
; 	 
; 	 WDR();
	wdr
	.dbline 1185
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
	.dbline 1186
;  	 }
L138:
	.dbline 1142
	cpi R16,14
	brne X29
	xjmp L137
X29:
X21:
	.dbline -2
L53:
	.dbline 0 ; func end
	ret
	.dbsym r j 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e BOOTLOADER_CANinit _BOOTLOADER_CANinit fV
;           temp -> <dead>
	.even
_BOOTLOADER_CANinit::
	.dbline -1
	.dbline 1191
; 
; }
; /***********************************************************/
; void BOOTLOADER_CANinit(void)
; {
	.dbline 1194
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 1195
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 1198
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 1199
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 1201
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 1203
;  // CAN General Control Register
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 1205
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 1207
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 1209
;  // CAN General Interrupt Enable Register
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1; //PG 253
	ldi R24,238
	sts 219,R24
	.dbline 1211
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 1212
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 1213
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 1216
;  
;  // CAN Enable MOb Registers
;  CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 1217
;  CANEN1 = 0xFF;
	sts 221,R24
	.dbline 1219
;  // CAN Enable Interrupt MOb Registers
;  CANIE2 = 0xFF;
	sts 222,R24
	.dbline 1220
;  CANIE1 = 0xFF;
	sts 223,R24
	.dbline 1222
;  // CAN Status Interrupt MOb Registers
;  CANSIT2 = 0x00;
	sts 224,R2
	.dbline 1223
;  CANSIT1 = 0x00;
	sts 225,R2
	.dbline 1225
; 
;  completed_CAN_tx = YES;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1226
;  index_mob = 0;	
	sts _index_mob,R2
	.dbline 1227
;  mob_counter = 0;
	sts _mob_counter,R2
	.dbline 1228
;  reboot_device = NO;
	sts _reboot_device,R2
	.dbline 1230
;  //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
;  MOB_buffer_free = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R24,11
	sts _MOB_buffer_free,R24
	.dbline 1231
;  MOB_error = NO;
	sts _MOB_error,R2
	.dbline -2
L148:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbstruct 0 7 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 message_error c
	.dbfield 5 received_length i
	.dbend
	.dbfunc e BOOTLOADER_MultiFrameMessageReception _BOOTLOADER_MultiFrameMessageReception fS[.1]
;           temp -> <dead>
; last_frame_data -> R10
;   no_of_frames -> R10
;    buffer_size -> y+20
;      MOB_index -> R12,R13
;          flags -> R14
; message_buffer -> R22,R23
;    MessageTemp -> R20,R21
	.even
_BOOTLOADER_MultiFrameMessageReception::
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R20,R18
	ldd R22,y+14
	ldd R23,y+15
	ldd R14,y+16
	ldd R12,y+18
	ldd R13,y+19
	.dbline -1
	.dbline 1378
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
; MultiFrameMessage BOOTLOADER_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
; 		 char *message_buffer, unsigned char flags, unsigned MOB_index,
; 		 unsigned int buffer_size)
; {
	.dbline 1383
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
	.dbline 1384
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
	.dbline 1387
; 		
; 	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
; 	 if (flags == 2){
	mov R24,R14
	cpi R24,2
	breq X33
	xjmp L151
X33:
X30:
	.dbline 1387
	.dbline 1388
; 	   	COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 1390
; 		//fragmented_frame = YES;
; 		rx_pointer_index = 0;
	clr R2
	clr R3
	sts _rx_pointer_index+1,R3
	sts _rx_pointer_index,R2
	.dbline 1393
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
	.dbline 1394
; 		MessageTemp.length = (MessageTemp.length << 8);  
	mov R3,R2
	clr R2
	std z+1,R3
	std z+0,R2
	.dbline 1395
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
	.dbline 1397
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
	.dbline 1398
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
	.dbline 1399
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
	.dbline 1401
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
	.dbline 1402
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
	.dbline 1403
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
	.dbline 1404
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
	.dbline 1405
; 		rx_pointer_index = 4;
	ldi R24,4
	ldi R25,0
	sts _rx_pointer_index+1,R25
	sts _rx_pointer_index,R24
	.dbline 1406
; 		}
	xjmp L152
L151:
	.dbline 1407
; 	 else if (flags == 0){
	tst R14
	breq X34
	xjmp L168
X34:
X31:
	.dbline 1407
	.dbline 1408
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
	.dbline 1409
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
	.dbline 1410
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
	.dbline 1411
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
	.dbline 1412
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
	.dbline 1413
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
	.dbline 1414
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
	.dbline 1415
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
	.dbline 1416
; 		rx_pointer_index = rx_pointer_index + 8;
	lds R24,_rx_pointer_index
	lds R25,_rx_pointer_index+1
	adiw R24,8
	sts _rx_pointer_index+1,R25
	sts _rx_pointer_index,R24
	.dbline 1417
; 		}
	xjmp L169
L168:
	.dbline 1418
;     else if (flags == 1){
	mov R24,R14
	cpi R24,1
	breq X35
	xjmp L185
X35:
X32:
	.dbline 1418
	.dbline 1420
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
	.dbline 1421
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
	.dbline 1422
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
	.dbline 1423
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
	.dbline 1424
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
	.dbline 1425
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
	.dbline 1426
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
	.dbline 1427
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
	.dbline 1428
; 		rx_pointer_index = rx_pointer_index + buffer_size;
	lds R2,_rx_pointer_index
	lds R3,_rx_pointer_index+1
	ldd R0,y+20
	ldd R1,y+21
	add R2,R0
	adc R3,R1
	sts _rx_pointer_index+1,R3
	sts _rx_pointer_index,R2
	.dbline 1433
; 				   
;    		//if (rx_pointer_index != MessageTemp.length){
; 		//   MessageTemp.message_error = YES;
; 		 //  }
; 		MessageTemp.received_length = rx_pointer_index;
	movw R30,R20
	std z+6,R3
	std z+5,R2
	.dbline 1435
; 		//COM_ACTIVITY_LED_OFF;
;    		}
L185:
L169:
L152:
	.dbline 1437
; 
;   return MessageTemp;
	ldd R2,y+10
	ldd R3,y+11
	ldi R16,7
	ldi R17,0
	st -y,R3
	st -y,R2
	st -y,R21
	st -y,R20
	xcall asgnblk
	.dbline -2
L149:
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
	.dbfunc e BOOTLOADER_CANTX _BOOTLOADER_CANTX fV
;              j -> R12
; message_length -> R22
;              i -> R10
; MOB_identifier -> R20
	.even
_BOOTLOADER_CANTX::
	xcall push_xgsetF03C
	mov R20,R16
	.dbline -1
	.dbline 1443
; }
; 
; /**********************************************************/
; void BOOTLOADER_CANTX(unsigned char MOB_identifier)
; //void CANTX(void)
; {
	.dbline 1444
;  unsigned char message_length = 6;
	ldi R22,6
	.dbline 1445
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 1445
	clr R12
	.dbline 1448
; 
;  
;  if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
	lds R2,217
	sbrs R2,0
	rjmp L203
X36:
	.dbline 1448
	.dbline 1449
;  	STANDBY_MODE();  // GOTO STANDBY MODE
	xcall _STANDBY_MODE
	.dbline 1450
; 	}
	xjmp L204
L203:
	.dbline 1451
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
	breq X41
	xjmp L205
X41:
X37:
	.dbline 1451
	.dbline 1453
;  	//CANGCON |= BIT1; // LEAVE STANDBY MODE
; 	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
	lds R2,_completed_CAN_tx
	tst R2
	breq X42
	xjmp L208
X42:
X38:
	.dbline 1453
	.dbline 1456
;  	// COM_ACTIVITY_LED_ON;
; 	 
; 	 WDR();
	wdr
	.dbline 1458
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
	.dbline 1459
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
	.dbline 1460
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
	.dbline 1461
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
	.dbline 1463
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
	.dbline 1464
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
	.dbline 1465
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
	.dbline 1468
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 1470
; 	 
;    	  for (i = 0; i < length; i++){
	clr R10
	xjmp L219
L216:
	.dbline 1470
	.dbline 1471
; 	   	  WDR();
	wdr
	.dbline 1472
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
	.dbline 1473
; 	  	  }
L217:
	.dbline 1470
	inc R10
L219:
	.dbline 1470
	lds R2,_length
	cp R10,R2
	brlo L216
X39:
	.dbline 1476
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
	.dbline 1479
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
	.dbline 1482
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
	.dbline 1485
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
	.dbline 1490
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 1491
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
	.dbline 1493
; 	  
; 	  canbus_status = TRANSMITTING;
	ldi R24,64
	sts _canbus_status,R24
	.dbline 1495
; 	  // CAN Page MOb Register
;  	  canbus_status_page_hold = (MOB_identifier << 4);
	mov R24,R20
	andi R24,#0x0F
	swap R24
	sts _canbus_status_page_hold,R24
	.dbline 1505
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
	rjmp L227
X40:
	.dbline 1505
	.dbline 1506
; 	  	 completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1507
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
	.dbline 1508
; 	  	 canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1511
; //		 canbus_status_buffer[MOB_identifier] = FREE;
; 		 //COM_ACTIVITY_LED_OFF;
; 	  	 }
L227:
	.dbline 1512
; 	  }
L208:
	.dbline 1513
; 	}
L205:
L204:
	.dbline -2
L202:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r j 12 c
	.dbsym r message_length 22 c
	.dbsym r i 10 c
	.dbsym r MOB_identifier 20 c
	.dbend
	.dbfunc e BOOTLOADER_CANTX_BUFFER_CHECK _BOOTLOADER_CANTX_BUFFER_CHECK fV
;              i -> R20
	.even
_BOOTLOADER_CANTX_BUFFER_CHECK::
	st -y,R20
	.dbline -1
	.dbline 1517
; }
; /**********************************************************/
; void BOOTLOADER_CANTX_BUFFER_CHECK(void)
; {
	.dbline 1521
;  unsigned char i;
;   
;  //else{ 
;   i = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R20,11
	xjmp L232
L231:
	.dbline 1522
;   while (i < LAST_TRANSMIT_MOB_NUMBER){
	.dbline 1523
; 	WDR();
	wdr
	.dbline 1525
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
	breq L234
X43:
	.dbline 1525
	.dbline 1526
; 	   CANPAGE = (i << 4) & 0xF0;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	andi R24,240
	sts 237,R24
	.dbline 1527
; 	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	lds R24,238
	andi R24,31
	breq L237
X44:
	.dbline 1527
	.dbline 1528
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
	.dbline 1529
; 		  CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 1530
; 		  if (MOB_buffer_free == i){
	lds R2,_MOB_buffer_free
	cp R2,R20
	brne L240
X45:
	.dbline 1530
	.dbline 1531
; 		  	 frame_count = 0;			  // resend frame
	clr R2
	sts _frame_count,R2
	.dbline 1533
; 			 //completed_CAN_tx = YES;
; 			 }
L240:
	.dbline 1534
; 		  }
L237:
	.dbline 1535
; 	   if ((CANSTMOB & BIT6) != 0x00){
	lds R2,238
	sbrs R2,6
	rjmp L242
X46:
	.dbline 1535
	.dbline 1536
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1537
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
	.dbline 1538
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1539
; 		  }
L242:
	.dbline 1540
; 	  }
L234:
	.dbline 1541
; 	i++;
	inc R20
	.dbline 1542
; 	}
L232:
	.dbline 1522
	cpi R20,13
	brsh X50
	xjmp L231
X50:
X47:
	.dbline 1544
;  
;   i = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R20,11
	xjmp L246
L245:
	.dbline 1545
;   while(i < LAST_TRANSMIT_MOB_NUMBER){
	.dbline 1546
;     WDR();
	wdr
	.dbline 1548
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
	brne L248
X48:
	.dbline 1548
	.dbline 1549
; 	   	  MOB_buffer_free = i;
	sts _MOB_buffer_free,R20
	.dbline 1550
; 	  	  completed_CAN_tx = YES; //allow_tx = NO;
	ldi R24,1
	sts _completed_CAN_tx,R24
	.dbline 1551
; 		  canbus_status = FREE;
	sts _canbus_status,R24
	.dbline 1552
; 	  	  }
L248:
	.dbline 1554
; 	//   }
; 	i++;
	inc R20
	.dbline 1555
; 	}
L246:
	.dbline 1545
	cpi R20,13
	brlo L245
X49:
	.dbline -2
L230:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbend
	.dbfunc e BOOTLOADER_MOB_ERROR_CHECKER _BOOTLOADER_MOB_ERROR_CHECKER fc
;          error -> R16
	.even
_BOOTLOADER_MOB_ERROR_CHECKER::
	.dbline -1
	.dbline 1560
;   //}
; }
; /*************************************************/
; unsigned char BOOTLOADER_MOB_ERROR_CHECKER(void)
; {
	.dbline 1561
;  unsigned char error = 0;
	clr R16
	.dbline 1564
;  
;  //COM_ACTIVITY_LED_OFF;
;  if ((CANSTMOB & BIT4) != 0){
	lds R2,238
	sbrs R2,4
	rjmp L252
X51:
	.dbline 1564
	.dbline 1565
; 	error |= BIT_ERROR;
	ori R16,32
	.dbline 1567
; 	//CANSTMOB != BIT4;
; 	}
L252:
	.dbline 1568
;  if ((CANSTMOB & BIT3) != 0){
	lds R2,238
	sbrs R2,3
	rjmp L254
X52:
	.dbline 1568
	.dbline 1569
;  	error |= STUFF_ERROR;
	ori R16,16
	.dbline 1571
; 	//CANSTMOB != BIT3;
; 	}
L254:
	.dbline 1572
;  if ((CANSTMOB & BIT2) != 0){
	lds R2,238
	sbrs R2,2
	rjmp L256
X53:
	.dbline 1572
	.dbline 1573
;  	error |= CRC_ERROR;
	ori R16,8
	.dbline 1575
; 	//CANSTMOB != BIT2;
; 	}
L256:
	.dbline 1576
;  if ((CANSTMOB & BIT1) != 0){
	lds R2,238
	sbrs R2,1
	rjmp L258
X54:
	.dbline 1576
	.dbline 1577
;  	error |= FORM_ERROR;
	ori R16,4
	.dbline 1579
; 	//CANSTMOB != BIT1;
; 	}
L258:
	.dbline 1580
;  if ((CANSTMOB & BIT0) != 0){
	lds R2,238
	sbrs R2,0
	rjmp L260
X55:
	.dbline 1580
	.dbline 1581
;  	error |= ACKNOWLEDGE_ERROR;
	ori R16,2
	.dbline 1583
; 	//CANSTMOB != BIT0;
; 	}
L260:
	.dbline 1589
;  
;  //MOB_error_counter++;
;  //if (error == 0)
;  //	NOP();
; 	
;  return error;
	.dbline -2
L251:
	.dbline 0 ; func end
	ret
	.dbsym r error 16 c
	.dbend
	.dbfunc e BOOTLOADER_STANDBY_MODE _BOOTLOADER_STANDBY_MODE fV
	.even
_BOOTLOADER_STANDBY_MODE::
	.dbline -1
	.dbline 1593
; }
; /*************************************************/
; void BOOTLOADER_STANDBY_MODE(void)
; {
	.dbline 1594
;  CANGCON &= ~BIT1;  //GOTO STANDBY MODE
	lds R24,216
	andi R24,253
	sts 216,R24
	.dbline -2
L262:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e BOOTLOADER_ENABLE_MODE _BOOTLOADER_ENABLE_MODE fV
;              i -> R16
	.even
_BOOTLOADER_ENABLE_MODE::
	.dbline -1
	.dbline 1598
; }
; /*************************************************/
; void BOOTLOADER_ENABLE_MODE(void)
; {
	.dbline 1599
;  unsigned char i=0;
	.dbline 1601
;  
;  canbus_status = FREE;
	ldi R24,1
	sts _canbus_status,R24
	.dbline 1602
;  completed_CAN_tx = YES;
	sts _completed_CAN_tx,R24
	.dbline 1603
;  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1605
;  //start_parameter_dump = NO;
;  i = FIRST_TRANSMIT_MOB_NUMBER;
	ldi R16,11
	xjmp L265
L264:
	.dbline 1606
;  while (i < LAST_TRANSMIT_MOB_NUMBER){
	.dbline 1607
; 	WDR();
	wdr
	.dbline 1608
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
	.dbline 1609
; 	i++;
	inc R16
	.dbline 1610
; 	}
L265:
	.dbline 1606
	cpi R16,13
	brlo L264
X56:
	.dbline 1611
;  CANGCON |= BIT1;
	lds R24,216
	ori R24,2
	sts 216,R24
	.dbline -2
L263:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e BOOTLOADER_CAN_FUNCTIONS _BOOTLOADER_CAN_FUNCTIONS fV
	.even
_BOOTLOADER_CAN_FUNCTIONS::
	.dbline -1
	.dbline 1615
; }
; /*************************************************/
; void BOOTLOADER_CAN_FUNCTIONS(void)
; {
	.dbline 1621
;  
;  //CANTX_BUFFER_CHECK();
;  //CAN_TX_TIMER();
;  //PARAMETER_UPDATE();
;  
;  if ((CANGSTA & (BIT0 | BIT2)) == 0){  
	lds R24,217
	andi R24,5
	brne L269
X57:
	.dbline 1621
	.dbline 1623
;  	// if previously in error passive mode and error cleared re-enable can bus
;  	ENABLE_MODE();
	xcall _ENABLE_MODE
	.dbline 1624
; 	}
L269:
	.dbline 1626
; 	
;  if (MOB_error){
	lds R2,_MOB_error
	tst R2
	breq L271
X58:
	.dbline 1626
	.dbline 1627
;  	MOB_error = NO;
	clr R2
	sts _MOB_error,R2
	.dbline 1630
; 		
; 	// CAN Identifier Mask Registers
;  	CANIE2 = 0x00;
	sts 222,R2
	.dbline 1631
;  	CANIE1 = 0x00;
	sts 223,R2
	.dbline 1633
; 	
; 	CANinit();
	xcall _CANinit
	.dbline 1634
; 	}		
L271:
	.dbline 1636
;  		
;  if (reboot_device){
	lds R2,_reboot_device
	tst R2
	breq L273
X59:
	.dbline 1636
	xjmp L276
L275:
	.dbline 1638
; 	while(1)
; 	 CLI(); //disable all interrupts
	cli
L276:
	.dbline 1637
	xjmp L275
L273:
	.dbline -2
L268:
	.dbline 0 ; func end
	ret
	.dbend
; 	}
; }
; 			
; //#pragma text:text
; 	
