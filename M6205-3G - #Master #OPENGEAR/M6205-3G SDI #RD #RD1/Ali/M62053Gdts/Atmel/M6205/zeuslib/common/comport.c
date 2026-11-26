// Filename: comport.c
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
//      Implements the serial port driver for the Atmel AVR.


#include <ioCAN128v.h>
#include <macros.h>
#include <string.h>
#include <stdio.h>

#include "common/comport.h"
#include "common/gearos.h"

/*********************************************************************
* interrupts in this module
*********************************************************************/
#define USART0_RX   22  // rx data available
#define USART0_DRE  23  // tx data register empty

#pragma interrupt_handler usart1_rx:USART0_RX
#pragma interrupt_handler usart1_tx:USART0_DRE

/*********************************************************************
* UART clock - asynchronous serial uses the processor clock
*********************************************************************/
#define USART_CLK 8000000L

/*********************************************************************
* Receive errors
*********************************************************************/
#define RXERR_FE   BIT(FE0)   // frame error
#define RXERR_PE   BIT(UPE0)  // parity
#define RXERR_OR   BIT(DOR0)  // overrun
#define RXERR     (RXERR_FE | RXERR_PE | RXERR_OR) // any error

/*********************************************************************
* structures used to store data
*********************************************************************/
typedef struct
{
  long frame;
  long parity;
  long overrun;
  long breaks;
} RxErrors;

/*********************************************************************
* associated os task
*********************************************************************/
static uint8 taskid = NO_TASKID;

/*********************************************************************
* port state
*********************************************************************/
#define PORT_CLOSED  0
#define PORT_OPEN    1
static int portState = PORT_CLOSED;
static long baudRate = 38400L;

/*********************************************************************
* transmitter state
*********************************************************************/
#define TX_OFF 0
#define TX_ON  1
static int txState = TX_OFF;

/*********************************************************************
* receive and transmit buffers
*********************************************************************/
// size of buffers (must be a power of 2)
#define RXSIZE   128
#define TXSIZE   128

// used to clip read and write indices on wrap
#define RXCLIP  (RXSIZE - 1)
#define TXCLIP  (TXSIZE - 1)

// flow control thresholds
#define RXQHI   (3 * RXSIZE / 4)
#define RXQLO   (RXSIZE / 4)
#define TXQLO   (TXSIZE / 4)

// actual receive and transmit buffers
static char rxbuff[RXSIZE];
static char txbuff[TXSIZE];

// receive buffer read and write indices
static int rxrdix = 0;
static int rxwrix = 0;

// transmit buffer read and write indices
static int txrdix = 0;
static int txwrix = 0;

// keep track of whether or not we should block
static boolean blocking = FALSE;

/*********************************************************************
* flow control
*********************************************************************/
#define CH_XON  0x11
#define CH_XOFF 0x13

static boolean enable_xonxoff = FALSE;
// indicates whether we need to send XON
static boolean send_xon       = FALSE;
// indicates whether we need to send XOFF
static boolean send_xoff      = FALSE;
// the last flow control character sent
static int fc_sent = 0;
// the last flow control character received
static int fc_rcvd = 0;

// place to store the receive errors
static RxErrors rxErr;

/*********************************************************************
* carriage return / line feed for output
*********************************************************************/
static char CRLF[2] = { CR_CHAR, LF_CHAR };

/*********************************************************************
* interrupt counters for debug only
*********************************************************************/
static unsigned long rxCount = 0;
static unsigned long txCount = 0;

/*********************************************************************
* inline method to get next rx index
*********************************************************************/
#define nextRx(val) (((val) + 1) & RXCLIP)

/*********************************************************************
* inline method to get next tx index
*********************************************************************/
#define nextTx(val) (((val) + 1) & TXCLIP)

/** turn transmitter interrupts off */
static void stopTx(void)
{
  txState = TX_OFF;       // mark the txState as ON
  UCSR0B &= ~BIT(UDRIE0); // disable DR empty interrupt
}

/** write a character to the tx buffer to prime the transmitter */
static void startTx(void)
{
  if (txState == TX_OFF && fc_rcvd != CH_XOFF)
  {
    txState = TX_ON;       // mark the txState as ON
    UCSR0B |= BIT(UDRIE0); // disable DR empty interrupt
  }
}

