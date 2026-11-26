// Filename: twi_lib.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:01:00 $                            
//                                                                          
// Description:
//      This file contains the necessary functions to control all aspects of 
//      the two wire interface


#include <ioCAN128v.h>
#include <macros.h>

#include "common/types.h"
#include "common/checkarg.h"
#include "common/spintmr.h"

#include "platform/twi_lib.h"

/*** CONSTANT DEFINITIONS     ***/
#define TWI_WRITE		BIT(0)		// write to twi successful event flag
#define TWI_READ		BIT(1)		// read from twi successful event flag
#define TWI_TIMEOUT		BIT(2)		// timeout event flag

#define	TWSR_MSK		0xf8
/* TWSR values (not bits) */
/* Master */
#define REP_START		0x10
/* Master Transmitter */
#define MT_START		0x08
#define MT_SLA_ACK		0x18
#define MT_SLA_NACK		0x20
#define MT_DATA_ACK		0x28
#define MT_DATA_NACK		0x30
/* Master Receiver */
#define MR_SLA_ACK		0x40
#define MR_SLA_NACK		0x48
#define MR_DATA_ACK		0x50
#define MR_DATA_NACK		0x58

/* Slave Transmitter */
#define ST_SLA_ACK		0xA8
#define ST_ARB_LOST_SLA_ACK	0xB0
#define ST_DATA_ACK		0xB8
#define ST_DATA_NACK		0xC0
#define ST_LAST_DATA		0xC8
/* Slave Receiver */
#define SR_SLA_ACK		0x60
#define SR_ARB_LOST_SLA_ACK	0x68
#define SR_GCALL_ACK		0x70
#define SR_ARB_LOST_GCALL_ACK   0x78
#define SR_DATA_ACK		0x80
#define SR_DATA_NACK		0x88
#define SR_GCALL_DATA_ACK	0x90
#define SR_GCALL_DATA_NACK	0x98
#define SR_STOP		        0xA0
/* Misc */
#define NO_INFO		        0xF8
#define ARB_LOST		0x38
#define BUS_ERROR		0x00

#define TWI_RESET		0x00

/*** TYPES DEFINITIONS        ***/

/*** VARIABLE DECLARATIONS    ***/
uint8	    twirequest;		// read or write request
uint8	    twiflag;		// success or timeout
uint8	    twistate = NO_INFO;	// finite state machine for twi
uint16	    twiindex;							// index to tx data or rx buffer
twi_load    *twiload;		// instruction set for twi xfer (data, reg addr, etc )

/*** FUNCTION PROTOTYPES      ***/
void    twi_ISR( void );
void    twi_Start( twi_list device );
void    twi_FSM( uint8 state );
void    twi_SendStart( void );
void    twi_SendAddr( void );
boolean twi_MT( void );
boolean	twi_MR( void );
void    twi_SendStop( void );

/*****************************************************************************
 * NAME:       twi_Init
 *
 * SYNOPSYS:
 *    void twi_Init (void)
 *
 * DESCRIPTION:
 *    This function will initialize ports and controllers related to I2C here
 *    called two wire interface (twi)
 *
 * PARAMETERS: 
// bit rate:10
// with an 8.0 MHz crystal, the baud rate is 8.0 MHz / 16 + twbr + 4^twps
//  twbr = 10 and twps = 0 (lsb two bits of the twsr)
// 100,000 baud                                 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void twi_Init(void)
{
    TWCR = 0X00; 		//disable twi
    TWBR = 0x20; 		//set bit rate
    TWSR = 0x00; 		//set prescale
    TWAR = 0x00; 		//set slave address
    TWCR = BIT(TWEN);	// enable twowire interface for operation, send stop
} // twi_Init

/*****************************************************************************
 * NAME:       twi_ISR
 *
 * SYNOPSYS:
 *    void twi_ISR (void)
 *
 * DESCRIPTION:
 *    This function will handle the ISR for two wire interface
 *    called two wire interface (twi)
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
#pragma interrupt_handler twi_ISR:iv_TWI
void twi_ISR(void)
{
    CLI();
    TWCR = BIT(TWEN);	// disable future twi interrupts (don't clear intflag (TWINT) as is normally the case)
    twistate = TWSR & TWSR_MSK;	// get status of twi interface for use in task state machine
    twi_FSM(twistate);
    if ( twistate == NO_INFO )
    	twiflag |= twirequest;
    SEI();
}

/*****************************************************************************
 * NAME:       twi_Start
 *
 * SYNOPSYS:
 *    uint8 twi_Start ( twi_list device )
 *
 * DESCRIPTION:
 *    This function determine and arrange for next twi to begin comms.
 *
 * PARAMETERS: 
 *
 * OUTPUTS: TRUE/FALSE
 *
 * REVISION HISTORY:
 *    Feb 22, 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 ****************************************************************************/
