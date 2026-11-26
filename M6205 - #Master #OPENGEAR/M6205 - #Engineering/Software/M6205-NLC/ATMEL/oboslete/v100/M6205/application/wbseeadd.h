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

#define DTS_MM_IN_SRC_ADD			41
#define DTS_MM_OUT_ADD		  		42
#define DTS_MM_UM_LFE_ADD	  		43
#define DTS_MM_DM_LFE_ADD	  		44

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

#endif