/*********************************************************************
* receive interrupt service routine
*********************************************************************/
void usart1_rx (void)
{
  char input;

  rxCount++;

  // first check for errors and increment counters
  if (UCSR0A & RXERR)
  {
    // frame error
    if (UCSR0A & RXERR_FE)
      rxErr.frame++;
    // parity error
    if (UCSR0A & RXERR_PE)
      rxErr.parity++;
    // overrun error
    if (UCSR0A & RXERR_OR)
      rxErr.overrun++;
  }

  // now save the character and increment the write index
  input = UDR0;

  // handle flow control signals from peer
  if (enable_xonxoff && input == CH_XON)
  {
    fc_rcvd = CH_XON;
    startTx();
  }
  else if (enable_xonxoff && input == CH_XOFF)
  {
    fc_rcvd = CH_XOFF;
    stopTx();
  }

  // enqueue the character
  else
  {
    rxbuff[rxwrix] = input;
    rxwrix = nextRx(rxwrix);

    // if buffer is getting too full, tell peer to stop
    if (enable_xonxoff && comAvail() > RXQHI && fc_sent != CH_XOFF)
    {
      send_xoff = TRUE;
      startTx();
    }

    // notify the OS on end-of-line
    if (input == CR_CHAR)
       osSignal(taskid);
  }
}

/*********************************************************************
* transmit interrupt service routine
*********************************************************************/
void usart1_tx (void)
{
  txCount++;

  // send xon or xoff if requested
  if (send_xon)
  {
    UDR0    = CH_XON;
    fc_sent = CH_XON;
    send_xon = FALSE;
  }

  else if (send_xoff)
  {
    UDR0    = CH_XOFF;
    fc_sent = CH_XOFF;
    send_xoff = FALSE;
  }

  // if there is a character to send, send it and increment the read index
  else if (txrdix != txwrix)
  {
    UDR0   = txbuff[txrdix];
    txrdix = nextTx(txrdix);
  }

  // otherwise turn transmitter interrupts off
  else
  {
    txState = TX_OFF;
    UCSR0B &= ~BIT(UDRIE0);
  }
}

/*********************************************************************
* private internal functions
*********************************************************************/

/* set the internal baud rate to the specified value */
static void setBaud(long baud)
{
  if (baud < MINBAUD)
    baud = MINBAUD;
  if (baud > MAXBAUD)
    baud = MAXBAUD;
  baudRate = baud;
}

/** set the baud rate to the specified value */
static void setClockDivisor(void)
{
  // baud rate calculation from datasheet, Table 76
  long divisor = (USART_CLK / 8 / baudRate - 1) / 2;
  UBRR0L = divisor & 0xff;
  UBRR0H = (divisor >> 8) & 0xff;
}

/*********************************************************************
* public functions
*********************************************************************/

/**
 * initialize the com port with the specified baud rate
 */
void comInit(long baud)
{
  setBaud(baud);
  rxrdix = 0;
  rxwrix = 0;
  txrdix = 0;
  txwrix = 0;
}

/**
 * set the task id if we are running with gear OS
 */
void comSetTaskId(unsigned char tid)
{
   taskid = tid;
}

/**
 * open the com port
 */
void comOpen(void)
{
  if (portState == PORT_OPEN)
    return;

  // clear the rx error counters
  rxErr.frame   = 0;
  rxErr.parity  = 0;
  rxErr.overrun = 0;
  rxErr.breaks  = 0;

  setClockDivisor();                   // set UBRR

  UCSR0B  = BIT(RXEN0) | BIT(TXEN0);   // enable transmit and receive
  UCSR0C  = BIT(UCSZ01) | BIT(UCSZ00); // set mode to 8N1
  UCSR0B |= BIT(RXCIE0);               // enable receive interrupt

  // mark the port as open
  portState = PORT_OPEN;
}

/**
 * close the com port
 */
void comClose(void)
{
  // Disable USART RXD/TXD and associated interrupts
  UCSR0B = 0;

  // mark the port as closed
  portState = PORT_CLOSED;
}

/**
 * set the baud rate to the specified value
 */
void comSetBaud(long baud)
{
  setBaud(baud);

  if (portState == PORT_OPEN)
  {
    setClockDivisor();
  }
}

/**
 * turn blocking transmission on or off
 */
void comSetBlocking(boolean shouldBlock)
{
  blocking = shouldBlock;
}

/**
 * turn software flow control on or off
 */
void comSetFlowControl(boolean fcEnabled)
{
  enable_xonxoff = fcEnabled;
}

/**
 * returns the number of characters available to read
 */
int comAvail(void)
{
  return (rxwrix - rxrdix + RXSIZE) & RXCLIP;
}

/**
 * returns the number of characters buffered to send
 */
