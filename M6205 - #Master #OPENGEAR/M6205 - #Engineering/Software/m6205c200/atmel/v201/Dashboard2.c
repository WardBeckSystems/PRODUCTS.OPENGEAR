// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard1.h"

unsigned char msg71Sent = 0;//Ali-Add
unsigned char myTestVar = 0; //Ali-Add


unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char no_more_programs = NO;
unsigned char datarate_count = 0;
unsigned char program_count = 0;
unsigned char sdi_change = 0;
unsigned char volume_status_change = NO;
unsigned char volume_status_change1 = NO;
unsigned char volume_status_change2 = NO;
unsigned char OID_check1, OID_check0;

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
void MESSAGE_CREATOR_MENU_NAME5(void);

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
void MESSAGE_CREATOR_PARAMETER_53_RESPONSE(void);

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
void MESSAGE_CREATOR_PARAMETER_7D(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7A_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_78_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_77_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_76_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_75_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7F(void);
void MESSAGE_CREATOR_PARAMETER_2D_RESPONSE(void);
unsigned int MESSAGE_CREATOR_PARAMETER_72_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_71_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_73_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
//Ali-Add Start
void MESSAGE_CREATOR_PARAMETER_73_RESPONSE_SET(unsigned char val1, unsigned char val2, unsigned char val3);
//Ali-Add End
void MESSAGE_CREATOR_PARAMETER_8F(unsigned char OID1, unsigned char OID2);

void CHECK_METADATA_PARAMETERS_CHANGED(void);


unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
unsigned char volume_upper[3] , volume_lower[3];
unsigned char pvolume_upper[3], pvolume_lower[3];
unsigned char aes_volume_upper, aes_volume_lower;
unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
unsigned char dialnorm_settings, pdialnorm_settings = 0xFF, dialnorm_change, pcm_delay, ppcm_delay = 0xFF;
unsigned char unity_gain[3] = {YES, YES, YES}, punity_gain[3], unity_gain_all=YES;
unsigned char dolby_card_active, pdolby_card_active, dolby_card_active2_change, dolby_card_active3_change, dolby_card_active4_change;
unsigned char save_settings = NO;
unsigned char raw_dolby_card_active;
unsigned char hd_audio_clock, phd_audio_clock;

// VANC LINE NUMBER
unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;

unsigned char max_programs = 4;
							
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
		
#ifdef M6205C
/* Ali-Rem Start
const char Menu0OID_Message[] = {0x00, 0x01, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 18,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
														5,2, 6,1, 6,2, 6,3,  6,5, 6, 6, 6, 7, 6, 0x11, 6,0x12, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
	  	   					  		   		 	   	    
	  	   					  		   		 	       5,3, 
													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 
	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07, 6,4,}; 
const char Menu4OID_Message[] = {0x00, 0x01, 0x03, 5, 5,3, 7,2, 7,1, 7,3, 8,0x0f};
Ali-Rem End */
const char Menu5OID_Message[] = {0x00, 0x01, 0x04, 3, 7, 0x0d, 8,0X0D,9,0X0D};
/* Ali-Rem Start
//const char Menu1OID_Message[] = {0x00, 0x01, 0x01, 6, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x05, 0x07, 0x02, 0x0D, 0x02, 0x0E, 0x02, 0x02 0x02, 0x03};
const char Menu1OID_Message[] = {0x00, 0x01, 0x01, 7, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x05, 0x07, 0x02, 0x0D, 0x02, 0x0E, 0x07, 0x0f};
 Ali-Rem End*/
#endif
/* Ali-Rem Start
#ifdef M6205C
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 37, 
	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 	  	   	   //5
							
							0x05, 0x01, 5, 2, 5,3, 5,4 , 5,5, 5,6, 5,7,  //12 
							
							0x02, 0x14, 2,    0x10,	0x02, 0x04,    //15
							
							0x02, 0x0D,	0x02, 0x0F,		   //+3
							7, 0x0f,
							
							
							6, 1,    6, 2,    6, 3,      
							6, 5,  6, 4,
							6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
							6, 0x12, 6,7, 6,6 ,     	  	   //+12 
							
							7,2, 7, 0x0d,7,3,7,1,     // +4
							8,0X0D, 9,0X0D, 8, 0x0f,
							
							3,1,6, 6,
							
							0x02, 0x02, 0x02, 0x03, 
													   //+2
							
							6, 0x11, 6, 7,	
							
							

							};
#endif
//Ali-Rem End */

//Ali-Add Start

const char ParamOIDS_Message[] = 
{
   0x00, 0x00, 0x00, 33, 
   0x01, 0x05,	 //Product 
   0x01, 0x02,	 //Supplier
   0x01, 0x0B,	 //Software Rev
   0x01, 0x07,   //name
   0x01, 0x04,	 //website 	  	 
   0x02, 0x04,   //SDI Status 
   0x02, 0x0D,	 //Audio Metadata (VANC) (input signal)
   0x02, 0x0F,	 //Embedded Audio (input signal)	  
   0x02, 0x10,	 //Configuration (meta data - dolby E)
   0x02, 0x14,   //Frame Rate (meta data - dolby E)
   0x05, 0x02,   //Dolby AC-3 header
   0x05, 0x03,   //Gain Processing header
   0x05, 0x06,   //Dolby E header
   0x05, 0x07,   //Line
   0x06, 0x00,   //Array header Horizontal (meta data - ac3 - pgm)
   0x06, 0x02,   //ac3_acmod (meta data - ac3)
   0x06, 0x03,   //ac3_lfeon (meta data - ac3)   
   0x06, 0x05,   //ac3_center_mixlevel (meta data - ac3)
   0x06, 0x06,   //ac3_surround_mixlevel (meta data - ac3)
   0x06, 0x07,   //ac3_dialnorm (meta data -ac3)
   0x06, 0x12,   //preferred downmix (meta data - ac3)
   0x06, 0x18,   //Lt/Rt Center Downmix Level (meta data - ac3)
   0x06, 0x19,   //Lt/Rt Surround Downmix Level (meta data - ac3)
   0x06, 0x1A,   //Lo/Ro Center Downmix Level (meta data - ac3)
   0x06, 0x1B,   //Lo/Ro Surround Downmix Level (meta data - ac3)
   0x07, 0x01,   //gain
   0x07, 0x02,   //Array header horizontal (program - dv - mix down)
   0x07, 0x03,   //unity button
   0x07, 0x0D,   //alarm for gain processing (which menu?)
   0x07, 0x0F,   //manual dv (GPI1) (input signal)
   0x08, 0X0D,   //alarm for gain processing (which menu?)
   0x08, 0x0F,   //unity all button
   0x09, 0X0D,   //alarm for gain processing (which menu?)
};

const char Menu0OID_Message[] = //Card info Menu
{
   0x00, 0x01, 0x00, 5, 
   0x01, 0x05, //Product
//   0x01, 0x06, //name
   0x01, 0x07, //name
   0x01, 0x02, //supplier
   0x01, 0x0B, //software rev
   0x01, 0x04, //website
};

const char Menu1OID_Message[] = //Input Signal Menu 
{
   0x00, 0x01, 0x01, 5, 
   0x02, 0x04,  //sdi status
   0x02, 0x0F,  //embedded audio 
   0x05, 0x07,  //line
   0x02, 0x0D,  //audio meta data vanc
   0x07, 0x0F,  //manual dv (GPI1) (input signal)
};

const char Menu2OID_Message[] = //Metadata Menu
{
   0x00, 0x01, 0x02, 15,  
   0x05, 0x06,   //Dolby E header
   0x02, 0x10,	 //Configuration
   0x02, 0x14,   //Frame Rate 
   0x05, 0x02,   //Dolby AC-3 header
//   0x06, 0x01,   //Array Header Horizontal(PGM)   
   0x06, 0x00,   //Array Header Horizontal(PGM)   
   0x06, 0x02,   //ac3_acmod 
   0x06, 0x03,   //ac3_lfeon 
   0x06, 0x05,   //ac3_center_mixlevel 
   0x06, 0x06,   //ac3_surround_mixlevel 
   0x06, 0x07,   //ac3_dialnorm 
   0x06, 0x12,   //preferred downmix
   0x06, 0x18,   //Lt/Rt Center Downmix Level 
   0x06, 0x19,   //Lt/Rt Surround Downmix Level 
   0x06, 0x1A,   //Lo/Ro Center Downmix Level 
   0x06, 0x1B,   //Lo/Ro Surround Downmix Level
}; 

const char Menu4OID_Message[] = 
{
   0x00, 0x01, 0x03, 5, 
   0x05, 0x03,   //Gain Processing header
   0x07, 0x02,   //Array header horizontal (program - dv - mix down)
   0x07, 0x01,   //gain
   0x07, 0x03,   //unity button
   0x08, 0x0F,   //unity all button
};
//Ali-Add End
const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};


