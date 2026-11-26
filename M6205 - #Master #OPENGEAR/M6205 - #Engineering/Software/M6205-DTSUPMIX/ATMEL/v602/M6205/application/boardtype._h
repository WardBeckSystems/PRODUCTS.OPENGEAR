/*******************************************************************************
 * FILENAME:
 *    boardtype.h
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This defines the type of the board
 *
 * REVISION HISTORY:
 *    Ali Sharifan (10 March 2011)
 *      Created.
 ******************************************************************************/

#ifndef __BOARDTYPE_H
#define __BOARDTYPE_H

/*
 * here the appropriate type of board should be selected by commenting out
 * the other types. only ONE type should be left uncommented
 * also the appropriate target in M6205pack.txt should be selected
 */
//#define DOLBY_DECODER
//#define DTS_UPMIX
//#define DTS_MULTIMERGE
#define DTS_NLC
//#define M6205A
/******************************************************************************/

#ifdef DTS_NLC

/*
 * if data logging is not available, this line should be commented out
 */
//#define NLC_LOG

#endif
/******************************************************************************/

/* 
 * this line enables and disables the debugging features in dashoard.
 * for final release versions this line should be commented out.
 * also should Enable/Disable in rxmsgproc.c : #define COMMAND_OK respectively
 */
//#define CLI_AVAILABLE
/******************************************************************************/

/*
 * this line is to enable/disable customized audio routing
 * to disable, comment this line out
 */
#define COMP_ROUT

#endif

