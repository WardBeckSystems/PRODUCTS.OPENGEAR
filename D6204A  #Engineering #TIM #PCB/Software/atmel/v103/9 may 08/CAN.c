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

///////////////////////////////////////////////////////////

unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
unsigned char flags = NO, frame_count = 0, mob_temp = 0;
unsigned char allow_tx = NO, completed_CAN_tx = YES, command_response = NO, start_parameter_dump = NO;
unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
typedef struct {
		unsigned char message_buffer[100];
		unsigned char message_flag[100];
		unsigned char MOB_test_buffer[100];
		unsigned char MOB_read_buffer[100];
		} test_buffer;

//test_buffer message_test_buffer;
CanBuffer buffer_MOb[50];

//unsigned char message_index = 0, flag_index = 0;
unsigned char canbus_status = FREE, canbus_status_page_hold = NO;
unsigned char canbus_status_buffer[NO_MOb_buffers];
unsigned char reboot_device = NO;
//unsigned char fragmented_frame = NO;

unsigned char pointer_index = 0;
unsigned int interrupt_counter = 0;
unsigned char dashboard_initializing = YES;
unsigned int tx_interrupt_counter = 0;
unsigned int can_data_rx = 0;
unsigned int dashboard_counter_buffer[100];
unsigned char dashboard_index = 0;
unsigned int MOB_error_counter = 0;
unsigned char dashboard_count =0;
unsigned char index_mob = 0;	
unsigned char mob_counter = 0;
						
extern unsigned char mod_address;
unsigned char MOB_buffer_free = FIRST_TRANSMIT_MOB_NUMBER;
unsigned char MOB_error = YES;
unsigned char CANPAGE_temp;
unsigned char Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;

unsigned int rx_pointer_index = 0;
unsigned char permit_last_frame = YES;

CanBuffer MOb_buffer[NO_MOb_buffers];
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void STANDBY_MODE(void);
void ENABLE_MODE(void);
unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									const char *message_buffer, unsigned char frames_transmitted);

unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted);

MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size);
MultiFrameMessage Data;
												
void CANinit(void);
void CANreset(void);
void Upgrade_CANreset(void);
void CANRX_buffer(unsigned char MOB_identifier);

#ifndef INTERRUPT
void CANRX(void);
#endif
#ifdef INTERRUPT
void CANRX(unsigned char MOB_identifier);
#endif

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
void Move_Interrupts(void);
extern void Bootloader_main(void);
extern void BOOTLOADER_CANTX(unsigned char MOB_identifier);

