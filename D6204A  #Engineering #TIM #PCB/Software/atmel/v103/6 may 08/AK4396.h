#ifndef __AK4396_H
#define __AK4396_H

#define CAD0	  0
#define CAD1	  0

// AK4396 CONSTANTS

#define AK4396_CLK_LOW		   PORTB &= ~BIT2
#define AK4396_CLK_HIGH		   PORTB |= BIT2
#define AK4396_DATA_LOW		   PORTB &= ~BIT1
#define AK4396_DATA_HIGH	   PORTB |= BIT1

#define AK4396_CS_LOW		   PORTB &= ~BIT3
#define AK4396_CS_HIGH		   PORTB |= BIT3
#define AK4396_RS_LOW		   PORTB &= ~BIT0
#define AK4396_RS_HIGH		   PORTB |= BIT0

#define NORMAL_SPEED		   0
#define DOUBLE_SPEED		   1
#define QUAD_SPEED			   2

extern void init_AK4396(void);
extern void AK4396_write(unsigned char address, unsigned char data);
extern void AK4396_write_data(unsigned char data_out);
extern void REFRESH_AK4396(void);
extern void AK4396_RESET(unsigned int time);
extern unsigned char AK4396_attenuation_table(unsigned char raw_data_decibels);
extern void AK4396_POWER_DOWN(void);

extern unsigned char AK4396_left_ch_attenuation;
extern unsigned char AK4396_right_ch_attenuation;

#endif
