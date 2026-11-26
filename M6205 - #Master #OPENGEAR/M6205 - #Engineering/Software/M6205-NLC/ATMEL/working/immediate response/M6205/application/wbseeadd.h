/*******************************************************************************
 * FILENAME:
 *    wbseeadd.h
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This file defines the EEPROM Addresses used for saving Params
 *
 * REVISION HISTORY:
 *    Ali Sharifan (3 January 2011)
 *      Created.
 ******************************************************************************/

#ifndef __WBSEEADD_H
#define __WBSEEADD_H


#define SYNC_WORD_ADD       		10 

#define AUDIO_GRP_ADD				11

#define DIAL_NORM_ADD	    		21
#define DOLBY_SEL_ADD		  		22 

#define DTS_SELECT_ADD		   		31
#define DTS_UM_OUT_ADD				32 
#define DTS_UM_LFE_ADD				33
#define DTS_UM_LIMITER_ADD			34

#define DTS_MM_IN_SRC_ADD			41
#define DTS_MM_OUT_ADD		  		42
#define DTS_MM_UM_LFE_ADD	  		43
#define DTS_MM_DM_LFE_ADD	  		44
#define DTS_MM_LIMITER_ADD			98

#define DB_IN_1_L_ADD				45
#define DB_IN_1_R_ADD				46
#define DB_IN_2_L_ADD				47
#define DB_IN_2_R_ADD				48
#define DB_IN_3_L_ADD			    49
#define DB_IN_3_R_ADD				50
#define DB_IN_4_L_ADD				34
#define DB_IN_4_R_ADD				35

#define DTS_NLC_PRESET_ADD			51
#define NLC_TARGET_LEVEL_ADD		52
#define NLC_OUTPUT_LEVEL_ADD		53
#define NLC_AUX_OUT_LEVEL_ADD		54

#define NLC_USER_COR_RATE_ADD		61
#define NLC_USER_UP_THRSH_ADD		62
#define NLC_USER_LO_THRSH_ADD		63
#define NLC_USER_DEAD_BND_ADD		64
#define NLC_USER_NOISE_FL_ADD		65
#define NLC_USER_ATTACK_ADD			66
#define NLC_USER_RELEASE1_ADD		67
#define NLC_USER_RELEASE2_ADD		71
#define NLC_USER_FREQ_SHP_ADD		68
#define NLC_USER_COMP_THR_ADD		69
#define NLC_USER_COMP_RAT_ADD		70

#define MUX_AES_1_L_ADD				80
#define MUX_AES_1_R_ADD				81

#define MUX_AES_2_L_ADD				82
#define MUX_AES_2_R_ADD				83

#define MUX_AES_3_L_ADD				84
#define MUX_AES_3_R_ADD				85

#define MUX_AES_4_L_ADD				86
#define MUX_AES_4_R_ADD				87

#define MUX_AES_5_L_ADD				88
#define MUX_AES_5_R_ADD				89

#define MUX_AES_6_L_ADD				90
#define MUX_AES_6_R_ADD				91

#define MUX_AES_7_L_ADD				92
#define MUX_AES_7_R_ADD				93

#define MUX_AES_8_L_ADD				94
#define MUX_AES_8_R_ADD				95

#define DEFAULT_ROUT_ADD			96
#define DEFAULT_DB_IN_ADD			97

#endif

