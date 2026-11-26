#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include <string.h>

#include "dstest.h"
#include "dtsboard.h"
#include "util.h"
#include "bits.h"

#define MSG_HDR                 0xF0
#define SLASH_CHAR              0x2F
#define CARRIAGE_RETURN         0x0D

static unsigned char spi_data[CMD_BUFFER_SIZE];
#define RETURN_DATA &spi_data[4]

/******************************************************************************/ 
static unsigned long Bytes_to_Integer(unsigned char * p, short bytecnt)
{
	unsigned long returnval = 0,i;

	for(i=0; i<bytecnt; i++)
	{
		returnval |= (unsigned long)(*(p + i)) << (i*8);
	}

	return returnval;
}
/******************************************************************************/ 
void spi_selectChip(void)
{
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;
}
/******************************************************************************/ 
void spi_unselectChip(void)
{
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;
   DTS_CS_H;
}
/******************************************************************************/ 
void spi_write(unsigned char b)
{
   unsigned char p;
   
   p = PINB & 0x3F;

   if (b & BIT7)   //Data 7
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   p &= ~BIT0; //CS LOW
   
   DTS_CS_L;

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT7)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   	   
   p = PINB & 0x3F;

   if (b & BIT6)   //Data 6
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT6)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x3F;

   if (b & BIT5)   //Data 5
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT5)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x3F;

   if (b & BIT4)   //Data 4
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT4)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x3F;

   if (b & BIT3)   //Data 3
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT3)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x3F;

   if (b & BIT2)   //Data 2
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT2)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x3F;

   if (b & BIT1)   //Data 1
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT1)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x3F;

   if (b & BIT0)   //Data 0
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT0)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH
   PORTB = p;

   p = PINB & 0x3F;

   if (b & BIT0)
       p |= BIT2;
   else 
       p |= BIT2;
   p |= BIT1; //CLK HIGH
   PORTB = p;