const char Response52_Message[] = {0x00, 0x05, 0x02, 11, chD, cho, chl, chb, chy, SPACE, chA, chC, DASH, NO3, NULL,};


const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};

const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};


const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};


const char Response56_Message[] = {0x00, 0x05, 0x06, 7, chD, cho, chl, chb, chy, SPACE, chE, NULL};


const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, Menu5OID, Menu6OID, MenuSet, MenuSet1, MenuSet2;
//MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;

//MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
//MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
/*#ifdef RAW_DATA
MultiFrameMessage MenuName5, Menu6OID,;
#endif
*/
MultiFrameMessage Current_Message_Parameter;
MultiFrameMessage Response51, Response52, Response53, Response54, Response55, Response56, Response57;
MultiFrameMessage Receive71, Receive73, Response71, Response73;

char Receive71_Message[10], Receive73_Message[10], Response71_Message[10], Response73_Message[10];								
//Ali-Add Start
void SAVE_DATA(unsigned char address1, unsigned char data1)
{
 while (EEPROMwrite(address1, data1))
	WDR();
}
//Ali-Add End
/******************************************************************/
void PARAMETER_UPDATE(void)
{
   unsigned char n;
 
   if (parameter_change == NO)
   {
      if (parameter_change == NO)
	  {
	     n = 0;
   	     while (n < max_programs)
		 {
 	   	    WDR();
 	
       		if ((acmod[n] != pacmod[n]) && (parameter_change != YES))
			{
	 	  	   parameter_refresh = ACMOD;
		  	   parameter_change = YES;
		  	   pacmod[n] = acmod[n];
		  	}
	        n++;
	   	 }
	  }
	  if (parameter_change == NO)
	  {
	     n = 0;
   	     while (n < max_programs)
		 {
 	        WDR();
 	  
	        if ((lfeon[n] != plfeon[n]) && (parameter_change != YES))
			{
	 	       parameter_refresh = LFEON;
		       parameter_change = YES;
		       plfeon[n] = lfeon[n];
		    }
		    n++;
	     }
	  }
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 	    WDR();
 	
	 		if ((clev[n] != pclev[n]) && (parameter_change != YES))
			{
	 		   parameter_refresh = CLEV;
			   parameter_change = YES;
			   pclev[n] = clev[n];
			}
			n++;
	     }
      }
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < MAX_PROGRAMS)
		 {
 	        WDR();
 	
	 		if ((slev[n] != pslev[n]) && (parameter_change != YES))
			{
	 		   parameter_refresh = SLEV;
			   parameter_change = YES;
			   pslev[n] = slev[n];
			}
			n++;
	     }
      }
		
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 	    WDR();
 	
	 		if ((dialnorm[n] != pdialnorm[n]) && (parameter_change != YES))
			{
	 	   	   parameter_refresh = DIALNORM;
		   	   parameter_change = YES;
		   	   pdialnorm[n] = dialnorm[n];
		   	}
		    n++;
	     }
      }
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 	    WDR();
 	
	 		if ((xbsi1e[n] != pxbsi1e[n]) && (parameter_change != YES))
			{
	 		   parameter_refresh = EXTENDED_BIT;
			   parameter_change = YES;
			   pxbsi1e[n] = xbsi1e[n];
			}
			n++;
	     }
	  }
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 		WDR();
 	
	 		if ((dmixmod[n] != pdmixmod[n]) && (parameter_change != YES))
			{
	 	   	   parameter_refresh = PREFERRED_DOWN;
		   	   parameter_change = YES;
		   	   pdmixmod[n] = dmixmod[n];
		   	}
		    n++;
	     }
      }
		
	 
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 	    WDR();
 	 		if ((ltrt_clev[n] != pltrt_clev[n]) && (parameter_change != YES))
			{
	 		   parameter_refresh = LTRT_CLEV;
			   parameter_change = YES;
			   pltrt_clev[n] = ltrt_clev[n];
			}
			n++;
	     }
	  }
		
	 
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 		WDR();
 	
	 		if ((ltrt_slev[n] != pltrt_slev[n]) && (parameter_change != YES))
			{
	 	   	   parameter_refresh = LTRT_SLEV;
		   	   parameter_change = YES;
		   	   pltrt_slev[n] = ltrt_slev[n];
		   	}
		    n++;
	     }
      }
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 	    WDR();
 	
	 		if ((loro_clev[n] != ploro_clev[n]) && (parameter_change != YES))
			{
	 		   parameter_refresh = LORO_CLEV;
			   parameter_change = YES;
			   ploro_clev[n] = loro_clev[n];
			}
			n++;
	     }
	  }
		
	  if (parameter_change == NO)
	  {
	     n = 0;
   	 	 while (n < max_programs)
		 {
 	 	    WDR();
 	
	 		if ((ploro_slev[n] != loro_slev[n]) && (parameter_change != YES))
			{
	 		   parameter_refresh = LORO_SLEV;
			   parameter_change = YES;
			   ploro_slev[n] = loro_slev[n];
			}
			n++;
	     }
	  }
              
