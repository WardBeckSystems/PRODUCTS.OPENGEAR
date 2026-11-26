// CAT552.h
#ifndef __CAT552_H
#define __CAT552_H

void CAT552init(void);

void CAT552reset(unsigned int delay);

void setCAT552AudioStatus(unsigned char data);

void setCAT552MapErrorStatus(unsigned char data);

unsigned char getCAT552AudioStatus(void);
	
unsigned char getCAT552MapErrorStatus(void);

void ResetCAT552ErrorCheck(void);

unsigned char getCAT552StatusChange(void);

void clearCAT552StatusChange(void);

unsigned char getCAT552CardStatus(void);

	
#endif

