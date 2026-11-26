#line 55 "C:\iccv7avr715\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 152 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.h"
typedef struct {
 unsigned char length;




 unsigned char destination_address;
 unsigned char source_address;
 unsigned char priority;
 unsigned char flags;
 unsigned char message_type;
 unsigned char buffer[8];
 unsigned char canbus_status;
 } CanBuffer;

typedef struct {
 unsigned int length;
 unsigned int CRC;
 unsigned char message_error;
 unsigned int received_length;
 } MultiFrameMessage;

typedef struct {
 unsigned char Product_Name[16];
 unsigned char type;
 unsigned char revision[2];
 unsigned long compatibility;
 unsigned long date;
 unsigned long length;
 unsigned long target;
 unsigned int CRC;
 unsigned int HCRC;
 unsigned char page[2];
 } UpgradeBuffer;

#line 66 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\upgrade.c"
CanBuffer Upgrade_MOb_buffer[15];
unsigned char bootloader_state = 1;
unsigned char Upgrade_reboot_device = 0;

MultiFrameMessage Response_Bootloader;
MultiFrameMessage Receive_Bootloader;
char Receive_Bootloader_Message[40];
char Response_Bootloader_Message[40];
UpgradeBuffer Bootloader;


MultiFrameMessage Receive_Bootloader_Data;
char Receive_Bootloader_Data_Message[260];


extern unsigned char mod_address;
extern unsigned char MOB_error;
extern unsigned char CANPAGE_temp;
extern unsigned char completed_CAN_tx;
extern unsigned char destination_address;
extern unsigned char message_type;
extern unsigned char flags;
extern unsigned char message_type_response;
extern unsigned char length;
extern unsigned char frame_count;
extern unsigned int rx_pointer_index;

void UPGRADE_CANreset(void);
void Upgrade_CANRX_isr(void);
void Upgrade_CANRX(unsigned char MOB_identifier);
void Upgrade_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void Upgrade_CANTX(unsigned char MOB_identifier);
void UPGRADE_main(void);
void Bootloader_Reboot(void);

MultiFrameMessage Upgrade_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
 char *message_buffer, unsigned char flags, unsigned MOB_index,
 unsigned int buffer_size);

int Upgrade_getMessageCrc1(char* data, int length, int crc);

extern const int crcTable[];






void UPGRADE_main(void)
{
 while(1){
 asm("wdr");

 Bootloader_Reboot();
 }
}

void Upgrade_CANRX(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;

 message_length = ((*(volatile unsigned char *)0xef) & 0x0F);
 Upgrade_MOb_buffer[MOB_identifier].destination_address = ((*(volatile unsigned char *)0xf2) & 0x3F);

 if ((message_length != 0) && (Upgrade_MOb_buffer[MOB_identifier].destination_address == mod_address)){


 completed_CAN_tx = 0; 






 Upgrade_MOb_buffer[MOB_identifier].length = message_length;

 Upgrade_MOb_buffer[MOB_identifier].flags = (((*(volatile unsigned char *)0xf0) & 0xF8) >> 3);
 Upgrade_MOb_buffer[MOB_identifier].message_type = (*(volatile unsigned char *)0xf1);
 Upgrade_MOb_buffer[MOB_identifier].destination_address = ((*(volatile unsigned char *)0xf2) & 0x3F);
 Upgrade_MOb_buffer[MOB_identifier].source_address = (((*(volatile unsigned char *)0xf3) & 0x0F) << 2) | (((*(volatile unsigned char *)0xf2) & 0xC0) >> 6);
 Upgrade_MOb_buffer[MOB_identifier].priority = (((*(volatile unsigned char *)0xf3) & 0xC0) >> 6);

 destination_address = Upgrade_MOb_buffer[MOB_identifier].source_address;
 message_type = Upgrade_MOb_buffer[MOB_identifier].message_type;
 flag = Upgrade_MOb_buffer[MOB_identifier].flags;












 for (i = 0; i < 8; i++){
 asm("wdr");
 Upgrade_MOb_buffer[MOB_identifier].buffer[i] = 0x00;
 }
 for (i = 0; i < message_length; i++){
 asm("wdr");
 (*(volatile unsigned char *)0xed) = ((*(volatile unsigned char *)0xed) | i);
 Upgrade_MOb_buffer[MOB_identifier].buffer[i] = (*(volatile unsigned char *)0xfa);
 }




 Upgrade_DASHBOARD_RESPONSE_SETUP(MOB_identifier);
 }
}

