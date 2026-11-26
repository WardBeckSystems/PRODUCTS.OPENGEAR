// DolbyMetadataReader.h

//#include <iom128v.h>
//#include <macros.h>
//#include <eeprom.h>
#include "common.h"
#include "DolbyMetadataReader.h"
//#include "WBSIO2.h"
//#include "ARX422IO.h"

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
#ifdef ALL_DATA
unsigned char METADATA1_data_buffer[RECEIVE_BUFFER_SIZE1];
unsigned char METADATA2_data_buffer[RECEIVE_BUFFER_SIZE2];
#endif
unsigned char frame_sync1_received = NO, frame_sync2_received = NO;
unsigned char frame_sync1, frame_sync2;
unsigned char buffer1_full, buffer2_full;
unsigned int  receive_in1, receive_in2;

unsigned char revision_id;
#ifdef ALL_DATA
unsigned char originator_id;
unsigned int metadata_frame_count;
unsigned int originator_address;
unsigned long SMPTE_time_code_LSB, SMPTE_time_code_MSB;
unsigned int sample_offset;
#endif
unsigned char data_segment_id[METADATA_SEGMENTS];
unsigned char data_segment_size = 0;
unsigned char data_segments = 0;

struct dolby_e_metadata_parameters dolby_e_segments1[METADATA_SEGMENTS], dolby_e_segments2[METADATA_SEGMENTS];
struct dolby_ac3_metadata_parameters dolby_ac3_segments1[METADATA_SEGMENTS], dolby_ac3_segments2[METADATA_SEGMENTS];

// SUBROUTINES
unsigned char PROCESS_METADATA_FRAME(unsigned char *data_buffer, unsigned char buffer_status);
unsigned char Data_Segment_Checksum(unsigned char *data_buffer2);
void Sync_Segment(unsigned char *data_buffer3);

struct dolby_e_metadata_parameters Dolby_E_Complete_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array);
struct dolby_e_metadata_parameters Dolby_E_Essential_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array);
struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_BSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_XBSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
struct dolby_ac3_metadata_parameters Dolby_Digital_Essential_Program_Metadata(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);

#ifdef UART0_READ_DOLBY
#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
 //uart has received a character in UDR
 if ((frame_sync1_received == NO) && (frame_sync2_received == NO)){
 	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	frame_sync1 = UDR0;						//move the new byte to the LSByte
	
	if ((frame_sync2 == 0xCF) && (frame_sync1 == 0xFC) && (buffer1_full == NO)){
	   frame_sync1_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   
	   METADATA1_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
	   METADATA1_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
	   	   
	   receive_in1 = 2;					   //reset index
	   }
	else if ((frame_sync2 == 0x3F) && (frame_sync1 == 0xF3) && (buffer2_full == NO)){
	   frame_sync2_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   METADATA2_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
	   METADATA2_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
	   receive_in2 = 2;					   //reset index
	   }
	
	}   
 
 else if (frame_sync1_received == YES){
 	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	frame_sync1 = UDR0;						//move the new byte to the LSByte
	
	if ((frame_sync2 == 0x0A) && (frame_sync1 == 0x0A) && (buffer1_full == NO)){
	   frame_sync1_received = NO;				//look for next frame sync
	   buffer1_full = YES;						//buffer is full, allow for translation
	   
	   METADATA1_data_buffer[receive_in1] = frame_sync1;		//if frame sync has been received load buffer
	   
	   }
	else if ((frame_sync2 == 0xCF) && (frame_sync1 == 0xFC)){
	   frame_sync1_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   buffer1_full = NO;
	   
	   METADATA1_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
	   METADATA1_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
	   	   
	   receive_in1 = 2;					   //reset index
	   }
	else if ((frame_sync2 == 0x3F) && (frame_sync1 == 0xF3)){
	   frame_sync1_received = NO;	   			   //if frame sync has been received, put the rest of data in the array
	   frame_sync2_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   buffer1_full = YES;
	   METADATA2_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
	   METADATA2_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
	   receive_in2 = 2;					   //reset index
	   }
	
	else if (receive_in1 < (RECEIVE_BUFFER1-1)){
	   METADATA1_data_buffer[receive_in1] = frame_sync1;		//if frame sync has been received load buffer
	   receive_in1++;				  			//increment index
	   }
	else{
	   METADATA1_data_buffer[RECEIVE_BUFFER1] = frame_sync1;				//if frame sync has been received load buffer
	   frame_sync1_received = NO;				//look for next frame sync
	   buffer1_full = YES;						//buffer is full, allow for translation
	   }
	}
 else if (frame_sync2_received == YES){
 	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	frame_sync1 = UDR0;						//move the new byte to the LSByte
	
	if ((frame_sync2 == 0x0A) && (frame_sync1 == 0x0A) && (buffer2_full == NO)){
	   frame_sync2_received = NO;				//look for next frame sync
	   buffer2_full = YES;						//buffer is full, allow for translation
	   METADATA2_data_buffer[receive_in2] = frame_sync1;		//if frame sync has been received load buffer
	   }
	else if ((frame_sync2 == 0x3F) && (frame_sync1 == 0xF3)){
	   frame_sync2_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   buffer2_full = NO;
	   METADATA2_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
	   METADATA2_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
	   receive_in2 = 2;					   //reset index
	   }
	else if ((frame_sync2 == 0xCF) && (frame_sync1 == 0xFC)){
	   frame_sync2_received = NO;	   			   //if frame sync has been received, put the rest of data in the array
	   frame_sync1_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   buffer2_full = NO;
	   
	   METADATA1_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
	   METADATA1_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
	   	   
	   receive_in1 = 2;					   //reset index
	   }
	else if (receive_in2 < (RECEIVE_BUFFER2-1)){
	   METADATA2_data_buffer[receive_in2] = frame_sync1;		//if frame sync has been received load buffer
	   receive_in2++;				  			//increment index
	   }
	else{
	   METADATA2_data_buffer[RECEIVE_BUFFER2] = frame_sync1;				//if frame sync has been received load buffer
	   frame_sync2_received = NO;				//look for next frame sync
	   buffer2_full = YES;						//buffer is full, allow for translation
	   }
	}
}
#endif

