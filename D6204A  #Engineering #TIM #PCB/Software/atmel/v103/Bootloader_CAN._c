// CAN.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "CANmsg.h"
#include "OpenGear.h"
#include "common.h"
#include "paramdef.h"

#define BUS_OFF_MODE				BIT7
#define TRANSMITTING				BIT6
#define BIT_ERROR					BIT5
#define STUFF_ERROR					BIT4
#define CRC_ERROR					BIT3
#define FORM_ERROR					BIT2
#define ACKNOWLEDGE_ERROR			BIT1
#define FREE	   					BIT0

#define COM_ACTIVITY_LED_ON	   PORTE |= BIT4
#define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT4
#define COM_ERROR_LED_ON	   PORTE |= BIT5
#define COM_ERROR_LED_OFF  	   PORTE &= ~BIT5
#define LOCK_LED_ON	   	   	   PORTE |= BIT0
#define LOCK_LED_OFF   	   	   PORTE &= ~BIT0
#define NO_LOCK_LED_ON	   	   PORTE |= BIT1
#define NO_LOCK_LED_OFF    	   PORTE &= ~BIT1
#define EQ_LED_ON			   PORTE |= BIT3
#define EQ_LED_OFF   	   	   PORTE &= ~BIT3

///////////////////////////////////////////////////////////


//unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
//unsigned char flags = NO, frame_count = 0, mob_temp = 0;
//unsigned char completed_CAN_tx = YES;
//unsigned char allow_tx = NO, completed_CAN_tx = YES;//, command_response = NO, start_parameter_dump = NO;
//unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
/*typedef struct {
		unsigned char message_buffer[100];
		unsigned char message_flag[100];
		unsigned char MOB_test_buffer[100];
		unsigned char MOB_read_buffer[100];
		} test_buffer;

test_buffer message_test_buffer;*/
//CanBuffer buffer_MOb[100];
extern unsigned char destination_address , message_type, message_type_response , length;
extern unsigned char flags, frame_count, mob_temp ;
extern unsigned char completed_CAN_tx;


extern unsigned char message_index = 0;//, flag_index = 0;
//unsigned char canbus_status = FREE;//, canbus_status_page_hold = NO;
extern unsigned char canbus_status_buffer[NO_MOb_buffers];
//unsigned char fragmented_frame = NO;

extern unsigned char pointer_index;
//unsigned int interrupt_counter = 0;
//unsigned char dashboard_initializing = YES;
//unsigned int tx_interrupt_counter = 0;
//unsigned int can_data_rx = 0;
//unsigned int dashboard_counter_buffer[100];
//unsigned char dashboard_index = 0;
//unsigned int MOB_error_counter = 0;
//unsigned char dashboard_count =0;
						
extern unsigned char CANPAGE_temp;

extern unsigned int rx_pointer_index;
//unsigned char permit_last_frame = YES;
extern CanBuffer buffer_MOb[40];
extern CanBuffer MOb_buffer[NO_MOb_buffers];
extern unsigned char index_mob;	
extern unsigned char mob_counter;
extern unsigned char reboot_device;
//unsigned char Last_Fragmented_Frame_MOB_Number;
extern unsigned char MOB_buffer_free;
extern unsigned char MOB_error;
extern unsigned char canbus_status, canbus_status_page_hold;

extern unsigned char mod_address;


extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void STANDBY_MODE(void);
void ENABLE_MODE(void);
/*unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									const char *message_buffer, unsigned char frames_transmitted);

unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted);
*/
MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size);
//MultiFrameMessage Data;
												
void CANinit(void);
void CANreset(void);
//void Upgrade_CANreset(void);
void CANRX_buffer(unsigned char MOB_identifier);

void CANRX(unsigned char MOB_identifier);

//void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
void CANTX(unsigned char MOB_identifier);
//void CANTX(void);
void CANTX_BUFFER_CHECK(void);
//extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
//extern void DATA_SETUP(void);
void CAN_FUNCTIONS(void);
unsigned char MOB_ERROR_CHECKER(void);

extern void CAN_TX_TIMER(void);
extern void PARAMETER_UPDATE(void);

// Table used for computing the CRC
extern const int crcTable[];

extern void BOOTLOADER_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
int BOOTLOADER_getMessageCrc1(char* data, int length, int crc);

/** Compute the CRC for a byte - private inline version */
#define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])

//#pragma text:bootloader