int comTxQueue(void)
{
  return (txwrix - txrdix + TXSIZE) & TXCLIP;
}

/**
 * read one character from the port.
 * returns the character read or EOF if none available
 */
int comGetc(void)
{
  if (rxrdix != rxwrix)
  {
    int input = 0xff & rxbuff[rxrdix];
    rxrdix = nextRx(rxrdix);

    if (enable_xonxoff)
    {
      if (comAvail() < RXQLO && fc_sent != CH_XON)
      {
        send_xon = TRUE;
        startTx();
      }
    }
    return input;
  }
  return EOF;
}

/**
 * read up to length characters from the port.
 * returns the number of characters read.
 */
int comRead(char* buffer, int length)
{
  int count = 0;
  int input;
  while (count < length && (input = comGetc()) >= 0)
  {
    buffer[count] = input;
    count++;
  }
  return count;
}

/**
 * read one character from the port and echo it.
 * returns the character read or EOF if none available
 */
int comGetche(void)
{
  int input = comGetc();
  if (input >= 0)
    putchar(input);
  return input;
}

/**
 * reads a line of up to MAXLINE characters, terminated
 * by a carriage return, into the given LineBuffer.
 * The carriage return is replaced by a null character.
 * Characters are (optionally) echoed as they are read.
 * Backspace editing is supported.
 *
 * returns a pointer to the text, or NULL if no line is available.
 */
char* _comGetline(LineBuffer *line, boolean echo)
{
  static char prev = 0;
  int index  = line->next;
  char* buff = line->buff;

  // read characters into the buffer
  while(index < MAXLINE)
  {
    int  rval  = comGetc();
    char input = rval & 0xff;

    // just return if no input
    if (rval < 0)
    {
      line->next = index;
      return NULL;
    }

    // treat CR or LF as end-of-line
    if (input == CR_CHAR || input == LF_CHAR)
    {
      if (prev + input == LF_CHAR + CR_CHAR)
      {
        prev = 0;
      }
      else
      {
        prev = input;
        if (echo)
          putchar(CR_CHAR);
        break;
      }
    }

    // echo backspace properly
    else if (input == BS_CHAR)
    {
      if (index > 0)
      {
        index--;
        if (echo)
        {
          putchar(BS_CHAR);
          putchar(' ');
          putchar(BS_CHAR);
        }
      }
    }

    // append normal characters to the string
    else
    {
      buff[index] = input;
      prev = input;
      index++;
      if (echo)
        putchar(input);
    }
  }

  // if buffer is full, return it as a line
  buff[index] = 0;
  line->next  = 0;
  return buff;
}

/**
 * reads a line of up to MAXLINE characters, terminated
 * by a carriage return, into the given LineBuffer.
 * The carriage return is replaced by a null character.
 * Characters are echoed as they are read.
 * Backspace editing is supported.
 *
 * returns a pointer to the text, or NULL if no line is available.
 */
char* comGetline(LineBuffer *line)
{
  return _comGetline(line, TRUE);
}

/**
 * same as comGetline() except characters are not echoed.
 */
char* comGetlineNoEcho(LineBuffer *line)
{
  return _comGetline(line, FALSE);
}

/**
 *  write the specified character to the port.
 *  returns the character written or -1 if tx queue is full.
 */
static int _putchar(int data)
{
  int wrnext = nextTx(txwrix);
  if (wrnext == txrdix)
    return EOF;

  data &= 0xff;
  txbuff[txwrix] = data;
  txwrix = wrnext;

  // turn on the transmitter if it is off
  if (txState == TX_OFF)
    startTx();

  return data;
}

/**
 *  write the specified character to the port.
 *  returns the character written or -1 if tx queue is full.
 *  This handles the case of blocking/nonblocking.
 */
int comPutc(char data)
{
   // translate LF to CR
   if (data == LF_CHAR)
      data = CR_CHAR;
    
   if (!blocking)
      return _putchar(data);

   else
   {
      int rc = EOF;
	
      while (rc < 0)
        rc = _putchar(data);
	  
      return data;
   }
}

/** return the number of frame errors since open or reset */
int comGetFrameErrors()
{
   return rxErr.frame;
}

/** return the number of parity errors since open or reset */
int comGetParityErrors()
{
  return rxErr.parity;
}

/** return the number of overrun errors since open or reset */
int comGetOverrunErrors()
{
  return rxErr.overrun;
}

/** return the number of break signals since open or reset */
int comGetBreaks()
{
  return rxErr.breaks;
}
