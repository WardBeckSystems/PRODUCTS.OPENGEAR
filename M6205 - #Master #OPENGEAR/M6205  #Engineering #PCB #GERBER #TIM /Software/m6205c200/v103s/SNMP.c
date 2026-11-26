//SNMP.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard1.h"

void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

extern MultiFrameMessage Current_Message_Parameter;

/*****************************************************************************/
void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "25030.1.1.2";
 
 *(Current_Message + 0) = 0x00;
 
 string_length = strlen(p);
 *(Current_Message + 1) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 2 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 2 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 1) + 2;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.2.1.8";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.3";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.2";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.7";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.8";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_21F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.25";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "0.1";
// char *p = "1.4.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "0.2";
// char *p = "1.4.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "0.3";
// char *p = "1.4.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.2";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.4.1.3";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.4.1.4";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.4.1.4";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.9";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.10";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_64_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.27";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.11";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.12";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.13";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.14";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.15";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.16";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.17";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.18";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
	