void twi_Start ( twi_list device ) 
{
    flagUnusedArgument(device);
    		
    twiflag  = 0;						// clear event flags
    twiindex = 0;
    twistate = NO_INFO;					// starting state machine from scratch
    twi_FSM( NO_INFO );					// 
}
		
/*****************************************************************************
 * NAME:       twi_FSM
 *
 * SYNOPSYS:
 *    void twi_FSM (uint8 state)
 *
 * DESCRIPTION:
 *    This function will act as a state machine handling twi communications
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 22, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void twi_FSM( uint8 state ) 	
{
    switch( state )
    {
        case NO_INFO:
            twi_SendStart();		// send start bit
            break;
            
        case MT_START:				// start bit successfully sent
        case REP_START:				// or repeat start bit successfully sent
            twi_SendAddr();			// send address
            break;
            
        case MT_SLA_ACK:			// write address successfully sent
        case MT_DATA_ACK:			// or data successfully sent
            if ( !twi_MT() )		// send new data if it exists
            {
                if ( twiload == NULL )	// no more instructions
                    state = TWI_RESET;	// nothing left to send
                else
                    twi_SendStart();// new instructions, send repeat start
            }
            break;
            
        case MR_SLA_ACK:		
        case MR_DATA_ACK:	
        case MR_DATA_NACK:
            if ( !twi_MR() )		// record received bytes and check if more to do
            {
                if ( twiload == NULL )	// no more instructions
                    state = TWI_RESET;	// nothing left to rx
                else
                    twi_SendStart();// new instructions, send repeat start
            }
            break;
            
            
        case MT_SLA_NACK:				
        case MT_DATA_NACK:	
        case MR_SLA_NACK:	
        case ARB_LOST:	
        default:
            state = TWI_RESET;		// end of fsm, trigger stop bit
            break;                                          			
    } // switch                                                     			
                                                                    			
    if ( state == TWI_RESET )				// end of fsm
    {
        twistate = NO_INFO;			// start of fsm
        twi_SendStop();     			// clear twi interface
    }                                   			
}

/*****************************************************************************
 * NAME:       twi_SendStart
 *
 * SYNOPSYS:
 *    void twi_SendStart (void)
 *
 * DESCRIPTION:
 *    This function will send a start command on the two wire interface
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 10, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void twi_SendStart( void )
{
    TWCR |= BIT(TWINT) | BIT(TWSTA) | BIT(TWIE);   	//  gen. start, enable twi again.
    twiindex = 0;		//  start data read/write operation from beginning
}

/*****************************************************************************
 * NAME:       twi_SendAddr
 *
 * SYNOPSYS:
 *    void twi_SendAddr (void)
 *
 * DESCRIPTION:
 *    This function will send the address for the beginning comms to a slave
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 10, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void twi_SendAddr( void )
{
    TWDR  = twiload->addr;	// address of device used in write operation that preceeds read
    TWCR |= BIT(TWINT)| BIT(TWIE);
}

/*****************************************************************************
 * NAME:       twi_MT
 *
 * SYNOPSYS:
 *    boolean twi_MT (void)
 *
 * DESCRIPTION:
 *    This function will send a start command on the two wire interface
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 10, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean twi_MT( void )
{
    if ( twiload->buf == NULL )		// special case write then read?
    {
        twiload = twiload->next;	// get more instructions if they exist
        return( FALSE );		// indicates we did not feed twi data register
    }
    
    if ( twiindex >= twiload->size )	// are we done sending data?
    {
        twiload = twiload->next;	// get more instructions if they exist	
        return( FALSE );
    }
    	
    TWDR  = twiload->buf[ twiindex++ ];	// load data reg
    TWCR |= BIT(TWINT)| BIT(TWIE);
    return( TRUE );
}

/*****************************************************************************
 * NAME:       twi_MR
 *
 * SYNOPSYS:
 *    boolean twi_MR (void)
 *
 * DESCRIPTION:
 *    This function will rx data from an addressed slave on the two wire interface
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 10, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/			
boolean twi_MR ( void )
{
    uint8	temp;
    
    temp = TWDR;
    TWDR = twiload->buf[ twiindex ];		// may need to send register subaddress to device(special case)
    
    if ( twistate != MR_SLA_ACK )			// first time through subroutine, haven't read anything really
        twiload->buf[ twiindex++ ] = temp;	// now we can overwrite input buffer
    
    if ( twistate == MR_DATA_NACK )
    {
        twiload = twiload->next;		// more instructions to process
        return( FALSE );
    }
    
    if ( (twiindex+1) < twiload->size )		// expecting more data following next one. (else NAK)
        TWCR |= BIT(TWEA);		// enable ack to incoming datathe hardware to read, assumes that read command was sent.	
    	
    TWCR |= BIT(TWINT) | BIT(TWIE);
    return( TRUE );
}

/*****************************************************************************
 * NAME:       twi_SendStop
 *
 * SYNOPSYS:
 *    twi_state twi_SendStop (void)
 *
 * DESCRIPTION:
 *    This function will send a stop command on the two wire interface
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 10, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
void twi_SendStop( void ) 	
{
    TWCR |= BIT(TWINT) | BIT(TWSTO);   		//  gen. stop, 
}

/*****************************************************************************
 * NAME:       twi_Read
 *
 * SYNOPSYS:
 *    uint8 twi_Read ( twi_list device, twi_load *load, uint8 twitimeout )
 *
 * DESCRIPTION:
 *    This function will read directly from requested twi interface 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean twi_Read ( twi_list device, twi_load *load, uint8 twitimeout ) 
{
	if ( device >= twimax )
		return( FALSE );
		
	if ( load == NULL )					// is data buffer to store result
		return( FALSE );

	twirequest = TWI_READ;
	twiload    = load;					// where to store result

	twi_Start( device );					// launch xfer	
	
	if ( twitimeout )	
		startSpinTimer(&twiflag, TWI_TIMEOUT, twitimeout);// how long to wait in loop
	
	while( !twiflag );					// spin waiting for conversion or timeout
	
	if ( twiflag & TWI_READ )				// wait finished due to conversion or timeout?
		return( TRUE );
	else
		return( FALSE );
}	

/*****************************************************************************
 * NAME:       twi_Write
 *
 * SYNOPSYS:
 *    uint8 twi_Write ( twi_list device, twi_load *load, uint8 twitimeout )
 *
 * DESCRIPTION:
 *    This function will write directly to twi 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 15, 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean twi_Write ( twi_list device, twi_load *load, uint8 twitimeout ) 
{
	if ( device >= twimax )
		return( FALSE );
		
	if ( load == NULL )					// is data buffer to store result
		return( FALSE );

	twirequest = TWI_WRITE;
	twiload    = load;					// where to store result

	twi_Start( device );					// launch xfer
		
	if ( twitimeout )
		startSpinTimer(&twiflag, TWI_TIMEOUT, twitimeout);// how long to wait in loop
	
	while( !twiflag );					// spin waiting for conversion or timeout
		
	stopSpinTimer();

	if ( twiflag & TWI_WRITE )				// wait finished due to conversion or timeout?
		return( TRUE );
	else
		return( FALSE );
}	

