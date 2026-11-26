// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard1.h"

unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char no_more_programs = NO;
unsigned char datarate_count = 0;
unsigned char program_count = 0;

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

void MESSAGE_CREATOR_WEBSITE(void);
void MESSAGE_CREATOR_WEBSITE_RESPONSE(void);
void MESSAGE_CREATOR_NAME(void);
void MESSAGE_CREATOR_NAME_RESPONSE(void);
void MESSAGE_CREATOR_PRODUCT(void);
void MESSAGE_CREATOR_PRODUCT_RESPONSE(void);
void MESSAGE_CREATOR_SUPPLIER(void);
void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void);
void MESSAGE_CREATOR_SOFTWARE_REVISION(void);
void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void);

void MESSAGE_CREATOR_MENU_NAME1(void);
void MESSAGE_CREATOR_MENU_NAME2(void);
void MESSAGE_CREATOR_MENU_NAME3(void);
void MESSAGE_CREATOR_MENU_NAME4(void);

void MESSAGE_CREATOR_MENU_SET1(void);
void MESSAGE_CREATOR_MENU_SET2(void);

void MESSAGE_CREATOR_PARAMETER_21(void);
void MESSAGE_CREATOR_PARAMETER_22(void);
void MESSAGE_CREATOR_PARAMETER_23(void);
void MESSAGE_CREATOR_PARAMETER_2D(void);
void MESSAGE_CREATOR_PARAMETER_2E(void);
void MESSAGE_CREATOR_PARAMETER_2F(void);
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_210(void);
void MESSAGE_CREATOR_PARAMETER_214(void);
void MESSAGE_CREATOR_PARAMETER_215(void);
void MESSAGE_CREATOR_PARAMETER_216(void);

void MESSAGE_CREATOR_PARAMETER_41(void);
void MESSAGE_CREATOR_PARAMETER_42(void);
void MESSAGE_CREATOR_PARAMETER_43(void);

void MESSAGE_CREATOR_PARAMETER_51(void);
void MESSAGE_CREATOR_PARAMETER_52(void);
void MESSAGE_CREATOR_PARAMETER_53(void);
void MESSAGE_CREATOR_PARAMETER_54(void);
void MESSAGE_CREATOR_PARAMETER_55(void);
void MESSAGE_CREATOR_PARAMETER_56(void);
void MESSAGE_CREATOR_PARAMETER_57(void);
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void);

void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2);

unsigned int MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
void MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2);

void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2);

void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2);

void CHECK_METADATA_PARAMETERS_CHANGED(void);


unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
unsigned char volume_upper, volume_lower;
unsigned char aes_volume_upper, aes_volume_lower;


// VANC LINE NUMBER
unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;
							
struct Dolby_AC3_Program AC3_Program[MAX_PROGRAMS], pAC3_Program[MAX_PROGRAMS];

unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = PARAMETER_MIN;
unsigned char aes1_lock=DOLBY_E, aes2_lock=COMPRESSED, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
unsigned char aes_lock1=COMPRESSED, aes_lock2=DOLBY_AC3;

unsigned char paes1_lock = 0xFF;
unsigned char paes2_lock = 0xFF;
unsigned char paes3_lock = 0xFF;
unsigned char paes4_lock = 0xFF;
unsigned char paes5_lock = 0xFF;
unsigned char paes6_lock = 0xFF;
unsigned char paes7_lock = 0xFF;
unsigned char paes8_lock = 0xFF;
unsigned char paes_lock1 = 0xFF;
unsigned char paes_lock2 = 0xFF;

unsigned char psdi_format = 0xFF;
//unsigned char audio1 = 0, audio2 = 0;

//unsigned char OID_check1 = 0;
//unsigned char OID_check0 = 0;
unsigned char frame_tx = NO;

unsigned char vanc_detected, pvanc_detected;//, metadata_removal;
unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994;
//unsigned char metadata_change = 0, table[NO_OF_METADATA_PARAMETERS], check_metadata_change = YES;
unsigned char dolbye_config, framerate;
unsigned char pdolbye_config, pframerate;

char Current_Message[260];
		
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x07, 0x02, 0x02, 0x02, 0x03};
const char Menu2OID_Message[] = {0x00, 0x01, 0x01, 19,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
														5,2, 6,1, 6,2, 6,3, 6,4, 6,5, 6, 6, 6, 7, 6, 0x11, 6,0x12, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
	  	   					  		   		 	   	    
	  	   					  		   		 	       5,3, 
													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 
	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 

const char Menu4OID_Message[] = {0x00, 0x01, 0x02, 2, 7,1, 7,2};

#ifndef SHUFFLE
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 22, 
	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 	  	   	   //5
							
							0x05, 0x01, 5, 2, 5,3, 5,4 , 5,5, 5,6, 5,7,  //12 
							
							0x02, 0x14, 2,    0x10,	0x02, 0x01,    //15
							
							0x02, 0x02, 0x02, 0x03, 
							0x02, 0x0D,	0x02, 0x0F,		   //+4
					
							7,1, 7,2,						   //+2
							
							6, 1,    6, 2,    6, 3,    6, 4,  
							6, 5,  
							6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
							6, 0x12, 6, 6,      	  	   //+13 
							
							
							6, 0x11, 6, 7,	
							
							
/*							7, 1,    7, 2,    7, 3,    7, 4,    7, 5,  
							7, 0x11, 7, 0x12, 7, 0x13, 7, 0x15, 7, 0x16,  
							7, 0x17, 7, 0x18, 7, 0x19, 7, 6,    7, 7,
							7, 0x1A, 7, 0x1B, 7, 0x14, 
							2, 0x16,	2,    0x15,					
							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
							
							
							
							0x02, 0x11, 0x02, 0x12, 0x02, 0x13, 0x02, 0x0E, 
							6, 0x14, 6, 0x17, 6, 0x16, 6, 0x13,*/
							};    
/*							
							0x02, 0x05, 0x02, 0x06, 
							0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,	0x02, 0x0B, 
							0x02, 0x0C, }; */
#endif

const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};


const char Response52_Message[] = {0x00, 0x05, 0x02, 11, chD, cho, chl, chb, chy, SPACE, chA, chC, DASH, NO3, NULL,};


const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};

const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};


const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};


const char Response56_Message[] = {0x00, 0x05, 0x06, 7, chD, cho, chl, chb, chy, SPACE, chE, NULL};


const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
//MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;

//MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
//MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
#ifdef RAW_DATA
MultiFrameMessage MenuName5, Menu6OID,Response56, Response57;
MultiFrameMessage Response51, Response52, Response53, Response54, Response55;
#endif

MultiFrameMessage Current_Message_Parameter;
								