// Table used for computing the CRC
const int crcTable[] =
{
 0x0000, 0x1189, 0x2312, 0x329B, 0x4624, 0x57AD, 0x6536, 0x74BF,
 0x8C48, 0x9DC1, 0xAF5A, 0xBED3, 0xCA6C, 0xDBE5, 0xE97E, 0xF8F7,
 0x1081, 0x0108, 0x3393, 0x221A, 0x56A5, 0x472C, 0x75B7, 0x643E,
 0x9CC9, 0x8D40, 0xBFDB, 0xAE52, 0xDAED, 0xCB64, 0xF9FF, 0xE876,
 0x2102, 0x308B, 0x0210, 0x1399, 0x6726, 0x76AF, 0x4434, 0x55BD,
 0xAD4A, 0xBCC3, 0x8E58, 0x9FD1, 0xEB6E, 0xFAE7, 0xC87C, 0xD9F5,
 0x3183, 0x200A, 0x1291, 0x0318, 0x77A7, 0x662E, 0x54B5, 0x453C,
 0xBDCB, 0xAC42, 0x9ED9, 0x8F50, 0xFBEF, 0xEA66, 0xD8FD, 0xC974,
 0x4204, 0x538D, 0x6116, 0x709F, 0x0420, 0x15A9, 0x2732, 0x36BB,
 0xCE4C, 0xDFC5, 0xED5E, 0xFCD7, 0x8868, 0x99E1, 0xAB7A, 0xBAF3,
 0x5285, 0x430C, 0x7197, 0x601E, 0x14A1, 0x0528, 0x37B3, 0x263A,
 0xDECD, 0xCF44, 0xFDDF, 0xEC56, 0x98E9, 0x8960, 0xBBFB, 0xAA72,
 0x6306, 0x728F, 0x4014, 0x519D, 0x2522, 0x34AB, 0x0630, 0x17B9,
 0xEF4E, 0xFEC7, 0xCC5C, 0xDDD5, 0xA96A, 0xB8E3, 0x8A78, 0x9BF1,
 0x7387, 0x620E, 0x5095, 0x411C, 0x35A3, 0x242A, 0x16B1, 0x0738,
 0xFFCF, 0xEE46, 0xDCDD, 0xCD54, 0xB9EB, 0xA862, 0x9AF9, 0x8B70,
 0x8408, 0x9581, 0xA71A, 0xB693, 0xC22C, 0xD3A5, 0xE13E, 0xF0B7,
 0x0840, 0x19C9, 0x2B52, 0x3ADB, 0x4E64, 0x5FED, 0x6D76, 0x7CFF,
 0x9489, 0x8500, 0xB79B, 0xA612, 0xD2AD, 0xC324, 0xF1BF, 0xE036,
 0x18C1, 0x0948, 0x3BD3, 0x2A5A, 0x5EE5, 0x4F6C, 0x7DF7, 0x6C7E,
 0xA50A, 0xB483, 0x8618, 0x9791, 0xE32E, 0xF2A7, 0xC03C, 0xD1B5,
 0x2942, 0x38CB, 0x0A50, 0x1BD9, 0x6F66, 0x7EEF, 0x4C74, 0x5DFD,
 0xB58B, 0xA402, 0x9699, 0x8710, 0xF3AF, 0xE226, 0xD0BD, 0xC134,
 0x39C3, 0x284A, 0x1AD1, 0x0B58, 0x7FE7, 0x6E6E, 0x5CF5, 0x4D7C,
 0xC60C, 0xD785, 0xE51E, 0xF497, 0x8028, 0x91A1, 0xA33A, 0xB2B3,
 0x4A44, 0x5BCD, 0x6956, 0x78DF, 0x0C60, 0x1DE9, 0x2F72, 0x3EFB,
 0xD68D, 0xC704, 0xF59F, 0xE416, 0x90A9, 0x8120, 0xB3BB, 0xA232,
 0x5AC5, 0x4B4C, 0x79D7, 0x685E, 0x1CE1, 0x0D68, 0x3FF3, 0x2E7A,
 0xE70E, 0xF687, 0xC41C, 0xD595, 0xA12A, 0xB0A3, 0x8238, 0x93B1,
 0x6B46, 0x7ACF, 0x4854, 0x59DD, 0x2D62, 0x3CEB, 0x0E70, 0x1FF9,
 0xF78F, 0xE606, 0xD49D, 0xC514, 0xB1AB, 0xA022, 0x92B9, 0x8330,
 0x7BC7, 0x6A4E, 0x58D5, 0x495C, 0x3DE3, 0x2C6A, 0x1EF1, 0x0F78
};



/** Compute the CRC for a byte - private inline version */
#define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
extern void BOOTLOADER_CANRX(unsigned char MOB_identifier);
extern void BOOTLOADER_CANRX_buffer(unsigned char MOB_identifier);
extern void BOOTLOADER_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);

/*******************************************************/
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