void Upgrade_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;

 flags = 3;
 switch(message_type){
 case 0x43:
 message_type_response = (0x80 | message_type);
 length = 1;
 frame_count = 0;

 Upgrade_MOb_buffer[11].buffer[0] = 0x00; 
 Upgrade_reboot_device = 1;
 break;
 case 0x40:
 message_type_response = (0x80 | message_type);
 length = 1;

 frame_count = 0;

 Upgrade_MOb_buffer[11].buffer[0] = 0x00; 

 if (Upgrade_MOb_buffer[MOB_index].flags == 0x02){
 index = 0;
 while (index < sizeof(Receive_Bootloader_Message)){
 *(Receive_Bootloader_Message+index) = 0;
 index++;
 } 

 Receive_Bootloader = Upgrade_MultiFrameMessageReception(Receive_Bootloader, Receive_Bootloader_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);



 }

 else{
 Receive_Bootloader = Upgrade_MultiFrameMessageReception(Receive_Bootloader, Receive_Bootloader_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
 if (Upgrade_MOb_buffer[MOB_index].flags == 1){








 if (Receive_Bootloader.received_length != Receive_Bootloader.length){
 Upgrade_MOb_buffer[11].buffer[0] = 0x02;


 Upgrade_reboot_device = 1;
 }
 else{
 message_crc = Upgrade_getMessageCrc1(Receive_Bootloader_Message, Receive_Bootloader.length, 0);
 if (message_crc == Receive_Bootloader.CRC){
 Response_Bootloader.CRC = Receive_Bootloader.CRC;
 Response_Bootloader.length = Receive_Bootloader.length;

 index = 0;
 while (index < sizeof(Receive_Bootloader_Message)){
 *(Response_Bootloader_Message+index) = *(Receive_Bootloader_Message+index);
 index++;
 } 

 index = 0;
 while (index < 16){
 *(Bootloader.Product_Name+index) = *(Response_Bootloader_Message+index);
 index++;
 } 

 Bootloader.type = Response_Bootloader_Message[16];

 Bootloader.revision[0] = Response_Bootloader_Message[18];
 Bootloader.revision[1] = Response_Bootloader_Message[19];

 Bootloader.compatibility = Response_Bootloader_Message[20];
 Bootloader.compatibility = (Bootloader.compatibility << 8) | Response_Bootloader_Message[21];
 Bootloader.compatibility = (Bootloader.compatibility << 8) | Response_Bootloader_Message[22];
 Bootloader.compatibility = (Bootloader.compatibility << 8) | Response_Bootloader_Message[23];

 Bootloader.date = Response_Bootloader_Message[24];
 Bootloader.date = (Bootloader.date << 8) | Response_Bootloader_Message[25];
 Bootloader.date = (Bootloader.date << 8) | Response_Bootloader_Message[26];
 Bootloader.date = (Bootloader.date << 8) | Response_Bootloader_Message[27];

 Bootloader.length = Response_Bootloader_Message[28];
 Bootloader.length = (Bootloader.length << 8) | Response_Bootloader_Message[29];
 Bootloader.length = (Bootloader.length << 8) | Response_Bootloader_Message[30];
 Bootloader.length = (Bootloader.length << 8) | Response_Bootloader_Message[31];

 Bootloader.target = Response_Bootloader_Message[32];
 Bootloader.target = (Bootloader.target << 8) | Response_Bootloader_Message[33];
 Bootloader.target = (Bootloader.target << 8) | Response_Bootloader_Message[34];
 Bootloader.target = (Bootloader.target << 8) | Response_Bootloader_Message[35];

 Bootloader.CRC = Response_Bootloader_Message[36];
 Bootloader.CRC = Bootloader.CRC << 8;
 Bootloader.CRC = Bootloader.CRC | Response_Bootloader_Message[37];

 Bootloader.HCRC = Response_Bootloader_Message[38];
 Bootloader.HCRC = Bootloader.HCRC << 8;
 Bootloader.HCRC = Bootloader.HCRC | Response_Bootloader_Message[39];

 Bootloader.page[1] = 0;
 Bootloader.page[0] = 0;





 length = 3;
 frame_count = 0; 

 if (bootloader_state == 1){
 Upgrade_MOb_buffer[11].buffer[0] = 0x14; 
 Upgrade_MOb_buffer[11].buffer[1] = 0x07; 
 Upgrade_MOb_buffer[11].buffer[2] = 0xD0; 
 bootloader_state = 0;
 }
 else if (bootloader_state == 0){
 length = 1;
 Upgrade_MOb_buffer[11].buffer[0] = 0x00; 
 bootloader_state = 2;
 }
 } 
 else{




 length = 1;
 frame_count = 0; 

 Upgrade_MOb_buffer[11].buffer[0] = 0x12; 




 }
 }
 }
 }
 break;
 case 0x41:










 if (Upgrade_MOb_buffer[MOB_index].flags == 0x02){
 index = 0;
 while (index < sizeof(Receive_Bootloader_Data_Message)){
 asm("wdr");
 *(Receive_Bootloader_Data_Message+index) = 0;
 index++;
 } 

 Receive_Bootloader_Data = Upgrade_MultiFrameMessageReception(Receive_Bootloader_Data, Receive_Bootloader_Data_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
 }

 else{
 Receive_Bootloader_Data = Upgrade_MultiFrameMessageReception(Receive_Bootloader_Data, Receive_Bootloader_Data_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
 if (Upgrade_MOb_buffer[MOB_index].flags == 1){

















 if (Receive_Bootloader_Data.received_length != Receive_Bootloader_Data.length){
 message_type_response = (0x80 | message_type);
 Upgrade_MOb_buffer[11].buffer[0] = 0x02;
 length = 1;





 bootloader_state = 1;
 Upgrade_reboot_device = 1;
 }
 else{
 message_crc = Upgrade_getMessageCrc1(Receive_Bootloader_Data_Message, Receive_Bootloader_Data.length, 0);
 if (message_crc == Receive_Bootloader_Data.CRC){
 if (Bootloader.type == Receive_Bootloader_Data_Message[1]){
 message_type_response = (0x80 | message_type);
 length = 4;

 frame_count = 0;

 Bootloader.page[0] = Receive_Bootloader_Data_Message[2];
 Bootloader.page[1] = Receive_Bootloader_Data_Message[3];

 Upgrade_MOb_buffer[11].buffer[0] = 0x00; 
 Upgrade_MOb_buffer[11].buffer[1] = Bootloader.type; 
 Upgrade_MOb_buffer[11].buffer[2] = Bootloader.page[0]; 
 Upgrade_MOb_buffer[11].buffer[3] = Bootloader.page[1]; 












 } 
 else{




 length = 4;
 frame_count = 0; 

 Upgrade_MOb_buffer[11].buffer[0] = 0x13; 
 Upgrade_MOb_buffer[11].buffer[1] = Bootloader.type; 
 Upgrade_MOb_buffer[11].buffer[2] = Bootloader.page[0]; 
 Upgrade_MOb_buffer[11].buffer[3] = Bootloader.page[1]; 




 }
 }
 }
 }
 break;
 case 0x42:
 message_type_response = (0x80 | message_type);
 length = 2;
 frame_count = 0; 

 Upgrade_MOb_buffer[11].buffer[0] = 0x00;
 Upgrade_MOb_buffer[11].buffer[1] = Bootloader.type;
 break;
 default:
 message_type_response = (0x80 | message_type);

 length = 1;
 frame_count = 0; 

 Upgrade_MOb_buffer[11].buffer[0] = 0x01; 
 }
}














































































void Upgrade_CANTX(unsigned char MOB_identifier)
{
 unsigned char message_length = 6;
 unsigned char i = 0, j = 0;





 if (Upgrade_MOb_buffer[MOB_identifier].canbus_status == 0x01){

 if (completed_CAN_tx == 0){ 


 asm("wdr");

 Upgrade_MOb_buffer[MOB_identifier].length = length;
 Upgrade_MOb_buffer[MOB_identifier].flags = flags;
 Upgrade_MOb_buffer[MOB_identifier].message_type = message_type_response;
 Upgrade_MOb_buffer[MOB_identifier].destination_address = destination_address;

 Upgrade_MOb_buffer[MOB_identifier].source_address = mod_address;
 Upgrade_MOb_buffer[MOB_identifier].priority = 0x00;
 Upgrade_MOb_buffer[MOB_identifier].canbus_status = 0x40;


 (*(volatile unsigned char *)0xed) = (MOB_identifier << 4);

 for (i = 0; i < length; i++){
 asm("wdr");
 (*(volatile unsigned char *)0xfa) = Upgrade_MOb_buffer[MOB_identifier].buffer[i];
 }


 (*(volatile unsigned char *)0xf0) = (Upgrade_MOb_buffer[MOB_identifier].flags << 3);


 (*(volatile unsigned char *)0xf1) = Upgrade_MOb_buffer[MOB_identifier].message_type;


 (*(volatile unsigned char *)0xf2) = Upgrade_MOb_buffer[MOB_identifier].destination_address | ((Upgrade_MOb_buffer[MOB_identifier].source_address & 0x03) << 6);


 (*(volatile unsigned char *)0xf3) = ((Upgrade_MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (Upgrade_MOb_buffer[MOB_identifier].priority << 6);




 (*(volatile unsigned char *)0xef) = 0x10;
 (*(volatile unsigned char *)0xef) = (*(volatile unsigned char *)0xef) | Upgrade_MOb_buffer[MOB_identifier].length | 0x40;













 if (((*(volatile unsigned char *)0xee) & 0x40) != 0x00){
 completed_CAN_tx = 1; 
 Upgrade_MOb_buffer[MOB_identifier].canbus_status = 0x01;



 }
 }
 }
}

int Upgrade_getMessageCrc1(char* data, int length, int crc)
{
 int ix;
 char temp;

 for (ix = 0; ix < length; ix++){
 crc = (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data[ix]) & 0xff]);
 temp = data[ix];
 }
 return crc;
}

void Bootloader_Reboot(void)
{
 if (Upgrade_reboot_device){
 while(1)
 asm("cli");
 }
}
