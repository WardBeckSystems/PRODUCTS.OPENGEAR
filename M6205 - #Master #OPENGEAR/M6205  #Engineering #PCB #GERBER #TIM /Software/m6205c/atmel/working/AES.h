// AES.h
#ifndef __AES_H
#define __AES_H

unsigned char getAES1Status(void);

unsigned char getAES2Status(void);

void setAES1Status(unsigned char data);

void setAES2Status(unsigned char data);

void setAES1SRCBypass(unsigned char data);

void setAES2SRCBypass(unsigned char data);
	 	 
void checkAES1SRCBypass(void);

void checkAES2SRCBypass(void);

	
#endif
	