/*    if ((aes_lock1 != paes_lock1) && (parameter_change != YES)){
 	   parameter_refresh = AES_LOCK1;
	   parameter_change = YES;
	   paes_lock1 = aes_lock1;
	   }
 	else if ((aes_lock2 != paes_lock2) && (parameter_change != YES)){
 	   parameter_refresh = AES_LOCK2;
	   parameter_change = YES;
	   paes_lock2 = aes_lock2;
	   }
    else */
      if (((paes1_lock != aes1_lock) || (paes2_lock != aes2_lock) || (paes3_lock != aes3_lock) || (paes4_lock != aes4_lock) || (paes5_lock != aes5_lock) || (paes6_lock != aes6_lock) || (paes7_lock != aes7_lock) || (paes8_lock != aes8_lock)) && (parameter_change != YES))
	  {
	     parameter_refresh = EMBEDDED_AUDIO;
	     parameter_change = YES;
	     paes1_lock = aes1_lock;
	     paes2_lock = aes2_lock;
	     paes3_lock = aes3_lock;
	     paes4_lock = aes4_lock;
	     paes5_lock = aes5_lock;
	     paes6_lock = aes6_lock;
	     paes7_lock = aes7_lock;
	     paes8_lock = aes8_lock;
	  } 

	  else if (((psd != sd) || (phd != hd) || (plock525 != lock525) || (plock625 != lock625) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)) && (parameter_change != YES))
	  {
	     parameter_refresh = SDI_FORMAT;
	     parameter_change = YES;
	   
	     if ((sdi_format != NO_LOCK) && (sdi_no_lock_occurred))
		 {
	   	    sdi_change = YES;
		    sdi_no_lock_occurred = NO;
		 }
		  
	   //sdi_no_lock_occurred = NO;
	     psd = sd;
	     phd = hd;
	     pframe_rate_50 = frame_rate_50;
	     pframe_rate_60 = frame_rate_60;
	     plock1080 = lock1080;
	     plock720 = lock720;
	     plock60_5994 = lock60_5994;
	     plock625 = lock625;
	     plock525 = lock525;
	  } 
	  else if (((pline_number_LSB != line_number_LSB) || (pline_number_MSB != line_number_MSB) || (pvanc_detected != vanc_detected)) && (parameter_change != YES))
	  {
	     parameter_refresh = VANC_DETECTION;
	     parameter_change = YES;
	     pline_number_LSB = line_number_LSB;
	     pvanc_detected = vanc_detected;
	     pline_number_MSB = line_number_MSB;
	  } 
	  else if ((dolbye_config != pdolbye_config) && (parameter_change != YES))
	  {
 	     parameter_refresh = DOLBYE_CONFIG;
	     parameter_change = YES;
	     pdolbye_config = dolbye_config;
	  }
 	  else if ((framerate != pframerate) && (parameter_change != YES))
	  {
 	     parameter_refresh = FRAMERATE;
	     parameter_change = YES;
	     pframerate = framerate;
	  } 
#ifdef GPI_ENABLED
      else if ((gpo1_active != pgpo1_active) && (parameter_change != YES))
	  {
 	     parameter_refresh = GPO1_STATE;
	     parameter_change = YES;
	     pgpo1_active = gpo1_active;
	  }
#endif	
/*    else if (((volume_upper[0] != pvolume_upper[0]) || (volume_lower[0] != pvolume_lower[0])) && (parameter_change != YES)){
 	   parameter_refresh = VOLUME;
	   parameter_change = YES;
	   pvolume_upper[0] = volume_upper[0];
	   pvolume_lower[0] = volume_lower[0];
	   volume_status_change = YES;
	   } 
    else if (((volume_upper[1] != pvolume_upper[1]) || (volume_lower[1] != pvolume_lower[1])) && (parameter_change != YES)){
 	   parameter_refresh = VOLUME1;
	   parameter_change = YES;
	   pvolume_upper[1] = volume_upper[1];
	   pvolume_lower[1] = volume_lower[1];
	   volume_status_change1 = YES;
	   } 
    else if (((volume_upper[2] != pvolume_upper[2]) || (volume_lower[2] != pvolume_lower[2])) && (parameter_change != YES)){
 	   parameter_refresh = VOLUME2;
	   parameter_change = YES;
	   pvolume_upper[2] = volume_upper[2];
	   pvolume_lower[2] = volume_lower[2];
	   volume_status_change2 = YES;
	   } */
	
      else if (
	             (
				    (volume_upper[0] != pvolume_upper[0]) || 
					(volume_lower[0] != pvolume_lower[0]) || 
				    (volume_upper[1] != pvolume_upper[1]) || 
					(volume_lower[1] != pvolume_lower[1]) || 
					(volume_upper[2] != pvolume_upper[2]) || 
					(volume_lower[2] != pvolume_lower[2])
			     ) && (parameter_change != YES)
		      )
      {
	     if (msg71Sent == 1)
		 {
		    pvolume_upper[0] = volume_upper[0];
	        pvolume_lower[0] = volume_lower[0];
	        pvolume_upper[2] = volume_upper[2];
	        pvolume_lower[2] = volume_lower[2];
	        pvolume_upper[1] = volume_upper[1];
	        pvolume_lower[1] = volume_lower[1];
	        volume_status_change = YES;
	        volume_status_change1 = YES;
	        volume_status_change2 = YES;
			msg71Sent = 0;
		 }
		 else
 	     {   
		    parameter_refresh = VOLUME;
	        parameter_change = YES;
//			myTestVar = 1;
		 } 	
	  }  
    
	  else if ((volume_status_change == YES) && (parameter_change != YES))
	  {
 	     parameter_refresh = VOLUME_STATUS;
	     volume_status_change = NO;
	     parameter_change = YES;
	  } 
      else if ((volume_status_change1 == YES) && (parameter_change != YES))
	  {
 	     parameter_refresh = VOLUME_STATUS1;
	     volume_status_change1 = NO;
	     parameter_change = YES;
	  } 
      else if ((volume_status_change2 == YES) && (parameter_change != YES))
	  {
 	     parameter_refresh = VOLUME_STATUS2;
	     volume_status_change2 = NO;
	     parameter_change = YES;
	  } 
    
      else if ((parameter_change == NO) && (parameter_tx_complete == YES))
	  {
	     parameter_refresh = PARAMETER_MAX;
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

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
  
   temp = sizeof(Menu5OID_Message);
   Menu5OID.length = temp;
   Menu5OID.CRC = getMessageCrc(Menu5OID_Message, Menu5OID.length, 0);

/*   temp = sizeof(Menu6OID_Message);
   Menu6OID.length = temp;
   Menu6OID.CRC = getMessageCrc(Menu6OID_Message, Menu6OID.length, 0);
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

   temp = sizeof(Response51_Message);
   Response51.length = temp;
   Response51.CRC = getMessageCrc(Response51_Message, Response51.length, 0);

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
   unsigned int temp, n=0;
 
   if (completed_CAN_tx == YES)
   {//if (allow_tx == NO){
	  if (myTestVar == 1)
	     NOP();
		 
      completed_CAN_tx = NO; //allow_tx = YES;
	  if ((frame_count == 0) && (start_parameter_dump == NO))
	  {
	     destination_address = CANADDR_TRAP;
		 flags = 3;
			
		 message_type_response = CANMSG_TRAP;
		 length = 1;
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
		  
		 timer_constant = TIMER_CONSTANT;
		  //start_parameter_dump = YES;
		  
		 CANTX(MOB_buffer_free);
	   	 time_elasped = 0;

		 if (myTestVar == 1)
		    NOP();
	  }
	  else if (frame_count == 0)
	  {
	   		//COM_ACTIVITY_LED_ON;
	     destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
		 flags = 3;

		 if (myTestVar == 1)
		    NOP();
			
 	     if ((parameter_refresh == SDI_FORMAT) || (parameter_refresh == HEARTBEAT))
		 { 
	        message_type_response = CANMSG_REPORT_PARAM;
	   		length = 6;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			WDR();
		 	if (sdi_format == SD_FORMAT)
			{  // SDI FORMAT
			   if (lock525)
			   {
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			      MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
		       }
			   else if (lock625)
			   {
		          MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			      MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
			   }
			   else
			   {
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			      MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
			   }  
		    }
			else if (sdi_format == HD_FORMAT)
			{  
			   if (lock1080)
			   {
			      if (frame_rate_50)
				  {
			   	     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
				  }
				  else if ((frame_rate_60) && (lock60_5994 == 0))
				  {
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
				  }
				  else if ((frame_rate_60) && (lock60_5994 == 1))
				  {
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
				  }
			   	  else
				  {
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
				  }
			   }
			   else if (lock720)
			   {
			      if ((frame_rate_60) && (lock60_5994 == 0))
				  {
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
				  }
				  else if ((frame_rate_60) && (lock60_5994 == 1))
				  {
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
				  }
			   	  else
				  {
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
				  }
			   }
			   else
			   {
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
			   }	
			}
			else
			{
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
			   
         else if (parameter_refresh == VANC_DETECTION)
		 { 
		    flags = 2;
			destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 2;
			MOb_buffer[mob_temp].buffer[2] = 0x0D;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_2D_RESPONSE();
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
	     }
	
		 else if (parameter_refresh == EMBEDDED_AUDIO)
		 { 
		    flags = 2;
			destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 2;
			MOb_buffer[mob_temp].buffer[2] = 0x0F;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	 	    if (flags == 1)
			   create_message = YES;
	     }
			
/*Ali-Rem start			else if (parameter_refresh == DATARATE){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 4;
			   MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   } //Ali-Rem End */
			
         else if (parameter_refresh == ACMOD)
		 { 
		    flags = 2;
			destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 2;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
			
	     }
			
		 else if (parameter_refresh == LFEON)
		 { 
		    flags = 2;
			destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 3;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
		 }
		 else if (parameter_refresh == CLEV)
		 { 
		    flags = 2;
			destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 5;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5,0);
		   	   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
 	     }
			
		 else if (parameter_refresh == SLEV)
		 { 
		    flags = 2;
			destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 6;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
	     }
		 else if (parameter_refresh == DIALNORM)
		 { 
		    flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 7;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
	   	       create_message = YES;
		 }
