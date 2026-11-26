// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard1.h"
#include "Ross Video/eeprom.h"

unsigned char x=0;
unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char no_more_programs = NO;
unsigned char datarate_count = 0;
unsigned char program_count = 0;
unsigned char sdi_change = 0;
unsigned char aes1_src_bypass = YES, paes1_src_bypass;
unsigned char aes2_src_bypass = YES, paes2_src_bypass;
unsigned char aes1_output_status_change;
unsigned char aes2_output_status_change;
unsigned char dolby_selector_changed;
unsigned char restart_sent = NO, restore_start = NO;
unsigned char dolby_status_changed = YES;

unsigned char dashboard_communications;
#define DASHBOARD_CONSTANT			   200

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);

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

void MESSAGE_CREATOR_PARAMETER_24(void);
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

void MESSAGE_CREATOR_PARAMETER_31(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_32(unsigned char OID1, unsigned char OID2);

void MESSAGE_CREATOR_PARAMETER_41(void);
void MESSAGE_CREATOR_PARAMETER_42(void);
void MESSAGE_CREATOR_PARAMETER_43(void);

void MESSAGE_CREATOR_PARAMETER_51(void);
void MESSAGE_CREATOR_PARAMETER_52(void);
void MESSAGE_CREATOR_PARAMETER_53(void);
void MESSAGE_CREATOR_PARAMETER_54(void);
void MESSAGE_CREATOR_PARAMETER_55(void);
void MESSAGE_CREATOR_PARAMETER_56(void);
void MESSAGE_CREATOR_PARAMETER_57(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_57_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_89(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_89_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_8A(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_8A_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_91(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_92(unsigned char OID1, unsigned char OID2);

#ifdef METADATA_DETECTION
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
unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
#endif

void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2);

void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_73(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_74(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_78(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_7C(void);
void MESSAGE_CREATOR_PARAMETER_7A(void);
void MESSAGE_CREATOR_PARAMETER_7B(void);
void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7A_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_78_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_77_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_76_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_75_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7F(void);
void MESSAGE_CREATOR_PARAMETER_710(void);
void MESSAGE_CREATOR_PARAMETER_2D_RESPONSE(void);

void CHECK_METADATA_PARAMETERS_CHANGED(void);


unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
unsigned char volume_upper, volume_lower;
unsigned char aes_volume_upper, aes_volume_lower;
unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
unsigned char dialnorm_settings, pdialnorm_settings = 0xFF, dialnorm_change, pcm_delay, ppcm_delay = 0xFF;
unsigned char dolby_selector, pdolby_selector = 0xFF;
unsigned char dolby_card_active, pdolby_card_active, dolby_card_active2_change, dolby_card_active3_change, dolby_card_active4_change;
unsigned char save_settings = NO;
unsigned char raw_dolby_card_active;
unsigned char hd_audio_clock, phd_audio_clock;
unsigned char frame_rate_24, pframe_rate_24, frame_rate_30, pframe_rate_30, frame_rate_25, pframe_rate_25;
unsigned char ext_aes2_format, ext_aes2_compressed, ext_aes1_format, ext_aes1_compressed;

// VANC LINE NUMBER
unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;

unsigned char max_programs = 4;
#ifdef METADATA_DETECTION							
//struct Dolby_AC3_Program AC3_Program[MAX_PROGRAMS], pAC3_Program[MAX_PROGRAMS];
unsigned char datarate[MAX_PROGRAMS], pdatarate[MAX_PROGRAMS];
unsigned char segment_id[MAX_PROGRAMS];
unsigned char program_id[MAX_PROGRAMS];
unsigned char acmod[MAX_PROGRAMS], pacmod[MAX_PROGRAMS];
unsigned char bsmod[MAX_PROGRAMS];
unsigned char clev[MAX_PROGRAMS], pclev[MAX_PROGRAMS];
unsigned char slev[MAX_PROGRAMS], pslev[MAX_PROGRAMS];
unsigned char dsurmod[MAX_PROGRAMS], pdsurmod[MAX_PROGRAMS];
unsigned char lfeon[MAX_PROGRAMS], plfeon[MAX_PROGRAMS];
unsigned char dialnorm[MAX_PROGRAMS], pdialnorm[MAX_PROGRAMS];
	   //unsigned char mixlevel;
	   //unsigned char roomtype;
	   //unsigned char copyrightb;
unsigned char xbsi1e[MAX_PROGRAMS], pxbsi1e[MAX_PROGRAMS];
unsigned char dmixmod[MAX_PROGRAMS], pdmixmod[MAX_PROGRAMS];
unsigned char ltrt_clev[MAX_PROGRAMS], pltrt_clev[MAX_PROGRAMS];
unsigned char ltrt_slev[MAX_PROGRAMS], pltrt_slev[MAX_PROGRAMS];
unsigned char loro_clev[MAX_PROGRAMS], ploro_clev[MAX_PROGRAMS];
unsigned char loro_slev[MAX_PROGRAMS], ploro_slev[MAX_PROGRAMS];
#endif
	   
unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = PARAMETER_MAX;
unsigned char aes1_lock=0, aes2_lock=0, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
unsigned char aes_lock1=0, aes_lock2=0;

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

unsigned char audio_group_detect;

unsigned char psdi_format = 0xFF;
//unsigned char audio1 = 0, audio2 = 0;

//unsigned char OID_check1 = 0;
//unsigned char OID_check0 = 0;
unsigned char frame_tx = NO;

unsigned char vanc_detected, pvanc_detected;//, metadata_removal;
unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994, plock525, plock625;
//unsigned char metadata_change = 0, table[NO_OF_METADATA_PARAMETERS], check_metadata_change = YES;
unsigned char dolbye_config, framerate;
unsigned char pdolbye_config, pframerate;

char Current_Message[260];
		
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 3,  9,1, 9,2, 7,3, 7, 0x0a,}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4,  9,1, 9,2, 7,3, 3,1, 7, 0x0a, }; 

const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 9, 7, 0x0c, 7,5, 7,6, 7,7, 7,8, 7,0x0A, 7,3, 7,4, 7, 0x0D};
const char Menu5OID_Message[] = {0x00, 0x01, 0x01, 10, 7, 0x0c, 7,5, 7,6, 7,7, 7,8, 7,0x0A, 7,3, 7,4, 7, 0x0D, 3,1};
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x04, 0x02, 0x0F, 7,4, 7,5,7, 0x0B, 7,0x0c,  7,6, 7,7, 7,8,   7,0x0A,7, 0x0D};
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 13, 
	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 	  	   	   //5
							
							7,4, 7,3, 7,5,					   //+3 
							
							9,1, 9,2, 3,1,						   //+3
							2,0x0f,	2,4, 				   //+2
							
							7,0x0a, 7, 0x0B, 				   //+2
							
							7,6, 7,7, 7,8, 	   //+2
							
							};    

#ifdef RAW_DATA
const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};


const char Response52_Message[] = {0x00, 0x05, 0x02, 11, chD, cho, chl, chb, chy, SPACE, chA, chC, DASH, NO3, NULL,};


const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};

const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};
#endif


MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, Menu5OID, MenuSet, MenuSet1, MenuSet2;
//MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;

//MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
//MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
/*#ifdef RAW_DATA
MultiFrameMessage MenuName5, Menu6OID,;
#endif
*/
MultiFrameMessage Current_Message_Parameter;
MultiFrameMessage Response51, Response52, Response53, Response54, Response55, Response56, Response57;
#define P21_ENTRIES 16
//#define P21_ENTRIES	  15
__flash char *p24_entries[P21_ENTRIES];
int message_counter;
int p24_string_length_entries[P21_ENTRIES];
int p24_value[P21_ENTRIES];
								
