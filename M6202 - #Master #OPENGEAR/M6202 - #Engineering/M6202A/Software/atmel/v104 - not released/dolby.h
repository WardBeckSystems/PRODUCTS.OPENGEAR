#ifndef __DOLBY_H
#define __DOLBY_H

#define CAT1					BIT0
#define CAT2					BIT1
#define NO_CAT					0

#define ERROR				0
#define OK					1

#define DOLBY_INSTALLED	       		PINC & BIT2

extern unsigned char reset_552;
extern unsigned char Dolby_card_installed;
extern unsigned char dialnorm_enable, pdialnorm_enable;
extern unsigned char dialnorm_settings;
extern unsigned char pDolby_card_installed;
extern unsigned char prologic_disable;

extern void RESET_DOLBY(void);
extern void DOLBY_DECODER_STATUS(void);

#endif