/* Ali-Rem Start			else if (parameter_refresh == EXTENDED_BIT){ 
			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 6;
			   MOb_buffer[mob_temp].buffer[2] = 0x11;
			   MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   
		 	   
							  
		 	   } //Ali-Rem End */
         else if (parameter_refresh == PREFERRED_DOWN)
		 { 
		    flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 0x12;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(6,0x12,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
         }
		 else if (parameter_refresh == LTRT_CLEV)
		 { 
		    flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 0x18;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
 	     }
			
		 else if (parameter_refresh == LTRT_SLEV)
		 { 
		    flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 0x19;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
         }
		 else if (parameter_refresh == LORO_CLEV)
		 { 
		    flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 0x1A;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
 	     }
			
		 else if (parameter_refresh == LORO_SLEV)
		 { 
		    flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 6;
			MOb_buffer[mob_temp].buffer[2] = 0x1B;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
 	        if (flags == 1)
			   create_message = YES;
         }
			
		 else if (parameter_refresh == DOLBYE_CONFIG)
		 { 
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
			
		 else if (parameter_refresh == FRAMERATE)
		 { 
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
		 else if (parameter_refresh == GPO1_STATE)
		 { 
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
			   
		 else if (parameter_refresh == VOLUME)
		 { 
/*			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 8;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 1;
			   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[5] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[6] = volume_upper[0];
			   MOb_buffer[MOB_buffer_free].buffer[7] = volume_lower[0]; 
			   */
            msg71Sent = 1; //Ali-Add
			flags = 2;
	   		destination_address = GEAR_CONTROLLER;
			message_type_response = BIT7 | CANMSG_GET_PARAM; 
			message_type = CANMSG_GET_PARAM;
			   
			mob_temp = NO_MOb_buffers-2;
			MOb_buffer[mob_temp].buffer[1] = 7;
			MOb_buffer[mob_temp].buffer[2] = 1;
			MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_71_RESPONSE(7,1,0);
			   create_message = NO;
			}
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	if (flags == 1)
			   create_message = YES;
	     }
/*			else if (parameter_refresh == VOLUME1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 8;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 1;
			   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[5] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[6] = volume_upper[1];
			   MOb_buffer[MOB_buffer_free].buffer[7] = volume_lower[1]; 
			   
/*			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 7;
			   MOb_buffer[mob_temp].buffer[2] = 1;
			   MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_71_RESPONSE(7,1,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	    
			   }
/* 			else if (parameter_refresh == VOLUME2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 8;
			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 7;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 1;
			   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 1;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[5] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[6] = volume_upper[2];
			   MOb_buffer[MOB_buffer_free].buffer[7] = volume_lower[2]; 
			   
/*			   flags = 2;
	   		   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 7;
			   MOb_buffer[mob_temp].buffer[2] = 1;
			   MOb_buffer[mob_temp].message_type = CANMSG_GET_PARAM;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_71_RESPONSE(7,1,0);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	    
			   }*/

         else if (parameter_refresh == VOLUME_STATUS)
		 { 
		    message_type_response = CANMSG_REPORT_PARAM;
	   		length = 6;
			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = 7; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x0d; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0;
			if (volume_lower[0] == 0)
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			else
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
	     }
		 else if (parameter_refresh == VOLUME_STATUS1)
		 { 
		    message_type_response = CANMSG_REPORT_PARAM;
	   		length = 6;
			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = 8; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x0d; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0;
			if (volume_lower[1] == 0)
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			else
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
		 }
		 else if (parameter_refresh == VOLUME_STATUS2)
		 { 
		    message_type_response = CANMSG_REPORT_PARAM;
	   		length = 6;
			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = 9; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x0d; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0;
			if (volume_lower[2] == 0)
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			else
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
         }
		 
		 timer_constant = TIMER_CONSTANT;
		 CANTX(MOB_buffer_free);
			
		 if (frame_count == 0)
		 {
			parameter_tx_complete = YES;
			parameter_change = NO;
		 }
			   
	   	 time_elasped = 0;
	   		
      }
	  else if (frame_count != 0)
	  {
	     DASHBOARD_RESPONSE_SETUP(mob_temp);
			
		 CANTX(MOB_buffer_free);
	   	 time_elasped = 0;
      }
   }
   else
   {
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
/* Ali-Rem start		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_22();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */ 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
 /* else */if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
		 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_215();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
///6		 
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_HEADER(6,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  } //Ali-Rem End */
//Ali-Add Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x0)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_HEADER(6,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
//Ali-Add End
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_DATARATE(6,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(6,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_71(8,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72(8,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_73(8,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_71(9,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72(9,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_73(9,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_74(7,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_75(7,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
		 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_76(7,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_77(7,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_78(7,8);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
		 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7C();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7D(7,0x0D);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7D(8,0x0D);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x0f)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_8F(8,0x0F);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7D(9,0x0D);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7A();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
		 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7B();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
		 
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
		
		 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 3) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_31(3,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
		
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
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_NAME();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
//Ali-Add Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_NAME();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
//Ali-Add End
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
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2E();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
		 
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_51();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  } //Ali-Rem End */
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_54();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
/*Ali-Rem Start  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_55();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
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
//Ali-Rem			 length = 1;
			 length = 3; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
			 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add
			 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
		 	 }
		 break;
	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
/* Ali-Rem Start		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			} //Ali-Rem End */
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x011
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
			} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			} //Ali-Rem End */
/* else */ if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){
/*		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = volume_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = volume_lower;  // NO LOCK*/
			
			if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_71_RESPONSE(7,1,0);
				 create_message = NO;
//			     msg71Sent = 1; //Ali-Add
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  if (flags == 1)
			  	 create_message = YES;
		 	
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72_RESPONSE(7,2,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3)){
/*		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = unity_gain;  // NO LOCK*/
			
			if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_73_RESPONSE(7,3,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
			
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = unity_gain_all;
			
			}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 2)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72_RESPONSE(8,2,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = unity_gain;  // NO LOCK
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
		 	MOb_buffer[MOB_buffer_free].buffer[4] = volume_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = volume_lower;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 2)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72_RESPONSE(9,2,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = unity_gain;  // NO LOCK
			}*/
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = pcm_delay;  // NO LOCK
			} //Ali-Rem End */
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
		
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_75_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End
  		
		
		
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
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_76_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
  		
		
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
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_77_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
  		
		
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
		
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_78_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
  		
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7C_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
  		
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7A_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
  		
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7B_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	} //Ali-Rem End */
  
  		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			if (volume_lower[0] == 0)
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			else
				MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			if (volume_lower[1] == 0)
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			else
				MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			if (volume_lower[2] == 0)
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			else
				MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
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
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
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
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
			   }
		 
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
			  
/*Ali-Rem Start	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
		 	mob_temp = MOB_index;
			} //Ali-Rem End */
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
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_53_RESPONSE();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
		 	mob_temp = MOB_index;
			} //Ali-Rem End */
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
		 	mob_temp = MOB_index;
			} //Ali-Rem End */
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
///6		
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
//Ali-Add Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x0)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,0,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
//Ali-Add End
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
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
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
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
/* ALi-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(6,0x15);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	} //Ali-Rem End */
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

/* Ali-Rem Start	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
			} //Ali-Rem End */
		 
/* Ali-Rem start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			} // Ali-Rem End */
		 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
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
			} //Ali-Rem End */
/* ALi-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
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
			} //Ali-Rem End */
	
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

/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_NAME_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  } //Ali-Rem End */
//Ali-Add Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_NAME_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
//Ali-Add End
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
//Ali-Rem			 length = 1;
			 length = 3;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
			 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add
			 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
			 
		 	 }
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //////////////////////////////////////////////////////////////////////////////////////////////////////////
         if (MOb_buffer[MOB_index].flags == 0x02)
         {
		    if ((MOb_buffer[MOB_index].buffer[5] == 0x07) && (MOb_buffer[MOB_index].buffer[6] == 0x01))
			{
		 	   Receive71 = MultiFrameMessageReception(Receive71, Receive71_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   OID_check1 = 0x07;
			   OID_check0 = 0x01;
			   if (frame_tx == YES)
			   {
			      frame_tx = NO;
				  //length = 1;
				  frame_count = 0;  // reset count
				  // return code
				  //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
			   }
			}
			
			else if ((MOb_buffer[MOB_index].buffer[5] == 0x07) && (MOb_buffer[MOB_index].buffer[6] == 0x03))
			{
		 	   Receive73 = MultiFrameMessageReception(Receive73, Receive73_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   OID_check1 = 0x07;
			   OID_check0 = 0x03;
			   if (frame_tx == YES)
			   {
			      frame_tx = NO;
				  //length = 1;
				  frame_count = 0;  // reset count
				  // return code
				  //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
			   }
		    }
		 }
			
		 else if ((OID_check1 == 0x07) && (OID_check0 == 0x01))
		 {
		    if (frame_tx == YES)
			{
			   frame_count = MultiFrameMessageTransmission1(Response71, Response71_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0)
			   {
			      OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
			   }
			}
			else
			{
			   Receive71 = MultiFrameMessageReception(Receive71, Receive71_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1)
			   {
			      temp = getMessageCrc1(Receive71_Message, Receive71.length, 0);
  			   	  if (temp == Receive71.CRC)
				  {
			   	     Response71.CRC = Receive71.CRC;
					 Response71.length = Receive71.length;
					 
					 i = 0;
					 while (i < sizeof(Receive71_Message))
					 {
					    *(Response71_Message+i) = *(Receive71_Message+i);
						i++;
				     } 
					 
					 volume_upper[1] = *(Receive71_Message+4);
				  	 volume_lower[1] = *(Receive71_Message+5);
				  	 volume_upper[2] = *(Receive71_Message+6);
				  	 volume_lower[2] = *(Receive71_Message+7);
				  	 volume_upper[0] = *(Receive71_Message+8);
				  	 volume_lower[0] = *(Receive71_Message+9);
				  	 
			   	  	 frame_count = MultiFrameMessageTransmission1(Response71, Response71_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
				  }
				  else
				  {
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
		 else if ((OID_check1 == 0x07) && (OID_check0 == 0x03))
		 {
		    if (frame_tx == YES)
		    {
		       frame_count = MultiFrameMessageTransmission1(Response73, Response73_Message, frame_count);
	 	       mob_temp = MOB_index;
			   if (frame_count == 0)
			   {
			      OID_check1 = 0;
			      OID_check0 = 0;
			      frame_tx = NO;
			   }
		    }
		    else
		    {
		       Receive73 = MultiFrameMessageReception(Receive73, Receive73_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	 	       if (MOb_buffer[MOB_index].flags == 1)
			   {
			      temp = getMessageCrc1(Receive73_Message, Receive73.length, 0);
  			      if (temp == Receive73.CRC)
			      {
			         Response73.CRC = Receive73.CRC;
				     Response73.length = Receive73.length;
					 
				     i = 0;
				     while (i < sizeof(Receive73_Message))
				     {
				        *(Response73_Message+i) = *(Receive73_Message+i);
					    i++;
				     } 

					 if (Receive73_Message[5] == 0)
					 {
					    Response73_Message[5] = 1;
	                    unity_gain[1] = 1;
				      	volume_upper[1] = 0;
	  					volume_lower[1] = 0;
					 }
					 if (Receive73_Message[7] == 0)
					 {
					    Response73_Message[7] = 1;
				        unity_gain[2] = 1;
					    volume_upper[2] = 0;
	  					volume_lower[2] = 0;
					 }	
					 if (Receive73_Message[9] == 0)
					 {
					    Response73_Message[9] = 1;
					  	unity_gain[0] = 1;
						volume_upper[0] = 0;
	  					volume_lower[0] = 0;
					 }	
					 Response73.length = Receive73.length;
					 Response73.CRC = getMessageCrc1(Response73_Message, Response73.length, 0);	     						 
				     //unity_gain[0] = *(Receive73_Message+4);
				     //unity_gain[1] = *(Receive73_Message+5);
				     //unity_gain[2] = *(Receive73_Message+6);
				  	 //unity_gain[0] = *(Receive73_Message+5);
				     //unity_gain[1] = *(Receive73_Message+7);
				     //unity_gain[2] = *(Receive73_Message+9);
				  	 
			   	     frame_count = MultiFrameMessageTransmission1(Response73, Response73_Message, frame_count);
	 	   	  	     mob_temp = MOB_index;
			   	     frame_tx = YES;
			      }
			      else
			      {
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
/////////////////////////////////////////////////////////***/
		
/*Ali-Rem Start		if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			} //Ali-Rem End */
/*Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			} //Ali-Rem End */
 
/*		 if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
			unity_gain = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			if (unity_gain != 0){
			   volume_upper = 0;
			   volume_lower = 0;
			   //volume_status_change = YES;
			   }
			} */
	
/*Ali-Add		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			unity_gain = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			if (unity_gain != 0){
			   volume_upper = 0;
			   volume_lower = 0;
			   //volume_status_change = YES;
			   }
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
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			volume_upper = MOb_buffer[MOB_index].buffer[4];
			volume_lower = MOb_buffer[MOB_index].buffer[5];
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
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			aes_volume_upper = MOb_buffer[MOB_index].buffer[4];
			aes_volume_lower = MOb_buffer[MOB_index].buffer[5];
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			unity_gain = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			if (unity_gain != 0){
			   volume_upper = 0;
			   volume_lower = 0;
			   //volume_status_change = YES;
			   }
			}
	    
		*/
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
			pcm_delay = MOb_buffer[MOB_index].buffer[5];
			} //Ali-Rem End */
	     
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 5)){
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
			} //Ali-Rem End */
		
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 6)){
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
			} //Ali-Rem End */
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 7)){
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
			} //Ali-Rem End */
/* Ali-Rem Start		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 8)){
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
			} //Ali-Rem End */
		
	 
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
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
			} //Ali-Rem End */
	  else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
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
			unity_gain_all = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]) & BIT0;
			if (unity_gain_all != 0){
			   volume_upper[0] = 0;
			   volume_lower[0] = 0;
			   volume_upper[1] = 0;
			   volume_lower[1] = 0;
			   volume_upper[2] = 0;
			   volume_lower[2] = 0;
			   //volume_status_change = YES;
			   }
			}
//Ali-Add Start
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x0A) && (MOb_buffer[MOB_index].buffer[2] == 0x70))
		{
		   if (create_message == YES)
		   {
		      MESSAGE_CREATOR_PARAMETER_73_RESPONSE_SET
			  (
			     MOb_buffer[MOB_index].buffer[5], 
				 MOb_buffer[MOB_index].buffer[7], 
				 MOb_buffer[MOB_index].buffer[9]
			  );
			  create_message = NO;
		   }
				 
		   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		   mob_temp = MOB_index;
			  
		   if (flags == 1)
		      create_message = YES;
        }*/