/****************************************************************/
unsigned char PROCESS_METADATA_FRAME(unsigned char *data_buffer, unsigned char buffer_status)
{
 int temp = 0;
 unsigned char i =0;
 
 while (buffer_status == YES){
 	
	Sync_Segment(&data_buffer[0]);
	
	if (revision_id != 0){
	   buffer_status = NO;
	   break;
	   }
	
	i = 9;
	data_segments = 0;
	while (buffer_status == YES){
		  WDR();
		  
		  //word size = 8 bits
		  data_segment_id[data_segments] = *(data_buffer+i);
		  i++;
	
		  if (data_segment_id[data_segments] == NO){
	   	  	 buffer_status = NO;
	   	  	 break;
	   	  	 }
	   	  
		  if (data_segments >= METADATA_SEGMENTS){
		  	 buffer_status = NO;
	   	  	 break;
	   	  	 }
	   	  
	   	  //word size = 8 bits
		  data_segment_size = *(data_buffer+i);
		  i++;
		  
		  //word size = variable
		  if (data_segment_id[data_segments] == DOLBYE_COMPLETE_METADATA_DATA_SEGMENT)
	   	  	 dolby_e_segments1[data_segments] = Dolby_E_Complete_Metadata_Data_Segment(&data_buffer[i], dolby_e_segments1[data_segments]);
		  else if (data_segment_id[data_segments] == DOLBYE_ESSENTIAL_METADATA_DATA_SEGMENT)
	   	  	 dolby_e_segments2[data_segments] = Dolby_E_Essential_Metadata_Data_Segment(&data_buffer[i], dolby_e_segments2[data_segments]);
		  else if (data_segment_id[data_segments] == DOLBY_DIGITAL_COMPLETE_PROGRAM_METADATA_BSI)
		     dolby_ac3_segments1[data_segments] = Dolby_Digital_Complete_Program_Metadata_BSI(&data_buffer[i], dolby_ac3_segments1[data_segments]);
		  else if (data_segment_id[data_segments] == DOLBY_DIGITAL_COMPLETE_PROGRAM_METADATA_XBSI)
		     dolby_ac3_segments1[data_segments] = Dolby_Digital_Complete_Program_Metadata_XBSI(&data_buffer[i], dolby_ac3_segments1[data_segments]);
		  else{
		  	 //buffer_status = NO;
	   	  	 //break;
			 dolby_ac3_segments2[data_segments] = Dolby_Digital_Essential_Program_Metadata(&data_buffer[i], dolby_ac3_segments1[data_segments]);
	   	  	 }

		  i = i + data_segment_size + 1;
		  data_segments++;
		  
		  }
	}

 return buffer_status;
}
/****************************************************************/
void Sync_Segment(unsigned char *data_buffer3)
{
 int temp = 0;
 
 	//word size = 4 bits
	revision_id = ((*(data_buffer3+2)) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	
#ifdef ALL_DATA	
 	   
	//word size = 8 bits
	originator_id = (((*(data_buffer3+3)) & (BIT7|BIT6|BIT5|BIT4)) >> 4) 
				  	| (((*(data_buffer3+2)) & (BIT0|BIT1|BIT2|BIT3)) << 4);

	//word size = 16 bits
	temp = (((*(data_buffer3+3)) & (BIT3|BIT2|BIT1|BIT0))); // add 4
	originator_address = temp;
	originator_address = originator_address << 12;
	
	temp = *(data_buffer3+4);  // 8
	temp = temp << 4;
	originator_address = originator_address | temp;
	
	temp = ((*(data_buffer3+5)) & (BIT7|BIT6|BIT5|BIT4)); // 4
	temp = temp >> 4;
	originator_address = originator_address | temp;


				  	
	//word size = 16 bits
	temp = (((*(data_buffer3+5)) & (BIT3|BIT2|BIT1|BIT0)));
	metadata_frame_count = temp; // add 4
	metadata_frame_count = metadata_frame_count << 12;
	
	temp = *(data_buffer3+6); // 8
	temp = temp << 4;
	metadata_frame_count = metadata_frame_count | temp;
	
	temp = ((*(data_buffer3+7)) & (BIT7|BIT6|BIT5|BIT4)); // 4
	temp = temp >> 4;
	metadata_frame_count = metadata_frame_count | temp;
		
	/*//word size = 12 bits
	temp = ((*(data_buffer3+7)) & (BIT7|BIT6|BIT5|BIT4));  // 4
	temp = temp >> 4;
	sample_offset = temp;
	
	temp = *(data_buffer3+8); // 8
	temp = temp << 4;
	sample_offset = sample_offset | temp;
	*/

	//reserved word size = 12 bits
	temp = ((*(data_buffer3+7)) & (BIT3|BIT2|BIT1|BIT0));  // 4
	temp = temp << 8;
	//sample_offset = temp;
	
	temp = *(data_buffer3+8); // 8
	temp = temp << 4;
	//sample_offset = sample_offset | temp;
#endif
	   
}
/****************************************************************/
struct dolby_e_metadata_parameters Dolby_E_Complete_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array)
{
 int temp;
 
