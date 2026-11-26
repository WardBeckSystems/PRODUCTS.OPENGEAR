//Memory.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"

unsigned char slot_address = 0, pslot_address = 0;
unsigned char mod_address = 0;

unsigned int ad_result = 0;
unsigned char ad_flag = READ;
unsigned int ad_counter = AD_CONVERTER_CONSTANT;
unsigned char counter = COUNTER_CONSTANT;

unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
unsigned char flags = NO, frame_count = 0, mob_temp = 0;
unsigned char completed_CAN_tx = YES;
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
CanBuffer buffer_MOb[40];

unsigned char message_index = 0;//, flag_index = 0;
//unsigned char canbus_status = FREE;//, canbus_status_page_hold = NO;
unsigned char canbus_status_buffer[NO_MOb_buffers];
unsigned char reboot_device = NO;
//unsigned char fragmented_frame = NO;

unsigned char pointer_index = 0;
//unsigned int interrupt_counter = 0;
//unsigned char dashboard_initializing = YES;
//unsigned int tx_interrupt_counter = 0;
//unsigned int can_data_rx = 0;
//unsigned int dashboard_counter_buffer[100];
//unsigned char dashboard_index = 0;
//unsigned int MOB_error_counter = 0;
//unsigned char dashboard_count =0;
unsigned char index_mob = 0;	
unsigned char mob_counter = 0;
						
unsigned char MOB_buffer_free = FIRST_TRANSMIT_MOB_NUMBER;
unsigned char MOB_error = YES;
unsigned char CANPAGE_temp;
unsigned char Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;

unsigned int rx_pointer_index = 0;
//unsigned char permit_last_frame = YES;

CanBuffer MOb_buffer[NO_MOb_buffers];
 
unsigned char upgrade_state = INITIAL;
		
//MultiFrameMessage Response_Upgrade;
MultiFrameMessage Receive_Upgrade;
char Receive_Upgrade_Message[40];
//char Response_Upgrade_Message[40];
UpgradeBuffer Upgrade;

MultiFrameMessage Response_Upgrade_Data;
MultiFrameMessage Receive_Upgrade_Data;
char Receive_Upgrade_Data_Message[260];
char Response_Upgrade_Data_Message[260];