/*******************************************************
//TIMER0 initialize - prescale:64
// WGM: Normal
// desired value: 1mSec
// actual value: 1.000mSec (0.0%)
void timer0_init(void)
{
 TCCR0A = 0x00; //stop
 ASSR  = 0x00; //set async mode
 TCNT0 = 0x83; //set count
 OCR0  = 0x19;
 TCCR0A = 0x03; //start timer
 TIMSK0 = BIT0; //enable timer0 overflow interrupt
}
#define ONE_SECOND		 1000
#define THREE_SECONDS	 3000
#define TEN_SECONDS		 10000
//#define DASHBOARD_INITIALIZATION_CONSTANT 30
#define DASHBOARD_INITIALIZATION_CONSTANT 10
#define DASHBOARD_COUNT_CONSTANT 3

/********************************************************
#pragma interrupt_handler timer0_ovf_isr:iv_TIMER0_OVF
void timer0_ovf_isr(void)
{
 unsigned char temp;
 PORTG ^= BIT0;
 
 WDR();
 
 // if 1sec worth interrupts have occurred dashboard has finished initialization process
 if (interrupt_counter == ONE_SECOND){
 	
	temp = (sizeof(dashboard_counter_buffer)) >> 1;
	
	dashboard_counter_buffer[dashboard_index] = can_data_rx;
	//if (dashboard_index < (sizeof(dashboard_counter_buffer)))
	if (dashboard_index < temp)
	   dashboard_index++;
	else
	   dashboard_index = 0;
	
	//if (can_data_rx > DASHBOARD_INITIALIZATION_CONSTANT){
	//   dashboard_initializing = YES;
	//   }
	//else{
	//	dashboard_initializing = NO;
	//	}
	
	if (can_data_rx < DASHBOARD_INITIALIZATION_CONSTANT){
	   dashboard_count++;
	   if (dashboard_count >= DASHBOARD_COUNT_CONSTANT)
	   	  dashboard_initializing = NO;
	   }
	else{
		dashboard_initializing = YES;
		dashboard_count = 0;
		}
	  
	interrupt_counter = 0;
	can_data_rx = 0;
	}
 else
 	interrupt_counter++;
	
 TCNT0 = 0x83; //reload counter value for 100us
}
#define TX_ONE_SECOND		 10500
//#define TX_THREE_SECONDS	 30000
//#define TX_FIVE_SECONDS		 50000
//#define TX_ONE_SECOND		 1
//#define TX_THREE_SECONDS	 30
#define TX_FIVE_SECONDS		 1
/**************************************************
//TIMER1 initialize - prescale:64
// WGM: 0) Normal, TOP=0xFFFF
// desired value: 100uSec
// actual value: 96.000uSec (4.0%)
void timer1_init(void)
{
 TCCR1B = 0x00; //stop
 //TCNT1H = 0xFF; //setup
 //TCNT1L = 0xF4;
 
 TCNT1H = 0xD1; //setup
 TCNT1L = 0x20;
 
 OCR1AH = 0x00;
 OCR1AL = 0x0C;
 OCR1BH = 0x00;
 OCR1BL = 0x0C;
 OCR1CH = 0x00;
 OCR1CL = 0x0C;
 ICR1H  = 0x00;
 ICR1L  = 0x0C;
 TCCR1A = 0x00;
 TCCR1B = 0x03; //start Timer
 TIMSK1 = BIT0; //enable timer1 overflow interrupt
}
/*********************************************************
#pragma interrupt_handler timer1_ovf_isr:iv_TIMER1_OVF
void timer1_ovf_isr(void)
{
 //PORTG ^= BIT0;
 
// unsigned char CANPAGE_temp;
 WDR();
 
 CANPAGE_temp = CANPAGE;
 
 //TIMER1 has overflowed
 if (frame_count != 0){
 	time_elasped = YES;
	CANTX_BUFFER_CHECK();
	CAN_TX_TIMER();
 	if (frame_count != 0){
   	   TCNT1H = 0xFF; //reload counter high value
   	   TCNT1L = 0xF4; //reload counter low value
   	   }
	else{
	   if (dashboard_initializing == YES){
   	     TCNT1H = 0xFF; //reload counter high value
   		 TCNT1L = 0xF4; //reload counter low value
   		 }
	   else{
	     TCNT1H = 0xD1; //reload counter high value
         TCNT1L = 0x20; //reload counter low value
   	   	 } 
	   }
	}
 else if (dashboard_initializing == YES){
   //96 ms
   TCNT1H = 0xFF; //reload counter high value
   TCNT1L = 0xF4; //reload counter low value
   if (tx_interrupt_counter > TX_ONE_SECOND){
   	  time_elasped = YES;
	  CANTX_BUFFER_CHECK();
	  CAN_TX_TIMER();
   	  tx_interrupt_counter = 0;
   	  }
   else{
   	  tx_interrupt_counter++;
   	  }
	}
 else{
   //96 ms
   //TCNT1H = 0xFF; //reload counter high value
   //TCNT1L = 0x83; //reload counter low value
   //TCNT1H = 0xFF; //reload counter high value
   //TCNT1L = 0xF4; //reload counter low value
   //96ms
   TCNT1H = 0xD1; //reload counter high value
   TCNT1L = 0x20; //reload counter low value
   
   if (tx_interrupt_counter > TX_FIVE_SECONDS){
   	  time_elasped = YES;
	  CANTX_BUFFER_CHECK();
	  CAN_TX_TIMER();
	  // for 1 ms use below
   	  tx_interrupt_counter = 0;
   	  }
   else{
   	  tx_interrupt_counter++;
   	  }
   }
	
 CANPAGE = CANPAGE_temp;
 	
}
/********************************************************
#ifdef INTERRUPT
/** CAN interrupt handler 
#pragma interrupt_handler can_rx_isr:iv_CAN
void can_rx_isr(void)
{
 unsigned char i,j;
 
 COM_ACTIVITY_LED_ON;
 
 WDR();
 
 MOB_error = YES;
 CANPAGE_temp = CANPAGE;
 
 //if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
 if ((CANGIT & (BIT6 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
 	MOB_error = YES;
	if ((CANGIT & BIT6) != 0){  // BUS OFF MODE
	   CANGIT |= BIT6;
	   STANDBY_MODE();
	   }
	//if ((CANGIT & BIT4) != 0)	//FRAME BUFFER RECEIVE 
	//   CANGIT |= BIT4;
	if ((CANGIT & BIT3) != 0)
	   CANGIT |= BIT3;
	if ((CANGIT & BIT2) != 0)
	   CANGIT |= BIT2;
	if ((CANGIT & BIT1) != 0)
	   CANGIT |= BIT1;
	if ((CANGIT & BIT0) != 0)
	   CANGIT |= BIT0;
	}

// if ((CANGIT & BIT4) != 0){	//FRAME BUFFER RECEIVE 
   //CANGIT |= BIT4;
	EQ_LED_ON;
	
   if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
 	  CANPAGE = (0x00 << 4);		// select MOb0
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 //CANRX_buffer(0);
		 BOOTLOADER_CANRX(0);
		  		 
		 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[0].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		 }
		
			
	  CANSTMOB = 0x00;   			// reset MOb0 status
	  CANCDMOB = 0x98;			// reception enable
	  
	  }

   if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
 	  CANPAGE = (0x01 << 4);		// select MOb1
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_CANRX_buffer(1);
		 //CANRX(1);
		  		 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[1].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		 }
		
	  CANSTMOB = 0x00;   			// reset MOb1 status
	  //CANCDMOB = 0xD8;			// reception enable
	  CANCDMOB = 0x98;			// reception enable
	  
	  //if (MOB_error == NO)
	  // 	 CANTX(MOB_buffer_free);
	  }
   
   if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
 	  CANPAGE = (0x02 << 4);		// select MOb2
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_CANRX_buffer(2);
		 //CANRX(2);
		  		 	 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[2].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		 }
		
	  CANSTMOB = 0x00;   			// reset MOb2 status
	  //CANCDMOB = 0xD8;			// reception enable
	  CANCDMOB = 0x98;			// reception enable
	  
	  //if (MOB_error == NO)
	  //  CANTX(MOB_buffer_free);
	  }
   
   if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
 	  CANPAGE = (0x03 << 4);		// select MOb3
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_CANRX_buffer(3);
		 //CANRX(3);
		  
		 	 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[3].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		 }
		
	  CANSTMOB = 0x00;   			// reset MOb3 status
	  //CANCDMOB = 0xD8;			// reception enable
	  CANCDMOB = 0x98;			// reception enable
	  
	  //if (MOB_error == NO)
	  // 	 CANTX(MOB_buffer_free);
	  }

  if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
 	  CANPAGE = (0x04 << 4);		// select MOb4
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_CANRX_buffer(4);
		 //CANRX(4);
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[4].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		 }
		
	  CANSTMOB = 0x00;   			// reset MOb4 status
	  CANCDMOB = 0x98;			// reception enable
	  //CANTX(9);
	  //if (MOB_error == NO)
	  // 	 CANTX(MOB_buffer_free);
	  }
    
	if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
 	   CANPAGE = (0x05 << 4);		// select MOb5
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  BOOTLOADER_CANRX_buffer(5);
		  //CANRX(5);
		  		  	 
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[5].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		  }
	   
	   CANSTMOB = 0x00;   			// reset MOb5 status
	   CANCDMOB = 0x98;			// reception enable
	   //CANTX(9);
	   //if (MOB_error == NO)
	   //	 CANTX(MOB_buffer_free);
	   }

	
   if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
 	   CANPAGE = (0x06 << 4);		// select MOb6
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  BOOTLOADER_CANRX_buffer(6);
		  //CANRX(6);
		  		  	 
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[6].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		  }
	   CANSTMOB = 0x00;   			// reset MOb6 status
	   CANCDMOB = 0x98;			// reception enable
	   //CANTX(9);
	   //if (MOB_error == NO)
	   //	 CANTX(MOB_buffer_free);
	   }
    
	
	if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
 	   
	   while (mob_counter != index_mob){
		  WDR();
		  MOb_buffer[14] = buffer_MOb[mob_counter];
		  BOOTLOADER_DASHBOARD_RESPONSE_SETUP(14);
		  if (mob_counter < 39)
	 	 	mob_counter++;
	 	  else
	 	    mob_counter = 0;
	     }
	
	   CANPAGE = (0x07 << 4);		// select MOb7
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  //CANRX_buffer(7);
		  BOOTLOADER_CANRX(7);
		  	 
	   	  MOB_error = NO;
	   	  }
		   
	   else{
		  MOb_buffer[7].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		  }
	   
	   CANSTMOB = 0x00;   			// reset MOb7 status
	   CANCDMOB = 0x98;			// reception enable
	   //CANTX(9);
	   if (MOB_error == NO){
	   	 BOOTLOADER_CANTX(MOB_buffer_free);
		 //NOP();
		 }
	   }
    
	if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
 	   CANPAGE = (0x08 << 4);		// select MOb8
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  //CANRX_buffer(8);
		  BOOTLOADER_CANRX(8);
		  		  	 
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[8].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		}
		
	   CANSTMOB = 0x00;   			// reset MOb8 status
	   CANCDMOB = 0x98;			// reception enable
	   //CANTX(9);
	   if (MOB_error == NO)
	   	 BOOTLOADER_CANTX(MOB_buffer_free);
	   }
    
	if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
 	   CANPAGE = (0x09 << 4);		// select MOb9
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  BOOTLOADER_CANRX(9);
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[9].canbus_status = BOOTLOADER_MOB_ERROR_CHECKER();
		}
		
	   CANSTMOB = 0x00;   			// reset MOb8 status
	   CANCDMOB = 0x98;			// reception enable
	   if (MOB_error == NO)
	   	 BOOTLOADER_CANTX(MOB_buffer_free);
	   }

/*   if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
 	CANPAGE = (0x0A << 4);		// select MOb10
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   CANRX(10);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
		}
		
	CANSTMOB = 0x00;   			// reset MOb10 status
	CANCDMOB = 0x98;			// reception enable
	//CANTX(9);
	if (MOB_error == NO)
	   CANTX(MOB_buffer_free);
	}
/* if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
 	CANPAGE = (0x0B << 4);		// select MOb11
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   CANRX(11);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
		}
	CANSTMOB = 0x00;   			// reset MOb11 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO)
	   CANTX(MOB_buffer_free);
	}
 if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
 	CANPAGE = (0x0C << 4);		// select MOb12
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   CANRX(12);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
		}
		
	CANSTMOB = 0x00;   			// reset MOb12 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO)
	   CANTX(MOB_buffer_free);
	}
if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
 	CANPAGE = (0x0D << 4);		// select MOb13
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   CANRX(13);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
		}
		
	CANSTMOB = 0x00;   			// reset MOb13 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO)
	   CANTX(MOB_buffer_free);
	}
 
 if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
 	CANPAGE = (0x0E << 4);		// select MOb14
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   CANRX(14);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
		}
	CANSTMOB = 0x00;   			// reset MOb14 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO)
	   CANTX(MOB_buffer_free);
	}
 //}
 
// if (MOB_error){
 	//CANIE2 = 0x00;
 	//CANIE1 = 0x00;
	//NOP();
	//}
 
 
 CANPAGE = CANPAGE_temp;
 
}

/**********************************************************/
void BOOTLOADER_CANRX(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;
 
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
  	 //can_data_rx++;
 
	 completed_CAN_tx = NO; //allow_tx = YES;

	 	 
	 //COM_ERROR_LED_OFF;
	 //command_response = YES;
	 //COM_ACTIVITY_LED_ON;
		 
	 MOb_buffer[MOB_identifier].length = message_length;
	  
  	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
  	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
  	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	 	 
	 destination_address = MOb_buffer[MOB_identifier].source_address;
	 message_type = MOb_buffer[MOB_identifier].message_type;
	 flag = MOb_buffer[MOB_identifier].flags;
	 
/*	 message_test_buffer.message_buffer[message_index] = message_type;
	 message_test_buffer.message_flag[message_index] = flag;
	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
	 	 
	 //if (message_index < sizeof(message_test_buffer.message_buffer)-1)
	 if (message_index < 99)
	 	message_index++;
	 else
	 	 message_index = 0;
	 	 */
//  	 for (i = 0; i < BUFFER_SIZE; i++){
//	   	  WDR();
//		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
//		  }
//	 for (i = 0; i < message_length; i++){
//	   	  WDR();
//		  CANPAGE = (CANPAGE | i);
//		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
//		  }
 	 i = 0;
	 while(i < message_length){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  i++;
		  }
     while(i < BUFFER_SIZE){
	      WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  i++;
		  }
 	 
	 //if (MOb_buffer[MOB_identifier].flags == 3)
	 //	rx_pointer_index = 0;
		
	 BOOTLOADER_DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	 }
}