/******************************************************************/
void PARAMETER_UPDATE(void)
{
 unsigned char n;
 
 if (parameter_change == NO){
 	//if (check_metadata_change)
	//   CHECK_METADATA_PARAMETERS_CHANGED();
	
	n = 0;
   while (n < program_count){
 	 WDR();
 	 
/*	else if (AC3_Program[n].datarate != pAC3_Program[n].datarate){
		parameter_refresh = DATARATE;
		parameter_change = YES;
		pAC3_Program[n].datarate = AC3_Program[n].datarate;
		//datarate_count = 0;
		}
    else if (AC3_Program[n].acmod != pAC3_Program[n].acmod){
	 	parameter_refresh = ACMOD;
		parameter_change = YES;
		pAC3_Program[n].acmod = AC3_Program[n].acmod;
		//break;
		}
	else if (AC3_Program[n].lfeon != pAC3_Program[n].lfeon){
	 	parameter_refresh = LFEON;
		parameter_change = YES;
		pAC3_Program[n].lfeon = AC3_Program[n].lfeon;
		//break;
		}
	 else if (AC3_Program[n].clev != pAC3_Program[n].clev){
	 	parameter_refresh = CLEV;
		parameter_change = YES;
		pAC3_Program[n].clev = AC3_Program[n].clev;
		//break;
		}
	 else if (AC3_Program[n].slev != pAC3_Program[n].slev){
	 	parameter_refresh = SLEV;
		parameter_change = YES;
		pAC3_Program[n].slev = AC3_Program[n].slev;
		//break;
		}
	 else if (AC3_Program[n].dialnorm != pAC3_Program[n].dialnorm){
	 	parameter_refresh = DIALNORM;
		parameter_change = YES;
		pAC3_Program[n].dialnorm = AC3_Program[n].dialnorm;
		//break;
		}
	 else if (AC3_Program[n].xbsi1e != pAC3_Program[n].xbsi1e){
	 	parameter_refresh = EXTENDED_BIT;
		parameter_change = YES;
		pAC3_Program[n].xbsi1e = AC3_Program[n].xbsi1e;
		//break;
		}
	 else if (AC3_Program[n].dmixmod != pAC3_Program[n].dmixmod){
	 	parameter_refresh = PREFERRED_DOWN;
		parameter_change = YES;
		pAC3_Program[n].dmixmod = AC3_Program[n].dmixmod;
		//break;
		}
	 else if (AC3_Program[n].ltrt_clev != pAC3_Program[n].ltrt_clev){
	 	parameter_refresh = LTRT_CLEV;
		parameter_change = YES;
		pAC3_Program[n].ltrt_clev = AC3_Program[n].ltrt_clev;
		//break;
		}
	 else if (AC3_Program[n].ltrt_slev != pAC3_Program[n].ltrt_slev){
	 	parameter_refresh = LTRT_SLEV;
		parameter_change = YES;
		pAC3_Program[n].ltrt_slev = AC3_Program[n].ltrt_slev;
		//break;
		}
	 else if (AC3_Program[n].loro_clev != pAC3_Program[n].loro_clev){
	 	parameter_refresh = LORO_CLEV;
		parameter_change = YES;
		pAC3_Program[n].loro_clev = AC3_Program[n].loro_clev;
		//break;
		}
	 else if (AC3_Program[n].loro_slev != pAC3_Program[n].loro_slev){
	 	parameter_refresh = LORO_SLEV;
		parameter_change = YES;
		pAC3_Program[n].loro_slev = AC3_Program[n].loro_slev;
		//break;
		}*/
	 n++;
	 }

   if (aes1_lock != paes1_lock){
 	   parameter_refresh = AES_LOCK1;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   //signal_status_change = YES;
	   }
 	else if (aes2_lock != paes2_lock){
 	   parameter_refresh = AES_LOCK2;
	   parameter_change = YES;
	   paes2_lock = aes2_lock;
	   //signal_status_change = YES;
	   }
    else if ((psd != sd) || (phd != hd) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)){
	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   psd = sd;
	   phd = hd;
	   pframe_rate_50 = frame_rate_50;
	   pframe_rate_60 = frame_rate_60;
	   plock1080 = lock1080;
	   plock720 = lock720;
	   plock60_5994 = lock60_5994;
	   } 
	else if (dolbye_config != pdolbye_config){
 	   parameter_refresh = DOLBYE_CONFIG;
	   parameter_change = YES;
	   pdolbye_config = dolbye_config;
	   }
 	else if (framerate != pframerate){
 	   parameter_refresh = FRAMERATE;
	   parameter_change = YES;
	   pframerate = framerate;
	   } 
   else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh >= PARAMETER_MAX)
	   	  parameter_refresh = PARAMETER_MIN;
	   else
	      parameter_refresh++;
	   }
	}
}
/***************************************************************/
void CHECK_METADATA_PARAMETERS_CHANGED(void)
{
 unsigned char n;
 
 //metadata_change = 0;
 
 /* if (originator_id != poriginator_id){
 	table[metadata_change] = ORIGINATOR_ID;
	metadata_change++;
	poriginator_id = originator_id;
	}
 if (revision_id != prevision_id){
 	table[metadata_change] = REVISION_ID;
	metadata_change++;
	prevision_id = revision_id;
	}
 
 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].datarate != pAC3_Program[n].datarate){
	 	table[metadata_change] = DATARATE;
		metadata_change++;
		pAC3_Program[n].datarate = AC3_Program[n].datarate;
		break;
		}
	 n++;
	 }
	 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].acmod != pAC3_Program[n].acmod){
	 	table[metadata_change] = ACMOD;
		metadata_change++;
		pAC3_Program[n].acmod = AC3_Program[n].acmod;
		break;
		}
	 n++;
	 }
	 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].lfeon != pAC3_Program[n].lfeon){
	 	table[metadata_change] = LFEON;
		metadata_change++;
		pAC3_Program[n].lfeon = AC3_Program[n].lfeon;
		break;
		}
	 n++;
	 }

 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].clev != pAC3_Program[n].clev){
	 	table[metadata_change] = CLEV;
		metadata_change++;
		pAC3_Program[n].clev = AC3_Program[n].clev;
		break;
		}
	 n++;
	 }
  
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].slev != pAC3_Program[n].slev){
	 	table[metadata_change] = SLEV;
		metadata_change++;
		pAC3_Program[n].slev = AC3_Program[n].slev;
		break;
		}
	 n++;
	 }
 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].dialnorm != pAC3_Program[n].dialnorm){
	 	table[metadata_change] = DIALNORM;
		metadata_change++;
		pAC3_Program[n].dialnorm = AC3_Program[n].dialnorm;
		break;
		}
	 n++;
	 }
 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].xbsi1e != pAC3_Program[n].xbsi1e){
	 	table[metadata_change] = EXTENDED_BIT;
		metadata_change++;
		pAC3_Program[n].xbsi1e = AC3_Program[n].xbsi1e;
		break;
		}
	 n++;
	 }
 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].dmixmod != pAC3_Program[n].dmixmod){
	 	table[metadata_change] = PREFERRED_DOWN;
		metadata_change++;
		pAC3_Program[n].dmixmod = AC3_Program[n].dmixmod;
		break;
		}
	 n++;
	 }
	 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].ltrt_clev != pAC3_Program[n].ltrt_clev){
	 	table[metadata_change] = LTRT_CLEV;
		metadata_change++;
		pAC3_Program[n].ltrt_clev = AC3_Program[n].ltrt_clev;
		break;
		}
	 n++;
	 }

 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].ltrt_slev != pAC3_Program[n].ltrt_slev){
	 	table[metadata_change] = LTRT_SLEV;
		metadata_change++;
		pAC3_Program[n].ltrt_slev = AC3_Program[n].ltrt_slev;
		break;
		}
	 n++;
	 }
 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].loro_clev != pAC3_Program[n].loro_clev){
	 	table[metadata_change] = LORO_CLEV;
		metadata_change++;
		pAC3_Program[n].loro_clev = AC3_Program[n].loro_clev;
		break;
		}
	 n++;
	 }
 
 n = 0;
 while (n < MAX_PROGRAMS){
 	 if (AC3_Program[n].loro_slev != pAC3_Program[n].loro_slev){
	 	table[metadata_change] = LORO_SLEV;
		metadata_change++;
		pAC3_Program[n].loro_slev = AC3_Program[n].loro_slev;
		break;
		}
	 n++;
	 }*/
 
 } 
/**************************************************************/
/******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
/***********************************************************/
void DATA_SETUP(void)
{
   unsigned char temp;
   
/*      
   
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
  
   //*(ParamBoardRev_Message+8) = board_revision;
   
   *(Response41_Message + 0) = 0x00;
   *(Response41_Message + 1) = 0x04;
   *(Response41_Message + 2) = 0x01;
   *(Response41_Message + 3) = 124;

   *(Response42_Message + 0) = 0x00;
   *(Response42_Message + 1) = 0x04;
   *(Response42_Message + 2) = 0x02;
   *(Response42_Message + 3) = 124;
*/   
   temp = sizeof(Menu0OID_Message);
   Menu0OID.length = temp;
   Menu0OID.CRC = getMessageCrc(Menu0OID_Message, Menu0OID.length, 0);

   WDR();
   
   temp = sizeof(Menu1OID_Message);
   Menu1OID.length = temp;
   Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);

   temp = sizeof(Menu2OID_Message);
   Menu2OID.length = temp;
   Menu2OID.CRC = getMessageCrc(Menu2OID_Message, Menu2OID.length, 0);

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);

  
#ifndef RAW_DATA   
   temp = sizeof(Menu3OID_Message);
   Menu3OID.length = temp;
   Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);

    temp = sizeof(Menu5OID_Message);
   Menu5OID.length = temp;
   Menu5OID.CRC = getMessageCrc(Menu5OID_Message, Menu5OID.length, 0);