/////////////////////////////////////////////   
}
/******************************************************************************/ 
void spi_read(unsigned short *b)
{
   unsigned short t = 0;

   DTS_CS_L;
   DTS_CLK_L_FIRST;	
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT7;
	  
   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT6;

   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT5;

   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT4;

   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT3;

   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT2;

   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT1;

   DTS_CLK_L;
   
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   DTS_CLK_H;

   NOP();
   NOP();
   NOP();

   if (DTS_DATA_IN)
      t |= BIT0;
   
   DTS_DATA_OUT_1;

	*b = t;

}
/******************************************************************************/ 
void spi_drv_writebytes(unsigned char *buff, unsigned short len)
{
	unsigned short i;

	for(i=0;i<len;i++)
	{
		spi_selectChip();
		spi_write(buff[i]);
		spi_unselectChip();
	}
}
/******************************************************************************/ 
void spi_drv_readbytes(unsigned char *buff, unsigned short len)
{
	unsigned short i, d;
	unsigned short dummy_data = 0x00;

	for(i=0;i<len;i++)
	{
		spi_selectChip();
		spi_read(&d);
		spi_unselectChip();
		buff[i] = d;
	}
	
/*	spi_selectChip();
	spi_read(&d);
	spi_unselectChip();
	spi_selectChip();
	spi_read(&d);
	spi_unselectChip();
	spi_selectChip();
	spi_read(&d);
	spi_unselectChip(); */
    
}
/******************************************************************************/ 
static BOOL Master_Transfer (void)
{
    BOOL valid = FALSE;
    unsigned char boardtype;
	int i;

//	for (i = 0; i < CMD_BUFFER_SIZE; i++)
//       cprintf("dataout[%03d] = %02X\n",i,spi_data[i]);
	
    wait(5000);
    wait(5000);
    wait(5000);
    wait(5000);
    wait(5000);
    wait(5000);

    spi_drv_writebytes(spi_data, CMD_BUFFER_SIZE);
    boardtype = spi_data[2];
    
//	cprintf("wait start\n");
    wait(5000);
    wait(5000);
    wait(5000);
    wait(5000);
    wait(5000);
//	cprintf("wait end\n");

   	spi_drv_readbytes(spi_data, CMD_BUFFER_SIZE);

//	for (i = 0; i < CMD_BUFFER_SIZE; i++)
//       cprintf(" datain[%03d] = %02X\n",i,spi_data[i]);

   	if(boardtype == spi_data[2])
   		valid = TRUE;

    return valid;
}
/******************************************************************************/ 
static unsigned char CalcCheckSum(unsigned char *binary_buf, int size)
{
	long acc = 0xAA;			/* Prime the accumulator */
	for( ; size>0; size -= 1)		/* Accumulate the sum */
		acc += *binary_buf++;

	while(acc > 255)			/* Carry? */
		acc -= 255;		/* Yes. Subtract 256 & add 1 */

	return  ~(unsigned char)acc;	/* Return the sum */
}
/******************************************************************************/ 
static void Build_Master_write_message (unsigned char opcode, //opcode for the command
							  unsigned char n_boardtype,	//board type
                              unsigned char msg_length,	//length of the completed packet.
                              unsigned char data_length,	//length of the cmd_data buffer
                              unsigned char *cmd_data)		//command specific data
{

    int i;

    for (i=0; i<CMD_BUFFER_SIZE; i++)
	   spi_data[i] = 0x00;
	    
	spi_data[0] = SLASH_CHAR;
    spi_data[1] = MSG_HDR;
    spi_data[2] = n_boardtype;
	spi_data[3] = opcode;

	for (i=0;i<data_length; i++)
    {
        spi_data[i+4] = cmd_data[i];
    }
    spi_data[msg_length-2] = CalcCheckSum(&spi_data[0], msg_length);
//    spi_data[msg_length-2] = 0x0E; //Ali-Add
	spi_data[msg_length-1] = CARRIAGE_RETURN;
//	spi_data[msg_length] = 0x0E;
//	spi_data[msg_length+1] = 0x0D;

/*    spi_data[116] = 0x2F;
	spi_data[117] = 0xF0;
	spi_data[118] = 0x00;
	spi_data[119] = 0xFF;
	spi_data[120] = 0xF2;
	spi_data[121] = 0x0D; */
}
/******************************************************************************/
BOOL Get_ModelNumber (unsigned char boardtype, unsigned short* modnum)
{
   Build_Master_write_message(GET_MODEL_NUMBER_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*modnum =  Bytes_to_Integer(RETURN_DATA,2);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_InputMode (unsigned char boardtype, unsigned long* input)
{
   Build_Master_write_message(GET_UPMIX_INPUT_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*input =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_InputMode(unsigned char boardtype, unsigned long input)
{
	unsigned char data_buffer[4];

	data_buffer[0] = input & 0xFF;
	data_buffer[1] = (input >> 8) & 0xFF;
	data_buffer[2] = (input >> 16) & 0xFF;
	data_buffer[3] = (input >> 24) & 0xFF;

	Build_Master_write_message(SET_UPMIX_INPUT_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Set_OutputMode (unsigned char boardtype, unsigned long output)
{
	unsigned char data_buffer[4];

/*	data_buffer[0] = output & 0xFF;
	data_buffer[1] = (output >> 8) & 0xFF;
	data_buffer[2] = (output >> 16) & 0xFF;
	data_buffer[3] = (output >> 24) & 0xFF; */

	data_buffer[0] = output & 0xFF;
	data_buffer[1] = output & 0xFF;
	data_buffer[2] = output & 0xFF;
	data_buffer[3] = output & 0xFF;

	Build_Master_write_message(SET_UPMIX_OUTPUT_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe)
{
	unsigned char data_buffer[4];

	data_buffer[0] = lfe & 0xFF;
	data_buffer[1] = (lfe >> 8) & 0xFF;
	data_buffer[2] = (lfe >> 16) & 0xFF;
	data_buffer[3] = (lfe >> 24) & 0xFF;

	Build_Master_write_message(SET_LFE_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Get_LfeMode (unsigned char boardtype, unsigned long* lfe)
{
   Build_Master_write_message(GET_LFE_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*lfe =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_OutputMode (unsigned char boardtype, unsigned long* output)
{
   Build_Master_write_message(GET_UPMIX_OUTPUT_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*output =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum)
{
   Build_Master_write_message(GET_SERIAL_NUMBER_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*sernum =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_HardwareREV (unsigned char boardtype, unsigned char* hardrev)
{
   Build_Master_write_message(GET_HARDWARE_REVISION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*hardrev =  Bytes_to_Integer(RETURN_DATA,1);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev)
{
   Build_Master_write_message(GET_FIRMWARE_REVISION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*firmrev =  Bytes_to_Integer(RETURN_DATA,3);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg)
{
   Build_Master_write_message(GET_DTS_ALGORITHM_REVISION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*dtsalg =  Bytes_to_Integer(RETURN_DATA,3);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/

