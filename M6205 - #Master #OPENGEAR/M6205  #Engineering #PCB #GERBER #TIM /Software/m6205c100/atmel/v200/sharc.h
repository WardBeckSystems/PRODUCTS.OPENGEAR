#ifndef __SHARC_H
#define __SHARC_H

#define SHARC_RESET_PORT	PORTB
#define	sharc_reset 		BIT3

extern void init_SHARC(void);
extern void SHARC_RESET(unsigned int delay);


#endif
