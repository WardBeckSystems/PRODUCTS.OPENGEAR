// Filename: comport.h
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Defines the serial port API for the Atmel AVR.


#ifndef __COMPORT_H
#define __COMPORT_H

#include "common/types.h"

/*********************************************************************
* definitions
*********************************************************************/
#define MINBAUD  2400L
#define MAXBAUD  115200L
#define MAXLINE  80

#define BS_CHAR  0x08
#define CR_CHAR  0x0d
#define LF_CHAR  0x0a
#define NEWLINE  CR_CHAR

#ifndef EOF
#define EOF -1
#endif

typedef struct
{
  char buff[MAXLINE + 1];
  char next;
} LineBuffer;

/*********************************************************************
* public functions
*********************************************************************/

/**
 * initialize the com port with the specified baud rate
 */
void comInit(long baudrate);

/**
 * set the task id if we are running with gear OS
 */
void comSetTaskId(unsigned char tid);

/**
 * open the com port
 */
void comOpen(void);

/**
 * close the com port
 */
void comClose(void);

/**
 * set the baud rate to the specified value
 */
void comSetBaud(long baudrate);

/**
 * turn blocking transmission on or off
 */
void comSetBlocking(boolean shouldBlock);

/**
 * turn software flow control on or off
 */
void comSetFlowControl(boolean fcEnabled);

/**
 * returns the number of characters available to read
 */
int comAvail(void);

/**
 * read up to length characters from the port.
 * returns the number of characters read.
 */
int comRead(char* buffer, int length);

/**
 * read one character from the port.
 * returns the character read or EOF if none available
 */
int comGetc(void);

/**
 * read one character from the port and echo it.
 * returns the character read or EOF if none available
 */
int comGetche(void);

/**
 * reads a line of up to MAXLINE characters, terminated
 * by a carriage return, into the given LineBuffer.
 * The carriage return is replaced by a null character.
 * Characters are echoed as they are read.
 * Backspace editing is supported.
 *
 * returns a pointer to the text, or NULL if no line is available.
 */
char* comGetline(LineBuffer *buf);

/**
 * same as comGetline() except characters are not echoed.
 */
char* comGetlineNoEcho(LineBuffer *line);

/**
 * write one character to the port.
 * returns the character written or EOF on error
 */
int comPutc(char data);

/** return the number of frame errors since open or reset */
int comGetFrameErrors(void);
/** return the number of parity errors since open or reset */
int comGetParityErrors(void);
/** return the number of overrun errors since open or reset */
int comGetOverrunErrors(void);
/** return the number of break signals since open or reset */
int comGetBreaks(void);

#endif