/******************************************************************/
void PARAMETER_UPDATE(void)
{
 unsigned char n;
 
 if (parameter_change == NO){
#ifdef METADATA_DETECTION 
	if (parameter_change == NO){
	   n = 0;
   	   while (n < max_programs){
 	   		WDR();
 	
       		if ((acmod[n] != pacmod[n]) && (parameter_change != YES)){
	 	  	   parameter_refresh = ACMOD;
		  	   parameter_change = YES;
		  	   pacmod[n] = acmod[n];
		  	   }
	        n++;
	   		}
	   }
	 
	
	if (parameter_change == NO){
	   n = 0;
   	   while (n < max_programs){
 	   WDR();
 	  
	   if ((lfeon[n] != plfeon[n]) && (parameter_change != YES)){
	 	  parameter_refresh = LFEON;
		  parameter_change = YES;
		  plfeon[n] = lfeon[n];
		  }
		n++;
	    }
	   }
		
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((clev[n] != pclev[n]) && (parameter_change != YES)){
	 		   parameter_refresh = CLEV;
			   parameter_change = YES;
			   pclev[n] = clev[n];
			   }
			n++;
	    	}
		}
		
	 
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < MAX_PROGRAMS){
 	 		WDR();
 	
	 		if ((slev[n] != pslev[n]) && (parameter_change != YES)){
	 		   parameter_refresh = SLEV;
			   parameter_change = YES;
			   pslev[n] = slev[n];
			   }
			n++;
	    	}
		}
		
		
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((dialnorm[n] != pdialnorm[n]) && (parameter_change != YES)){
	 	   	   parameter_refresh = DIALNORM;
		   	   parameter_change = YES;
		   	   pdialnorm[n] = dialnorm[n];
		   	   }
		   n++;
	       }
		}
		
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((xbsi1e[n] != pxbsi1e[n]) && (parameter_change != YES)){
	 		   parameter_refresh = EXTENDED_BIT;
			   parameter_change = YES;
			   pxbsi1e[n] = xbsi1e[n];
			   }
			n++;
	    	}
		}
		
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((dmixmod[n] != pdmixmod[n]) && (parameter_change != YES)){
	 	   	   parameter_refresh = PREFERRED_DOWN;
		   	   parameter_change = YES;
		   	   pdmixmod[n] = dmixmod[n];
		   	   }
		   n++;
	       }
		}
		
	 
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		 WDR();
 	 		 if ((ltrt_clev[n] != pltrt_clev[n]) && (parameter_change != YES)){
	 		 	parameter_refresh = LTRT_CLEV;
			 	parameter_change = YES;
			 	pltrt_clev[n] = ltrt_clev[n];
			 	}
			 n++;
	    	 }
		}
		
	 
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((ltrt_slev[n] != pltrt_slev[n]) && (parameter_change != YES)){
	 	   	   parameter_refresh = LTRT_SLEV;
		   	   parameter_change = YES;
		   	   pltrt_slev[n] = ltrt_slev[n];
		   	   }
		   n++;
	       }
		}
		
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((loro_clev[n] != ploro_clev[n]) && (parameter_change != YES)){
	 		   parameter_refresh = LORO_CLEV;
			   parameter_change = YES;
			   ploro_clev[n] = loro_clev[n];
			   }
			n++;
	    	}
		}
		
	 
	 if (parameter_change == NO){
	 	n = 0;
   	 	while (n < max_programs){
 	 		WDR();
 	
	 		if ((ploro_slev[n] != loro_slev[n]) && (parameter_change != YES)){
	 		   parameter_refresh = LORO_SLEV;
			   parameter_change = YES;
			   ploro_slev[n] = loro_slev[n];
			   }
			n++;
	    	}
		}
#endif
   