//Ali-Add End
		 else{
		 	 //ERROR_LED_ON;
//Ali-Rem			 length = 1;
			 length = 3; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
			 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add
			 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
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
			#ifdef M6205CE
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			#endif
			#ifdef M6205C
			MOb_buffer[MOB_buffer_free].buffer[2] = STATUS_MENUS;
			#endif
			
			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
			#ifdef M6205CE
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x00;
			#endif
	  		#ifdef M6205C
//Ali-Rem			MOb_buffer[MOB_buffer_free].buffer[2] = SETTINGS_MENUS;
			MOb_buffer[MOB_buffer_free].buffer[2] = 4;
	  		#endif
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME1();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME3();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME4();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
/* Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME5();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }//Ali-Rem End */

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
#ifdef M6205CE		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (dashboard_enabled == YES)
			   frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
			else
				frame_count = MultiFrameMessageTransmission(Menu5OID, Menu5OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif		
#ifdef M6205C		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
			frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*Ali-Rem Start		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
			frame_count = MultiFrameMessageTransmission(Menu5OID, Menu5OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	} //Ali-Rem End */

#endif		 
	 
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1) && (MOb_buffer[MOB_index].buffer[4] == 0)){
		 	length = 8;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[6] = MOb_buffer[MOB_index].buffer[6];
			MOb_buffer[MOB_buffer_free].buffer[7] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			volume_upper[1] = MOb_buffer[MOB_index].buffer[6];
			volume_lower[1] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1) && (MOb_buffer[MOB_index].buffer[4] == 1)){
		 	length = 8;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[6] = MOb_buffer[MOB_index].buffer[6];
			MOb_buffer[MOB_buffer_free].buffer[7] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			volume_upper[2] = MOb_buffer[MOB_index].buffer[6];
			volume_lower[2] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1) && (MOb_buffer[MOB_index].buffer[4] == 2)){
		 	length = 8;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[6] = MOb_buffer[MOB_index].buffer[6];
			MOb_buffer[MOB_buffer_free].buffer[7] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			volume_upper[0] = MOb_buffer[MOB_index].buffer[6];
			volume_lower[0] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3) && (MOb_buffer[MOB_index].buffer[4] == 0)){
		 	length = 8;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[6] = MOb_buffer[MOB_index].buffer[6];
			MOb_buffer[MOB_buffer_free].buffer[7] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			unity_gain[1] = INVERT_DATA(MOb_buffer[MOB_index].buffer[7]) & BIT0;  // NO LOCK
			if (unity_gain[1] != 0){
			   volume_upper[1] = 0;
			   volume_lower[1] = 0;
			   //unity_gain[1] = 0;
			   }
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3) && (MOb_buffer[MOB_index].buffer[4] == 1)){
		 	length = 8;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[6] = MOb_buffer[MOB_index].buffer[6];
			MOb_buffer[MOB_buffer_free].buffer[7] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			unity_gain[2] = INVERT_DATA(MOb_buffer[MOB_index].buffer[7]) & BIT0;  // NO LOCK
			if (unity_gain[2] != 0){
			   volume_upper[2] = 0;
			   volume_lower[2] = 0;
			   //unity_gain[2] = 0;
			   }
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 3) && (MOb_buffer[MOB_index].buffer[4] == 2)){
		 	length = 8;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[6] = MOb_buffer[MOB_index].buffer[6];
			MOb_buffer[MOB_buffer_free].buffer[7] = MOb_buffer[MOB_index].buffer[7];  // NO LOCK
			unity_gain[0] = INVERT_DATA(MOb_buffer[MOB_index].buffer[7]) & BIT0;  // NO LOCK
			if (unity_gain[0] != 0){
			   volume_upper[0] = 0;
			   volume_lower[0] = 0;
			   //unity_gain[0] = 0;
			   }
			}
		else{ //Ali-Rem End */
			 //COM_ERROR_LED_ON;
		 	 length = 1;
		 	 frame_count = 0;  // reset count
		 	 // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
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
	
/* Ali-Rem Start	case OGP_GET_MENU_STATE:
	     message_type_response = (CANMSG_RESPONSE | message_type);
//		 length = 1;
//		 frame_count = 0;  // reset count
		 // return code
//		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 
		if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
		 	}
		else{
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		break; //Ali-Rem End */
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
/***************************************************************************/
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
//Ali-Rem *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 6) = 20; //Ali-Add
//Ali-Rem *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Add
//Ali-Rem *(Current_Message + 8) = string_length;
 *(Current_Message + 8) = 0; //Ali-Add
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
//Ali-Rem *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 6) = 20; //Ali-Add
//Ali-Rem *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Add
//Ali-Rem *(Current_Message + 8) = string_length;
 *(Current_Message + 8) = 0; //Ali-Add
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
#ifdef M6205C
 char *p = "M6205A-C200";
#endif
#ifdef M6205CE
 char *p = "M6205CE";
#endif
 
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
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 20; //Ali-Chng
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
 char *p = "3.01";
 
 string_length = strlen(p);
 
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
 char version_number = 3;
 char *p = "Software Rev";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x0B;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 10; //Ali-Chng
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
#ifdef M6205C
 char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
#endif
#ifdef M6205CE
 char *p = "MD-SDI Embedded Audio Processor w/ Dolby E/AC-3 Decoding";
#endif

 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
//Ali-Rem *(Current_Message + 2) = 0x06;
 *(Current_Message + 2) = 0x07; //Ali-Add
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
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
//Ali-Rem *(Current_Message + 2) = 0x06;
 *(Current_Message + 2) = 0x07; //Ali-Add
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 60; //Ali-Chng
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
/*******************************************************************************/
#define P24_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_24(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "SDI";
 
 int string_length_entries[P24_ENTRIES];
 int value[P24_ENTRIES];
 char *p_entries[P24_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = P24_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P24_ENTRIES){
 	  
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
/* Ali-Rem Start #define P22_ENTRIES 4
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
 
 p_entries[0] = "Unlocked";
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
} //Ali-Rem End */
/*******************************************************************************/
/* Ali-Rem Start #define P23_ENTRIES 4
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
 
 p_entries[0] = "Unlocked";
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
} //Ali-Rem End */
/*****************************************************************************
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
#define P2D_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_2D(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Audio Metadata (VANC)";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 0x0D;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 20; //Ali-Chang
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
void MESSAGE_CREATOR_PARAMETER_2D_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "Not Detected";
 char *p2 = "Detected - Line 11";
 char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 0x0D;
 
 if (vanc_detected == NO){
 	p = p1;
	}
 else{
 	p = p2;
	}
 
 string_length = strlen(p);
 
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
/* Ali-Rem Start #define P2E_ENTRIES 2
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
} //Ali-Rem End */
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
 *(Current_Message + 6) = 25; //Ali-Chng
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
 
 if (aes1_lock == PCM){
 	*(p+0) = chP;
	*(p+1) = chP;
	}
 else if (aes1_lock == COMPRESSED){
 	*(p+0) = chC;
	*(p+1) = chC;
	}
 else if (aes1_lock == DOLBY_AC3){
 	*(p+0) = chD;
	*(p+1) = chD;
	}
 else if (aes1_lock == DOLBY_E){
 	*(p+0) = chE;
	*(p+1) = chE;
	}
 else{
 	*(p+0) = DASH;
	*(p+1) = DASH;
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
 char *p = "Configuration";
 
 int string_length_entries;
 char *p_entries[P210_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
#define P214_ENTRIES 17
void MESSAGE_CREATOR_PARAMETER_214(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Frame Rate";
 
 int string_length_entries;
 char *p_entries[P214_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/* Ali-Rem Start #define P215_ENTRIES 2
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
} //Ali-Rem End */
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
/* Ali-Rem Start #define P51_ENTRIES 2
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
} //Ali-Rem End */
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
 *(Current_Message + 6) = 20;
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
/* Ali-Rem Start #define P52_ENTRIES 2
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
 } //Ali-Rem End */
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
 *(Current_Message + 6) = 50; //Ali-Chng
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
void MESSAGE_CREATOR_PARAMETER_53_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "     Gain Processing     ";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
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
/**************************************************************************
// Product ID 
const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
/* Ali-Rem Start #define P54_ENTRIES 2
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
} //Ali-Rem End */
/******************************************************************************
// Product ID 
const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
*/
/* Ali-Rem Start #define P55_ENTRIES 2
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
} //Ali-Rem End */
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
 *(Current_Message + 6) = 20; //Ali-Chng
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
 *(Current_Message + 6) = 20; //Ali-Chng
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
 char *p = "ac3_acmod";
 
 char *p_entries[P62_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "PGM 1";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 char *p = "ac3_LFEon";
 
 int string_length_entries;
 char *p_entries[P63_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/* Ali-Rem Start #define P64_ENTRIES 22
void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_datarate (kbps)";
 
 int string_length_entries;
 char *p_entries[P64_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
} //Ali-Rem End */
/**********************************************************************************/
/*Ali-Rem Start unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
//Ali-Rem End */
/******************************************************************************/							
#define P65_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_center_mixlevel (dB)";
 
 int string_length_entries;
 char *p_entries[P65_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chang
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 char *p = "ac3_surround mixlevel (dB)";
 
 int string_length_entries;
 char *p_entries[P66_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chang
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 char *p = "ac3_dialnorm (dB)";
 
 int string_length_entries;
 char *p_entries[P67_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/* ALi-Rem Start void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Extended Bitstream";
 
 int string_length_entries;
 char *p_entries[P611_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
} //Ali-Rem End */
/**********************************************************************************/
/* Ali-Rem Start unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
//Ali-Rem End */							
/******************************************************************************/
#define P612_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Preferred Downmix";
 
 int string_length_entries;
 char *p_entries[P612_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/* Ali-Rem Start #define P615_ENTRIES 8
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
} //Ali-Rem End */
/******************************************************************************/						
#define P618_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lt/Rt Center Downmix Level (dB)";
 
 char *p_entries[P618_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 char *p = "Lt/Rt Surround Downmix Level (dB)";
 
 char *p_entries[P619_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 char *p = "Lo/Ro Center Downmix Level (dB)";
 
 char *p_entries[P61A_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 char *p = "Lo/Ro Surround Downmix Level (dB)";
 
 char *p_entries[P61B_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 7) = ACCESS_READONLY; //Ali-Chng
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
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
				
/******************************************************************************/					
void MESSAGE_CREATOR_MENU_NAME1(void)
{
 int string_length, i = 0;
 char *p = "Card Info";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 #ifdef M6205CE
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x00;
 #endif
 #ifdef M6205C
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x00;
 #endif
 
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
#ifdef M6205C
 char *p = "Input Signal";
#endif
#ifdef M6205CE
 char *p = "Status";
#endif
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 #ifdef M6205CE
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x01;
 #endif
 #ifdef M6205C
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x01;
 #endif
 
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
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 #ifdef M6205CE
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x00;
 #endif
 #ifdef M6205C
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 #endif
 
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
 #ifdef M6205CE
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x01;
 #endif
 #ifdef M6205C
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x03;
 #endif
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
/* Ali-Rem Start void MESSAGE_CREATOR_MENU_NAME5(void)
{
 int string_length, i = 0;
 char *p = "Audio Processing";
 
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
} //Ali-Rem End */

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
/* Ali-Rem Start #define P41_ENTRIES 2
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
} //Ali-Rem End */
/******************************************************************************
const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
/* Ali-Rem Start #define P42_ENTRIES 2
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
} //Ali-Rem End */
/******************************************************************************/
/* Ali-Rem Start #define P43_ENTRIES 2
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
} //Ali-Rem End */
/*********************************************************************************/
#define P72_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = " ";
 
 int string_length_entries;
 int value[P72_ENTRIES];
 char *p_entries[P72_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Program";
 p_entries[1] = "DV";
 p_entries[2] = "MixDown (AES5)";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = P72_ENTRIES*2;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P72_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < P72_ENTRIES){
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
void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Gain (dB)";
 
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0xFFF1;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
// *(Current_Message + 5) = INT16_PARAM_TYPE;
// *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P72_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_SLIDER_VERTICAL;
// *(Current_Message + 9) = WIDGET_SPINNER;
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
/**********************************************************************************/
unsigned int MESSAGE_CREATOR_PARAMETER_72_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P72_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 OID1 = OID2;
 
 value[0] = 0;
 value[1] = 1;
 value[2] = 2;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 7;
 *(Current_Message + 2) = 2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = P72_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < P72_ENTRIES){
   	   WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (P72_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/******************************************************************************/
#define P73_ENTRIES	1
void MESSAGE_CREATOR_PARAMETER_73(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = " ";
 
 char *p_entries[P73_ENTRIES];
 int string_length_entries;
 int value[P73_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Unity";
 value[0] = 0;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 *(Current_Message + 6) = P72_ENTRIES*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_BUTTON_NO_PROMPT;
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
 	  string_length_entries = strlen(p_entries[j]);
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
/**********************************************************************************/
unsigned int MESSAGE_CREATOR_PARAMETER_73_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P72_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = unity_gain[1];
 value[1] = unity_gain[2];
 value[2] = unity_gain[0];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = P72_ENTRIES;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < P72_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (P72_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/**********************************************************************************/
void MESSAGE_CREATOR_PARAMETER_73_RESPONSE_SET(unsigned char val1, unsigned char val2, unsigned char val3)
{
   if (val1 == 0)
   {   
	  unity_gain[1] = 1;
      volume_upper[1] = 0;
	  volume_lower[1] = 0;
      //unity_gain[1] = 0;
   }
   if (val2 == 0)
   {   
	  unity_gain[2] = 1;
      volume_upper[2] = 0;
	  volume_lower[2] = 0;
      //unity_gain[2] = 0;
   }
   if (val3 == 0)
   {   
	  unity_gain[0] = 1;
      volume_upper[0] = 0;
	  volume_lower[0] = 0;
      //unity_gain[0] = 0;
   }


   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x07;
   *(Current_Message + 2) = 0x03;
   *(Current_Message + 3) = 0x06;
   *(Current_Message + 4) = 0x00;
   *(Current_Message + 5) = 0x01;
   *(Current_Message + 6) = 0x00;
   *(Current_Message + 7) = 0x01;
   *(Current_Message + 8) = 0x00;
   *(Current_Message + 9) = 0x01;

   Current_Message_Parameter.length = 10;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************/
unsigned int MESSAGE_CREATOR_PARAMETER_71_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P72_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = volume_upper[1];
 value[0] = value[0] << 8;
 value[0] = value[0] | volume_lower[1];
 
 value[1] = volume_upper[2];
 value[1] = value[1] << 8;
 value[1] = value[1] | volume_lower[2];
 
 value[2] = volume_upper[0];
 value[2] = value[2] << 8;
 value[2] = value[2] | volume_lower[0];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = P72_ENTRIES * 2;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < P72_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (P72_ENTRIES*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/******************************************************************************/
/* Ali-Rem Start #define P74_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_74(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "PCM Delay";
 
 char *p_entries[P74_ENTRIES];
 int string_length_entries;
 int value[P74_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
 	  string_length_entries = strlen(p_entries[j]);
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
}//Ali-Rem End */
/*****************************************************************************
#define P75_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "AES 1";
 
 int string_length_entries;
 char *p_entries[P75_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/*Ali-Rem Start #define P75_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES 1";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */
/*****************************************************************************/
/* Ali-Rem Start void MESSAGE_CREATOR_PARAMETER_75_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "N/A <#FF0000>";
 char *p2 = "PCM <#00FF00>";
 char *p3 = "L/R <#00FF00>";
 char *p;
 
 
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
 
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
} //Ali-Rem End */
/*****************************************************************************
#define P76_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "AES 2";
 
 int string_length_entries;
 char *p_entries[P76_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/* Ali-Rem Start #define P76_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES 2";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */
/*****************************************************************************/
/* Ali-Rem Start void MESSAGE_CREATOR_PARAMETER_76_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "N/A <#FF0000>";
 char *p2 = "Mute <#FFFF00>";
 char *p3 = "C/LFE <#00FF00>";
 char *p;
 
 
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
 
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
} //Ali-rem End */

/*****************************************************************************
#define P77_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "AES 3";
 
 int string_length_entries;
 char *p_entries[P77_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
/* Ali-Rem Start #define P77_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES 3";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */
/*****************************************************************************/
/* Ali-Rem Start void MESSAGE_CREATOR_PARAMETER_77_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "N/A <#FF0000>";
 char *p2 = "Mute <#FFFF00>";
 char *p3 = "Ls/Rs <#00FF00>";
 char *p;
 
 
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
 
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
} //Ali-Rem End */

/*****************************************************************************/
#define P7F_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7F(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Manual DV (GPI1)";
 
 int string_length_entries;
 char *p_entries[P7F_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Disabled";
 p_entries[1] = "Enabled";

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
/* Ali-Rem Start #define P78_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_78(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES 4";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */
/*****************************************************************************/
/* Ali-Rem Start void MESSAGE_CREATOR_PARAMETER_78_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "N/A <#FF0000>";
 char *p2 = "PCM <#00FF00>";
 char *p;
 
 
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
 
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
} //Ali-Rem End */
/***************************************************************************************/
/* Ali-Rem Start #define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7C(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */

/******************************************************************************/
/* Ali0Rem Start void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Outputs";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */ 
/***************************************************************************************/
/* Ali-Rem Start #define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7A(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */

/******************************************************************************/
/* Ali-Rem Start void MESSAGE_CREATOR_PARAMETER_7A_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Settings";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */
/***************************************************************************************/
/*Ali-REm Start #define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7B(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */

/******************************************************************************/
/* Ali-Rem Start void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Inputs";
 
 string_length = strlen(p);
 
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
} //Ali-Rem End */
/*******************************************************************************/
#define P7D_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7D(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p1 = "Mix Down Gain Processing";
 char *p2 = "Program Gain Processing";
 char *p3 = "DV Gain Processing";
 char *p;
 
 int string_length_entries[P7D_ENTRIES];
 int value[P7D_ENTRIES];
 char *p_entries[P7D_ENTRIES];
 
 if (OID1 == 7)
 	p=p1;
 else if (OID1 == 8)
 	p=p2;
 else if (OID1 == 9)
 	p=p3;
	
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Variable";
 value[0] = 0x0101;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Unity";
 value[1] = 0x0000;
 string_length_entries[1] = strlen(p_entries[1]);
 
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = P7D_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P7D_ENTRIES){
 	  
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
#define P8F_ENTRIES	1
void MESSAGE_CREATOR_PARAMETER_8F(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = " ";
 
 char *p_entries[P8F_ENTRIES];
 int string_length_entries;
 int value[P8F_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "          Unity All          ";
 value[0] = 0;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_BUTTON_NO_PROMPT;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P8F_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P8F_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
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
/* ALi-Rem Start #define P31_ENTRIES 1
void MESSAGE_CREATOR_PARAMETER_31(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Settings";
 
 int string_length_entries;
 char *p_entries[P31_ENTRIES];
 
 string_length_parameter = strlen(p);
 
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
} //Ali-Rem End */
/****************************************************************************/
void SAVE_INFORMATION_EEPROM(void)
{
	
 SAVE_DATA(10, 0xAA);
 
 WDR();
#ifdef M6205CE 
 SAVE_DATA(13, pcm_delay);      
 
 WDR();
 
 SAVE_DATA(14, dialnorm_settings);  
 
 WDR();
#endif 
 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (EEPROMread(10) == 0xAA){
 	
	WDR();
#ifdef M6205CE	
	pcm_delay =	EEPROMread(13);
 	dialnorm_settings = EEPROMread(14);
#endif	
    WDR();
	}

}
/*************************************************************************/
						