#endif
/*#ifdef RAW_DATA
   temp = sizeof(Menu6OID_Message);
   Menu6OID.length = temp;
   Menu6OID.CRC = getMessageCrc(Menu6OID_Message, Menu6OID.length, 0);
#endif   
   */
   temp = sizeof(ParamOIDS_Message);
   ParamOIDS.length = temp;
   ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
   
   WDR();
   
#ifdef SHUFFLE
   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
#endif
   
   WDR();
#ifndef RAW_DATA
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
#endif  
   WDR();
#ifdef SAVE_SETTINGS_ENABLED   
   temp = sizeof(Parameter3C_Message);
   Parameter3C.length = temp;
   Parameter3C.CRC = getMessageCrc(Parameter3C_Message, Parameter3C.length, 0);
  
   temp = sizeof(Parameter3D_Message);
   Parameter3D.length = temp;
   Parameter3D.CRC = getMessageCrc(Parameter3D_Message, Parameter3D.length, 0);
   
   temp = sizeof(Parameter3E_Message);
   Parameter3E.length = temp;
   Parameter3E.CRC = getMessageCrc(Parameter3E_Message, Parameter3E.length, 0);

#endif
#ifndef RAW_DATA  
   temp = sizeof(Parameter330_Message);
   Parameter330.length = temp;
   Parameter330.CRC = getMessageCrc(Parameter330_Message, Parameter330.length, 0);
   
   temp = sizeof(Parameter331_Message);
   Parameter331.length = temp;
   Parameter331.CRC = getMessageCrc(Parameter331_Message, Parameter331.length, 0);
  
   temp = sizeof(Parameter332_Message);
   Parameter332.length = temp;
   Parameter332.CRC = getMessageCrc(Parameter332_Message, Parameter332.length, 0);

 #endif  
 #ifndef RAW_DATA  
   temp = sizeof(Parameter333_Message);
   Parameter333.length = temp;
   Parameter333.CRC = getMessageCrc(Parameter333_Message, Parameter333.length, 0);
 
   temp = sizeof(Parameter334_Message);
   Parameter334.length = temp;
   Parameter334.CRC = getMessageCrc(Parameter334_Message, Parameter334.length, 0);

   temp = sizeof(Parameter335_Message);
   Parameter335.length = temp;
   Parameter335.CRC = getMessageCrc(Parameter335_Message, Parameter335.length, 0);

   temp = sizeof(Parameter336_Message);
   Parameter336.length = temp;
   Parameter336.CRC = getMessageCrc(Parameter336_Message, Parameter336.length, 0);

   temp = sizeof(Parameter337_Message);
   Parameter337.length = temp;
   Parameter337.CRC = getMessageCrc(Parameter337_Message, Parameter337.length, 0);

   temp = sizeof(Response336_Message);
   Response336.length = temp;
   Response336.CRC = getMessageCrc1(Response336_Message, Response336.length, 0);

   temp = sizeof(Response337_Message);
   Response337.length = temp;
   Response337.CRC = getMessageCrc1(Response337_Message, Response337.length, 0);
#endif
#ifdef RAW_DATA
/*   temp = sizeof(Parameter41_Message);
   Parameter41.length = temp;
   Parameter41.CRC = getMessageCrc(Parameter41_Message, Parameter41.length, 0);

/*   temp = sizeof(Parameter42_Message);
   Parameter42.length = temp;
   Parameter42.CRC = getMessageCrc(Parameter42_Message, Parameter42.length, 0);

   temp = sizeof(Parameter43_Message);
   Parameter43.length = temp;
   Parameter43.CRC = getMessageCrc(Parameter43_Message, Parameter43.length, 0);

   temp = sizeof(Parameter44_Message);
   Parameter44.length = temp;
   Parameter44.CRC = getMessageCrc(Parameter44_Message, Parameter44.length, 0);

   temp = sizeof(Parameter45_Message);
   Parameter45.length = temp;
   Parameter45.CRC = getMessageCrc(Parameter45_Message, Parameter45.length, 0);

   temp = sizeof(Parameter46_Message);
   Parameter46.length = temp;
   Parameter46.CRC = getMessageCrc(Parameter46_Message, Parameter46.length, 0);

   temp = sizeof(Parameter47_Message);
   Parameter47.length = temp;
   Parameter47.CRC = getMessageCrc(Parameter47_Message, Parameter47.length, 0);

   temp = sizeof(Response41_Message);
   Response41.length = temp;
   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);

   temp = sizeof(Response42_Message);
   Response42.length = temp;
   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);

   temp = sizeof(Response43_Message);
   Response43.length = temp;
   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
/*   
   temp = sizeof(Response44_Message);
   Response44.length = temp;
   Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);

   temp = sizeof(Response45_Message);
   Response45.length = temp;
   Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);

   temp = sizeof(Response46_Message);
   Response46.length = temp;
   Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
   
   temp = sizeof(Response47_Message);
   Response47.length = temp;
   Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
   */
#endif

   temp = sizeof(Response51_Message);
   Response51.length = temp;
   Response51.CRC = getMessageCrc(Response51_Message, Response51.length, 0);

/*   temp = sizeof(Response52_Message);
   Response52.length = temp;
   Response52.CRC = getMessageCrc(Response52_Message, Response52.length, 0);
*/
   temp = sizeof(Response53_Message);
   Response53.length = temp;
   Response53.CRC = getMessageCrc(Response53_Message, Response53.length, 0);

   temp = sizeof(Response54_Message);
   Response54.length = temp;
   Response54.CRC = getMessageCrc(Response54_Message, Response54.length, 0);

   temp = sizeof(Response55_Message);
   Response55.length = temp;
   Response55.CRC = getMessageCrc(Response55_Message, Response55.length, 0);

   temp = sizeof(Response56_Message);
   Response56.length = temp;
   Response56.CRC = getMessageCrc(Response56_Message, Response56.length, 0);

   temp = sizeof(Response57_Message);
   Response57.length = temp;
   Response57.CRC = getMessageCrc(Response57_Message, Response57.length, 0);

}
/********************************************************************/
void CAN_TX_TIMER(void)
{
 if (completed_CAN_tx == YES){//if (allow_tx == NO){
	   completed_CAN_tx = NO; //allow_tx = YES;
	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	   	  //COM_ACTIVITY_LED_ON;
	   	  destination_address = CANADDR_TRAP;
		  flags = 3;
			
		  message_type_response = CANMSG_TRAP;
		  length = 1;
		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
		  
		  timer_constant = TIMER_CONSTANT;
		  //start_parameter_dump = YES;
		  
		  CANTX(MOB_buffer_free);
	   	  time_elasped = 0;
	   	  }
	   else if (frame_count == 0){
	   		COM_ACTIVITY_LED_ON;
	   		destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
			flags = 3;
			if (parameter_refresh == AES_LOCK1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes1_lock == DOLBY_E){  // AES1
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  	 }
			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  	   }
			   	  else if (aes1_lock != NO_LOCK){  // AES1
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  	   }
			   	  else{
			      	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  	   }
			   }
			
			else if (parameter_refresh == AES_LOCK2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes2_lock == DOLBY_E){  // AES2
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  	 }
			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  	   }
			   	  else if (aes2_lock != NO_LOCK){  // AES2
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  	   }
			   	  else{
			      	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  	   }
			   }