/*    if ((aes1_src_bypass != paes1_src_bypass) && (parameter_change != YES)){
 	   parameter_refresh = SRC1_BYPASS;
	   parameter_change = YES;
	   paes1_src_bypass = aes1_src_bypass;
	   }
 	else if ((aes2_src_bypass != paes2_src_bypass) && (parameter_change != YES)){
 	   parameter_refresh = SRC2_BYPASS;
	   parameter_change = YES;
	   paes2_src_bypass = aes2_src_bypass;
	   }*/
	if ((dialnorm_change) && (parameter_change != YES)){
 	   parameter_refresh = DIALNORM;
	   parameter_change = YES;
	   dialnorm_change = NO;
	   } 
   else if (((dolby_selector != pdolby_selector) || (dolby_status_changed) || (Dolby_decoder_functioning != pDolby_decoder_functioning)) && (parameter_change != YES)){
 	   if (dolby_selector != pdolby_selector)
	   	  dolby_selector_changed = YES;
	   parameter_refresh = DOLBY_STATUS;
	   parameter_change = YES;
	   pdolby_selector = dolby_selector;
	   pDolby_decoder_functioning = Dolby_decoder_functioning;
	   dolby_status_changed = NO;
	   } 
   else if ((dolby_selector_changed) && (parameter_change != YES)){
 	   parameter_refresh = DOLBY_SELECTOR;
	   parameter_change = YES;
	   dolby_selector_changed = NO;
	   } 
   else if ((audio_groups_enabled != paudio_groups_enabled) && (parameter_change != YES)){
 	   parameter_refresh = AUDIO_GROUPS;
	   parameter_change = YES;
	   paudio_groups_enabled = audio_groups_enabled;
	   } 
   else if (((paes1_lock != aes1_lock) || (paes2_lock != aes2_lock) || (paes3_lock != aes3_lock) || (paes4_lock != aes4_lock) || (paes5_lock != aes5_lock) || (paes6_lock != aes6_lock) || (paes7_lock != aes7_lock) || (paes8_lock != aes8_lock)) && (parameter_change != YES)){
	   parameter_refresh = EMBEDDED_AUDIO;
	   parameter_change = YES;
	   if (x>=2){
	   	  paes1_lock = aes1_lock;
	   	  paes2_lock = aes2_lock;
	   	  paes3_lock = aes3_lock;
	   	  paes4_lock = aes4_lock;
	   	  paes5_lock = aes5_lock;
	   	  paes6_lock = aes6_lock;
	   	  paes7_lock = aes7_lock;
	   	  paes8_lock = aes8_lock;
	   	  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   dolby_status_changed = YES;
	   } 

	else if (((psd != sd) || (phd != hd) || (plock525 != lock525) || (plock625 != lock625) || (pframe_rate_30 != frame_rate_30) || (pframe_rate_24 != frame_rate_24) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)) && (parameter_change != YES)){
	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   sdi_change = YES;
	   if (x>=2){
	   	  psd = sd;
	   	  phd = hd;
	   	  pframe_rate_50 = frame_rate_50;
	   	  pframe_rate_60 = frame_rate_60;
	   	  pframe_rate_30 = frame_rate_30;
	   	  pframe_rate_24 = frame_rate_24;
	   	  plock1080 = lock1080;
	   	  plock720 = lock720;
	   	  plock60_5994 = lock60_5994;
	   	  plock625 = lock625;
	   	  plock525 = lock525;
		  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   } 
#ifdef METADATA_DETECTION	   
	else if (((pline_number_LSB != line_number_LSB) || (pline_number_MSB != line_number_MSB) || (pvanc_detected != vanc_detected)) && (parameter_change != YES)){
	   parameter_refresh = VANC_DETECTION;
	   parameter_change = YES;
	   pline_number_LSB = line_number_LSB;
	   pvanc_detected = vanc_detected;
	   pline_number_MSB = line_number_MSB;
	   } 
	else if ((dolbye_config != pdolbye_config) && (parameter_change != YES)){
 	   parameter_refresh = DOLBYE_CONFIG;
	   parameter_change = YES;
	   pdolbye_config = dolbye_config;
	   }
 	else if ((framerate != pframerate) && (parameter_change != YES)){
 	   parameter_refresh = FRAMERATE;
	   parameter_change = YES;
	   pframerate = framerate;
	   } 
#endif	   
	else if ((aes_lock1 != paes_lock1) && (parameter_change != YES)){
 	   parameter_refresh = EXTERNAL_AES1;
	   parameter_change = YES;
	   paes_lock1 = aes_lock1;
	   }
 	else if ((aes_lock2 != paes_lock2) && (parameter_change != YES)){
 	   parameter_refresh = EXTERNAL_AES2;
	   parameter_change = YES;
	   paes_lock2 = aes_lock2;
	   } 
    else if ((aes1_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES1_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes1_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((aes2_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES2_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
  	   	  aes2_output_status_change = NO;
  	   	  }
	   x++;
	   }
	        
#ifdef GPI_ENABLED
    else if ((gpo1_active != pgpo1_active) && (parameter_change != YES)){
 	   parameter_refresh = GPO1_STATE;
	   parameter_change = YES;
	   pgpo1_active = gpo1_active;
	   }
	else if ((gpo2_active != pgpo2_active) && (parameter_change != YES)){
 	   parameter_refresh = GPO2_STATE;
	   parameter_change = YES;
	   pgpo2_active = gpo2_active;
	   }

#endif	   
	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh == PARAMETER_MAX)
	   	  parameter_refresh = PARAMETER_MIN;
	   else
	      parameter_refresh++;
	   }
 	}
}
/**************************************************************/
/******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
/***********************************************************/
void DATA_SETUP(void)
{
   unsigned char temp;
   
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

   temp = sizeof(Menu3OID_Message);
   Menu3OID.length = temp;
   Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
  
   temp = sizeof(Menu5OID_Message);
   Menu5OID.length = temp;
   Menu5OID.CRC = getMessageCrc(Menu5OID_Message, Menu5OID.length, 0);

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
#ifdef RAW_DATA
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
#ifdef RAW_DATA  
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
 #ifdef RAW_DATA  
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
#ifdef RAW_DATA
   temp = sizeof(Response51_Message);
   Response51.length = temp;
   Response51.CRC = getMessageCrc(Response51_Message, Response51.length, 0);

   temp = sizeof(Response53_Message);
   Response53.length = temp;
   Response53.CRC = getMessageCrc(Response53_Message, Response53.length, 0);
#endif
}   
/********************************************************************/
void CAN_TX_TIMER(void)
{
 unsigned int temp, n=0;
 
 if (completed_CAN_tx == YES){//if (allow_tx == NO){
	   completed_CAN_tx = NO; //allow_tx = YES;
	   //if ((frame_count == 0) && (start_parameter_dump == NO)){
	   if ((frame_count == 0) && (restart_sent == NO)){
	   	  destination_address = CANADDR_TRAP;
		  flags = 3;
		  restart_sent = YES;
		  
		  message_type_response = CANMSG_TRAP;
		  length = 1;
		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
		  
		  timer_constant = TIMER_CONSTANT;
		  //start_parameter_dump = YES;
		  
		  CANTX(MOB_buffer_free);
	   	  time_elasped = 0;
	   	  }
	   else if ((frame_count == 0) && (restore_start == NO)){
	   		PARAMETER_UPDATE();
 
			//COM_ACTIVITY_LED_ON;
	   		destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
			flags = 3;

/*			if (parameter_refresh == AES_LOCK1){ 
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
		
	       else*/ if ((parameter_refresh == SDI_FORMAT) || (parameter_refresh == HEARTBEAT)){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  if (lock525){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	 }
				  else if (lock625){
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
				  	 }
			   	  else{
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
				  	 }
				  }
			   else if (sdi_format == HD_FORMAT){  
				  if (lock1080){
				  	 if (frame_rate_50){
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD 59.94
				  	 	  }
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD 60
				  	 	  }
			   	  	 else if ((frame_rate_25) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT7;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 25
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT1;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 29.97
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT6;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 30
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT3;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT2;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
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
			   	  	 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT5;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT5;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
				  	 	  }
					 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD
				  	 }	
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
			   }

/*			else if (parameter_refresh == VANC_DETECTION){ 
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
			   }*/
			   
			else if (parameter_refresh == DIALNORM){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_settings;  // DOLBY AC3
			   }
		  else if (parameter_refresh == DOLBY_STATUS){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 4;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   if (Dolby_decoder_functioning == NO)
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = DOLBY_ERROR;  // DOLBY AC3
			   else{
				 if (dolby_selector == 0){
				 	if (aes1_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes1_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes1_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes1_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 else if (dolby_selector == 1){
				 	if (aes2_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes2_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes2_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes2_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 else if (dolby_selector == 2){
				 	if (aes3_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes3_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes3_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes3_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 else if (dolby_selector == 3){
				 	if (aes4_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes4_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes4_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes4_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 }
			   }
		  else if (parameter_refresh == DOLBY_SELECTOR){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 9;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_selector;  // DOLBY AC3
			   
			   }
		  else if (parameter_refresh == AUDIO_GROUPS){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 9;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 1;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;  // DOLBY AC3
			   }
		  else if (parameter_refresh == EXTERNAL_AES1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 5;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   if (aes_lock1 == NO_LOCK)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   else if (aes_lock1 == PCM)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // 
			   else if (aes_lock1 == DOLBY_E)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // 
			   else if (aes_lock1 == DOLBY_AC3)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // 
			   else if (aes_lock1 == COMPRESSED)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // 
			   else if (aes_lock1 == DOLBY_E_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // 
			   else if (aes_lock1 == DOLBY_AC3_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // 
			   else if (aes_lock1 == COMPRESSED_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // 
			   else
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // 
			   
			   }
	
			else if (parameter_refresh == EXTERNAL_AES2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 6;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   if (aes_lock2 == NO_LOCK)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   else if (aes_lock2 == PCM)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // 
			   else if (aes_lock2 == DOLBY_E)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // 
			   else if (aes_lock2 == DOLBY_AC3)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // 
			   else if (aes_lock2 == COMPRESSED)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // 
			   else if (aes_lock2 == DOLBY_E_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // 
			   else if (aes_lock2 == DOLBY_AC3_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // 
			   else if (aes_lock2 == COMPRESSED_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // 
			   else
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // 
			   
			   }
			 else if (parameter_refresh == EMBEDDED_AUDIO){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 0x0F;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			else if (parameter_refresh == SRC1_BYPASS){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = aes1_src_bypass;  // 
			   }
	
			else if (parameter_refresh == SRC2_BYPASS){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = aes2_src_bypass;  // 
			   }
			else if (parameter_refresh == AES1_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 9;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_89_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 else if (parameter_refresh == AES2_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 10;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_8A_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 
#ifdef METADATA_DETECTION 
			else if (parameter_refresh == VANC_DETECTION){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 0x0D;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_2D_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
	
			else if (parameter_refresh == DATARATE){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 4;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			
			else if (parameter_refresh == ACMOD){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 2;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			
		 	   }
			
			else if (parameter_refresh == LFEON){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 3;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
		 	   }
			else if (parameter_refresh == CLEV){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 5;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
			
		 	   }
			
			else if (parameter_refresh == SLEV){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 6;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
				  
		 	   }
/*			else if (parameter_refresh == DIALNORM){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 7;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
					  
		 	   }*/
			else if (parameter_refresh == EXTENDED_BIT){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x11;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
		 	   
							  
		 	   }
			else if (parameter_refresh == PREFERRED_DOWN){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x12;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(6,0x12,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
		 	   
			
		 	   }
			else if (parameter_refresh == LTRT_CLEV){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x18;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
		 	   }
			
			else if (parameter_refresh == LTRT_SLEV){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x19;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
		 	   
			
		 	   }
			
			else if (parameter_refresh == LORO_CLEV){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x1A;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
							  
		 	   }
			
			else if (parameter_refresh == LORO_SLEV){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x1B;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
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
#endif			   
#ifdef GPI_ENABLED
			 else if (parameter_refresh == GPO1_STATE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 15;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = gpo1_active;  // DOLBY AC3
			   }

			else if (parameter_refresh == GPO2_STATE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 16;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = gpo2_active;  // DOLBY AC3
			   }

#endif
			
			timer_constant = TIMER_CONSTANT;
			CANTX(MOB_buffer_free);
			
			if (frame_count == 0){
			   parameter_tx_complete = YES;
			   parameter_change = NO;
			   }
			   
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
	 }
}
/**********************************************************************
void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i;
  
 flags = 3;
 switch(message_type){
 	case 0x10:
		 NOP();
		 break;
	default:
		 NOP();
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
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_24();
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
#ifdef METADATA_DETECTION			  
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
#endif			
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_73(7,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_74(7,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_75(7,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_75(7,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_77(7,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_78(7,8);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7C();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7A();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7B();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7F();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_710();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 3) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_31(3,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 3) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_32(3,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 3) && (MOb_buffer[MOB_index].buffer[2] == 3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_32(3,3);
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
#ifdef METADATA_DETECTION			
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
			  	 MESSAGE_CREATOR_PARAMETER_57(5,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_57(5,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_57(5,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_57(5,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_89(8,9);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_8A(8,10);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_91(9,1);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_92(9,2);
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = aes1_src_bypass;  // DISABLED
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = aes2_src_bypass;  // DISABLED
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_settings;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
			//MOb_buffer[MOB_buffer_free].buffer[5] = pcm_delay;  // NO LOCK
			if (Dolby_decoder_functioning == NO)
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = DOLBY_ERROR;  // DOLBY AC3
			else{
				 if (dolby_selector == 0){
				 	if (aes1_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes1_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes1_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes1_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 else if (dolby_selector == 1){
				 	if (aes2_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes2_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes2_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes2_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 else if (dolby_selector == 2){
				 	if (aes3_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes3_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes3_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes3_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				 else if (dolby_selector == 3){
				 	if (aes4_lock == PCM) MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
					else if (aes4_lock == DOLBY_AC3) MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
					else if (aes4_lock == DOLBY_E) MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY AC3
					else if (aes4_lock == COMPRESSED) MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // DOLBY AC3
					else MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY AC3
					}
				}
			}
#ifdef GPI_ENABLED
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 15)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = gpo1_active;  // NO LOCK
			}
		else if ((MOb_buffer[MOBindex].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 16)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = gpo2_active;  // NO LOCK
			}
#endif
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 5)){ 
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
			MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;  // 
			     
			}
  		
		
		
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_card_active;  // NO LOCK
			}*/
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){ 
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
			if (aes_lock2 == NO_LOCK)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   else if (aes_lock2 == PCM)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // 
			   else if (aes_lock2 == DOLBY_E)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // 
			   else if (aes_lock2 == DOLBY_AC3)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // 
			   else if (aes_lock2 == COMPRESSED)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // 
			   else if (aes_lock2 == DOLBY_E_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // 
			   else if (aes_lock2 == DOLBY_AC3_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // 
			   else if (aes_lock2 == COMPRESSED_SRC)
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // 
			   else
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // 
			     
			}
  		
		
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_card_active;  // NO LOCK
			}*/
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_77_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		
		
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_card_active;  // NO LOCK
			}*/
		
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_78_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7C_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7A_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7B_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  
  		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			   	  if (lock525){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	 }
				  else if (lock625){
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
				  	 }
			   	  else{
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
				  	 }
				  }
			   else if (sdi_format == HD_FORMAT){  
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
			   	  	 else if ((frame_rate_25) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT7;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 25
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT1;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 29.97
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT6;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 30
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT3;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT2;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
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
			   	  	 else if ((frame_rate_30) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT7;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 29.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT4;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT5;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
				  	 	  }
				  	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD
				  	 }	
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0;
		   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
			   }
#ifdef METADATA_DETECTION			   
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
/*		 	length = 6;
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
			   }*/
			if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_2D_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	
			}
#endif			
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
#endif			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_57_RESPONSE(5,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_57_RESPONSE(5,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
         else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_57_RESPONSE(5,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_57_RESPONSE(5,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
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
#ifdef METADATA_DETECTION			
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
			   MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(6,0x12,0);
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
			   MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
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
	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_89_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 10)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_8A_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;  
			}
	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_selector;  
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			save_settings = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
			restore_start = (MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
			restore_start = (INVERT_DATA(MOb_buffer[MOB_index].buffer[5])) & BIT0;
			}
*/		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			if (dashboard_enabled)
			   dialnorm_settings = MOb_buffer[MOB_index].buffer[5];
			else
				MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_settings;
			}
	
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
			//dolby_selector = MOb_buffer[MOB_index].buffer[5];
			}
	     
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 5)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;  // NO LOCK
			}
		
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_card_active;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_card_active;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_card_active;  // NO LOCK
			}
		
	 	else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  // NO LOCK
			if (dashboard_enabled)
			   audio_groups_enabled = MOb_buffer[MOB_index].buffer[5];
			else
				MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;
			}
		
	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  // NO LOCK
			if (dashboard_enabled)
			   dolby_selector = MOb_buffer[MOB_index].buffer[5];
			else
				MOb_buffer[MOB_buffer_free].buffer[5] = dolby_selector;
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_89_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 10)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_8A_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//metadata_removal = MOb_buffer[MOB_index].buffer[5];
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
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			
			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME3();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (dashboard_enabled != YES){
			   frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	   mob_temp = MOB_index;
			   }
			else{
			   frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
		 	   mob_temp = MOB_index;
			   }
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
//		 	if (dashboard_enabled == YES)
			   frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
//			else
//				frame_count = MultiFrameMessageTransmission(Menu5OID, Menu5OID_Message, frame_count);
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
#ifdef METADATA_DETECTION
	case CANMSG_GET_ARRAY_ELEMENT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	if (MOb_buffer[MOB_index].buffer[3] == 0)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 1)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 2)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 3)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 4)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 5)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 6)
			   NOP();
			   
			length = 7;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; 
		 	MOb_buffer[MOB_buffer_free].buffer[4] = INT16_PARAM_SIZE; 
		 	// value
			temp = MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1,MOb_buffer[MOB_index].buffer[3]);
			MOb_buffer[MOB_buffer_free].buffer[5] = (temp & 0xFF00) >> 8;
			MOb_buffer[MOB_buffer_free].buffer[6] = temp & 0x00FF;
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
#endif	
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
	     message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 
/*		if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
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
		 	}*/
		break;
	case CANMSG_START_UPGRADE:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 3;
		 frame_count = 0;
		 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
		 MOb_buffer[MOB_buffer_free].buffer[2] = 0xE8;
		 reboot_device = YES;
		 upgrade_device = YES;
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
/****************************************************************************/
void SAVE_INFORMATION_EEPROM(void)
{
	
 eepromWriteByte(10, 0xAA);
 
 WDR();
 
 eepromWriteByte(12, dialnorm_settings);      // how the voiceover is mixed
 
 WDR();
 
 eepromWriteByte(13, audio_groups_enabled);      // how the voiceover is mixed
 
 WDR();
 
 eepromWriteByte(14, dolby_selector);  // dim level1
 
 WDR();
 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (eepromReadByte(10) == 0xAA){
 	
	WDR();
	dialnorm_settings = eepromReadByte(12);
	audio_groups_enabled  = eepromReadByte(13);
 	dolby_selector = eepromReadByte(14);
    WDR();
	}

}
/**************************************************************************/		
/*const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};
*/
void MESSAGE_CREATOR_WEBSITE_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "www.ward-beck.com";
 
 string_length = cstrlen(p);
 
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
/***************************************************************************/
void MESSAGE_CREATOR_WEBSITE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Website";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = string_length;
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
/*******************************************************************
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
*/							   
void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "Ward-Beck Systems";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Supplier";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = string_length;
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
/**************************************************************************
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
*/
void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "M6205CE400";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Product";
 
 string_length = cstrlen(p);
 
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
*/
void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "1.00";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Software Rev";
 
 string_length = cstrlen(p);
 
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
/***********************************************************************/
void MESSAGE_CREATOR_NAME_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "MD-SDI Embedded Audio Processor w/ Dolby Decoding";

 string_length = cstrlen(p);
 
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
 __flash char *p = "Name";
 
 string_length = cstrlen(p);
 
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
//#define P21_ENTRIES 16
//#define P21_ENTRIES	  10

void MESSAGE_CREATOR_PARAMETER_24(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "SDI";
 
 //int string_length_entries[P21_ENTRIES];
 //int value[P21_ENTRIES];
 //__flash char *p_entries[P21_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p24_entries[0] = "Unlocked";
 p24_value[0] = 0x0002;
 p24_string_length_entries[0] = cstrlen(p24_entries[0]);
 
 p24_entries[1] = "SD 525";
 p24_value[1] = 0x0100;
 p24_string_length_entries[1] = cstrlen(p24_entries[1]);
 
 p24_entries[2] = "SD 625";
 p24_value[2] = 0x0200;
 p24_string_length_entries[2] = cstrlen(p24_entries[2]);
 
 p24_entries[3] = "HD 1080i/50";
 p24_value[3] = 0x0300;
 p24_string_length_entries[3] = cstrlen(p24_entries[3]);
 
 p24_entries[4] = "HD 1080i/59.94";
 p24_value[4] = 0x0400;
 p24_string_length_entries[4] = cstrlen(p24_entries[4]);
 
 p24_entries[5] = "HD 1080i/60";
 p24_value[5] = 0x0500;
 p24_string_length_entries[5] = cstrlen(p24_entries[5]);
 
 p24_entries[6] = "HD 720p/59.94";
 p24_value[6] = 0x0600;
 p24_string_length_entries[6] = cstrlen(p24_entries[6]);
 
 p24_entries[7] = "HD 720p/60";
 p24_value[7] = 0x0700;
 p24_string_length_entries[7] = cstrlen(p24_entries[7]);
 
 p24_entries[8] = "Locked";
 p24_value[8] = 0x0800;
 p24_string_length_entries[8] = cstrlen(p24_entries[8]);
 
 p24_entries[9] = "HD 1080p/29.97";
 p24_value[9] = 0x0900;
 p24_string_length_entries[9] = cstrlen(p24_entries[9]);
 
 p24_entries[10] = "HD 1080p/24";
 p24_value[10] = 0x0A00;
 p24_string_length_entries[10] = cstrlen(p24_entries[10]);
 
 p24_entries[11] = "HD 1080p/23.98";
 p24_value[11] = 0x0B00;
 p24_string_length_entries[11] = cstrlen(p24_entries[11]);
 
 p24_entries[12] = "HD 720p/23.98";
 p24_value[12] = 0x0C00;
 p24_string_length_entries[12] = cstrlen(p24_entries[12]);
 
 p24_entries[13] = "HD 720p/24";
 p24_value[13] = 0x0D00;
 p24_string_length_entries[13] = cstrlen(p24_entries[13]);

 p24_entries[14] = "HD 1080p/30";
 p24_value[14] = 0x0E00;
 p24_string_length_entries[14] = cstrlen(p24_entries[14]);
 
 p24_entries[15] = "HD 1080p/25";
 //p24_entries[15] = "HD";
 p24_value[15] = 0x0F00;
 p24_string_length_entries[15] = cstrlen(p24_entries[15]);

 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x04;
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
 j = 0;
 message_counter = 0;
// while (j < P21_ENTRIES){
 while (message_counter < P21_ENTRIES){  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (p24_value[message_counter] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (p24_value[message_counter] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = p24_string_length_entries[message_counter] + 1;  
 	  i = 0;
	  while (i < p24_string_length_entries[message_counter]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p24_entries[message_counter]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  message_counter++;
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
 __flash char *p = "External AES Input 1";
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 __flash char *p_entries[P22_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = cstrlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 //*(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
#define P23_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_23(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "External AES Input 2";
 
 int string_length_entries[P23_ENTRIES];
 int value[P23_ENTRIES];
 __flash char *p_entries[P23_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = cstrlen(p_entries[3]);
 
 p_entries[4] = "Locked-Unknown Compressed";
 value[4] = 0x0004;
 string_length_entries[4] = cstrlen(p_entries[4]);
 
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
/*****************************************************************************
#define P2D_ENTRIES 21
void MESSAGE_CREATOR_PARAMETER_2D(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "VANC Detected";
 
 int string_length_entries;
 __flash char *p_entries[P2D_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
#define P2D_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_2D(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Audio Metadata (VANC)";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 0x0D;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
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
#ifdef METADATA_DETECTION
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_2D_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "Not Detected";
 __flash char *p2 = "Detected - Line 11";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 0x0D;
 
 if (vanc_detected == NO){
 	p = p1;
	}
 else{
 	p = p2;
	}
 
 string_length = cstrlen(p);
 
 if (vanc_detected != NO){
 	if (line_number_LSB < 10){
 	   *(p+string_length-2) = 0x30+line_number_LSB;
 	   *(p+string_length-1) = SPACE;
	   }
 	else if (line_number_LSB == 10){
 		 *(p+string_length-2) = NO1;
 		 *(p+string_length-1) = NO0;
		 }
 	else if (line_number_LSB == 11){
 		 *(p+string_length-2) = NO1;
 		 *(p+string_length-1) = NO1;
		 }
 	else if (line_number_LSB == 12){
 		 *(p+string_length-2) = NO1;
 		 *(p+string_length-1) = NO2;
		 }
 	 else if (line_number_LSB == 13){
 	 	 *(p+string_length-2) = NO1;
 		 *(p+string_length-1) = NO3;
		 }
 	 else if (line_number_LSB == 14){
 	 	  *(p+string_length-2) = NO1;
 		  *(p+string_length-1) = NO4;
		  }
 	 else if (line_number_LSB == 15){
 	 	  *(p+string_length-2) = NO1;
 	 	  *(p+string_length-1) = NO5;
		  }
 	 else if (line_number_LSB == 16){
 	 	  *(p+string_length-2) = NO1;
 		  *(p+string_length-1) = NO6;
		  }
 	 else if (line_number_LSB == 17){
 	 	  *(p+string_length-2) = NO1;
 		  *(p+string_length-1) = NO7;
		  }
 	 else if (line_number_LSB == 18){
 	 	  *(p+string_length-2) = NO1;
 		  *(p+string_length-1) = NO8;
		  }
 	 else if (line_number_LSB == 19){
 	 	  *(p+string_length-2) = NO1;
 		  *(p+string_length-1) = NO9;
		  }
 	 else if (line_number_LSB == 20){
 	 	  *(p+string_length-2) = NO2;
 		  *(p+string_length-1) = NO0;
		  }
 	}
	
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/****************************************************************************/
#define P2E_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2E(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "VANC Line Number";
 
 int string_length_entries[P2E_ENTRIES];
 int value[P2E_ENTRIES];
 __flash char *p_entries[P2E_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
#endif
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
 __flash char *p = "Embedded Audio";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
{
 int string_length, i = 0;
 //char *p = "EEPP  ----  ----  ----";
 char p[23];
 
  
 //string_length = strlen(p);
 string_length = 22;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 
 if (aes1_lock == PCM){
 	p[0] = chP;
	p[1] = chP;
	}
 else if (aes1_lock == COMPRESSED){
 	p[0] = chC;
	p[1] = chC;
	}
 else if (aes1_lock == DOLBY_AC3){
 	p[0] = chD;
	p[1] = chD;
	}
 else if (aes1_lock == DOLBY_E){
 	p[0] = chE;
	p[1] = chE;
	}
 else{
 	p[0] = DASH;
	p[1] = DASH;
	}
 
 if (aes2_lock == PCM){
 	*(p+2) = chP;
	*(p+3) = chP;
	}
 else if (aes2_lock == COMPRESSED){
 	*(p+2) = chC;
	*(p+3) = chC;
	}
 else if (aes2_lock == DOLBY_AC3){
 	*(p+2) = chD;
	*(p+3) = chD;
	}
 else if (aes2_lock == DOLBY_E){
 	*(p+2) = chE;
	*(p+3) = chE;
	}
 else{
 	*(p+2) = DASH;
	*(p+3) = DASH;
	}
 
 *(p+4) = SPACE;
 *(p+5) = SPACE;
 
 if (aes3_lock == PCM){
 	*(p+6) = chP;
	*(p+7) = chP;
	}
 else if (aes3_lock == COMPRESSED){
 	*(p+6) = chC;
	*(p+7) = chC;
	}
 else if (aes3_lock == DOLBY_AC3){
 	*(p+6) = chD;
	*(p+7) = chD;
	}
 else if (aes3_lock == DOLBY_E){
 	*(p+6) = chE;
	*(p+7) = chE;
	}
 else{
 	*(p+6) = DASH;
	*(p+7) = DASH;
	}

 if (aes4_lock == PCM){
 	*(p+8) = chP;
	*(p+9) = chP;
	}
 else if (aes4_lock == COMPRESSED){
 	*(p+8) = chC;
	*(p+9) = chC;
	}
 else if (aes4_lock == DOLBY_AC3){
 	*(p+8) = chD;
	*(p+9) = chD;
	}
 else if (aes4_lock == DOLBY_E){
 	*(p+8) = chE;
	*(p+9) = chE;
	}
 else{
 	*(p+8) = DASH;
	*(p+9) = DASH;
	}
 
 *(p+10) = SPACE;
 *(p+11) = SPACE;

 if (aes5_lock == PCM){
 	*(p+12) = chP;
	*(p+13) = chP;
	}
 else if (aes5_lock == COMPRESSED){
 	*(p+12) = chC;
	*(p+13) = chC;
	}
 else if (aes5_lock == DOLBY_AC3){
 	*(p+12) = chD;
	*(p+13) = chD;
	}
 else if (aes5_lock == DOLBY_E){
 	*(p+12) = chE;
	*(p+13) = chE;
	}
 else{
 	*(p+12) = DASH;
	*(p+13) = DASH;
	}
 
 if (aes6_lock == PCM){
 	*(p+14) = chP;
	*(p+15) = chP;
	}
 else if (aes6_lock == COMPRESSED){
 	*(p+14) = chC;
	*(p+15) = chC;
	}
 else if (aes6_lock == DOLBY_AC3){
 	*(p+14) = chD;
	*(p+15) = chD;
	}
 else if (aes6_lock == DOLBY_E){
 	*(p+14) = chE;
	*(p+15) = chE;
	}
 else{
 	*(p+14) = DASH;
	*(p+15) = DASH;
	}
 
 *(p+16) = SPACE;
 *(p+17) = SPACE;

 if (aes7_lock == PCM){
 	*(p+18) = chP;
	*(p+19) = chP;
	}
 else if (aes7_lock == COMPRESSED){
 	*(p+18) = chC;
	*(p+19) = chC;
	}
 else if (aes7_lock == DOLBY_AC3){
 	*(p+18) = chD;
	*(p+19) = chD;
	}
 else if (aes7_lock == DOLBY_E){
 	*(p+18) = chE;
	*(p+19) = chE;
	}
 else{
 	*(p+18) = DASH;
	*(p+19) = DASH;
	}
 
 if (aes8_lock == PCM){
 	*(p+20) = chP;
	*(p+21) = chP;
	}
 else if (aes8_lock == COMPRESSED){
 	*(p+20) = chC;
	*(p+21) = chC;
	}
 else if (aes8_lock == DOLBY_AC3){
 	*(p+20) = chD;
	*(p+21) = chD;
	}
 else if (aes8_lock == DOLBY_E){
 	*(p+20) = chE;
	*(p+21) = chE;
	}
 else{
 	*(p+20) = DASH;
	*(p+21) = DASH;
	}
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************/
#define P210_ENTRIES 25
void MESSAGE_CREATOR_PARAMETER_210(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "Configuration";
 
 int string_length_entries;
 __flash char *p_entries[P210_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "No Metadata";
 p_entries[1] = "5.1+2";
 p_entries[2] = "5.1+2x1";
 p_entries[3] = "4+4";
 p_entries[4] = "4+2x2";
 p_entries[5] = "4+2+2x1";
 p_entries[6] = "4+4x1";
 p_entries[7] = "4x2";
 p_entries[8] = "3x2+2x1";
 p_entries[9] = "2x2+4x1";
 p_entries[10] = "2+6x1";
 p_entries[11] = "8x1";
 p_entries[12] = "5.1";
 p_entries[13] = "4+2";
 p_entries[14] = "4+2x1";
 p_entries[15] = "3x2";
 p_entries[16] = "2x2+2x1";
 p_entries[17] = "2+4x1";
 p_entries[18] = "6x1";
 p_entries[19] = "4";
 p_entries[20] = "2+2";
 p_entries[21] = "2+2x1";
 p_entries[22] = "4x1";
 p_entries[23] = "7.1";
 p_entries[24] = "7.1 Screen";
 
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
#define P214_ENTRIES 17
void MESSAGE_CREATOR_PARAMETER_214(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "Frame Rate";
 
 int string_length_entries;
 __flash char *p_entries[P214_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "Reserved";
 p_entries[2] = "23.98 Hz";
 p_entries[3] = "24 Hz";
 p_entries[4] = "25 Hz";
 p_entries[5] = "29.97 Hz";
 p_entries[6] = "30 Hz";
 p_entries[7] = "Reserved";
 p_entries[8] = "Reserved";
 p_entries[9] = "Reserved";
 p_entries[10] = "Reserved";
 p_entries[11] = "Reserved";
 p_entries[12] = "Reserved";
 p_entries[13] = "Reserved";
 p_entries[14] = "Reserved";
 p_entries[15] = "Reserved";
 p_entries[16] = "Reserved";
 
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
 __flash char *p = "Revision id";
 
 int string_length_entries[P215_ENTRIES];
 int value[P215_ENTRIES];
 __flash char *p_entries[P215_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
 __flash char *p = "Originator id";
 
 int string_length_entries[P216_ENTRIES];
 int value[P216_ENTRIES];
 __flash char *p_entries[P216_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
 __flash char *p = "Raw Data";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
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
/******************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Dolby AC-3";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Dolby AC-3";
 
 string_length = cstrlen(p);
 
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
/******************************************************************************/
#define P53_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_53(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Dolby E";
 
 string_length = cstrlen(p);
 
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
/**************************************************************************/
#define P54_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_54(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "PGM 1";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "PGM 2";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Dolby E";
 
 string_length = cstrlen(p);
 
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
void MESSAGE_CREATOR_PARAMETER_57(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Dolby E";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
//#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_57_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p1 = "Inputs";
 __flash char *p2 = "Outputs";
 __flash char *p3 = "Settings";
 __flash char *p;
 
 if (OID2 == 5)
 	p=p1;
 else if (OID2 == 6)
 	p=p2;
 else
 	p=p3;
	
 string_length = cstrlen(p);
 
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

#ifdef METADATA_DETECTION

/*********************************************************************************/
#define P61_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = " ";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 __flash char *p_entries[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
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
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 //*(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = max_programs;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  string_length_entries = cstrlen(p_entries[j]);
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
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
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
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
   	   WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/**************************************************************************************************/
#define P62_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "ac3_acmod";
 
 __flash char *p_entries[P62_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "";
 p_entries[1] = "Reserved";
 p_entries[2] = "1/0";
 p_entries[3] = "2/0";
 p_entries[4] = "3/0";
 p_entries[5] = "2/1";
 p_entries[6] = "3/1";
 p_entries[7] = "2/2";
 p_entries[8] = "3/2";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "PGM 1";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = acmod[0];
 value[1] = acmod[1];
 value[2] = acmod[2];
 value[3] = acmod[3];
 value[4] = acmod[4];
 value[5] = acmod[5];
 value[6] = acmod[6];
 value[7] = acmod[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/*******************************************************************************/
#define P63_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "ac3_LFEon";
 
 int string_length_entries;
 __flash char *p_entries[P63_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "";
 p_entries[1] = "OFF";
 p_entries[2] = "ON";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = lfeon[0];
 value[1] = lfeon[1];
 value[2] = lfeon[2];
 value[3] = lfeon[3];
 value[4] = lfeon[4];
 value[5] = lfeon[5];
 value[6] = lfeon[6];
 value[7] = lfeon[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/*******************************************************************************/
#define P64_ENTRIES 22
void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "ac3_datarate (kbps)";
 
 int string_length_entries;
 __flash char *p_entries[P64_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "";
 p_entries[1] = "32";
 p_entries[2] = "40";
 p_entries[3] = "48";
 p_entries[4] = "56";
 p_entries[5] = "64";
 p_entries[6] = "80";
 p_entries[7] = "96";
 p_entries[8] = "112";
 p_entries[9] = "128";
 p_entries[10] = "160";
 p_entries[11] = "192";
 p_entries[12] = "224";
 p_entries[13] = "256";
 p_entries[14] = "320";
 p_entries[15] = "384";
 p_entries[16] = "448";
 p_entries[17] = "512";
 p_entries[18] = "576";
 p_entries[19] = "640";
 p_entries[20] = "Reserved";
 p_entries[21] = "Not Specified";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = datarate[0];
 value[1] = datarate[1];
 value[2] = datarate[2];
 value[3] = datarate[3];
 value[4] = datarate[4];
 value[5] = datarate[5];
 value[6] = datarate[6];
 value[7] = datarate[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/******************************************************************************/							
#define P65_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "ac3_center_mixlevel (dB)";
 
 int string_length_entries;
 __flash char *p_entries[P65_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "-3.0";
 p_entries[2] = "-4.5";
 p_entries[3] = "-6.0";
 p_entries[4] = "Reserved";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = clev[0];
 value[1] = clev[1];
 value[2] = clev[2];
 value[3] = clev[3];
 value[4] = clev[4];
 value[5] = clev[5];
 value[6] = clev[6];
 value[7] = clev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/********************************************************************************/							
#define P66_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "ac3_surround mixlevel (dB)";
 
 int string_length_entries;
 __flash char *p_entries[P66_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "-3.0";
 p_entries[2] = "-6.0";
 p_entries[3] = "0.0";
 p_entries[4] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = slev[0];
 value[1] = slev[1];
 value[2] = slev[2];
 value[3] = slev[3];
 value[4] = slev[4];
 value[5] = slev[5];
 value[6] = slev[6];
 value[7] = slev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/*******************************************************************************/						
#define P67_ENTRIES 32
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "ac3_dialnorm (dB)";
 
 int string_length_entries;
 __flash char *p_entries[P67_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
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
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = dialnorm[0];
 value[1] = dialnorm[1];
 value[2] = dialnorm[2];
 value[3] = dialnorm[3];
 value[4] = dialnorm[4];
 value[5] = dialnorm[5];
 value[6] = dialnorm[6];
 value[7] = dialnorm[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
   
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/**********************************************************************************/
#define P611_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Extended Bitstream";
 
 int string_length_entries;
 __flash char *p_entries[P611_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "OFF";
 p_entries[2] = "ON";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = xbsi1e[0];
 value[1] = xbsi1e[1];
 value[2] = xbsi1e[2];
 value[3] = xbsi1e[3];
 value[4] = xbsi1e[4];
 value[5] = xbsi1e[5];
 value[6] = xbsi1e[6];
 value[7] = xbsi1e[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
 }
							
/******************************************************************************/
#define P612_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Preferred Downmix";
 
 int string_length_entries;
 __flash char *p_entries[P612_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "Not Indicated";
 p_entries[2] = "Lt/Rt";
 p_entries[3] = "Lo/Ro";
 p_entries[4] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
 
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
unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = dmixmod[0];
 value[1] = dmixmod[1];
 value[2] = dmixmod[2];
 value[3] = dmixmod[3];
 value[4] = dmixmod[4];
 value[5] = dmixmod[5];
 value[6] = dmixmod[6];
 value[7] = dmixmod[7];
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

							
/******************************************************************************/
#define P615_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Line";
 
 int string_length_entries[P615_ENTRIES];
 int value[P615_ENTRIES];
 __flash char *p_entries[P615_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
#define P618_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Lt/Rt Center Downmix Level (dB)";
 
 __flash char *p_entries[P618_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = ltrt_clev[0];
 value[1] = ltrt_clev[1];
 value[2] = ltrt_clev[2];
 value[3] = ltrt_clev[3];
 value[4] = ltrt_clev[4];
 value[5] = ltrt_clev[5];
 value[6] = ltrt_clev[6];
 value[7] = ltrt_clev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/******************************************************************************/					
#define P619_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Lt/Rt Surround Downmix Level (dB)";
 
 __flash char *p_entries[P619_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = ltrt_slev[0];
 value[1] = ltrt_slev[1];
 value[2] = ltrt_slev[2];
 value[3] = ltrt_slev[3];
 value[4] = ltrt_slev[4];
 value[5] = ltrt_slev[5];
 value[6] = ltrt_slev[6];
 value[7] = ltrt_slev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
			
/******************************************************************************/						
#define P61A_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Lo/Ro Center Downmix Level (dB)";
 
 __flash char *p_entries[P61A_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = loro_clev[0];
 value[1] = loro_clev[1];
 value[2] = loro_clev[2];
 value[3] = loro_clev[3];
 value[4] = loro_clev[4];
 value[5] = loro_clev[5];
 value[6] = loro_clev[6];
 value[7] = loro_clev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
				
/******************************************************************************/						
#define P61B_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Lo/Ro Surround Downmix Level (dB)";
 
 __flash char *p_entries[P61B_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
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
 	  string_length_entries = cstrlen(p_entries[j]);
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
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 value[0] = loro_slev[0];
 value[1] = loro_slev[1];
 value[2] = loro_slev[2];
 value[3] = loro_slev[3];
 value[4] = loro_slev[4];
 value[5] = loro_slev[5];
 value[6] = loro_slev[6];
 value[7] = loro_slev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = max_programs;
 
 offset = 3;
 running_total = 1;
 i = 0;
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
 
}
#endif				
/******************************************************************************/					
void MESSAGE_CREATOR_MENU_NAME1(void)
{
 int string_length, i = 0;
 __flash char *p = "Card Info";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Card Status";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x01;
 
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
const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
void MESSAGE_CREATOR_MENU_NAME3(void)
{
 int string_length, i = 0;
 __flash char *p = "Card Settings";
 
 string_length = cstrlen(p);
 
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
void MESSAGE_CREATOR_MENU_NAME4(void)
{
 int string_length, i = 0;
 __flash char *p = "Audio Processing";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x03;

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
 __flash char *p = "Status";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Control";
 
 string_length = cstrlen(p);
 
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
 __flash char *p = "Raw Data 1";
 
 int string_length_entries[P41_ENTRIES];
 int value[P41_ENTRIES];
 __flash char *p_entries[P41_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
 __flash char *p = "Raw Data 2";
 
 int string_length_entries[P42_ENTRIES];
 int value[P42_ENTRIES];
 __flash char *p_entries[P42_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
 __flash char *p = "Raw Data 3";
 
 int string_length_entries[P43_ENTRIES];
 int value[P43_ENTRIES];
 __flash char *p_entries[P43_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
 __flash char *p = "Volume";
 
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
 __flash char *p = "AES Volume";
 
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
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
#define P73_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_73(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dialnorm";
 
 __flash char *p_entries[P73_ENTRIES];
 int string_length_entries;
 int value[P73_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "Disabled";
 value[1] = 0;
 p_entries[0] = "Enabled";
 value[0] = 1;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P73_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P73_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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
#define P74_ENTRIES	5
void MESSAGE_CREATOR_PARAMETER_74(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dolby Decoding";
 
 __flash char *p_entries[P74_ENTRIES];
 int string_length_entries;
 int value[P74_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[4] = "Error";
 value[4] = 0x0002;
 
 p_entries[0] = "PCM";
 value[0] = 0x0100;
 
 p_entries[1] = "Dolby-AC3";
 value[1] = 0x0200;
 
 p_entries[2] = "Dolby-E";
 value[2] = 0x0300;
 
 p_entries[3] = "Compressed";
 value[3] = 0x0400;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P74_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P74_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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
#define P92_ENTRIES	4
void MESSAGE_CREATOR_PARAMETER_92(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dolby Decoder Selector";
 
 __flash char *p_entries[P92_ENTRIES];
 int string_length_entries;
 int value[P92_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "AES 1";
 value[0] = 3;
 
 p_entries[1] = "AES 2";
 value[1] = 2;
 
 p_entries[2] = "AES 3";
 value[2] = 1;
 
 p_entries[3] = "AES 4";
 value[3] = 0;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_VERTICAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P92_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P92_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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
/******************************************************************************
#define P74_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_74(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "PCM Delay";
 
 __flash char *p_entries[P74_ENTRIES];
 int string_length_entries;
 int value[P74_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "Off";
 value[1] = 0;
 
 p_entries[0] = "On (1 Frame)";
 value[0] = 1;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P74_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P74_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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
/*****************************************************************************
#define P75_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "AES 1";
 
 int string_length_entries;
 __flash char *p_entries[P75_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "N/A";
 p_entries[1] = "PCM";
 p_entries[2] = "L/R";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P75_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P75_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
/******************************************************************************
#define P75_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p1 = "AES 1";
 __flash char *p2 = "AES 2";
 __flash char *p;
 
 int string_length_entries[P75_ENTRIES];
 int value[P75_ENTRIES];
 __flash char *p_entries[P75_ENTRIES];
 
 if (OID2 == 5)
 	p = p1;
 else
    p = p2;
	
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0002;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0100;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0200;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0300;
 string_length_entries[3] = cstrlen(p_entries[3]);

 p_entries[4] = "Locked-Unknown Compression";
 value[4] = 0x0400;
 string_length_entries[4] = cstrlen(p_entries[4]);
 
 p_entries[5] = "Locked-PCM (SRC Enabled)";
 value[5] = 0x0500;
 string_length_entries[5] = cstrlen(p_entries[5]);
 
 p_entries[6] = "Locked-Dolby E (SRC Enabled)";
 value[6] = 0x0600;
 string_length_entries[6] = cstrlen(p_entries[6]);
 
 p_entries[7] = "Locked-Dolby AC3 (SRC Enabled)";
 value[7] = 0x0700;
 string_length_entries[7] = cstrlen(p_entries[7]);

 p_entries[8] = "Locked-Unknown Compression (SRC Enabled)";
 value[8] = 0x0800;
 string_length_entries[8] = cstrlen(p_entries[8]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P75_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P75_ENTRIES){
 	  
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
/******************************************************************************/
#define P75_ENTRIES	5
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Audio Groups Enabled";
 
 __flash char *p_entries[P75_ENTRIES];
 int string_length_entries;
 int value[P75_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "1";
 value[0] = 0;
 
 p_entries[1] = "2";
 value[1] = 1;
 
 p_entries[2] = "3";
 value[2] = 2;
 
 p_entries[3] = "4";
 value[3] = 3;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P74_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P74_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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
#define P91_ENTRIES	4
void MESSAGE_CREATOR_PARAMETER_91(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Audio Groups Enabled";
 
 __flash char *p_entries[P91_ENTRIES];
 int string_length_entries;
 int value[P91_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "1";
 value[0] = 0;
 
 p_entries[1] = "2";
 value[1] = 1;
 
 p_entries[2] = "3";
 value[2] = 2;
 
 p_entries[3] = "4";
 value[3] = 3;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P91_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P91_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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

/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_75_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "PCM <#00FF00>";
 __flash char *p3 = "L/R <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 5;
 
 if (dolby_card_active == 1){
 	p = p2;
	}
 else if (dolby_card_active == 2){
 	p = p3;
	}
 else{
 	p = p1;
	}
 
 string_length = cstrlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************
#define P76_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "AES 2";
 
 int string_length_entries;
 __flash char *p_entries[P76_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "N/A";
 p_entries[1] = "Mute";
 p_entries[2] = "C/LFE";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P76_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P76_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
#define P76_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 2";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_76_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Mute <#FFFF00>";
 __flash char *p3 = "C/LFE <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 6;
 
 if (dolby_card_active == 1){
 	p = p2;
	}
 else if (dolby_card_active == 2){
 	p = p3;
	}
 else{
 	p = p1;
	}
 
 string_length = cstrlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}

/*****************************************************************************
#define P77_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "AES 3";
 
 int string_length_entries;
 __flash char *p_entries[P77_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "N/A";
 p_entries[1] = "Mute";
 p_entries[2] = "Ls/Rs";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P77_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P77_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
#define P77_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 3";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_77_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Mute <#FFFF00>";
 __flash char *p3 = "Ls/Rs <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 7;
 
 if (dolby_card_active == 1){
 	p = p2;
	}
 else if (dolby_card_active == 2){
 	p = p3;
	}
 else{
 	p = p1;
	}
 
 string_length = cstrlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}

/*****************************************************************************/
#define P7F_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7F(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "Metadata Processing (GPI1)";
 
 int string_length_entries;
 __flash char *p_entries[P7F_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "Disabled";
 p_entries[0] = "Enabled";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 15;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P7F_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P7F_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
/*****************************************************************************/
#define P710_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_710(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "PGM Override (GPI2)";
 
 int string_length_entries;
 __flash char *p_entries[P7F_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Disabled";
 p_entries[1] = "Enabled";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 16;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P710_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P710_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
#define P78_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_78(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 4";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_78_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "PCM <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 8;
 
 if (dolby_card_active == 1){
 	p = p2;
	}
 else if (dolby_card_active == 2){
 	p = p2;
	}
 else{
 	p = p1;
	}
 
 string_length = cstrlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7C(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Status";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0C;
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

/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Outputs";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0C;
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
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7A(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0A;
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

/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7A_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Settings";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0A;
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
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7B(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0B;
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

/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Inputs";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0B;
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
/*****************************************************************************/
#define P31_ENTRIES 1
void MESSAGE_CREATOR_PARAMETER_31(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Settings";
 
 int string_length_entries;
 __flash char *p_entries[P31_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Save";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_BUTTON_PROMPT;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P31_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P31_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
/*****************************************************************************/
#define P32_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_32(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p1 = "External AES1 SRC Bypass";
 __flash char *p2 = "External AES2 SRC Bypass";
 __flash char *p;
 
 int string_length_entries;
 __flash char *p_entries[P32_ENTRIES];
 
 if (OID2 == 2)
 	p = p1;
 else
 	p = p2;
	
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Disabled";
 p_entries[1] = "Enabled";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P32_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P32_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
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
/****************************************************************************
void SAVE_INFORMATION_EEPROM(void)
{
	
 eepromWriteByte(10, 0xAA);
 
 WDR();
//#ifdef M6205CE 
 eepromWriteByte(13, pcm_delay);      
 
 WDR();
 
 eepromWriteByte(14, dialnorm_settings);  
 
 WDR();
//#endif 
 }
/*************************************************************************
void RESTORE_INFORMATION_EEPROM(void)
{
 if (eepromReadByte(10) == 0xAA){
 	
	WDR();
//#ifdef M6205CE	
	pcm_delay =	eepromReadByte(13);
 	dialnorm_settings = eepromReadByte(14);
//#endif	
    WDR();
	}

}
/*************************************************************************/
#define P89_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_89(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 1";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_89_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "LtRt Downmix <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 9;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else
 	p = p2;
  
 string_length = cstrlen(p);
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
#define P8A_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_8A(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 2";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_8A_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 2 - AES4 <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 10;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else 
 	p = p2;
 
  
 string_length = cstrlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
				
						