/********************************************************/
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
/**************************************************/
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
/*********************************************************/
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
/********************************************************/
#ifdef INTERRUPT
/** CAN interrupt handler **/
#pragma interrupt_handler can_rx_isr:iv_CAN
void can_rx_isr(void)
{
 unsigned char i,j;
 
 
 WDR();
 
 MOB_error = YES;
 CANPAGE_temp = CANPAGE;
 
 //if ((CANGIT & (BIT6 | BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
 if ((CANGIT & (BIT6 | BIT3 | BIT2 | BIT1 | BIT0)) != 0){
 	//COM_ACTIVITY_LED_OFF;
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
	
   if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
 	  CANPAGE = (0x00 << 4);		// select MOb0
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 //CANRX_buffer(0);
		 if (bootloader_mode)
		 	BOOTLOADER_CANRX(0);
		 else
		 	 CANRX(0);
		  		 
		 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[0].canbus_status = MOB_ERROR_CHECKER();
		 }
		
	  CANSTMOB = 0x00;   			// reset MOb0 status
	  CANCDMOB = 0x98;			// reception enable
	  }

   if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
 	  CANPAGE = (0x01 << 4);		// select MOb1
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANRX_buffer(1);
		 else
		  	CANRX_buffer(1);
			 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[1].canbus_status = MOB_ERROR_CHECKER();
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
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANRX_buffer(2);
		 else
		  	CANRX_buffer(2);
		  		 	 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[2].canbus_status = MOB_ERROR_CHECKER();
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
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANRX_buffer(3);
		 else
		  	CANRX_buffer(3);
		  
		 	 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[3].canbus_status = MOB_ERROR_CHECKER();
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
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANRX_buffer(4);
		 else
		  	CANRX_buffer(4);
		  
		 	 
	   	 MOB_error = NO;
	   	 }
	  else{
		 MOb_buffer[4].canbus_status = MOB_ERROR_CHECKER();
		 }
		
	  CANSTMOB = 0x00;   			// reset MOb4 status
	  CANCDMOB = 0x98;			// reception enable
	  //CANTX(9);
	  if (MOB_error == NO)
	   	 CANTX(MOB_buffer_free);
	  }
    
	if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
 	   CANPAGE = (0x05 << 4);		// select MOb5
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  if (bootloader_mode)
		 	BOOTLOADER_CANRX_buffer(5);
		 else
		  	CANRX_buffer(5);
		  		  	 
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[5].canbus_status = MOB_ERROR_CHECKER();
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
	   	  if (bootloader_mode)
		 	BOOTLOADER_CANRX_buffer(6);
		 else
		  	CANRX_buffer(6);
		  		  	 
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[6].canbus_status = MOB_ERROR_CHECKER();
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
		  if (bootloader_mode)
		 	BOOTLOADER_DASHBOARD_RESPONSE_SETUP(14);
		  else
		  	DASHBOARD_RESPONSE_SETUP(14);
		  //if (mob_counter < sizeof(buffer_MOb)-1)
		  if (mob_counter < 49)
	 	 	mob_counter++;
	 	  else
	 	    mob_counter = 0;
	     }
	
	   CANPAGE = (0x07 << 4);		// select MOb7
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  if (bootloader_mode)
		 	BOOTLOADER_CANRX(7);
		  else
		    CANRX(7);
		  	 
	   	  MOB_error = NO;
	   	  }
		   
	   else{
		  MOb_buffer[7].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[7] = MOb_buffer[7].canbus_status;
		  }
	   
	   CANSTMOB = 0x00;   			// reset MOb7 status
	   CANCDMOB = 0x98;			// reception enable
	   //CANTX(9);
	   if (MOB_error == NO){
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		 }
	   }
    
	if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
 	   CANPAGE = (0x08 << 4);		// select MOb8
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  if (bootloader_mode)
		 	BOOTLOADER_CANRX(8);
		  else
		    CANRX(8);
		  		  	 
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[8].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[8] = MOb_buffer[8].canbus_status;
		}
		
	   CANSTMOB = 0x00;   			// reset MOb8 status
	   CANCDMOB = 0x98;			// reception enable
	   //CANTX(9);
	   if (MOB_error == NO){
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		 }
	   }
    
	if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
 	   CANPAGE = (0x09 << 4);		// select MOb9
	   if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	  if (bootloader_mode)
		 	BOOTLOADER_CANRX(9);
		  else
		    CANRX(9);
	   	  MOB_error = NO;
	   	  }
	   else{
		  MOb_buffer[9].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[9] = MOb_buffer[9].canbus_status;
		}
		
	   CANSTMOB = 0x00;   			// reset MOb8 status
	   CANCDMOB = 0x98;			// reception enable
	   if (MOB_error == NO){
	   	 if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		 }
	   }