/*		   else if (parameter_refresh == AES1_LOCK_PARAM){ 
			   /*message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; 
		 	   //SAVE_INFORMATION_EEPROM();
			   reboot_device = YES;
			   }
		   
/*		   else if (parameter_refresh == AES2_LOCK_PARAM){ 
			   /*message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; 
		 	   //SAVE_INFORMATION_EEPROM();
			   reboot_device = YES;
			   }
		   
		   else if (parameter_refresh == AES3_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes3_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes3_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes3_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES4_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x06;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes4_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes4_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes4_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES5_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes5_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes5_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes5_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES6_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x08;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes6_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes6_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes6_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES7_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x09;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes7_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes7_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes7_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES8_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0A;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes8_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes8_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes8_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }*/
		   
		   else if (parameter_refresh == LINE_NUMBER){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0E;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = line_number_MSB;
			   MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // NO LOCK
			   }
		   else if (parameter_refresh == VANC_DETECTION){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0D;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (vanc_detected == NO){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // DOLBY E
			   	  }
			   else{ 
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
			   	  }
			   }
			
	       else if (parameter_refresh == SDI_FORMAT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  //if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	/* }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				  	 }*/
			   	  }
			   else if (sdi_format == HD_FORMAT){  
/*			   	  if (sdi_alarm == NO){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				  	 }
				  else{*/
				  if (lock1080){
				  	 if (frame_rate_50){
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
				  	 	  }
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
				  	 	  }
			   	  	 }
			   	  else if (lock720){
				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
				  	 	}
			   	  	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
				  	 }	
				  //}
				  }
			   else{
			     // if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				 /* 	 }
				  else{
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
				  	 }*/
				  }
			   }
/*		    else if (parameter_refresh == SIGNAL_STATUS){
		 		 message_type_response = CANMSG_REPORT_PARAM;
	   		   	 length = 6;
		 		 frame_count = 0;
		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 		 // OID for which the value will be provided
		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x04; //0x02
				 // data field length  = 2
		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 		 // value
		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
			   	 	}
				 else if (aes1_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				 else if (aes2_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}
				 else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
			     }*/
			
			else if (parameter_refresh == DATARATE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 4;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 6;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   }
			
			else if (parameter_refresh == ACMOD){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 2;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
/*			   
			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	   */
		 	   }
			
			else if (parameter_refresh == LFEON){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 3;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
/*				  
			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   
		 	   }
			else if (parameter_refresh == CLEV){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 5;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 5;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   
		 	   }
			
			else if (parameter_refresh == SLEV){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 6;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
   			   
/*			   
			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 6;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   				  
		 	   }
			else if (parameter_refresh == DIALNORM){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 7;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 7;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   				  
		 	   }
			else if (parameter_refresh == EXTENDED_BIT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x11;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x11;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   				  
		 	   }
			else if (parameter_refresh == PREFERRED_DOWN){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x12;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x12);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x12;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   
		 	   }
			else if (parameter_refresh == LTRT_CLEV){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x18;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x18;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   				  
		 	   }
			
			else if (parameter_refresh == LTRT_SLEV){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x19;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x19;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   
		 	   }
			
			else if (parameter_refresh == LORO_CLEV){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x1A;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x1A;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   				  
		 	   }
			
			else if (parameter_refresh == LORO_SLEV){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   mob_temp = NO_MOb_buffers-1;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x1B;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			   
/*			   message_type_response = OGP_PARAM_CHANGED;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 6;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x1B;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; */
		 	   				  
		 	   }
			
			else if (parameter_refresh == DOLBYE_CONFIG){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x10;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = dolbye_config;  // DOLBY AC3
			   }
			
			else if (parameter_refresh == FRAMERATE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x14;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = framerate;  // DOLBY AC3
			   }
			
/*			else if (parameter_refresh == ORIGINATOR_ID){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x16;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = originator_id;  // DOLBY AC3
			   }
			
			else if (parameter_refresh == REVISION_ID){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x15;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = revision_id;  // DOLBY AC3
			   }
*/			
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			
			CANTX(MOB_buffer_free);
	   		time_elasped = 0;
	   
	   		
			}
		else if (frame_count != 0){
	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
			
			CANTX(MOB_buffer_free);
	   		time_elasped = 0;
	   
			}
	   
	}
 else{
 	 time_elasped = 0;
	 COM_ACTIVITY_LED_OFF;
	 }
}
/**********************************************************************/
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i;
  
 flags = 3;
 switch(message_type){
 	case CANMSG_GET_NUMPARAMS:
		 length = 3;
		 start_parameter_dump = YES;
		 frame_count = 0;  // reset count
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 // number of parameters = 10
		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x00; 
		 MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDS_Message+3);
		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
		  
		 break;
	case CANMSG_GET_PARAM_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
			mob_temp = MOB_index;
			}
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_22();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_21();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_210();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_214();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_215();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_216();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }*/
///6		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_HEADER(6,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_ACMOD(6,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3LFEON(6,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_DATARATE(6,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3CLEV(6,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3SLEV(6,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(6,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(6,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(6,0x12);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(6,0x18);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(6,0x19);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LORO_CLEV(6,0x1A);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LORO_SLEV(6,0x1B);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_71(7,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72(7,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PRODUCT();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_NAME();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_SUPPLIER();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_WEBSITE();
			   create_message = NO;
			   }
			   
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_SOFTWARE_REVISION();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2D();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2E();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 
#ifdef SHUFFLE
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif			
#ifndef RAW_DATA
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter333, Parameter333_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter330, Parameter330_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter331, Parameter331_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter332, Parameter332_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter334, Parameter334_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter335, Parameter335_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter336, Parameter336_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter337, Parameter337_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif
#ifdef RAW_DATA
	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_41();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_42();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter44, Parameter44_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter45, Parameter45_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter46, Parameter46_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter47, Parameter47_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/