 //word size = 6 bits
 data_array.program_config = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
 data_array.program_config = data_array.program_config >> 2;
 
 //word size = 4 bits
 temp = (((*(data_buffer1)) & (BIT1|BIT0)) << 2);
 data_array.frame_rate = temp;
 
 temp = (((*(data_buffer1+1)) & (BIT7|BIT6)) >> 6);
 data_array.frame_rate = data_array.frame_rate | temp;
  
#ifdef ALL_DATA
 //word size = 12 bits
 temp = (*(data_buffer1+1)) & ((BIT5|BIT4|BIT3|BIT2|BIT1|BIT0));
 temp = temp << 7;
 data_array.pitch_shift = temp;
 temp = (*(data_buffer1+2)) & ((BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
 temp = temp >> 2;
 data_array.pitch_shift = data_array.pitch_shift | temp;
  
 //word size = 64 bits
 temp = ((*(data_buffer1+2)) & (BIT1|BIT0));
 SMPTE_time_code_MSB = temp << 8;
 
 temp = *(data_buffer1+3);
 SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
 SMPTE_time_code_MSB = SMPTE_time_code_MSB << 8;
 
 temp = *(data_buffer1+4);
 SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
 SMPTE_time_code_MSB = SMPTE_time_code_MSB << 8;
 
 temp = *(data_buffer1+5);
 SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
 SMPTE_time_code_MSB = SMPTE_time_code_MSB << 6;
 
 temp = ((*(data_buffer1+6)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
 temp = temp >> 2;
 SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
 
  
 temp = ((*(data_buffer1+6)) & (BIT1|BIT0));
 SMPTE_time_code_LSB = temp << 8;
 
 temp = *(data_buffer1+7);
 SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
 SMPTE_time_code_LSB = SMPTE_time_code_LSB << 8;
 
 temp = *(data_buffer1+8);
 SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
 SMPTE_time_code_LSB = SMPTE_time_code_LSB << 8;
 
 temp = *(data_buffer1+9);
 SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
 SMPTE_time_code_LSB = SMPTE_time_code_LSB << 6;
 
 temp = ((*(data_buffer1+10)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
 temp = temp >> 2;
 SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
 
 
 data_array.SMPTE_byte7 = (SMPTE_time_code_LSB & 0x000000FF) >> 0;
 data_array.SMPTE_byte6 = (SMPTE_time_code_LSB & 0x0000FF00) >> 8;
 data_array.SMPTE_byte5 = (SMPTE_time_code_LSB & 0x00FF0000) >> 16;
 data_array.SMPTE_byte4 = (SMPTE_time_code_LSB & 0xFF000000) >> 24;
 data_array.SMPTE_byte3 = (SMPTE_time_code_MSB & 0x000000FF) >> 0;
 data_array.SMPTE_byte2 = (SMPTE_time_code_MSB & 0x0000FF00) >> 8;
 data_array.SMPTE_byte1 = (SMPTE_time_code_MSB & 0x00FF0000) >> 16;
 data_array.SMPTE_byte0 = (SMPTE_time_code_MSB & 0xFF000000) >> 24;
 
 //word size = 8 bits
 //reserved = *(data_buffer+10) - bits6,7 *(data_buffer+11 - bits 0-5
 
/* for (pgm = 0; pgm < program_count; pgm++){	// program count derived from program config
 	 description = (*(data_buffer+11) & (BIT7|BIT6)) >> 6;
	 temp = (*(data_buffer+12) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
	 description = description | temp;
	 //reserved = *data_buffer+12 BIT7 BIT6
	 }
	 
 for (ch = 0; ch < max_channels; ch++){ // max channels derived from program config
 	 //reserved *data_buffer+13 BIT0 - BIT4
	 //reserved *data_buffer+13 bit5
	 }

 for (ch = 0; ch < max_channels: ch++){ // max channels derived from program config
 	 //reserved *data_buffer+13 bit6 bit 7 *data_buffer +14
	 //reserved *data_buffer+15 *data_buffer+16 BIT0 BIT1
	 }
 */
#endif
  
 data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
 data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
 
 return data_array;
 
}
/****************************************************************/
struct dolby_e_metadata_parameters Dolby_E_Essential_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array)
{
 int temp;
 
 //word size = 6 bits
 data_array.program_config = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
 data_array.program_config = data_array.program_config >> 2;
 
 //word size = 4 bits
 temp = (((*(data_buffer1)) & (BIT1|BIT0)) << 2);
 data_array.frame_rate = temp;
 
 temp = (((*(data_buffer1+1)) & (BIT7|BIT6)) >> 6);
 data_array.frame_rate = data_array.frame_rate | temp;

#ifdef ALL_DATA
 //word size = 12 bits
 temp = (*(data_buffer1+1)) & ((BIT5|BIT4|BIT3|BIT2|BIT1|BIT0));
 temp = temp << 7;
 data_array.pitch_shift = temp;
 temp = (*(data_buffer1+2)) & ((BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
 temp = temp >> 2;
 data_array.pitch_shift = data_array.pitch_shift | temp;
  
 data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
 data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
#endif
 
 return data_array;
 
}
/****************************************************************/
struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_XBSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array)
{
 int temp;

 //word size = 5 bits
 data_array.ac3_program_id = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3));
 data_array.ac3_program_id = data_array.ac3_program_id >> 2;
 
 //word size = 5 bits
 data_array.ac3_datarate = ((*data_buffer1) & (BIT2|BIT1|BIT0)) << 2;
 temp = ((*(data_buffer1+1) & (BIT7|BIT6)) >> 6);
 data_array.ac3_datarate = data_array.ac3_datarate | temp;
 
 //word size = 3 bits
 data_array.ac3_bsmod = (*(data_buffer1+1) & (BIT5|BIT4|BIT3)) >> 3;
 
 //word size = 3 bits
 data_array.ac3_acmod = (*(data_buffer1+1) & (BIT2|BIT1|BIT0));
 
 //word size = 2 bits
 data_array.ac3_cmixlev = (*(data_buffer1+2) & (BIT7|BIT6)) >> 6;
 
 //word size = 2 bits
 data_array.ac3_surmixlev = (*(data_buffer1+2) & (BIT5|BIT4)) >> 4;
 
 //word size = 2 bits
 data_array.ac3_dsurmod = (*(data_buffer1+2) & (BIT3|BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_lfeon = (*(data_buffer1+2) & (BIT1)) >> 1;
 
 //word size = 5 bits
 data_array.ac3_dialnorm = (*(data_buffer1+2) & (BIT0)) << 4;
 temp = (*(data_buffer1+3) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
 data_array.ac3_dialnorm = data_array.ac3_dialnorm | temp;
 
 //word size = 1 bit
 data_array.ac3_langcode = (*(data_buffer1+3) & (BIT3)) >> 3;
 
 //word size = 8 bits
 data_array.ac3_langcod = (*(data_buffer1+3) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+4) & (BIT7|BIT6|BIT5|BIT4|BIT3)) << 3;
 data_array.ac3_langcod = data_array.ac3_langcod | temp;
 
 //word size = 1 bit
 data_array.ac3_audprodie = (*(data_buffer1+4) & (BIT2)) >> 2;
 
 //word size = 5 bits
 data_array.ac3_mixlevel = (*(data_buffer1+4) & (BIT1|BIT0)) << 3;
 temp = (*(data_buffer1+5) & (BIT7|BIT6|BIT5)) >> 5;
 data_array.ac3_mixlevel = data_array.ac3_mixlevel | temp;
 
 //word size = 2 bits
 data_array.ac3_roomtyp = (*(data_buffer1+5) & (BIT4|BIT3)) >> 3;
  
 //word size = 1 bit
 data_array.ac3_copyrightb = (*(data_buffer1+5) & (BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_origbs = (*(data_buffer1+5) & (BIT1)) >> 1;
 
 //word size = 1 bit
 data_array.ac3_xbsi1e = (*(data_buffer1+5) & (BIT0));
 
 //word size = 2 bits
 data_array.ac3_dmixmod = (*(data_buffer1+6) & (BIT7|BIT6)) >> 6;
 
 //word size = 3 bits
 data_array.ac3_ltrtcmixlev = (*(data_buffer1+6) & (BIT5|BIT4|BIT3)) >> 3;
 
 //word size = 3 bits
 data_array.ac3_ltrtsurmixlev = (*(data_buffer1+6) & (BIT2|BIT1|BIT0)) >> 0;
 
 //word size = 3 bits
 data_array.ac3_lorocmixlev = (*(data_buffer1+7) & (BIT7|BIT6|BIT5)) << 5;
 
 //word size = 3 bits
 data_array.ac3_lorosurmixlev = (*(data_buffer1+7) & (BIT4|BIT3|BIT2)) >> 2;

#ifdef ALL_DATA
 //word size = 1 bit
 data_array.ac3_xbsi2e = (*(data_buffer1+7) & (BIT1)) >> 1;
  
 //word size = 2 bits
 data_array.ac3_dsurexmod = (*(data_buffer1+7) & (BIT0));
 temp = data_array.ac3_dsurexmod << 1;
 data_array.ac3_dsurexmod = (*(data_buffer1+8) & (BIT7)) >> 7;
 data_array.ac3_dsurexmod = temp | data_array.ac3_dsurexmod;
 
 //word size = 2 bits
 data_array.ac3_dheadphonmod = (*(data_buffer1+8) & (BIT6|BIT5)) >> 5;
 
 //word size = 1 bit
 data_array.ac3_adconvtyp = (*(data_buffer1+8) & (BIT4)) >> 4;
 
 //reserved word size = 8 bits (ac3_xbsi2)
 temp = (*(data_buffer1+8) & (BIT3|BIT2|BIT1|BIT0));
 temp = (*(data_buffer1+9) & (BIT7|BIT6|BIT5|BIT4));
 
 //word size = 1 bit (ac3_encinfo)
 temp = (*(data_buffer1+9) & BIT3);
 
 //word size = 1 bit
 data_array.ac3_hpfon = (*(data_buffer1+9) & (BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_bwlpfon = (*(data_buffer1+9) & (BIT1)) >> 1;
 
 //word size = 1 bit
 data_array.ac3_lfelpfon = (*(data_buffer1+9) & (BIT0)) >> 0;
 
 //word size = 1 bit
 data_array.ac3_sur90on = (*(data_buffer1+10) & (BIT7)) >> 7;
 
 //word size = 1 bit
 data_array.ac3_suratton = (*(data_buffer1+10) & (BIT6)) >> 6;
 
 //word size = 1 bit
 data_array.ac3_rfpremphon = (*(data_buffer1+10) & (BIT5)) >> 5;

#endif
 
 //word size = 1 bit
 data_array.ac3_compre = (*(data_buffer1+10) & (BIT4)) >> 4;
 
 //word size = 8 bits 
 data_array.ac3_compr1 = (*(data_buffer1+10) & (BIT3|BIT2|BIT1|BIT0)) << 4;
 temp = (*(data_buffer1+11) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
 data_array.ac3_compr1 = data_array.ac3_compr1 | temp;
 
 //word size = 1 bit
 data_array.ac3_dynrnge = (*(data_buffer1+11) & (BIT3)) >> 6;
 
 //word size = 8 bits
 data_array.ac3_dynrng1 = (*(data_buffer1+11) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+12) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng1 = data_array.ac3_dynrng1 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng2 = (*(data_buffer1+12) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+13) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng2 = data_array.ac3_dynrng2 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng3 = (*(data_buffer1+13) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+14) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng3 = data_array.ac3_dynrng3 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng4 = (*(data_buffer1+14) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+15) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng4 = data_array.ac3_dynrng4 | temp;
 
 //reserved word size = 1 bit (ac3_addbsie)
 data_array.ac3_addbsie = (*(data_buffer1+15)  & (BIT2)) >> 2;

#ifdef ALL_DATA
 data_array.ac3_timecod1e = 0;
 data_array.ac3_timecod1 = 0;
 data_array.ac3_timecod2e = 0;
 data_array.ac3_timecod2 = 0;
#endif
  
 data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
 data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
 
 return data_array;
 
}
/****************************************************************/
struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_BSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array)
{
 int temp;

  //word size = 5 bits
 data_array.ac3_program_id = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3));
 data_array.ac3_program_id = data_array.ac3_program_id >> 2;
 
 //reserved word size = 5 bits (ac3_datarate)
 data_array.ac3_datarate = ((*data_buffer1) & (BIT2|BIT1|BIT0)) << 2;
 temp = ((*(data_buffer1+1) & (BIT7|BIT6)) >> 6);
 data_array.ac3_datarate = data_array.ac3_datarate | temp;
 
 //word size = 3 bits
 data_array.ac3_bsmod = (*(data_buffer1+1) & (BIT5|BIT4|BIT3)) >> 3;
 
 //word size = 3 bits
 data_array.ac3_acmod = (*(data_buffer1+1) & (BIT2|BIT1|BIT0));
 
 //word size = 2 bits
 data_array.ac3_cmixlev = (*(data_buffer1+2) & (BIT7|BIT6)) >> 6;
 
 //word size = 2 bits
 data_array.ac3_surmixlev = (*(data_buffer1+2) & (BIT5|BIT4)) >> 4;
 
 //word size = 2 bits
 data_array.ac3_dsurmod = (*(data_buffer1+2) & (BIT3|BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_lfeon = (*(data_buffer1+2) & (BIT1)) >> 1;
 
 //word size = 5 bits
 data_array.ac3_dialnorm = (*(data_buffer1+2) & (BIT0)) << 4;
 temp = (*(data_buffer1+3) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
 data_array.ac3_dialnorm = data_array.ac3_dialnorm | temp;

 //word size = 1 bit
 data_array.ac3_langcode = (*(data_buffer1+3) & (BIT3)) >> 3;
 
 //word size = 8 bits
 data_array.ac3_langcod = (*(data_buffer1+3) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+4) & (BIT7|BIT6|BIT5|BIT4|BIT3)) << 3;
 data_array.ac3_langcod = data_array.ac3_langcod | temp;
 
 //word size = 1 bit
 data_array.ac3_audprodie = (*(data_buffer1+4) & (BIT2)) >> 2;
 
 //word size = 5 bits
 data_array.ac3_mixlevel = (*(data_buffer1+4) & (BIT1|BIT0)) << 3;
 temp = (*(data_buffer1+5) & (BIT7|BIT6|BIT5)) >> 5;
 data_array.ac3_mixlevel = data_array.ac3_mixlevel | temp;
 
 //word size = 2 bits
 data_array.ac3_roomtyp = (*(data_buffer1+5) & (BIT4|BIT3)) >> 3;
  
 //word size = 1 bit
 data_array.ac3_copyrightb = (*(data_buffer1+5) & (BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_origbs = (*(data_buffer1+5) & (BIT1)) >> 1;
 
 //word size = 1 bit
 data_array.ac3_xbsi1e = 0;

#ifdef ALL_DATA

 //word size = 1 bit
 data_array.ac3_xbsi2e = 0;
 
 //word size = 1 bit
 data_array.ac3_timecod1e = (*(data_buffer1+5) & (BIT0));
 
 //word size = 14 bits
 data_array.ac3_timecod1 = (*(data_buffer1+6)) << 6;
 data_array.ac3_timecod1 = data_array.ac3_timecod1 | (*(data_buffer1+7) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_timecod2e = (*(data_buffer1+7) & (BIT1));
 
 //word size = 14 bits
 data_array.ac3_timecod2 = (*(data_buffer1+7) & (BIT0)) << 8;
 data_array.ac3_timecod2 = data_array.ac3_timecod2 | (*(data_buffer1+8));
 data_array.ac3_timecod2 = data_array.ac3_timecod2 << 5;
 temp = (*(data_buffer1+9) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_timecod2 = data_array.ac3_timecod2 | temp;
 
 //word size = 1 bit
 data_array.ac3_hpfon = (*(data_buffer1+9) & (BIT5)) >> 5;
 
 //word size = 1 bit
 data_array.ac3_bwlpfon = (*(data_buffer1+9) & (BIT4)) >> 4;
 
 //word size = 1 bit
 data_array.ac3_lfelpfon = (*(data_buffer1+9) & (BIT3)) >> 3;
 
 //word size = 1 bit
 data_array.ac3_sur90on = (*(data_buffer1+9) & (BIT2)) >> 2;
 
 //word size = 1 bit
 data_array.ac3_suratton = (*(data_buffer1+9) & (BIT1)) >> 1;
 
 //word size = 1 bit
 data_array.ac3_rfpremphon = (*(data_buffer1+9) & (BIT0));

#endif
 
 //word size = 1 bit
 data_array.ac3_compre = (*(data_buffer1+10) & (BIT7)) >> 7;
 
 //word size = 8 bits 
 data_array.ac3_compr1 = (*(data_buffer1+10) & (BIT6|BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) >> 1;
 temp = (*(data_buffer1+11) & (BIT7)) >> 7;
 data_array.ac3_compr1 = data_array.ac3_compr1 | temp;
 
 //word size = 1 bit
 data_array.ac3_dynrnge = (*(data_buffer1+11) & (BIT6)) >> 6;
 
 //word size = 8 bits
 data_array.ac3_dynrng1 = (*(data_buffer1+11) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
 temp = (*(data_buffer1+11) & (BIT7|BIT6)) >> 6;
 data_array.ac3_dynrng1 = data_array.ac3_dynrng1 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng2 = (*(data_buffer1+12) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
 temp = (*(data_buffer1+13) & (BIT7|BIT6)) >> 6;
 data_array.ac3_dynrng2 = data_array.ac3_dynrng2 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng3 = (*(data_buffer1+13) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
 temp = (*(data_buffer1+14) & (BIT7|BIT6)) >> 6;
 data_array.ac3_dynrng3 = data_array.ac3_dynrng3 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng4 = (*(data_buffer1+14) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
 temp = (*(data_buffer1+15) & (BIT7|BIT6)) >> 6;
 data_array.ac3_dynrng4 = data_array.ac3_dynrng4 | temp;
 
 //reserved word size = 1 bit (ac3_addbsie)
 data_array.ac3_addbsie = (*(data_buffer1+15)  & (BIT5)) >> 5;
  
 data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
 data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
 
 return data_array;
 
}
/****************************************************************/
struct dolby_ac3_metadata_parameters Dolby_Digital_Essential_Program_Metadata(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array)
{
 int temp;

 //word size = 5 bits
 data_array.ac3_program_id = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3));
 data_array.ac3_program_id = data_array.ac3_program_id >> 2;
 
 //word size = 5 bits
 data_array.ac3_datarate = ((*data_buffer1) & (BIT2|BIT1|BIT0)) << 2;
 temp = ((*(data_buffer1+1) & (BIT7|BIT6)) >> 6);
 data_array.ac3_datarate = data_array.ac3_datarate | temp;
 
 //word size = 3 bits
 data_array.ac3_bsmod = (*(data_buffer1+1) & (BIT5|BIT4|BIT3)) >> 3;
 
 //word size = 3 bits
 data_array.ac3_acmod = (*(data_buffer1+1) & (BIT2|BIT1|BIT0));
 
 //word size = 1 bit
 data_array.ac3_lfeon = (*(data_buffer1+2) & (BIT1)) >> 1;
 
 //word size = 5 bits
 data_array.ac3_dialnorm = (*(data_buffer1+2) & (BIT0)) << 4;
 temp = (*(data_buffer1+3) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
 data_array.ac3_dialnorm = data_array.ac3_dialnorm | temp;
  
 //word size = 1 bit
 data_array.ac3_compre = (*(data_buffer1+10) & (BIT4)) >> 4;
 
 //word size = 8 bits 
 data_array.ac3_compr2 = (*(data_buffer1+10) & (BIT3|BIT2|BIT1|BIT0)) << 4;
 temp = (*(data_buffer1+11) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
 data_array.ac3_compr2 = data_array.ac3_compr2 | temp;
 
 //word size = 1 bit
 data_array.ac3_dynrnge = (*(data_buffer1+11) & (BIT3)) >> 6;
 
 //word size = 8 bits
 data_array.ac3_dynrng5 = (*(data_buffer1+11) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+12) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng5 = data_array.ac3_dynrng5 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng6 = (*(data_buffer1+12) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+13) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng6 = data_array.ac3_dynrng6 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng7 = (*(data_buffer1+13) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+14) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng7 = data_array.ac3_dynrng7 | temp;
 
 //word size = 8 bits
 data_array.ac3_dynrng8 = (*(data_buffer1+14) & (BIT2|BIT1|BIT0)) << 5;
 temp = (*(data_buffer1+15) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
 data_array.ac3_dynrng8 = data_array.ac3_dynrng8 | temp;
 
 //reserved word size = 1 bit (ac3_addbsie)
 data_array.ac3_addbsie = (*(data_buffer1+15)  & (BIT2)) >> 2;

#ifdef ALL_DATA  
 data_array.ac3_timecod1e = 0;
 data_array.ac3_timecod1 = 0;
 data_array.ac3_timecod2e = 0;
 data_array.ac3_timecod2 = 0;
#endif
  
 data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
 data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
 
 return data_array;
 
}
/*****************************************************************/
unsigned char Data_Segment_Checksum(unsigned char *data_buffer2)
{
 unsigned char checksum = 0;
 unsigned char j, data = 0;
 
 /* initialize the checksum to the data segment size */
 checksum = data_segment_size;
 /* perform checksum on the data segment payload including unused bits */ 
 for (j = 0; j < data_segment_size; j++){
  data = *(data_buffer2 + j);
  checksum = (checksum + data) & 0xFF;
  }
 
 /* take the 2s complement of the running checksum */
 checksum = ((~checksum) + 1) & 0xFF;
 
 return checksum;
}
 