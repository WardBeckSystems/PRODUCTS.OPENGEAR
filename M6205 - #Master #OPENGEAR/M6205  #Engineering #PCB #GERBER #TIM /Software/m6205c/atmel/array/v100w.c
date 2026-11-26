//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (M6205A)
// DATE: AUGUST 28, 2007
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "CANmsg.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"
#include "Dashboard1.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25
#define SWITCH2_DEBOUNCE 254

#define Transmit_Counter	  2
#define VOLUME_START_UP		  30
#define VOL_HUND_MAX		  1
#define VOL_TENS_MAX		  10
#define VOL_ONES_MAX		  10
#define FIXED_VOLUME		  61

#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

// DECLARATIONS

unsigned char mod_address = 0;

unsigned char slot_address = 0, pslot_address = 0;
unsigned char Dolby_card_installed = NO;

unsigned char default_option = NO;
unsigned char audio_status, input_selected, calibration_data;

unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
unsigned char audio_monitor = 0;
unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
unsigned char output1, output2, output3, output4;
unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
unsigned char save_data = NO, setup_mode = NO, setup_temp_mode = MODE1;
unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
unsigned char preset_gain_receive = NO;
unsigned char monitor = ON, mode = MODE1, output = VARIABLE;
unsigned char monitorON = 0x10;
//unsigned char ext_volume_level = VOLUME_START_UP;
unsigned char ext_volume_level = FIXED_VOLUME;
unsigned char summing_mode = NO;
unsigned char volume_reset = YES;
unsigned char input_stable_checker = 0;
unsigned char channel_monitor = LEFT_AND_RIGHT;
unsigned char raw_data_tx = NO;

#define GLOBAL_RESET				PORTB &= ~BIT7
#define NORMAL_OPERATION			PORTB |= BIT7

#define AUDIO_SYNC_ERROR_COUNTER	    10
#define SD_CLOCK_PHASE_ERROR_COUNTER 	2
#define GLOBAL_RESET_COUNTER		 	40

#define ERROR_COUNTER				2000
#define ERROR_COUNTER1				2000

unsigned char Audio_sync_flag, Emb_Astatus, Dolby_Astatus, SD_Astatus_clock_phase;
unsigned char SD_ch1_sample_count=0, SD_ch2_sample_count=0, SD_ch3_sample_count=0, SD_ch4_sample_count=0;

unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned char error0 = 0;

unsigned int audio_sync_error_checker = 0;
unsigned int audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
unsigned char error1 = 0;

unsigned int sd_clock_phase_error_checker = 0;
unsigned int sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
unsigned char error2 = 0;

unsigned char vertical_sync_received;
unsigned char vertical_sync_counter;
// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
unsigned char INVERT_DATA(unsigned char data);
void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
unsigned char MIRROR(unsigned char data);
void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);

unsigned char ALTERA_ALIGNMENT_CHECK(void);
unsigned char AUDIO_SYNC_CHECK(void);
unsigned char SD_CLOCK_PHASE_CHECK(void);
void ALTERA_SORT(void);
void PROCESS_AUDIO_INFORMATION(void);

/**************************************************/
//  SUBROUTINES
/**************************************************/
/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
void wait(int time)
{
	while(time){
		WDR();
		time--;
		}
			  
}	 
/**************************************************************/