#endif		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2F();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_51();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_53();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	 }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_54();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_55();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_56();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_57();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x011
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes1_lock == DOLBY_E){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes1_lock == DOLBY_AC3){  // AES1
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   		}
			   else if (aes1_lock != NO_LOCK){  // AES1
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   		}
			   else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   		}
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes2_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes2_lock == DOLBY_AC3){  // AES2
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   		}
			   else if (aes2_lock != NO_LOCK){  // AES2
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   		}
			   else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   		}
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = volume_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = volume_lower;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = aes_volume_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = aes_volume_lower;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
			   }
			else if (aes1_lock == NO_LOCK){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   }
			else if (aes2_lock == NO_LOCK){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   }
			   
			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
			   
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes3_lock == DOLBY_E){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes3_lock == DOLBY_AC3){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes3_lock != NO_LOCK){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
			
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  //if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  /*	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				  	 }*/
			   	  }
			   else if (sdi_format == HD_FORMAT){  
			   	 // if (sdi_alarm == NO){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				 /* 	 }
				  else{*/
				  if (lock1080){
				  	 if (frame_rate_50){
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
				  	 	  }
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
				  	 	  }
			   	  	 }
			   	  else if (lock720){
				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
				  	 	}
			   	  	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
				  	 }	
				  //}
				  }
			   else{
			     // if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				  /*	 }
				  else{
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
				  	 }*/
				  }
			   }
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes4_lock == DOLBY_E){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes4_lock == DOLBY_AC3){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes4_lock != NO_LOCK){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes5_lock == DOLBY_E){  // AES5
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes5_lock == DOLBY_AC3){  // AES5
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes5_lock != NO_LOCK){  // AES5
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes6_lock == DOLBY_E){  // AES6
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes6_lock == DOLBY_AC3){  // AES6
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes6_lock != NO_LOCK){  // AES6
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes7_lock == DOLBY_E){  // AES7
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes7_lock == DOLBY_AC3){  // AES7
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes7_lock != NO_LOCK){  // AES7
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes8_lock == DOLBY_E){  // AES8
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes8_lock == DOLBY_AC3){  // AES8
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes8_lock != NO_LOCK){  // AES8
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes_lock1 == DOLBY_E){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes_lock1 == DOLBY_AC3){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes_lock1 != NO_LOCK){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes_lock2 == DOLBY_E){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes_lock2 == DOLBY_AC3){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes_lock2 != NO_LOCK){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (vanc_detected == NO){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // DOLBY E
			   }
			else{ 
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = line_number_MSB;
			MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
#ifdef RAW_DATA	 
/*    	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	raw_data_tx = YES;
			if (frame_count == 0){
			   temp = sizeof(Response41_Message);
   			   Response41.length = temp;
   			   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
			   }
			
			frame_count = MultiFrameMessageTransmission1(Response41, Response41_Message, frame_count);
		 	mob_temp = MOB_index;
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (frame_count == 0){
			   temp = sizeof(Response42_Message);
   			   Response42.length = temp;
   			   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
			   }
			
			frame_count = MultiFrameMessageTransmission1(Response42, Response42_Message, frame_count);
		 	mob_temp = MOB_index;
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	if (frame_count == 0){
			   temp = sizeof(Response43_Message);
   			   Response43.length = temp;
   			   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
			   }
			frame_count = MultiFrameMessageTransmission1(Response43, Response43_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   raw_data_tx = NO;
			}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	temp = sizeof(Response44_Message);
   			Response44.length = temp;
   			Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response44, Response44_Message, frame_count);
		 	mob_temp = MOB_index;
			}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	temp = sizeof(Response45_Message);
   			Response45.length = temp;
   			Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response45, Response45_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	temp = sizeof(Response46_Message);
   			Response46.length = temp;
   			Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response46, Response46_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	temp = sizeof(Response47_Message);
   			Response47.length = temp;
   			Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response47, Response47_Message, frame_count);
		 	mob_temp = MOB_index;
			
			if (flags == 1)
			   raw_data_tx = NO;
			}
*/
#endif		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52_RESPONSE();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
			frame_count = MultiFrameMessageTransmission(Response53, Response53_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
		 	mob_temp = MOB_index;
			}
         else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
			frame_count = MultiFrameMessageTransmission(Response56, Response56_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
			frame_count = MultiFrameMessageTransmission(Response57, Response57_Message, frame_count);
		 	mob_temp = MOB_index;
			}

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = dolbye_config;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = framerate;  // NO
			}
		 
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = revision_id;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = originator_id;  // NO
			}*/
///6		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(6,0x12);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(6,0x15);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}

#ifndef RAW_DATA		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
		 	mob_temp = MOB_index;
			}
#endif			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			//MOb_buffer[MOB_buffer_free].buffer[5] = metadata_removal;  
			}
		 
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = aes1_alarm;  
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = aes2_alarm;  
			}*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_NAME_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }

