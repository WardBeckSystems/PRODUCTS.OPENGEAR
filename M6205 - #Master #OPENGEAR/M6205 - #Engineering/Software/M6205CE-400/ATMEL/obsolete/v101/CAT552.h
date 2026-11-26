#ifndef __CAT552_H
#define __CAT552_H

#define CAT552_RESET_PORT	PORTC
#define	cat552_reset_pin	BIT1

#define CAT1					BIT0
#define CAT2					BIT1
#define NO_CAT					0

#define ERROR				0
#define OK					1

#define DOLBY_DECODER_ERROR_PIN	 		 PINC & BIT2
#define DOLBY_ERROR_COUNTER				 2000
#define DOLBY_AUDIO_CAT_ERROR_FLAG 		 ALTERA18 & BIT6
#define DOLBY_CAT_AUDIO_ERROR_COUNTER	 10000
#define DOLBY_AUDIO_SILENCE_ERROR_FLAG 	 ALTERA18 & BIT5

extern unsigned char reset_552;
extern unsigned char Dolby_decoder_functioning, pDolby_decoder_functioning;
extern unsigned char dialnorm_enable, pdialnorm_enable;
extern unsigned char dialnorm_settings;
extern unsigned char pDolby_card_installed;
extern unsigned char prologic_disable;
extern unsigned char Dolby_card_stable;
extern unsigned char cat552_map_error_flag;
extern unsigned char cat552_error_flag;

extern unsigned char dolby_read;
extern unsigned char dolby_changed;
extern unsigned int  dolby_change_counter;

extern unsigned char dolby_audio_cat_error;
extern unsigned int dolby_audio_cat_error_counter;
extern unsigned char dolby_error_check_complete;
extern unsigned int dolby_audio_cat_not_error_counter;
extern unsigned char cat_error_counter;

extern unsigned char Dolby_card_status, pDolby_card_status;

extern void RESET_DOLBY(void);
extern void DOLBY_DECODER_STATUS(void);
extern void DOLBY_DECODER_STABILITY(void);
extern void timer3_init(void);
extern void init_DOLBY(void);
extern void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);

extern void init_CAT552(void);
extern void CAT552_RESET(unsigned int delay);


#endif
