#line 55 "C:\iccv7avr715\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 33 "C:\iccv7avr715\include\eeprom.h"
int EEPROMwrite_extIO( int location, unsigned char);
unsigned char EEPROMread_extIO( int);

void EEPROMReadBytes_extIO(int addr, void *ptr, int size);
void EEPROMWriteBytes_extIO(int addr, void *ptr, int size);

#line 65 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\D6204A.h"
extern unsigned char dip_switches;
extern unsigned char dip_switch_enabled;
extern unsigned char fs_flag;

extern void PROCESS_MODES(void);
extern void PROCESS_EQ_PUSHBUTTONS(void);
extern void TRANSLATE_EQ_PUSHBUTTONS(void);
extern unsigned char READ_SWITCHES(void);
extern void TRANSLATE_SWITCHES(unsigned char data);
extern void DEBOUNCE_PUSHBUTTONS(void);

#line 7 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\eeprom.h"
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);
extern unsigned char READ_BOARD_ISSUE(unsigned char address);

#line 57 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\altera.h"
extern unsigned char read_data(void); 
extern unsigned char read_data1(void); 
extern unsigned char read_data2(void); 

extern void ALTERA_RESET(unsigned int delay);
extern void ALTERA_read_write(void);
extern void ALTERA_SORT(void);
extern unsigned char ALTERA_BUFFER_out[2], ALTERA_BUFFER_in[2];
extern void ALTERA_write(void);
extern unsigned char write_data(unsigned char data_out);

extern unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
extern unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
extern unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

#line 4 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\cs84xx.h"
extern unsigned char Aformat, Astatus, Adata, lock_status;
extern unsigned int lock_counter;
extern unsigned char fs,pfs;

extern void init_CS8416(void);
extern void CS8416_write_ALL(unsigned char address, unsigned char data);
extern void CS8416_write1(unsigned char address, unsigned char data);
extern void CS8416_write2(unsigned char address, unsigned char data);
extern void CS8416_write3(unsigned char address, unsigned char data);
extern void CS8416_write4(unsigned char address, unsigned char data);
extern void CS8416_write5(unsigned char address, unsigned char data);
extern void CS8416_write6(unsigned char address, unsigned char data);
extern void CS8416_write7(unsigned char address, unsigned char data);
extern void CS8416_write8(unsigned char address, unsigned char data);
extern void CS8416_write_data(unsigned char data_out);
extern unsigned char CS8416_read_data(void);
extern unsigned char CS8416_read1(unsigned char address);
extern unsigned char CS8416_read2(unsigned char address);
extern unsigned char CS8416_read3(unsigned char address);
extern unsigned char CS8416_read4(unsigned char address);
extern unsigned char CS8416_read5(unsigned char address);
extern unsigned char CS8416_read6(unsigned char address);
extern unsigned char CS8416_read7(unsigned char address);
extern unsigned char CS8416_read8(unsigned char address);
extern unsigned char CS8416_READ_LOCK_ALL(void);
extern void RESET_CS8416(void);
extern unsigned char CS8416_READ_SAMPLE_RATE(void);

#line 23 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\AK4396.h"
extern void init_AK4396(void);
extern void AK4396_write(unsigned char address, unsigned char data);
extern void AK4396_write_data(unsigned char data_out);
extern void REFRESH_AK4396(void);
extern void AK4396_RESET(unsigned int time);
extern unsigned char AK4396_attenuation_table(unsigned char raw_data_decibels);
extern void AK4396_POWER_DOWN(void);

extern unsigned char AK4396_left_ch_attenuation;
extern unsigned char AK4396_right_ch_attenuation;

#line 14 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\ADC.h"
extern unsigned int ad_result;
extern unsigned char ad_flag;
extern unsigned int ad_counter;
extern unsigned char counter;
extern void AD_CONVERTER_RESULT(void);
extern unsigned char ADDRESS_TABLE(unsigned int raw_data);
extern void adc_init(void);
extern void AD_CONVERTER_SETUP(void);

#line 12 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Dashboard.h"
extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

extern unsigned char dashboard_enabled;
extern unsigned char paes1_lock, paes2_lock;
extern unsigned char peq1_active, peq2_active;
extern unsigned char signal_status_change;
extern unsigned char save_settings;
extern unsigned char dashboard_enabled;

extern unsigned char calibration, tone_generation;
extern unsigned char eq1_active, eq2_active;
extern unsigned char aes1_lock, aes2_lock;

extern char Receive_Upgrade_Message[40];
extern char Response_Upgrade_Message[40];

extern char Receive_Upgrade_Data_Message[260];
extern char Response_Upgrade_Data_Message[260];

#line 131 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\common.h"
extern void wait(int time);

extern unsigned char MIRROR(unsigned char data);
extern unsigned char INVERT_DATA(unsigned char data);

#line 31 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\OpenGear.h"
int getMessageCrc(const char* data, int length, int crc);
int getMessageCrc1(char* data, int length, int crc);

typedef struct {
 unsigned int length;
 unsigned int CRC;
 unsigned char message_error;
 unsigned int received_length;
 } MultiFrameMessage;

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

#line 79 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\CAN.h"
extern unsigned char MOB_buffer_free;
extern unsigned char mod_address;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, completed_CAN_tx, command_response, start_parameter_dump;
extern unsigned long time_elasped, timer_constant;
extern CanBuffer MOb_buffer[15];
extern unsigned char dashboard_initializing;

extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
 const char *message_buffer, unsigned char frames_transmitted);
extern unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
 char *message_buffer, unsigned char frames_transmitted);

extern MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
 char *message_buffer, unsigned char flags, unsigned MOB_index,
 unsigned int buffer_size);


extern void CANTX(unsigned char MOB_identifier);




extern void DATA_SETUP(void);



extern void CANinit(void);
extern void CANRX(void);
extern unsigned char parameter_change, parameter_refresh;
extern unsigned char parameter_tx_complete;
extern void CANTX_BUFFER_CHECK(void);
extern void CAN_FUNCTIONS(void);
extern unsigned char Last_Fragmented_Frame_MOB_Number;
extern void CANreset(void);
extern void Upgrade_CANreset(void);

#line 10 "C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\memory.c"
unsigned char slot_address = 0, pslot_address = 0;
unsigned char mod_address = 0;

unsigned int ad_result = 0;
unsigned char ad_flag = 1;
unsigned int ad_counter = 1000;
unsigned char counter = 3;

unsigned char destination_address = 0xFF, message_type = 0xFF, message_type_response = 0xFF, length = 0xFF;
unsigned char flags = 0, frame_count = 0, mob_temp = 0;
unsigned char completed_CAN_tx = 1;











CanBuffer buffer_MOb[40];

unsigned char message_index = 0; 

unsigned char canbus_status_buffer[15];
unsigned char reboot_device = 0;


unsigned char pointer_index = 0;








unsigned char index_mob = 0; 
unsigned char mob_counter = 0;

unsigned char MOB_buffer_free = 10;
unsigned char MOB_error = 1;
unsigned char CANPAGE_temp;
unsigned char Last_Fragmented_Frame_MOB_Number = 4;

unsigned int rx_pointer_index = 0;


CanBuffer MOb_buffer[15];

unsigned char upgrade_state = INITIAL;


MultiFrameMessage Receive_Upgrade;
char Receive_Upgrade_Message[40];

UpgradeBuffer Upgrade;

MultiFrameMessage Response_Upgrade_Data;
MultiFrameMessage Receive_Upgrade_Data;
char Receive_Upgrade_Data_Message[260];
char Response_Upgrade_Data_Message[260];