/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }*/

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		      if (create_message == YES){
			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
#ifndef RAW_DATA
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
		      frame_count = MultiFrameMessageTransmission1(Response336, Response336_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
		      frame_count = MultiFrameMessageTransmission1(Response337, Response337_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
#endif			  
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
/*		 if (MOb_buffer[MOB_index].flags == 0x02){
		 	if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x03)){
		 	    Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 		OID_check1 = 0x03;
				OID_check0 = 0x03;
				if (frame_tx == YES){
				   frame_tx = NO;
				   //length = 1;
				   frame_count = 0;  // reset count
				   // return code
				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
				   }
				}
			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x04)){
		 	    Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 		OID_check1 = 0x03;
				OID_check0 = 0x04;
				if (frame_tx == YES){
				   frame_tx = NO;
				   //length = 1;
				   frame_count = 0;  // reset count
				   // return code
				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
				   }
				}
			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x05)){
		 	    Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 		OID_check1 = 0x03;
				OID_check0 = 0x05;
				if (frame_tx == YES){
				   frame_tx = NO;
				   //length = 1;
				   frame_count = 0;  // reset count
				   // return code
				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
				   }
				}
			 }
			
		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x03)){
		 	if (frame_tx == YES){
			   frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0){
			   	  OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
				  }
			   }
			else{
			   Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      temp = getMessageCrc1(Receive33_Message, Receive33.length, 0);
  			   	  if (temp == Receive33.CRC){
			   	  	 Response33.CRC = Receive33.CRC;
					 Response33.length = Receive33.length;
					 
					 i = 0;
					 while (i < sizeof(Receive33_Message)){
					 	*(Response33_Message+i) = *(Receive33_Message+i);
						i++;
						} 
					 
					 aes1_output = *(Receive33_Message+5);
				  	 aes2_output = *(Receive33_Message+7);
				  	 aes3_output = *(Receive33_Message+9);
				  	 aes4_output = *(Receive33_Message+11);
				  	 aes5_output = *(Receive33_Message+13);
				  	 aes6_output = *(Receive33_Message+15);
				  	 aes7_output = *(Receive33_Message+17);
				  	 aes8_output = *(Receive33_Message+19);
				  
			   	  	 frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
					 }
				  else{
				  	 OID_check1 = 0;
			   	  	 OID_check0 = 0;
				  	 frame_tx = NO;
				  	 //ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
			   }
			}
		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x04)){
		 	if (frame_tx == YES){
			   frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0){
			   	  OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
				  }
			   }
			else{
			   Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      
				  temp = getMessageCrc1(Receive34_Message, Receive34.length, 0);
  			   	  if (temp == Receive34.CRC){
			   	  	 Response34.CRC = Receive34.CRC;
					 Response34.length = Receive34.length;
					 
					 i = 0;
					 while (i < sizeof(Receive34_Message)){
					 	*(Response34_Message+i) = *(Receive34_Message+i);
						i++;
						} 
											 
					 aes1_output_trimH = *(Receive34_Message+4);
				  	 aes1_output_trimL = *(Receive34_Message+5);
				  	 aes2_output_trimH = *(Receive34_Message+6);
				  	 aes2_output_trimL = *(Receive34_Message+7);
				  	 aes3_output_trimH = *(Receive34_Message+8);
				  	 aes3_output_trimL = *(Receive34_Message+9);
				  	 aes4_output_trimH = *(Receive34_Message+10);
				  	 aes4_output_trimL = *(Receive34_Message+11);
				  	 aes5_output_trimH = *(Receive34_Message+12);
				  	 aes5_output_trimL = *(Receive34_Message+13);
				  	 aes6_output_trimH = *(Receive34_Message+14);
				  	 aes6_output_trimL = *(Receive34_Message+15);
				  	 aes7_output_trimH = *(Receive34_Message+16);
				  	 aes7_output_trimL = *(Receive34_Message+17);
				  	 aes8_output_trimH = *(Receive34_Message+18);
				     aes8_output_trimL = *(Receive34_Message+19);
				  
			   	  	 frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
					 }
				  else{
				  	 OID_check1 = 0;
			   	  	 OID_check0 = 0;
				  	 frame_tx = NO;
				  	 //ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
			   }
			}
		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x05)){
		 	if (frame_tx == YES){
			   frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0){
			   	  OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
				  }
			   }
			else{
			   Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      
				  temp = getMessageCrc1(Receive35_Message, Receive35.length, 0);
  			   	  if (temp == Receive35.CRC){
			   	  	 Response35.CRC = Receive35.CRC;
					 Response35.length = Receive35.length;
					 
					 i = 0;
					 while (i < sizeof(Receive35_Message)){
					 	*(Response35_Message+i) = *(Receive35_Message+i);
						i++;
						} 
						
					 aes1_output_agc_enabled = *(Receive35_Message+5);
				  	 aes2_output_agc_enabled = *(Receive35_Message+7);
				  	 aes3_output_agc_enabled = *(Receive35_Message+9);
				  	 aes4_output_agc_enabled = *(Receive35_Message+11);
				  	 aes5_output_agc_enabled = *(Receive35_Message+13);
				  	 aes6_output_agc_enabled = *(Receive35_Message+15);
				  	 aes7_output_agc_enabled = *(Receive35_Message+17);
				  	 aes8_output_agc_enabled = *(Receive35_Message+19);
				  
			   	  	 frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
					 }
				  else{
				  	 OID_check1 = 0;
			   	  	 OID_check0 = 0;
				  	 frame_tx = NO;
				  	 //ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
			   }
			}
		 
		 else*/ if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			volume_upper = MOb_buffer[MOB_index].buffer[4];
			volume_lower = MOb_buffer[MOB_index].buffer[5];
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			aes_volume_upper = MOb_buffer[MOB_index].buffer[4];
			aes_volume_lower = MOb_buffer[MOB_index].buffer[5];
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			aes_volume_upper = MOb_buffer[MOB_index].buffer[4];
			aes_volume_lower = MOb_buffer[MOB_index].buffer[5];
			}
	
#ifndef RAW_DATA	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
		      frame_count = MultiFrameMessageTransmission1(Response336, Response336_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
		      frame_count = MultiFrameMessageTransmission1(Response337, Response337_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
#endif			  
	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//metadata_removal = MOb_buffer[MOB_index].buffer[5];
			}
	/*	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			aes1_alarm = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			aes2_alarm = MOb_buffer[MOB_index].buffer[5];
			}
		*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	
	case CANMSG_GET_MENUSET_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
/*		 	 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
*/		 	 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_SET1();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
				 
		 	  }
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_SET2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 
		 else{
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
			  }
		 break;
	case CANMSG_GET_MENU_COUNT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 3;
		 frame_count = 0;
		 
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
			// submenu count
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
	  		}
		 
		 else {
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			  }
		 break;
	case CANMSG_GET_MENU_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME1();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME3();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME4();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		
	 	 else{
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			  }
		 break;
	case CANMSG_GET_MENU_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 
		  else {
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			  } 
		 break;
	case CANMSG_GET_ARRAY_ELEMENT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; 
		 	// value
			temp = MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1,MOb_buffer[MOB_index].buffer[3]);
			MOb_buffer[MOB_buffer_free].buffer[4] = temp & 0xFF00;
			MOb_buffer[MOB_buffer_free].buffer[5] = temp & 0x00FF;
			}
		else{
		//COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 }
		 break;
	
	case CANMSG_SET_ARRAY_ELEMENT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	
	case CANMSG_REBOOT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 frame_count = 0;
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 reboot_device = YES;
		 break;
	case CANMSG_GET_SNMP_BASE:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	case CANMSG_GET_SNMP_OID:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	case CANMSG_GET_SNMP_TRAP:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	
	case OGP_GET_MENU_STATE:
		if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		else{
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
		 	}
		break;
	default:
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		//COM_ERROR_LED_ON;
		length = 1;
		frame_count = 0;  // reset count
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		}
}
/****************************************************************************
void SAVE_INFORMATION_EEPROM(void)
{
	
 SAVE_DATA(10, 0xAA);
 
 WDR();
 
 SAVE_DATA(13, calibration);      // how the voiceover is mixed
 
 WDR();
 
 SAVE_DATA(14, tone_generation);  // dim level1
 
 WDR();
 }
/*************************************************************************
void RESTORE_INFORMATION_EEPROM(void)
{
 if (EEPROMread(10) == 0xAA){
 	
	WDR();
	calibration  = 	EEPROMread(13);
 	tone_generation = EEPROMread(14);
    WDR();
	}

}
**************************************************************************/		
/*const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};
*/
void MESSAGE_CREATOR_WEBSITE_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "www.ward-beck.com";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/***************************************************************************
// Website 
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_WEBSITE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Website";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = string_length;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
*/							   
void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "Ward-Beck Systems";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*********************************************************************/
void MESSAGE_CREATOR_SUPPLIER(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Supplier";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = string_length;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**************************************************************************
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
*/
void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "M6205C";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*******************************************************************
// Product ID 
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_PRODUCT(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Product";
 
 string_length = strlen("Product");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***********************************************************************
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
*/
void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "1.00";
 
 string_length = strlen("1.00");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x0B;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   if (i == 3)
	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	   else
	      *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/***************************************************************
// Software Revision
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_SOFTWARE_REVISION(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Software Rev";
 
 string_length = strlen("Software Rev");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x0B;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***********************************************************************
const char ParamName_Message[] = {0x00, 0x01, 0x06, 50, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chP, chr, cho, chc, che, chs, chs, cho, chr, SPACE, 
						 chw, F_SLASH, SPACE, chV, chA, chN, chC, 
						 SPACE, chD, che, cht, che, chc, cht, chi, cho, chn, NULL};
*/
void MESSAGE_CREATOR_NAME_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
 
 string_length = strlen("MD-SDI Embedded Audio Processor w/ VANC Detection");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/****************************************************************
// Product Name 
const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_NAME(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Name";
 
 string_length = strlen("Name");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************/
#define P21_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_21(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "SDI";
 
 int string_length_entries[P21_ENTRIES];
 int value[P21_ENTRIES];
 char *p_entries[P21_ENTRIES];
 
 string_length_parameter = strlen("SDI");
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0002;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "SD 525";
 value[1] = 0x0100;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "SD 625";
 value[2] = 0x0200;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "HD 1080i/50";
 value[3] = 0x0300;
 string_length_entries[3] = strlen(p_entries[3]);
 
 p_entries[4] = "HD 1080i/59.94";
 value[4] = 0x0400;
 string_length_entries[4] = strlen(p_entries[4]);
 
 p_entries[5] = "HD 1080i/59.94";
 value[5] = 0x0500;
 string_length_entries[5] = strlen(p_entries[5]);
 
 p_entries[6] = "HD 720p/59.94";
 value[6] = 0x0600;
 string_length_entries[6] = strlen(p_entries[6]);
 
 p_entries[7] = "HD 720p/60";
 value[7] = 0x0700;
 string_length_entries[7] = strlen(p_entries[7]);
 
 p_entries[8] = "Locked";
 value[8] = 0x0800;
 string_length_entries[8] = strlen(p_entries[8]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P21_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
 	  i = 0;
	  while (i < string_length_entries[j]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*************************************************************************************/
#define P22_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_22(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "External AES Input 1";
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 char *p_entries[P22_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Locked";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = strlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P22_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
 	  i = 0;
	  while (i < string_length_entries[j]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************/
#define P23_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_23(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "External AES Input 2";
 
 int string_length_entries[P23_ENTRIES];
 int value[P23_ENTRIES];
 char *p_entries[P23_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Locked";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = strlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P23_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
 	  i = 0;
	  while (i < string_length_entries[j]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*****************************************************************************/
#define P2D_ENTRIES 21
void MESSAGE_CREATOR_PARAMETER_2D(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "VANC Detected";
 
 int string_length_entries;
 char *p_entries[P2D_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Not Detected";
 p_entries[1] = "Line 1";
 p_entries[2] = "Line 2";
 p_entries[3] = "Line 3";
 p_entries[4] = "Line 4";
 p_entries[5] = "Line 5";
 p_entries[6] = "Line 6";
 p_entries[7] = "Line 7";
 p_entries[8] = "Line 8";
 p_entries[9] = "Line 9";
 p_entries[10] = "Line 10";
 p_entries[11] = "Line 11";
 p_entries[12] = "Line 12";
 p_entries[13] = "Line 13";
 p_entries[14] = "Line 14";
 p_entries[15] = "Line 15";
 p_entries[16] = "Line 16";
 p_entries[17] = "Line 17";
 p_entries[18] = "Line 18";
 p_entries[19] = "Line 19";
 p_entries[20] = "Line 20";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0D;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P2D_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/
#define P2E_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2E(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "VANC Line Number";
 
 int string_length_entries[P2E_ENTRIES];
 int value[P2E_ENTRIES];
 char *p_entries[P2E_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0x0000;
 upper = 0x07FF;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0E;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
// EMBEDDED INPUT
const char Parameter2F_Message[] = {0x00, 0x02, 0x0F, 24, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 15, 
							chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL, NULL_CONSTRAINT, 0};

*/
#define P2F_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2F(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Embedded Audio";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*****************************************************************************
// EMBEDDED INPUT
char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
*/
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "EEPP  ----  ----  ----";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************/
#define P210_ENTRIES 24
void MESSAGE_CREATOR_PARAMETER_210(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Configuration";
 
 int string_length_entries;
 char *p_entries[P210_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "5.1+2";
 p_entries[1] = "5.1+2x1";
 p_entries[2] = "4+4";
 p_entries[3] = "4+2x2";
 p_entries[4] = "4+2+2x1";
 p_entries[5] = "4+4x1";
 p_entries[6] = "4x2";
 p_entries[7] = "3x2+2x1";
 p_entries[8] = "2x2+4x1";
 p_entries[9] = "2+6x1";
 p_entries[10] = "8x1";
 p_entries[11] = "5.1";
 p_entries[12] = "4+2";
 p_entries[13] = "4+2x1";
 p_entries[14] = "3x2";
 p_entries[15] = "2x2+2x1";
 p_entries[16] = "2+4x1";
 p_entries[17] = "6x1";
 p_entries[18] = "4";
 p_entries[19] = "2+2";
 p_entries[20] = "2+2x1";
 p_entries[21] = "4x1";
 p_entries[22] = "7.1";
 p_entries[23] = "7.1 Screen";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x10;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P210_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
#define P214_ENTRIES 16
void MESSAGE_CREATOR_PARAMETER_214(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Frame Rate";
 
 int string_length_entries;
 char *p_entries[P214_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Reserved";
 p_entries[1] = "23.98 Hz";
 p_entries[2] = "24 Hz";
 p_entries[3] = "25 Hz";
 p_entries[4] = "29.97 Hz";
 p_entries[5] = "30 Hz";
 p_entries[6] = "Reserved";
 p_entries[7] = "Reserved";
 p_entries[8] = "Reserved";
 p_entries[9] = "Reserved";
 p_entries[10] = "Reserved";
 p_entries[11] = "Reserved";
 p_entries[12] = "Reserved";
 p_entries[13] = "Reserved";
 p_entries[14] = "Reserved";
 p_entries[15] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x14;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P214_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
 	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************
// Dolby Configuration
const char Parameter215_Message[] = {0x00, 0x02, 0x15, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chR, che, chv, chi, chs, chi, cho, chn, SPACE, chi, chd, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x00, 15, 0,1 
							};

*/
#define P215_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_215(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Revision id";
 
 int string_length_entries[P215_ENTRIES];
 int value[P215_ENTRIES];
 char *p_entries[P215_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x15;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/****************************************************************************
#define P216_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_216(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Originator id";
 
 int string_length_entries[P216_ENTRIES];
 int value[P216_ENTRIES];
 char *p_entries[P216_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x16;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***********************************************************************************/
#define P51_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_51(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Raw Data";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TITLE_HEADER;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby AC-3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 }
/******************************************************************************
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby AC-3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 }
/******************************************************************************
// Product ID 
const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
*/
#define P53_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_53(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby E";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**************************************************************************
// Product ID 
const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
#define P54_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_54(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 1";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
// Product ID 
const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
*/
#define P55_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_55(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 2";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*****************************************************************************
// Product ID 
const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
*/
#define P56_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_56(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby E";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TITLE_HEADER;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
// Product ID 
const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
*/
#define P57_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_57(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby E";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x07;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_LINE_ONLY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*********************************************************************************/
#define P61_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = " ";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 char *p_entries[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "PGM 1";
 p_entries[1] = "PGM 2";
 p_entries[2] = "PGM 3";
 p_entries[3] = "PGM 4";
 p_entries[4] = "PGM 5";
 p_entries[5] = "PGM 6";
 p_entries[6] = "PGM 7";
 p_entries[7] = "PGM 8";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ARRAY_HEADER_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
 	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
unsigned int MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = 0;
 value[1] = 1;
 value[2] = 2;
 value[3] = 3;
 value[4] = 4;
 value[5] = 5;
 value[6] = 6;
 value[7] = 7;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/**************************************************************************************************/
#define P62_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_acmod";
 
 char *p_entries[P62_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Reserved";
 p_entries[1] = "1/0";
 p_entries[2] = "2/0";
 p_entries[3] = "3/0";
 p_entries[4] = "2/1";
 p_entries[5] = "3/1";
 p_entries[6] = "2/2";
 p_entries[7] = "3/2";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P62_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P62_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "PGM 1";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].acmod;
 value[1] = AC3_Program[1].acmod;
 value[2] = AC3_Program[2].acmod;
 value[3] = AC3_Program[3].acmod;
 value[4] = AC3_Program[4].acmod;
 value[5] = AC3_Program[5].acmod;
 value[6] = AC3_Program[6].acmod;
 value[7] = AC3_Program[7].acmod;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

/*******************************************************************************/
#define P63_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_LFEon";
 
 int string_length_entries;
 char *p_entries[P63_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "OFF";
 p_entries[1] = "ON";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P63_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P63_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].lfeon;
 value[1] = AC3_Program[1].lfeon;
 value[2] = AC3_Program[2].lfeon;
 value[3] = AC3_Program[3].lfeon;
 value[4] = AC3_Program[4].lfeon;
 value[5] = AC3_Program[5].lfeon;
 value[6] = AC3_Program[6].lfeon;
 value[7] = AC3_Program[7].lfeon;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************/
#define P64_ENTRIES 21
void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_datarate (kbps)";
 
 int string_length_entries;
 char *p_entries[P64_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "32";
 p_entries[1] = "40";
 p_entries[2] = "48";
 p_entries[3] = "56";
 p_entries[4] = "64";
 p_entries[5] = "80";
 p_entries[6] = "96";
 p_entries[7] = "112";
 p_entries[8] = "128";
 p_entries[9] = "160";
 p_entries[10] = "192";
 p_entries[11] = "224";
 p_entries[12] = "256";
 p_entries[13] = "320";
 p_entries[14] = "384";
 p_entries[15] = "448";
 p_entries[16] = "512";
 p_entries[17] = "576";
 p_entries[18] = "640";
 p_entries[19] = "Reserved";
 p_entries[20] = "Not Specified";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P64_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P64_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].datarate;
 value[1] = AC3_Program[1].datarate;
 value[2] = AC3_Program[2].datarate;
 value[3] = AC3_Program[3].datarate;
 value[4] = AC3_Program[4].datarate;
 value[5] = AC3_Program[5].datarate;
 value[6] = AC3_Program[6].datarate;
 value[7] = AC3_Program[7].datarate;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

/******************************************************************************/							
#define P65_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_center_mixlevel (dB)";
 
 int string_length_entries;
 char *p_entries[P65_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "-3.0";
 p_entries[1] = "-4.5";
 p_entries[2] = "-6.0";
 p_entries[3] = "Reserved";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P65_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P65_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].clev;
 value[1] = AC3_Program[1].clev;
 value[2] = AC3_Program[2].clev;
 value[3] = AC3_Program[3].clev;
 value[4] = AC3_Program[4].clev;
 value[5] = AC3_Program[5].clev;
 value[6] = AC3_Program[6].clev;
 value[7] = AC3_Program[7].clev;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/********************************************************************************/							
#define P66_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_surround mixlevel (dB)";
 
 int string_length_entries;
 char *p_entries[P66_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "-3.0";
 p_entries[1] = "-6.0";
 p_entries[2] = "0";
 p_entries[3] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P66_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P66_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].slev;
 value[1] = AC3_Program[1].slev;
 value[2] = AC3_Program[2].slev;
 value[3] = AC3_Program[3].slev;
 value[4] = AC3_Program[4].slev;
 value[5] = AC3_Program[5].slev;
 value[6] = AC3_Program[6].slev;
 value[7] = AC3_Program[7].slev;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

/*******************************************************************************/						
#define P67_ENTRIES 32
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_dialnorm (dB)";
 
 int string_length_entries;
 char *p_entries[P67_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "N/A";
 p_entries[1] = "-1";
 p_entries[2] = "-2";
 p_entries[3] = "-3";
 p_entries[4] = "-4";
 p_entries[5] = "-5";
 p_entries[6] = "-6";
 p_entries[7] = "-7";
 p_entries[8] = "-8";
 p_entries[9] = "-9";
 p_entries[10] = "-10";
 p_entries[11] = "-11";
 p_entries[12] = "-12";
 p_entries[13] = "-13";
 p_entries[14] = "-14";
 p_entries[15] = "-15";
 p_entries[16] = "-16";
 p_entries[17] = "-17";
 p_entries[18] = "-18";
 p_entries[19] = "-19";
 p_entries[20] = "-20";
 p_entries[21] = "-21";
 p_entries[22] = "-22";
 p_entries[23] = "-23";
 p_entries[24] = "-24";
 p_entries[25] = "-25";
 p_entries[26] = "-26";
 p_entries[27] = "-27";
 p_entries[28] = "-28";
 p_entries[29] = "-29";
 p_entries[30] = "-30";
 p_entries[31] = "-31";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P67_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P67_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].dialnorm;
 value[1] = AC3_Program[1].dialnorm;
 value[2] = AC3_Program[2].dialnorm;
 value[3] = AC3_Program[3].dialnorm;
 value[4] = AC3_Program[4].dialnorm;
 value[5] = AC3_Program[5].dialnorm;
 value[6] = AC3_Program[6].dialnorm;
 value[7] = AC3_Program[7].dialnorm;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
#define P611_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Extended Bitstream";
 
 int string_length_entries;
 char *p_entries[P611_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "OFF";
 p_entries[1] = "ON";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P611_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P611_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].xbsi1e;
 value[1] = AC3_Program[1].xbsi1e;
 value[2] = AC3_Program[2].xbsi1e;
 value[3] = AC3_Program[3].xbsi1e;
 value[4] = AC3_Program[4].xbsi1e;
 value[5] = AC3_Program[5].xbsi1e;
 value[6] = AC3_Program[6].xbsi1e;
 value[7] = AC3_Program[7].xbsi1e;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
							
/******************************************************************************/
#define P612_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Preferred Downmix";
 
 int string_length_entries;
 char *p_entries[P612_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Not Indicated";
 p_entries[1] = "Lt/Rt";
 p_entries[2] = "Lo/Ro";
 p_entries[3] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P612_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
 
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].dmixmod;
 value[1] = AC3_Program[1].dmixmod;
 value[2] = AC3_Program[2].dmixmod;
 value[3] = AC3_Program[3].dmixmod;
 value[4] = AC3_Program[4].dmixmod;
 value[5] = AC3_Program[5].dmixmod;
 value[6] = AC3_Program[6].dmixmod;
 value[7] = AC3_Program[7].dmixmod;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

							
/******************************************************************************/
#define P615_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Line";
 
 int string_length_entries[P615_ENTRIES];
 int value[P615_ENTRIES];
 char *p_entries[P615_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_LINE_ONLY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/						
#define P618_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lt/Rt Center Downmix Level (dB)";
 
 char *p_entries[P618_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0";
 p_entries[1] = "+1.5";
 p_entries[2] = "0.0";
 p_entries[3] = "-1.5";
 p_entries[4] = "-3.0";
 p_entries[5] = "-4.5";
 p_entries[6] = "-6.0";
 p_entries[7] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P618_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P618_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int string_length_entries[P61_ENTRIES];
 int value[P61_ENTRIES];
 char *p_entries[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].ltrt_clev;
 value[1] = AC3_Program[1].ltrt_clev;
 value[2] = AC3_Program[2].ltrt_clev;
 value[3] = AC3_Program[3].ltrt_clev;
 value[4] = AC3_Program[4].ltrt_clev;
 value[5] = AC3_Program[5].ltrt_clev;
 value[6] = AC3_Program[6].ltrt_clev;
 value[7] = AC3_Program[7].ltrt_clev;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

/******************************************************************************/					
#define P619_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lt/Rt Surround Downmix Level (dB)";
 
 char *p_entries[P619_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0";
 p_entries[1] = "+1.5";
 p_entries[2] = "0.0";
 p_entries[3] = "-1.5";
 p_entries[4] = "-3.0";
 p_entries[5] = "-4.5";
 p_entries[6] = "-6.0";
 p_entries[7] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P619_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P619_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}			
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].ltrt_slev;
 value[1] = AC3_Program[1].ltrt_slev;
 value[2] = AC3_Program[2].ltrt_slev;
 value[3] = AC3_Program[3].ltrt_slev;
 value[4] = AC3_Program[4].ltrt_slev;
 value[5] = AC3_Program[5].ltrt_slev;
 value[6] = AC3_Program[6].ltrt_slev;
 value[7] = AC3_Program[7].ltrt_slev;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
			
/******************************************************************************/						
#define P61A_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lo/Ro Center Downmix Level (dB)";
 
 char *p_entries[P61A_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0";
 p_entries[1] = "+1.5";
 p_entries[2] = "0.0";
 p_entries[3] = "-1.5";
 p_entries[4] = "-3.0";
 p_entries[5] = "-4.5";
 p_entries[6] = "-6.0";
 p_entries[7] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P61A_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P61A_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}		
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].loro_clev;
 value[1] = AC3_Program[1].loro_clev;
 value[2] = AC3_Program[2].loro_clev;
 value[3] = AC3_Program[3].loro_clev;
 value[4] = AC3_Program[4].loro_clev;
 value[5] = AC3_Program[5].loro_clev;
 value[6] = AC3_Program[6].loro_clev;
 value[7] = AC3_Program[7].loro_clev;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
				
/******************************************************************************/						
#define P61B_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lo/Ro Surround Downmix Level (dB)";
 
 char *p_entries[P61B_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0";
 p_entries[1] = "+1.5";
 p_entries[2] = "0.0";
 p_entries[3] = "-1.5";
 p_entries[4] = "-3.0";
 p_entries[5] = "-4.5";
 p_entries[6] = "-6.0";
 p_entries[7] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P61B_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P61B_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}			
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = AC3_Program[0].loro_slev;
 value[1] = AC3_Program[1].loro_slev;
 value[2] = AC3_Program[2].loro_slev;
 value[3] = AC3_Program[3].loro_slev;
 value[4] = AC3_Program[4].loro_slev;
 value[5] = AC3_Program[5].loro_slev;
 value[6] = AC3_Program[6].loro_slev;
 value[7] = AC3_Program[7].loro_slev;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = P61_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < P61_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
				
/******************************************************************************/					
void MESSAGE_CREATOR_MENU_NAME1(void)
{
 int string_length, i = 0;
 char *p = "Card Info";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************/						
void MESSAGE_CREATOR_MENU_NAME2(void)
{
 int string_length, i = 0;
 char *p = "Input Signal";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************					
const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
void MESSAGE_CREATOR_MENU_NAME3(void)
{
 int string_length, i = 0;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************					
const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
void MESSAGE_CREATOR_MENU_NAME4(void)
{
 int string_length, i = 0;
 char *p = "Audio Processing";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

/******************************************************************************/
void MESSAGE_CREATOR_MENU_SET1(void)
{
 int string_length, i = 0;
 char *p = "Status";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
void MESSAGE_CREATOR_MENU_SET2(void)
{
 int string_length, i = 0;
 char *p = "Control";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
#define P41_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_41(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Raw Data 1";
 
 int string_length_entries[P41_ENTRIES];
 int value[P41_ENTRIES];
 char *p_entries[P41_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
#define P42_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_42(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Raw Data 2";
 
 int string_length_entries[P42_ENTRIES];
 int value[P42_ENTRIES];
 char *p_entries[P42_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/
#define P43_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_43(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Raw Data 3";
 
 int string_length_entries[P43_ENTRIES];
 int value[P43_ENTRIES];
 char *p_entries[P43_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Volume";
 
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0xFFc4;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "AES Volume";
 
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0xFFc4;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/

							