if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
 	CANPAGE = (0x0A << 4);		// select MOb10
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   if (bootloader_mode)
		 	BOOTLOADER_CANRX(10);
		  else
		    CANRX(10);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[10].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[10] = MOb_buffer[10].canbus_status;
		}
		
	CANSTMOB = 0x00;   			// reset MOb10 status
	CANCDMOB = 0x98;			// reception enable
	//CANTX(9);
	if (MOB_error == NO){
	   if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		}
	}
 if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
 	CANPAGE = (0x0B << 4);		// select MOb11
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   if (bootloader_mode)
		 	BOOTLOADER_CANRX(11);
		  else
		    CANRX(11);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[11].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[11] = MOb_buffer[11].canbus_status;
		}
	CANSTMOB = 0x00;   			// reset MOb11 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO){
	   if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		}
	}
 if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
 	CANPAGE = (0x0C << 4);		// select MOb12
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   if (bootloader_mode)
		 	BOOTLOADER_CANRX(12);
		  else
		    CANRX(12);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[12].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[12] = MOb_buffer[12].canbus_status;
		}
		
	CANSTMOB = 0x00;   			// reset MOb12 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO){
	   if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		}
	}
if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
 	CANPAGE = (0x0D << 4);		// select MOb13
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   if (bootloader_mode)
		 	BOOTLOADER_CANRX(13);
		  else
		    CANRX(13);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[13].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[13] = MOb_buffer[13].canbus_status;
		}
		
	CANSTMOB = 0x00;   			// reset MOb13 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO){
	   if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		}
	}
 
 if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
 	CANPAGE = (0x0E << 4);		// select MOb14
	if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   if (bootloader_mode)
		 	BOOTLOADER_CANRX(14);
		  else
		    CANRX(14);
	   MOB_error = NO;
	   }
	else{
		MOb_buffer[14].canbus_status = MOB_ERROR_CHECKER();
//		canbus_status_buffer[14] = MOb_buffer[14].canbus_status;
		}
	CANSTMOB = 0x00;   			// reset MOb14 status
	CANCDMOB = 0x98;			// frame reception enable
	//CANTX(9);
	if (MOB_error == NO){
	   if (bootloader_mode)
		 	BOOTLOADER_CANTX(MOB_buffer_free);
		 else
		 	 CANTX(MOB_buffer_free);
		}
	}
 //}
 
 if (MOB_error){
 	//CANIE2 = 0x00;
 	//CANIE1 = 0x00;
	NOP();
	}
 
 CANPAGE = CANPAGE_temp;
 
}

/**********************************************************/
void CANRX(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;
 
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
  	 can_data_rx++;
 
	 completed_CAN_tx = NO; //allow_tx = YES;

	 	 
	 //COM_ERROR_LED_OFF;
	 command_response = YES;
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
  	 for (i = 0; i < BUFFER_SIZE; i++){
	   	  WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  }
	 for (i = 0; i < message_length; i++){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  }
 	 
	 //if (MOb_buffer[MOB_identifier].flags == 3)
	 //	rx_pointer_index = 0;
		
	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	 }
}

/**********************************************************/
void CANRX_buffer(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;
 
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
  	 can_data_rx++;
 
	 //completed_CAN_tx = NO; //allow_tx = YES;

	 	 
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
/*	 
	 message_test_buffer.message_buffer[message_index] = message_type;
	 message_test_buffer.message_flag[message_index] = flag;
	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
	 	 
	 //if (message_index < sizeof(message_test_buffer)-1)
	 if (message_index < 99)
	 	message_index++;
	 else
	 	 message_index = 0;
*/	 	 
  	 for (i = 0; i < BUFFER_SIZE; i++){
	   	  WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  }
	 for (i = 0; i < message_length; i++){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  }
	
	 buffer_MOb[index_mob] = MOb_buffer[MOB_identifier];
	 //if (index_mob < sizeof(buffer_MOb)-1)
	 if (index_mob < 99)
	  	index_mob++;
	 else
	    index_mob = 0;
	}
}
#endif

/************************************************************
* Compute the CRC for a message (array of bytes).
* @param data - byte array to process
* @param length - number of bytes to process
* @param crc - the starting crc value
* @return - the updated crc value
*/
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

int getMessageCrc1(char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}