/**********************************************************/
void BOOTLOADER_CANRX_buffer(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;
 
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
  	 //can_data_rx++;
 
	 completed_CAN_tx = NO; //allow_tx = YES;

	 	 
	 //COM_ERROR_LED_OFF;
	 //command_response = YES;
	 //COM_ACTIVITY_LED_ON;
		 
	 MOb_buffer[MOB_identifier].length = message_length;
	  
  	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
  	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
  	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	 	 
	 destination_address = MOb_buffer[MOB_identifier].source_address;
	 message_type = MOb_buffer[MOB_identifier].message_type;
	 flag = MOb_buffer[MOB_identifier].flags;
	 
/*	 message_test_buffer.message_buffer[message_index] = message_type;
	 message_test_buffer.message_flag[message_index] = flag;
	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
	 	 
	 //if (message_index < sizeof(message_test_buffer)-1)
	 if (message_index < 99)
	 	message_index++;
	 else
	 	 message_index = 0;
	 	   	 //for (i = 0; i < BUFFER_SIZE; i++){
	 //  	  WDR();
	//	  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	//	  }*/
	 //for (i = 0; i < message_length; i++){
	 i = 0;
	 while(i < BUFFER_SIZE){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  i++;
		  }
     while(i < message_length){
	      WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  i++;
		  }
	 buffer_MOb[index_mob] = MOb_buffer[MOB_identifier];
	 //if (index_mob < sizeof(buffer_MOb)-1)
	 if (index_mob < 39)
	  	index_mob++;
	 else
	    index_mob = 0;
	}
}
//#endif
/************************************************************
* Compute the CRC for a message (array of bytes).
* @param data - byte array to process
* @param length - number of bytes to process
* @param crc - the starting crc value
* @return - the updated crc value

int getMessageCrc(const char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}
*/
//#pragma text:bootloader
int BOOTLOADER_getMessageCrc1(char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}
//#pragma text:text
/***********************************************************/
void BOOTLOADER_CANreset(void)
{
 unsigned char i = 0, j = 0;
 while (i < 1){   //RX MObs (First Frame of Messages)
   	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 2;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	  	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0xFC;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
	 CANIDM1 = 0x00;
 	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

//	 for (j=0; j < BUFFER_SIZE; j++)
//	 	 CANMSG = 0;
 	 i++;
	 }
  
  while (i <= LAST_FRAGMENTED_FRAME_MOB_NUMBER){   //RX MObs (Message Frames)
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 //CANCDMOB = 0xD8;
	 CANCDMOB = 0x98;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 0;
	 MOb_buffer[i].message_type = CANMSG_START_UPGRADE;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	 CANIDT3 = MOb_buffer[i].message_type;
	  	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0xFC;
 	 //CANIDM3 = 0xFF;
	 CANIDM3 = 0x00;
	 CANIDM2 = 0x3F;
	 CANIDM1 = 0x00;
 	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	// for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;
 	 i++;
	 }
 
 while (i <= (LAST_FRAGMENTED_FRAME_MOB_NUMBER+2)){  //RX MObs (General Frame Messages)
  	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 0;
	 MOb_buffer[i].message_type = CANMSG_UPGRADE_PAGE;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	 //CANIDT3 = MOb_buffer[i].message_type;
	   
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0xFC;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
 	 CANIDM1 = 0x00;
	 	 
/*	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 //for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;*/
     i++;
 	 }
	
 while (i <= (LAST_FRAGMENTED_FRAME_MOB_NUMBER+3)){   //RX MObs (End of Start Upgrade Message)
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
	 //CANCDMOB = 0x91;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 1;
	 MOb_buffer[i].message_type = CANMSG_START_UPGRADE;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	 CANIDT3 = MOb_buffer[i].message_type;
	 	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0xFC;
 	 //CANIDM3 = 0xFF;
	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
	 CANIDM1 = 0x00;
 	 
	 WDR();
	 
/*	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 //for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;*/
 	 i++;
	 }
 
  
  
  while (i <= (FIRST_TRANSMIT_MOB_NUMBER-1)){  //RX MObs (General Frame Messages)
  	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	 	  
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0xFC;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
 	 CANIDM1 = 0x00;
	 	 
	 WDR();
	 
/*	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	// for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;*/
     i++;
 	 }
	 
  while (i < FIRST_TRANSMIT_MOB_NUMBER){   //RX MObs (General End of Message Frames)
  
   	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
	 //CANCDMOB = 0x91;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 1;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	 	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0xFC;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
	 CANIDM1 = 0x00;
 	 
	 WDR();
	 
/*	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 //for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;*/
 	 i++;
	 }
 
 while (i < LAST_TRANSMIT_MOB_NUMBER){  //TX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x56;
 	  
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	 MOb_buffer[i].source_address = mod_address;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	 CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	 //MOb_buffer[j].message_type = CANIDT3;
	 CANIDT3 = MOb_buffer[i].message_type;
	  
	 //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	 CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  
	 //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	 CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 WDR();
	 
/*	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	// for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;*/
     i++;
 	 }
   
  while (i == (NO_MOb_buffers-1)){  //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 1;
	 MOb_buffer[i].message_type = 0x10;
	 //MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].destination_address = CANADDR_BCAST;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	 MOb_buffer[i].canbus_status = FREE;
	 canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = MOb_buffer[i].destination_address;
	 CANIDT4 = MOb_buffer[i].flags << 3;
	 	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
 	 CANIDM1 = 0x00;
	 
	 WDR();
	 
/*	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 //for (j=0; j < BUFFER_SIZE; j++)
	 //	 CANMSG = 0;*/
     i++;
 	 }

}
/***********************************************************/
void BOOTLOADER_CANinit(void)
{
 unsigned char temp;
 
 CANreset();
 CANPAGE = 0x00;
 
 // CAN Time Stamp Registers
 CANSTMH = 0x00;
 CANSTML = 0x00;
 // CAN Highest Priority MOb Register
 CANHPMOB = 0x00;
 // CAN General Control Register
 CANGCON = 0x02;  // NON-LISTENING MODE
 // CAN General Status Register
 CANGSTA = 0x04;
 // CAN General Interrupt Table
 CANGIT = 0x00;	//pg 253
 // CAN General Interrupt Enable Register
 CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1; //PG 253
 // CAN bitrate = 1 Mbps for a 8.000 MHz clock
 CANBT1 = 0x00;
 CANBT2 = 0x04;
 CANBT3 = 0x12;
 
 // CAN Enable MOb Registers
 CANEN2 = 0xFF;
 CANEN1 = 0xFF;
 // CAN Enable Interrupt MOb Registers
 CANIE2 = 0xFF;
 CANIE1 = 0xFF;
 // CAN Status Interrupt MOb Registers
 CANSIT2 = 0x00;
 CANSIT1 = 0x00;

 completed_CAN_tx = YES;
 index_mob = 0;	
 mob_counter = 0;
 reboot_device = NO;
 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
 MOB_buffer_free = FIRST_TRANSMIT_MOB_NUMBER;
 MOB_error = NO;

// timer0_init();
// timer1_init();
}
/**************************************************************
unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp, const char *message_buffer, unsigned char frames_transmitted)
{
 unsigned char no_of_frames;
 
 no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
 if (frames_transmitted < (no_of_frames)){
 	COM_ACTIVITY_LED_ON;
	if (frames_transmitted == 0){
	   	flags = 2; // frame 1
		length = 8;
		// message_length
		MOb_buffer[MOB_buffer_free].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
		MOb_buffer[MOB_buffer_free].buffer[1] = (MessageTemp.length & 0x00FF);
		// message CRC
		MOb_buffer[MOB_buffer_free].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
		MOb_buffer[MOB_buffer_free].buffer[3] = (MessageTemp.CRC & 0x00FF);
		// return code
		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+0);   //0x00
		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+1); //0x00
		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+2); //0x01
		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+3);   //13
		frames_transmitted = 1;
		pointer_index = 4;
		   
		timer_constant = FRAME_TIMER_CONSTANT;
		}
	else{
	   	flags = 0; 
		length = 8;

		MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
		MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
		MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
		MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
		frames_transmitted++;
		
		pointer_index = pointer_index + 8;
		   
		timer_constant = FRAME_TIMER_CONSTANT;
		}
	}
	
 else{
   flags = 1;
   length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
	  
   MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
   MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
   MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
   MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
   MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
   MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
   MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
   MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
   frames_transmitted = 0;
		
   timer_constant = FRAME_TIMER_CONSTANT;
   pointer_index = 0;
   COM_ACTIVITY_LED_OFF;
   }
	  
  return frames_transmitted;
}

/**************************************************************
unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp, 
		 	  										char *message_buffer, unsigned char frames_transmitted)
{
 unsigned char no_of_frames;
 
 no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
 if (frames_transmitted < (no_of_frames)){
 	if (frames_transmitted == 0){
	   	COM_ACTIVITY_LED_ON;
		flags = 2; // frame 1
		length = 8;
		// message_length
		MOb_buffer[MOB_buffer_free].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
		MOb_buffer[MOB_buffer_free].buffer[1] = (MessageTemp.length & 0x00FF);
		// message CRC
		MOb_buffer[MOB_buffer_free].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
		MOb_buffer[MOB_buffer_free].buffer[3] = (MessageTemp.CRC & 0x00FF);
		// return code
		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+0);   //0x00
		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+1); //0x00
		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+2); //0x01
		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+3);   //13
		frames_transmitted = 1;
		pointer_index = 4;
		   
		timer_constant = FRAME_TIMER_CONSTANT;
		}
	else{
	   	flags = 0; 
		length = 8;

		MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
		MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
		MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
		MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
		MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
		MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
		MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
		MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
		frames_transmitted++;
		
		pointer_index = pointer_index + 8;
		   
		timer_constant = FRAME_TIMER_CONSTANT;
		}
	}
	
 else{
   flags = 1;
   length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
	  
   MOb_buffer[MOB_buffer_free].buffer[0] = *(message_buffer+pointer_index+0); 
   MOb_buffer[MOB_buffer_free].buffer[1] = *(message_buffer+pointer_index+1);
   MOb_buffer[MOB_buffer_free].buffer[2] = *(message_buffer+pointer_index+2); 
   MOb_buffer[MOB_buffer_free].buffer[3] = *(message_buffer+pointer_index+3);
   MOb_buffer[MOB_buffer_free].buffer[4] = *(message_buffer+pointer_index+4);
   MOb_buffer[MOB_buffer_free].buffer[5] = *(message_buffer+pointer_index+5);
   MOb_buffer[MOB_buffer_free].buffer[6] = *(message_buffer+pointer_index+6);
   MOb_buffer[MOB_buffer_free].buffer[7] = *(message_buffer+pointer_index+7);
   frames_transmitted = 0;
		
   timer_constant = FRAME_TIMER_CONSTANT;
   pointer_index = 0;
   COM_ACTIVITY_LED_OFF;
   }
	  
  return frames_transmitted;
}
/**************************************************************/
MultiFrameMessage BOOTLOADER_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size)
{
 	
	unsigned char last_frame_data, no_of_frames;
    unsigned int temp;
	
 	no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
    last_frame_data = (((no_of_frames)*BYTES_IN_FRAME)+4) - MessageTemp.length;
		
	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
	 if (flags == 2){
	   	COM_ACTIVITY_LED_ON;
		//fragmented_frame = YES;
		rx_pointer_index = 0;
		//MessageTemp.message_error = NO;
		// message_length
		MessageTemp.length = MOb_buffer[MOB_index].buffer[0]; 
		MessageTemp.length = (MessageTemp.length << 8);  
		MessageTemp.length = MessageTemp.length | MOb_buffer[MOB_index].buffer[1];
		// message CRC
		MessageTemp.CRC = MOb_buffer[MOB_index].buffer[2];  
		MessageTemp.CRC = (MessageTemp.CRC << 8);  
		MessageTemp.CRC = MessageTemp.CRC | MOb_buffer[MOB_index].buffer[3];
		// return code
		*(message_buffer+0+rx_pointer_index) = MOb_buffer[MOB_index].buffer[4];
		*(message_buffer+1+rx_pointer_index) = MOb_buffer[MOB_index].buffer[5];
		*(message_buffer+2+rx_pointer_index) = MOb_buffer[MOB_index].buffer[6];
		*(message_buffer+3+rx_pointer_index) = MOb_buffer[MOB_index].buffer[7];
		rx_pointer_index = 4;
		}
	 else if (flags == 0){
	   	*(message_buffer+rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
		*(message_buffer+rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
		*(message_buffer+rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
		*(message_buffer+rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
		*(message_buffer+rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
		*(message_buffer+rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
		*(message_buffer+rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
		*(message_buffer+rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
		rx_pointer_index = rx_pointer_index + 8;
		}
    else if (flags == 1){
		//fragmented_frame = NO;
		*(message_buffer+rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
		*(message_buffer+rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
		*(message_buffer+rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
		*(message_buffer+rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
		*(message_buffer+rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
		*(message_buffer+rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
		*(message_buffer+rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
		*(message_buffer+rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
		rx_pointer_index = rx_pointer_index + buffer_size;
				   
   		//if (rx_pointer_index != MessageTemp.length){
		//   MessageTemp.message_error = YES;
		 //  }
		MessageTemp.received_length = rx_pointer_index;
		//COM_ACTIVITY_LED_OFF;
   		}

  return MessageTemp;
}

/**********************************************************/
void BOOTLOADER_CANTX(unsigned char MOB_identifier)
//void CANTX(void)
{
 unsigned char message_length = 6;
 unsigned char i = 0, j = NO_TX_MObs;

 
 if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
 	STANDBY_MODE();  // GOTO STANDBY MODE
	}
else if (MOb_buffer[MOB_identifier].canbus_status == FREE){
 	//CANGCON |= BIT1; // LEAVE STANDBY MODE
	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
 	// COM_ACTIVITY_LED_ON;
	 
	 WDR();
	 
	 MOb_buffer[MOB_identifier].length = length;
	 MOb_buffer[MOB_identifier].flags = flags;
	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
	 MOb_buffer[MOB_identifier].source_address = mod_address;
	 MOb_buffer[MOB_identifier].priority = 0x00;
	 MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	 
	  // CAN Page MOb Register
 	  CANPAGE = (MOB_identifier << 4);
	 
   	  for (i = 0; i < length; i++){
	   	  WDR();
		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	  	  }
	
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	  
	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
	  
	  //message_length = (CANCDMOB & 0x0F);
	  CANCDMOB = BIT4;
	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	  
	  canbus_status = TRANSMITTING;
	  // CAN Page MOb Register
 	  canbus_status_page_hold = (MOB_identifier << 4);
//	  canbus_status_buffer[MOB_identifier] = TRANSMITTING;
		  
	  
/*	  MOB_test_buffer[MOB_test_index] = MOB_identifier;
	  if (MOB_test_index < (sizeof(MOB_test_buffer)-1))
	 	MOB_test_index++;
	  else
	 	MOB_test_index = 0;
*/	 
	  if ((CANSTMOB & BIT6) != 0x00){
	  	 completed_CAN_tx = YES; //allow_tx = NO;
	  	 MOb_buffer[MOB_identifier].canbus_status = FREE;
	  	 canbus_status = FREE;
//		 canbus_status_buffer[MOB_identifier] = FREE;
		 //COM_ACTIVITY_LED_OFF;
	  	 }
	  }
	}
}
/**********************************************************/
void BOOTLOADER_CANTX_BUFFER_CHECK(void)
{
 unsigned char i;
  
 //else{ 
  i = FIRST_TRANSMIT_MOB_NUMBER;
  while (i < LAST_TRANSMIT_MOB_NUMBER){
	WDR();
	//if (MOb_buffer[i].canbus_status == TRANSMITTING){
	if (MOb_buffer[i].canbus_status != FREE){
	   CANPAGE = (i << 4) & 0xF0;
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
	   	  MOb_buffer[i].canbus_status = MOB_ERROR_CHECKER();
		  CANSTMOB = 0x00;
		  if (MOB_buffer_free == i){
		  	 frame_count = 0;			  // resend frame
			 //completed_CAN_tx = YES;
			 }
		  }
	   if ((CANSTMOB & BIT6) != 0x00){
	  	  completed_CAN_tx = YES; //allow_tx = NO;
	  	  MOb_buffer[i].canbus_status = FREE;
		  canbus_status = FREE;
		  }
	  }
	i++;
	}
 
  i = FIRST_TRANSMIT_MOB_NUMBER;
  while(i < LAST_TRANSMIT_MOB_NUMBER){
    WDR();
	//if (canbus_status != TRANSMITTING){
	   if (MOb_buffer[i].canbus_status == FREE){
	   	  MOB_buffer_free = i;
	  	  completed_CAN_tx = YES; //allow_tx = NO;
		  canbus_status = FREE;
	  	  }
	//   }
	i++;
	}
  //}
}
/*************************************************/
unsigned char BOOTLOADER_MOB_ERROR_CHECKER(void)
{
 unsigned char error = 0;
 
 //COM_ACTIVITY_LED_OFF;
 if ((CANSTMOB & BIT4) != 0){
	error |= BIT_ERROR;
	//CANSTMOB != BIT4;
	}
 if ((CANSTMOB & BIT3) != 0){
 	error |= STUFF_ERROR;
	//CANSTMOB != BIT3;
	}
 if ((CANSTMOB & BIT2) != 0){
 	error |= CRC_ERROR;
	//CANSTMOB != BIT2;
	}
 if ((CANSTMOB & BIT1) != 0){
 	error |= FORM_ERROR;
	//CANSTMOB != BIT1;
	}
 if ((CANSTMOB & BIT0) != 0){
 	error |= ACKNOWLEDGE_ERROR;
	//CANSTMOB != BIT0;
	}
 
 //MOB_error_counter++;
 //if (error == 0)
 //	NOP();
	
 return error;
}
/*************************************************/
void BOOTLOADER_STANDBY_MODE(void)
{
 CANGCON &= ~BIT1;  //GOTO STANDBY MODE
}
/*************************************************/
void BOOTLOADER_ENABLE_MODE(void)
{
 unsigned char i=0;
 
 canbus_status = FREE;
 completed_CAN_tx = YES;
 frame_count = 0;
 //start_parameter_dump = NO;
 i = FIRST_TRANSMIT_MOB_NUMBER;
 while (i < LAST_TRANSMIT_MOB_NUMBER){
	WDR();
	MOb_buffer[i].canbus_status = FREE;
	i++;
	}
 CANGCON |= BIT1;
}
/*************************************************/
void BOOTLOADER_CAN_FUNCTIONS(void)
{
 
 //CANTX_BUFFER_CHECK();
 //CAN_TX_TIMER();
 //PARAMETER_UPDATE();
 
 if ((CANGSTA & (BIT0 | BIT2)) == 0){  
 	// if previously in error passive mode and error cleared re-enable can bus
 	ENABLE_MODE();
	}
	
 if (MOB_error){
 	MOB_error = NO;
		
	// CAN Identifier Mask Registers
 	CANIE2 = 0x00;
 	CANIE1 = 0x00;
	
	CANinit();
	}		
 		
 if (reboot_device){
	while(1)
	 CLI(); //disable all interrupts
	}
}
			
//#pragma text:text
	