/*********************************************************************/
void port_init(void)
{
 PORTA = 0xBF;		//Altera 0 through 7
 DDRA  = 0x00;
 
 PORTB = 0xFF; 		
 DDRB  = 0x30;
 
 PORTC = 0x00;		//Altera 8 through 15
 DDRC  = 0x08;
 
 PORTD = 0x01;
 DDRD  = 0xEF;
 
 PORTE = 0x00;
 DDRE  = 0xFF;		//bit 1 tx output
 
 PORTF = 0x08;
 DDRF  = 0x0C;

 PORTG = 0x10;
 DDRG  = 0x1F;
 
}
/***********************************************************/
//Watchdog initialize
// prescale: 16K 
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}
/************************************************************/
//call this routine to initialize all peripherals
void initialization(void)
{
 //stop errant interrupts until set up
 CLI(); //disable all interrupts
 //XDIV  = 0x00; //xtal divider
 XMCRA = 0x00; //external memory
 port_init();
 watchdog_init();
 adc_init();
 
 MCUCR = 0x00;
 EICRA = 0x00; //extended ext ints
 EICRB = 0x00; //extended ext ints
 EIMSK = 0x00;
 TIMSK1 = 0x00; //timer interrupt sources
 TIMSK2 = 0x00; //timer interrupt sources
 TIMSK3 = 0x00; //timer interrupt sources
// ETIMSK = 0x00; //extended timer interrupt sources
 SEI(); //re-enable interrupts
 //all peripherals are now initialized
 
 //EEPROM_initialization();

}
/****************************************************/
//  EEPROM SUBROUTINES
/****************************************************
void RECALL_BOARD_VERSION_FROM_EEPROM(void)
{
 board_issue = EEPROMread(BOARD_ISSUE_ADDRESS);		// check if valid data has been stored in EEPROM
}
void SAVE_BOARD_VERSION_IN_EEPROM(void)
{
 SAVE_DATA(BOARD_ISSUE_ADDRESS, board_issue);
}
/*****************************************************/
// COMMON SUBROUTINES
/*****************************************************/
void DATA_INITIALIZATION(void)
{
 AES1_LED_OFF;
 AES2_LED_OFF;
 AES3_LED_OFF;
 AES4_LED_OFF;
 AES_LED1_OFF;
 AES_LED2_OFF;
 SD_LED_OFF;
 HD_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 ERROR_LED_ON;
}
/*****************************************************/
// USEFUL SUBROUTINES
/*****************************************************/
void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer)
{
 unsigned char temp_MSB, temp_LSB;
 
 if (hex_data < 10){
 	*(result_buffer + 0) = 0x30;
	*(result_buffer + 1) = 0x30 + hex_data;
	}
 else{
 	temp_MSB = (hex_data & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	temp_LSB = (hex_data & (BIT3|BIT2|BIT1|BIT0));
	
	if (temp_MSB < 10)
	   *(result_buffer + 0) = 0x30 + temp_MSB;
	else if (temp_MSB == 0x0A)
	   *(result_buffer + 0) = chA;
	else if (temp_MSB == 0x0B)
	   *(result_buffer + 0) = chB;
	else if (temp_MSB == 0x0C)
	   *(result_buffer + 0) = chC;
	else if (temp_MSB == 0x0D)
	   *(result_buffer + 0) = chD;
	else if (temp_MSB == 0x0E)
	   *(result_buffer + 0) = chE;
	else// if (temp_LSB == 0x0F)
	   *(result_buffer + 0) = chF;
	
	if (temp_LSB < 10)
	   *(result_buffer + 1) = 0x30 + temp_LSB;
	else if (temp_LSB == 0x0A)
	   *(result_buffer + 1) = chA;
	else if (temp_LSB == 0x0B)
	   *(result_buffer + 1) = chB;
	else if (temp_LSB == 0x0C)
	   *(result_buffer + 1) = chC;
	else if (temp_LSB == 0x0D)
	   *(result_buffer + 1) = chD;
	else if (temp_LSB == 0x0E)
	   *(result_buffer + 1) = chE;
	else// if (temp_LSB == 0x0F)
	   *(result_buffer + 1) = chF;
	
	}
}	
/*****************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/*****************************************************************/
unsigned char MIRROR(unsigned char data)
{
 unsigned char data1;
 
 if ((data & BIT0) == 0)	  // moving bit 0
 	data1 &= ~BIT7;
 else
 	data1 |= BIT7;

 if ((data & BIT1) == 0)	  // moving bit 1
 	data1 &= ~BIT6;
 else
 	data1 |= BIT6;
	
 if ((data & BIT2) == 0)	  // moving bit 2
 	data1 &= ~BIT5;
 else
 	data1 |= BIT5;
	
 if ((data & BIT3) == 0)	  // moving bit 3
 	data1 &= ~BIT4;
 else
 	data1 |= BIT4;

 if ((data & BIT4) == 0)	  // moving bit 4
 	data1 &= ~BIT3;
 else
 	data1 |= BIT3;
	
 if ((data & BIT5) == 0)	  // moving bit 5
 	data1 &= ~BIT2;
 else
 	data1 |= BIT2;

if ((data & BIT6) == 0)	  	  // moving bit 6
 	data1 &= ~BIT1;
 else
 	data1 |= BIT1;

 if ((data & BIT7) == 0)	  // moving bit 7
 	data1 &= ~BIT0;
 else
 	data1 |= BIT0;
	
 return data1;
}
/*************************************************************************/
void REFRESH_LEDS(void)
{
 if (sdi_format == SD_FORMAT){
 	HD_LED_OFF;
	ERROR_LED_OFF;
	SD_LED_ON;
	}
 else if (sdi_format == HD_FORMAT){
 	HD_LED_ON;
	SD_LED_ON;
	ERROR_LED_OFF;
	}
 else{
 	HD_LED_OFF;
	SD_LED_OFF;
	ERROR_LED_ON;
	}

 if (aes1_lock == YES)
 	AES_LED1_ON;
 else
    AES_LED1_OFF;
	
 if (aes2_lock == YES)
 	AES_LED2_ON;
 else
    AES_LED2_OFF;

}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALTERA_ALIGNMENT_CHECK(void)
{
 unsigned char i = 0;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 	i = 0;
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = YES;
	} 	 				 
 else if (error_checker <= error_counter_constant)
 	error_checker++;
 else{
 	i = 1;					 // an error has occurred
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = NO;
	}
	
	
 return i;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char AUDIO_SYNC_CHECK(void)
{
 unsigned char i = 0;
 
 if (Audio_sync_flag == YES){
 	i = 0;
	audio_sync_error_checker = 0;
	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	} 	 				 
 else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
 	audio_sync_error_checker++;
 else{
 	i = 1;					 // an error has occurred
	audio_sync_error_checker = 0;
	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	}
	
	
 return i;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char SD_CLOCK_PHASE_CHECK(void)
{
 unsigned char i = 0;
 unsigned char temp=1;
 
 if (((Emb_Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
 	temp = 0;
 
 	
 
 if (temp == 1){
 	i = 0;
	sd_clock_phase_error_checker = 0;
	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	} 	 				 
 else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
 	sd_clock_phase_error_checker++;
 else{
 	i = 1;					 // an error has occurred
	sd_clock_phase_error_checker = 0;
	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	}
	
	
 return i;
}
/*************************************************************************/
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
 	aes1_lock = YES;
 else
    aes1_lock = NO;
 
 if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
 	aes2_lock = YES;
 else
    aes2_lock = NO;
}
/*****************************************************************/
void ALTERA_SORT(void)
{
 unsigned char i = 0, j = 0, temp = 0;
 
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[1] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[2] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[3] = ALIGNED_DATA3;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = VOLUME_Table(aes_volume_upper,aes_volume_lower);
 ALTERA_BUFFER_out[7] = VOLUME_Table(volume_upper,volume_lower);
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = 0;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[13] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[14] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[15] = ALIGNED_DATA3;
 
 // 32 BITS (REG 5)	  		RESERVED
 ALTERA_BUFFER_out[16] = 0;
 ALTERA_BUFFER_out[17] = 0;
 ALTERA_BUFFER_out[18] = 0;
 ALTERA_BUFFER_out[19] = 0;
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[21] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[22] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[23] = ALIGNED_DATA3;
 
 // 32 BITS (REG 7)	  	  	RESERVED
 ALTERA_BUFFER_out[24] = 0;
 ALTERA_BUFFER_out[25] = 0;
 ALTERA_BUFFER_out[26] = 0;
 ALTERA_BUFFER_out[27] = 0;
 
 // 32 BITS (REG 8)	  		RESERVED
 ALTERA_BUFFER_out[28] = 0;
 ALTERA_BUFFER_out[29] = 0;
 ALTERA_BUFFER_out[30] = 0;
 ALTERA_BUFFER_out[31] = 0;
 
 // 32 BITS (REG 9)	  	  	RESERVED
 ALTERA_BUFFER_out[32] = 0;
 ALTERA_BUFFER_out[33] = 0;
 ALTERA_BUFFER_out[34] = 0;
 ALTERA_BUFFER_out[35] = 0;
 
 // 32 BITS (REG 10)	  	  	RESERVED
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = 0;
 
 if (data_sync_verified == YES){
 	framerate = ALTERA_BUFFER_in[46];
	dolbye_config = ALTERA_BUFFER_in[47];
	
	//Program 1
	
	temp = ALTERA_BUFFER_in[53];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[54];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[55];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[56];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[57];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[58];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[59];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[60];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[61];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[62];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[63];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[64];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[65];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[66];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[67];
	
	// Program 2
	
	temp = ALTERA_BUFFER_in[85];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[86];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[87];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[88];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[89];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[90];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[91];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[92];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[93];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[94];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[95];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[96];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[97];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[98];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[99];
	
	// Program 3
	
	temp = ALTERA_BUFFER_in[117];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[118];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[119];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[120];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[121];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[122];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[123];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[124];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[125];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[126];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[127];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[128];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[129];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[130];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[131];
		
	// Program 4
	
	temp = ALTERA_BUFFER_in[149];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[150];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[151];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[152];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[153];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[154];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[155];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[156];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[157];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[158];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[159];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[160];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[161];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[162];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[163];
	
	// Program 5
	
	temp = ALTERA_BUFFER_in[181];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[182];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[183];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[184];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[185];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[186];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[187];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[188];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[189];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[190];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[191];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[192];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[193];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[194];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[195];
	
	// Program 6
	
	temp = ALTERA_BUFFER_in[213];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[214];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[215];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[216];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[217];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[218];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[219];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[220];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[221];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[222];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[223];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[224];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[225];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[226];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[227];
	
	// Program 7
	
	temp = ALTERA_BUFFER_in[245];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[246];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[247];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[248];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[249];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[250];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[251];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[252];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[253];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[254];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[255];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[256];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[257];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[258];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[259];
	
	// Program 8
	
	temp = ALTERA_BUFFER_in[277];
	
	AC3_Program[temp].program_id = temp;
	AC3_Program[temp].datarate = ALTERA_BUFFER_in[278];
	AC3_Program[temp].bsmod = ALTERA_BUFFER_in[279];
	
	AC3_Program[temp].acmod = ALTERA_BUFFER_in[280];
	AC3_Program[temp].clev = ALTERA_BUFFER_in[281];
	AC3_Program[temp].slev = ALTERA_BUFFER_in[282];
	AC3_Program[temp].dsurmod = ALTERA_BUFFER_in[283];
	
	AC3_Program[temp].lfeon = ALTERA_BUFFER_in[284];
	AC3_Program[temp].dialnorm = ALTERA_BUFFER_in[285];
	AC3_Program[temp].xbsi1e = ALTERA_BUFFER_in[286];
	AC3_Program[temp].dmixmod = ALTERA_BUFFER_in[287];
	
	AC3_Program[temp].ltrt_clev = ALTERA_BUFFER_in[288];
	AC3_Program[temp].ltrt_slev = ALTERA_BUFFER_in[289];
	AC3_Program[temp].loro_clev = ALTERA_BUFFER_in[290];
	AC3_Program[temp].loro_slev = ALTERA_BUFFER_in[291];
	
	//
	
		
	//smpte = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
 	sd = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
 	hd = (ALTERA_BUFFER_in[24] & BIT5) >> 5;
 	frame_rate_50 = (ALTERA_BUFFER_in[24] & BIT4) >> 4;
	frame_rate_60 = (ALTERA_BUFFER_in[24] & BIT3) >> 3;
	lock1080 = (ALTERA_BUFFER_in[24] & BIT2) >> 2;
	lock720 = (ALTERA_BUFFER_in[24] & BIT1) >> 1;
	lock525 = (ALTERA_BUFFER_in[24] & BIT0) >> 0;
	lock625 = (ALTERA_BUFFER_in[25] & BIT7) >> 7;
	lock60_5994 = (ALTERA_BUFFER_in[25] & BIT6) >> 6;
	vanc_detected = (ALTERA_BUFFER_in[26] & BIT7) >> 7;
	line_number_MSB = (ALTERA_BUFFER_in[26] & (BIT0|BIT1));
	line_number_LSB = (ALTERA_BUFFER_in[27]);
	}

#ifdef RAW_DATA 

if (raw_data_tx == NO){
/*   *(Response41_Message + 0) = 0x00;
   *(Response41_Message + 1) = 0x04;
   *(Response41_Message + 2) = 0x01;
   *(Response41_Message + 3) = 124;
   
   *(Response42_Message + 0) = 0x00;
   *(Response42_Message + 1) = 0x04;
   *(Response42_Message + 2) = 0x02;
   *(Response42_Message + 3) = 124;
   
   *(Response43_Message + 0) = 0x00;
   *(Response43_Message + 1) = 0x04;
   *(Response43_Message + 2) = 0x03;
   *(Response43_Message + 3) = 124;
   
   *(Response44_Message + 0) = 0x00;
   *(Response44_Message + 1) = 0x04;
   *(Response44_Message + 2) = 0x04;
   *(Response44_Message + 3) = 124;
  
   *(Response45_Message + 0) = 0x00;
   *(Response45_Message + 1) = 0x04;
   *(Response45_Message + 2) = 0x05;
   *(Response45_Message + 3) = 124;
   
   *(Response46_Message + 0) = 0x00;
   *(Response46_Message + 1) = 0x04;
   *(Response46_Message + 2) = 0x06;
   *(Response46_Message + 3) = 124;
   
/*   *(Response47_Message + 0) = 0x00;
   *(Response47_Message + 1) = 0x04;
   *(Response47_Message + 2) = 0x07;
   *(Response47_Message + 3) = 124;
 
 
 temp = 40;
 j=4;
 i=0;
 while (j < 128){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response41_Message[j]);
	   i++;
	   j+=2;
	   }
 
 		
 temp = i+40;
 i=0;
 j=4;
 while (j < 128){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response42_Message[j]);
	   i++;
	   j+=2;
	   }
 
		
 temp = (2*i)+40;
 i=0;
 j=4;
 while (j < 128){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response43_Message[j]);
	   i++;
	   j+=2;
	   }
 
 			
 temp = (3*i)+40;
 i=0;
 j=4;
 while (j < 128){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response44_Message[j]);
	   i++;
	   j+=2;
	   }
 temp = (4*i)+40;
 i=0;
 j=4;
 while (j < 128){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response45_Message[j]);
	   i++;
	   j+=2;
	   }
 temp = (5*i)+40;
 i=0;
 j=4;
 while (j < 128){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response46_Message[j]);
	   i++;
	   j+=2;
	   }
/* temp = (6*i)+40;
 i=0;
 j=4;
 while (j < 56){
 	   HEX2STRING(ALTERA_BUFFER_in[temp+i], &Response47_Message[j]);
	   i++;
	   j+=2;
	   }
*/	   
}
#endif 
}
/****************************************************/
// MAIN
/****************************************************/
void main()
{
 
 initialization();
 DATA_INITIALIZATION();
 
 wait(3000);
 
 ALTERA_RESET(1000);
 init_CS8416();
 
 while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }

   
   WDR();
   
   //slot_address = 10;
   mod_address = moduleAddress(slot_address);
   
   //RESTORE_INFORMATION_EEPROM();
  
#ifdef CAN_ENABLED
   DATA_SETUP();
   CAN_setup();
#endif   
   
//   paes1_alarm = aes1_alarm;
 //  paes2_alarm = aes2_alarm;
   
 while(1){

	WDR();
	
	ALTERA_SORT();
	SD_RESET();
	
	//if (((PINC & BIT0) != 0) || (smpte == NO_LOCK)){		// is everything ok?
	if (smpte == NO_LOCK){		// is everything ok?
	   reset_enable = NO;
	   reset_counter = RESET_VECTOR_CONSTANT;
		
	   if (vertical_sync_counter >= 1500){
	   	  ALTERA_read_write();
	   	  error0 = ALTERA_ALIGNMENT_CHECK();
	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
		  vertical_sync_counter = 0;
		  vertical_sync_received = NO;
		  }
	   else
	      vertical_sync_counter++;
	   }
	else if ((PINC & BIT0) != 0){		// is everything ok?
	   reset_enable = YES;
	   
	   raw_data_tx = NO;
	   ALTERA_read_write();
	   error0 = ALTERA_ALIGNMENT_CHECK();
	   altera_buffer_constant = ALTERA_BUFFER_METADATA;
	   vertical_sync_received = YES;
	   vertical_sync_counter = 0;
	   }
	else {		// is everything ok?
	   if (vertical_sync_counter >= 1500){
	   	  ALTERA_read_write();
	   	  error0 = ALTERA_ALIGNMENT_CHECK();
	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
		  vertical_sync_counter = 0;
		  vertical_sync_received = NO;
		  }
	   else
	      vertical_sync_counter++;
	   }
	  
	
/*	if (data_sync_verified == YES){
	   //NORMAL_OPERATION;
	   error1 = AUDIO_SYNC_CHECK();
	   error2 = SD_CLOCK_PHASE_CHECK();
	   }
*/				
	WDR();
	
	READ_GS1559_STATUS();
	PROCESS_SDI_LOCK_STATUS();
	
	//PROCESS_METADATA_FRAME(&METADATA1_data_buffer[0], buffer1_full);
	//PROCESS_METADATA_FRAME(&METADATA2_data_buffer[0], buffer2_full);
	//PROCESS_METADATA_FRAME(&ALTERA_BUFFER_in[40], vertical_sync_received);
	vertical_sync_received = NO;
	
	WDR();
	
	Astatus = CS8416_READ_LOCK_ALL();
	Astatus = INVERT_DATA(Astatus);
	PROCESS_AUDIO_INFORMATION();
	
	WDR();
	    	 
	REFRESH_LEDS();							       // refresh the front panel leds
	
	WDR();
	
#ifdef CAN_ENABLED
	CAN_FUNCTIONS();
#endif
	
	//if (line_number_LSB != 14)
	//   NOP();
	}
}