/***********************************************************/
void CANreset(void)
{
 unsigned char i = 0, j = 0;
 while (i < 1){   //RX MObs (First Frame of Messages)
  //while (i < (LAST_FRAGMENTED_FRAME_MOB_NUMBER+2)){   //RX MObs (First Frame of Messages)
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 //CANCDMOB = 0xD8;
	 CANCDMOB = 0x98;
	 //CANCDMOB = 0x91;
	 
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
  
  while (i <= Last_Fragmented_Frame_MOB_Number){   //RX MObs (Message Frames)
 //while (i < LAST_FRAGMENTED_FRAME_MOB_NUMBER){   //RX MObs (Message Frames)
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
	
 //while (i < (LAST_FRAGMENTED_FRAME_MOB_NUMBER+1)){   //RX MObs (End of Start Upgrade Message)
 while (i <= (Last_Fragmented_Frame_MOB_Number+3)){   //RX MObs (End of Start Upgrade Message)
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
 
 //#ifdef TRANSMIT_MOB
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
  //#endif
   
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }

}
/***********************************************************/
void Upgrade_CANreset(void)
{
 unsigned char i = 0, j = 0;
 while (i < Last_Fragmented_Frame_MOB_Number){   //RX MObs (Message Frames)
 //while (i < LAST_FRAGMENTED_FRAME_MOB_NUMBER){   //RX MObs (Message Frames)
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0xD8;
	 //CANCDMOB = 0x91;
	 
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
 	 CANIDM3 = (BIT3|BIT0);
	 //CANIDM3 = 0x00;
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
 
 while (i < (Last_Fragmented_Frame_MOB_Number+1)){  //RX MObs (General Fragmented Frame Messages)
  	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 0;
	 MOb_buffer[i].message_type = CANMSG_SET_PARAM;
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
 	 CANIDM3 = 0xFF;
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
 //while (i < (LAST_FRAGMENTED_FRAME_MOB_NUMBER+1)){   //RX MObs (End of Start Upgrade Message)
 while (i < (Last_Fragmented_Frame_MOB_Number+2)){   //RX MObs (End of Start Upgrade Message)
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
	 //CANCDMOB = 0x91;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 2;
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
 
  while (i < (Last_Fragmented_Frame_MOB_Number+3)){   //RX MObs (First Frame of Messages)
  //while (i < (LAST_FRAGMENTED_FRAME_MOB_NUMBER+2)){   //RX MObs (First Frame of Messages)
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 //CANCDMOB = 0xD8;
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
  
 while (i < (Last_Fragmented_Frame_MOB_Number+4)){  //RX MObs (General Frame Messages)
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

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
	/*
  while (i < (FIRST_TRANSMIT_MOB_NUMBER-1)){  //RX MObs (General Frame Messages)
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
	 */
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
 
 //#ifdef TRANSMIT_MOB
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
  //#endif
   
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
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }

}
/***********************************************************/
void CANinit(void)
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
 //CANGCON = 0x0A;  // LISTENING MODE
 CANGCON = 0x02;  // NON-LISTENING MODE
 // CAN General Status Register
 CANGSTA = 0x04;
 // CAN General Interrupt Table
 CANGIT = 0x00;	//pg 253
 // CAN General Interrupt Enable Register
 //CANGIE = 0xA0; 	//pg 253
 //CANGIE = 0xA0 | BIT3;
 CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
 //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
 // CAN bitrate = 1 Mbps for a 8.000 MHz clock
 CANBT1 = 0x00;
 CANBT2 = 0x04;
 //CANBT3 = 0x13;
 CANBT3 = 0x12;
 
 timer0_init();
 timer1_init();
}
/**************************************************************/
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

/**************************************************************/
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
MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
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
		MessageTemp.message_error = NO;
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
		//if ((MessageTemp.length - rx_pointer_index) < (last_frame_data+1))
		//   permit_last_frame = YES;
		//else
		//   permit_last_frame = NO;
		   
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
		//if (rx_pointer_index == 256)
		//rx_pointer_index = rx_pointer_index + last_frame_data;
		rx_pointer_index = rx_pointer_index + buffer_size;
				   
   		if (rx_pointer_index != MessageTemp.length){
		   MessageTemp.message_error = YES;
		   }
		MessageTemp.received_length = rx_pointer_index;
		//rx_pointer_index = 0;
   		COM_ACTIVITY_LED_OFF;
   		}
	 //}
	//else{
	// rx_pointer_index = 0;
	// }
	  
  return MessageTemp;
}

#ifndef INTERRUPT
/**********************************************************/
void CANRX(void)
{
 unsigned char message_length = 0;
 unsigned char i = 0, j = NO_TX_MObs;
  
 while (j < NO_MOb_buffers){
 	 WDR();
	 // CAN Page MOb Register
 	 //CANPAGE = (0x00 | j);
	 CANPAGE = (j << 4);
	 
 	 if ((CANSTMOB & BIT5) != 0){
 	   if ((CANSTMOB & BIT7) != 0){
	   	  CANSTMOB = 0x00;
		  NOP();
		  }
	   else{
	   	  //CANSTMOB = 0x00;
		  message_length = (CANCDMOB & 0x0F);
	  	  if (message_length != 0){
		  	 MOb_buffer[j].length = message_length;
		  
		  	 //MOb_buffer[j].idtag4 = ((CANIDT4 & 0xF8) >> 3);
		  	 //MOb_buffer[j].idtag3 = CANIDT3;
		  	 //MOb_buffer[j].idtag2 = CANIDT2;
		  	 //MOb_buffer[j].idtag1 = CANIDT1;
		  
		  	 MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
		  	 MOb_buffer[j].message_type = CANIDT3;
		  	 MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
		  	 MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
			 MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
		  	 
		  
		  	 for (i = 0; i < BUFFER_SIZE; i++){
	  	  	  WDR();
			  MOb_buffer[j].buffer[i] = 0x00;
		  	  }
	      	 for (i = 0; i < message_length; i++){
	  	  	  WDR();
			  CANPAGE = (CANPAGE | i);
			  MOb_buffer[j].buffer[i] = CANMSG;
		  	  }
	      	 //CANreset();
	  	  	 //CANPAGE = 0x00;
 	  	  	 }
			}
	   }
	j++;
	}
}
#endif

/**********************************************************
Priority b15,b14 of CAN_HIGH
Version b13,b12 of CAN_HIGH =0
Source Add b11-b6 of CAN_HIGH
Dest. Add b5-b0 of CAN_HIGH

Mess. Type b15-b8 of CAN_LOW
Flags      b7-b0 of CAN_LOW
*
void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type)
{
 CAN_FRAME_ID_HIGH = 0;
 CAN_FRAME_ID_LOW = 0;
 
 // add source address to CAN FRAME
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | mod_address;
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH << 6;
 
 // add destination address to CAN FRAME
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | destination;
 
 // add message type to CAN FRAME
 CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW | message_type;
 CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW << 8;
 
}
/**********************************************************/
void CANTX(unsigned char MOB_identifier)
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
void CANTX_BUFFER_CHECK(void)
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
unsigned char MOB_ERROR_CHECKER(void)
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
 
 MOB_error_counter++;
 if (error == 0)
 	NOP();
	
 return error;
}
/*************************************************/
void STANDBY_MODE(void)
{
 CANGCON &= ~BIT1;  //GOTO STANDBY MODE
}
/*************************************************/
void ENABLE_MODE(void)
{
 unsigned char i=0;
 
 canbus_status = FREE;
 completed_CAN_tx = YES;
 frame_count = 0;
 start_parameter_dump = NO;
 i = FIRST_TRANSMIT_MOB_NUMBER;
 while (i < LAST_TRANSMIT_MOB_NUMBER){
	WDR();
	MOb_buffer[i].canbus_status = FREE;
	i++;
	}
 CANGCON |= BIT1;
}
/*************************************************/
void CAN_FUNCTIONS(void)
{
 
/* if (bootloader_mode == YES){
 	CLI();
	//Move_Interrupts();
	//asm("jmp 0x1e35C");
	//asm("jmp 0x1e000");
	asm("jmp _Bootloader_main");
	}*/

 //CANTX_BUFFER_CHECK();
 //CAN_TX_TIMER();
 PARAMETER_UPDATE();
 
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
/*****************************************************/
void Move_Interrupts(void)
{
 unsigned char temp;
 
 /* Get MCUCR*/
 temp = MCUCR;
 /* Enable change of Interrupt Vectors */
 MCUCR = temp | (1<<IVCE);
 /* Move interrupts to Boot Flash section */
 MCUCR = temp | (1<<IVSEL);
}
			
	