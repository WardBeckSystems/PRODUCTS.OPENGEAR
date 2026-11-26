#ifndef __DASHBOARD_H
#define __DASHBOARD_H

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

extern unsigned char mod_address;
extern unsigned char aes1_lock, aes2_lock, aes3_lock, aes4_lock, sdi_format;
extern unsigned char paes1_lock, paes2_lock, paes3_lock, paes4_lock, psdi_format;
extern unsigned char output1, output2, poutput1, poutput2;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, command_response, initial_start;
extern unsigned long time_elasped, timer_constant;
extern unsigned char ss, pss;
extern unsigned char los;
extern unsigned char signal_status_change;
extern unsigned char save_settings;

#endif